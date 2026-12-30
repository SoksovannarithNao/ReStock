import { createHmac, randomInt, timingSafeEqual } from 'node:crypto';
import { and, desc, eq, isNull, lt, sql } from 'drizzle-orm';
import { v7 as uuidv7 } from 'uuid';
import type { Db, Tx } from '../db/client.js';
import { authCodes } from '../db/schema.js';

export type CodePurpose = 'verify_email' | 'reset_password' | 'phone_login';
export type CodeResult = 'ok' | 'code_wrong' | 'code_expired';

const maxAttempts = 5;
const lifetimeMs = 15 * 60 * 1000;

const hashCode = (key: Buffer, id: string, code: string) =>
  createHmac('sha256', key).update(`${id}:${code}`).digest('hex');

export async function createCode(
  db: Db | Tx,
  key: Buffer,
  accountId: string,
  purpose: CodePurpose,
): Promise<string> {
  const id = uuidv7();
  const code = randomInt(0, 1_000_000).toString().padStart(6, '0');
  await db
    .delete(authCodes)
    .where(and(eq(authCodes.accountId, accountId), eq(authCodes.purpose, purpose)));
  await db.insert(authCodes).values({
    id,
    accountId,
    purpose,
    codeHash: hashCode(key, id, code),
    expiresAt: new Date(Date.now() + lifetimeMs),
  });
  return code;
}

export async function checkCode(
  db: Db | Tx,
  key: Buffer,
  accountId: string,
  purpose: CodePurpose,
  code: string,
  use: boolean,
): Promise<CodeResult> {
  const [newest] = await db
    .select({ id: authCodes.id })
    .from(authCodes)
    .where(and(eq(authCodes.accountId, accountId), eq(authCodes.purpose, purpose)))
    .orderBy(desc(authCodes.createdAt), desc(authCodes.id))
    .limit(1);
  if (!newest) return 'code_wrong';

  const [row] = await db
    .update(authCodes)
    .set({ attempts: sql`${authCodes.attempts} + 1` })
    .where(
      and(
        eq(authCodes.id, newest.id),
        isNull(authCodes.usedAt),
        lt(authCodes.attempts, maxAttempts),
      ),
    )
    .returning();
  if (!row) return 'code_wrong';

  const typed = Buffer.from(hashCode(key, row.id, code));
  if (!timingSafeEqual(typed, Buffer.from(row.codeHash))) return 'code_wrong';
  if (row.expiresAt.getTime() <= Date.now()) return 'code_expired';

  if (!use) {
    await db
      .update(authCodes)
      .set({ attempts: sql`greatest(${authCodes.attempts} - 1, 0)` })
      .where(eq(authCodes.id, row.id));
    return 'ok';
  }
  const used = await db
    .update(authCodes)
    .set({ usedAt: new Date() })
    .where(and(eq(authCodes.id, row.id), isNull(authCodes.usedAt)))
    .returning({ id: authCodes.id });
  return used.length === 1 ? 'ok' : 'code_wrong';
}
