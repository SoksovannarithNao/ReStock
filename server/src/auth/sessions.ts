import { and, eq, isNull } from 'drizzle-orm';
import { v7 as uuidv7 } from 'uuid';
import type { Config } from '../config.js';
import type { Db, Tx } from '../db/client.js';
import { accounts, devices, refreshTokens } from '../db/schema.js';
import { ApiError } from '../errors.js';
import {
  decryptToken,
  encryptToken,
  hashRefreshToken,
  newRefreshToken,
  type TokenKeys,
} from './tokens.js';

const refreshLifetimeMs = 90 * 24 * 60 * 60 * 1000;
const graceMs = 60 * 1000;
const eraseAfterMs = 30 * 24 * 60 * 60 * 1000;

export type Account = typeof accounts.$inferSelect;
type RefreshRow = typeof refreshTokens.$inferSelect;
export type RevokeReason = 'logout' | 'rotation' | 'password_reset' | 'reuse_detected';

export function accountView(account: Account) {
  return {
    id: account.id,
    email: account.email,
    phone: account.phone,
    deleted_at: account.deletedAt?.toISOString() ?? null,
    erase_at: account.deletedAt
      ? new Date(account.deletedAt.getTime() + eraseAfterMs).toISOString()
      : null,
  };
}

async function insertRefreshToken(
  tx: Tx,
  accountId: string,
  deviceId: string,
  authTime: Date,
): Promise<{ row: RefreshRow; token: string }> {
  const token = newRefreshToken();
  const [row] = await tx
    .insert(refreshTokens)
    .values({
      id: uuidv7(),
      accountId,
      deviceId,
      tokenHash: hashRefreshToken(token),
      authTime,
      expiresAt: new Date(Date.now() + refreshLifetimeMs),
    })
    .returning();
  return { row: row!, token };
}

export async function revokeDevice(
  tx: Tx,
  accountId: string,
  deviceId: string,
  reason: RevokeReason,
): Promise<void> {
  await tx
    .update(refreshTokens)
    .set({ revokedAt: new Date(), revokedReason: reason })
    .where(
      and(
        eq(refreshTokens.accountId, accountId),
        eq(refreshTokens.deviceId, deviceId),
        isNull(refreshTokens.revokedAt),
      ),
    );
}

export async function revokeAccount(
  tx: Tx,
  accountId: string,
  reason: RevokeReason,
): Promise<void> {
  await tx
    .update(refreshTokens)
    .set({ revokedAt: new Date(), revokedReason: reason })
    .where(and(eq(refreshTokens.accountId, accountId), isNull(refreshTokens.revokedAt)));
}

async function tokenPair(keys: TokenKeys, account: Account, row: RefreshRow, token: string) {
  const access = await keys.signAccountToken(account.id, row.deviceId, row.authTime);
  return {
    refresh_token: token,
    refresh_expires_at: row.expiresAt.toISOString(),
    account_token: access.token,
    account_token_expires_at: access.expiresAt.toISOString(),
    account: accountView(account),
  };
}

export async function startSession(
  tx: Tx,
  keys: TokenKeys,
  account: Account,
  deviceId: string,
  deviceName: string | null,
) {
  await revokeDevice(tx, account.id, deviceId, 'logout');
  const { row, token } = await insertRefreshToken(tx, account.id, deviceId, new Date());
  await tx
    .insert(devices)
    .values({ accountId: account.id, deviceId, name: deviceName })
    .onConflictDoUpdate({
      target: [devices.accountId, devices.deviceId],
      set: { updatedAt: new Date(), ...(deviceName ? { name: deviceName } : {}) },
    });
  return tokenPair(keys, account, row, token);
}

export async function refreshSession(
  db: Db,
  config: Config,
  keys: TokenKeys,
  token: string,
  deviceId: string,
) {
  const result = await db.transaction(async (tx) => {
    const [row] = await tx
      .select()
      .from(refreshTokens)
      .where(eq(refreshTokens.tokenHash, hashRefreshToken(token)))
      .for('update');
    if (!row || row.deviceId !== deviceId) {
      return new ApiError('token_invalid', 'Refresh token not valid');
    }
    if (!row.accountId) {
      return new ApiError('token_revoked', 'Refresh token revoked', { reason: 'account_erased' });
    }
    const [account] = await tx.select().from(accounts).where(eq(accounts.id, row.accountId));

    if (row.revokedAt) {
      if (row.revokedReason !== 'rotation') {
        return new ApiError('token_revoked', 'Refresh token revoked', {
          reason: row.revokedReason ?? 'logout',
        });
      }
      const inGrace = Date.now() - row.revokedAt.getTime() <= graceMs;
      if (inGrace && row.replacedBy && row.nextTokenEnc) {
        const [next] = await tx
          .select()
          .from(refreshTokens)
          .where(eq(refreshTokens.id, row.replacedBy));
        if (next && !next.revokedAt && !next.lastUsedAt) {
          return tokenPair(
            keys,
            account!,
            next,
            decryptToken(config.graceEncKey, row.nextTokenEnc),
          );
        }
      }
      await revokeDevice(tx, row.accountId, row.deviceId, 'reuse_detected');
      return new ApiError('token_revoked', 'Refresh token reused', { reason: 'reuse_detected' });
    }
    if (row.expiresAt.getTime() <= Date.now()) {
      return new ApiError('token_expired', 'Refresh token expired');
    }

    const next = await insertRefreshToken(tx, row.accountId, row.deviceId, row.authTime);
    const now = new Date();
    await tx
      .update(refreshTokens)
      .set({
        lastUsedAt: now,
        revokedAt: now,
        revokedReason: 'rotation',
        replacedBy: next.row.id,
        nextTokenEnc: encryptToken(config.graceEncKey, next.token),
      })
      .where(eq(refreshTokens.id, row.id));
    await tx
      .update(refreshTokens)
      .set({ nextTokenEnc: null })
      .where(eq(refreshTokens.replacedBy, row.id));
    return tokenPair(keys, account!, next.row, next.token);
  });
  if (result instanceof ApiError) throw result;
  return result;
}

export async function endSession(db: Db, token: string): Promise<void> {
  await db
    .update(refreshTokens)
    .set({ revokedAt: new Date(), revokedReason: 'logout' })
    .where(
      and(eq(refreshTokens.tokenHash, hashRefreshToken(token)), isNull(refreshTokens.revokedAt)),
    );
}

export async function authenticate(
  db: Db,
  keys: TokenKeys,
  header: string | undefined,
): Promise<Account> {
  const token = header?.match(/^Bearer (.+)$/)?.[1];
  if (!token) throw new ApiError('token_missing', 'No token');
  const claims = await keys.verifyAccountToken(token);
  const [found] = await db
    .select({ account: accounts })
    .from(accounts)
    .innerJoin(
      refreshTokens,
      and(
        eq(refreshTokens.accountId, accounts.id),
        eq(refreshTokens.deviceId, claims.deviceId),
        isNull(refreshTokens.revokedAt),
      ),
    )
    .where(eq(accounts.id, claims.accountId))
    .limit(1);
  if (!found) throw new ApiError('token_revoked', 'Token revoked');
  const validAfter = found.account.tokensValidAfter;
  if (validAfter && claims.issuedAt < Math.floor(validAfter.getTime() / 1000)) {
    throw new ApiError('token_revoked', 'Token revoked');
  }
  return found.account;
}
