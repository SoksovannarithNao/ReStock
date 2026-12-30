import { and, eq, isNull } from 'drizzle-orm';
import type { FastifyInstance, FastifyRequest } from 'fastify';
import { v7 as uuidv7 } from 'uuid';
import type { Config } from '../config.js';
import type { Db } from '../db/client.js';
import { accounts, authCodes } from '../db/schema.js';
import { ApiError } from '../errors.js';
import {
  countCodeTry,
  countLoginTry,
  forgiveIp,
  forgiveLogin,
  limitCodes,
  limitIp,
} from '../rate-limit.js';
import type { Language, Sender } from '../sender.js';
import { checkCode, type CodePurpose, type CodeResult, createCode } from './codes.js';
import { cleanDeviceName, normaliseEmail, normalisePhone } from './input.js';
import { hashPassword, passwordMatches } from './passwords.js';
import {
  type Account,
  accountView,
  authenticate,
  endSession,
  refreshSession,
  revokeAccount,
  startSession,
} from './sessions.js';
import type { TokenKeys } from './tokens.js';

export interface AuthDeps {
  db: Db;
  config: Config;
  keys: TokenKeys;
  sender: Sender;
}

const fields = {
  email: { type: 'string', minLength: 3, maxLength: 320 },
  password: { type: 'string', minLength: 1, maxLength: 200 },
  new_password: { type: 'string', minLength: 8, maxLength: 200 },
  code: { type: 'string', pattern: '^[0-9]{6}$' },
  phone: { type: 'string', minLength: 1, maxLength: 40 },
  device_id: {
    type: 'string',
    pattern: '^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  },
  device_name: { type: 'string', maxLength: 100 },
  purpose: { enum: ['verify_email', 'reset_password'] },
  refresh_token: { type: 'string', minLength: 1, maxLength: 200 },
} as const;

type Field = keyof typeof fields;

function body(required: Field[], optional: Field[] = []) {
  return {
    schema: {
      body: {
        type: 'object',
        required,
        additionalProperties: false,
        properties: Object.fromEntries([...required, ...optional].map((f) => [f, fields[f]])),
      },
    },
  };
}

const language = (request: FastifyRequest): Language =>
  /^en\b/i.test(request.headers['accept-language'] ?? '') ? 'en' : 'km';

export function authRoutes(app: FastifyInstance, { db, config, keys, sender }: AuthDeps): void {
  const findByEmail = async (email: string): Promise<Account | undefined> =>
    (await db.select().from(accounts).where(eq(accounts.email, email)))[0];

  const findByPhone = async (phone: string): Promise<Account | undefined> =>
    (await db.select().from(accounts).where(eq(accounts.phone, phone)))[0];

  function deliver(request: FastifyRequest, message: Promise<void>): void {
    message.catch((error: unknown) => request.log.error({ err: error }, 'message not sent'));
  }

  async function emailCode(
    request: FastifyRequest,
    account: Account,
    purpose: 'verify_email' | 'reset_password',
  ): Promise<void> {
    const code = await createCode(db, config.codeHmacKey, account.id, purpose);
    deliver(request, sender.email(account.email!, purpose, language(request), code));
  }

  async function requireCode(
    request: FastifyRequest,
    account: Account | undefined,
    purpose: CodePurpose,
    code: string,
    use: boolean,
  ): Promise<Account> {
    await countCodeTry(db, request.ip);
    const result: CodeResult = account
      ? await checkCode(db, config.codeHmacKey, account.id, purpose, code, use)
      : 'code_wrong';
    if (result !== 'ok') throw new ApiError(result, 'Code not accepted');
    await forgiveIp(db, request.ip);
    return account!;
  }

  app.register(
    async (auth) => {
      auth.addHook('onRequest', async (request) => limitIp(db, request.ip));

      auth.post<{ Body: { email: string; password: string } }>(
        '/register',
        body(['email', 'password', 'device_id']),
        async (request, reply) => {
          const email = normaliseEmail(request.body.email);
          if (request.body.password.length < 8) {
            throw new ApiError('invalid_input', 'Password too short');
          }
          await limitCodes(db, email);
          const passwordHash = await hashPassword(request.body.password);
          await db
            .insert(accounts)
            .values({ id: uuidv7(), email, passwordHash })
            .onConflictDoNothing();
          const [unverified] = await db
            .update(accounts)
            .set({ passwordHash, updatedAt: new Date() })
            .where(and(eq(accounts.email, email), isNull(accounts.emailVerifiedAt)))
            .returning();
          if (unverified) {
            await db.delete(authCodes).where(eq(authCodes.accountId, unverified.id));
            await emailCode(request, unverified, 'verify_email');
          } else {
            deliver(request, sender.email(email, 'already_registered', language(request)));
          }
          return reply.code(202).send();
        },
      );

      auth.post<{ Body: { email: string; code: string; device_id: string; device_name?: string } }>(
        '/verify-email',
        body(['email', 'code', 'device_id'], ['device_name']),
        async (request) => {
          const account = await requireCode(
            request,
            await findByEmail(normaliseEmail(request.body.email)),
            'verify_email',
            request.body.code,
            true,
          );
          return db.transaction(async (tx) => {
            const now = new Date();
            const [verified] = await tx
              .update(accounts)
              .set({ emailVerifiedAt: account.emailVerifiedAt ?? now, updatedAt: now })
              .where(eq(accounts.id, account.id))
              .returning();
            return startSession(
              tx,
              keys,
              verified!,
              request.body.device_id,
              cleanDeviceName(request.body.device_name),
            );
          });
        },
      );

      auth.post<{ Body: { email: string; purpose: 'verify_email' | 'reset_password' } }>(
        '/resend-code',
        body(['email', 'purpose']),
        async (request, reply) => {
          const email = normaliseEmail(request.body.email);
          await limitCodes(db, email);
          const account = await findByEmail(email);
          const { purpose } = request.body;
          const wanted =
            purpose === 'verify_email' ? !account?.emailVerifiedAt : !!account?.passwordHash;
          if (account && wanted) await emailCode(request, account, purpose);
          return reply.code(202).send();
        },
      );

      auth.post<{
        Body: { email: string; password: string; device_id: string; device_name?: string };
      }>('/login', body(['email', 'password', 'device_id'], ['device_name']), async (request) => {
        const email = normaliseEmail(request.body.email);
        await countLoginTry(db, email, request.ip);
        const account = await findByEmail(email);
        if (!(await passwordMatches(account?.passwordHash ?? null, request.body.password))) {
          throw new ApiError('login_failed', 'Wrong email or password');
        }
        await forgiveLogin(db, email, request.ip);
        if (!account!.emailVerifiedAt) {
          try {
            await limitCodes(db, email);
            await emailCode(request, account!, 'verify_email');
          } catch (error) {
            if (!(error instanceof ApiError)) throw error;
          }
          throw new ApiError('email_not_verified', 'Email not verified');
        }
        return db.transaction((tx) =>
          startSession(
            tx,
            keys,
            account!,
            request.body.device_id,
            cleanDeviceName(request.body.device_name),
          ),
        );
      });

      auth.post<{ Body: { phone: string } }>(
        '/phone/send-code',
        body(['phone', 'device_id']),
        async (request, reply) => {
          if (!config.phoneLoginEnabled) {
            throw new ApiError('phone_login_unavailable', 'No phone sender is set');
          }
          const phone = normalisePhone(request.body.phone);
          await limitCodes(db, phone);
          await db.insert(accounts).values({ id: uuidv7(), phone }).onConflictDoNothing();
          const account = await findByPhone(phone);
          const code = await createCode(db, config.codeHmacKey, account!.id, 'phone_login');
          deliver(request, sender.phoneCode(phone, code));
          return reply.code(202).send();
        },
      );

      auth.post<{ Body: { phone: string; code: string; device_id: string; device_name?: string } }>(
        '/phone/verify',
        body(['phone', 'code', 'device_id'], ['device_name']),
        async (request) => {
          if (!config.phoneLoginEnabled) {
            throw new ApiError('phone_login_unavailable', 'No phone sender is set');
          }
          const account = await requireCode(
            request,
            await findByPhone(normalisePhone(request.body.phone)),
            'phone_login',
            request.body.code,
            true,
          );
          return db.transaction(async (tx) => {
            const now = new Date();
            const [verified] = await tx
              .update(accounts)
              .set({ phoneVerifiedAt: account.phoneVerifiedAt ?? now, updatedAt: now })
              .where(eq(accounts.id, account.id))
              .returning();
            return startSession(
              tx,
              keys,
              verified!,
              request.body.device_id,
              cleanDeviceName(request.body.device_name),
            );
          });
        },
      );

      auth.post<{ Body: { email: string } }>(
        '/forgot-password',
        body(['email']),
        async (request, reply) => {
          const email = normaliseEmail(request.body.email);
          const account = await findByEmail(email);
          if (!account) {
            await countCodeTry(db, request.ip);
            throw new ApiError('email_not_found', 'No account uses this email');
          }
          await limitCodes(db, email);
          if (account.passwordHash) await emailCode(request, account, 'reset_password');
          return reply.code(202).send();
        },
      );

      auth.post<{ Body: { email: string; code: string } }>(
        '/check-reset-code',
        body(['email', 'code']),
        async (request, reply) => {
          const account = await findByEmail(normaliseEmail(request.body.email));
          await requireCode(request, account, 'reset_password', request.body.code, false);
          return reply.code(204).send();
        },
      );

      auth.post<{ Body: { email: string; code: string; new_password: string } }>(
        '/reset-password',
        body(['email', 'code', 'new_password', 'device_id']),
        async (request, reply) => {
          const email = normaliseEmail(request.body.email);
          const account = await requireCode(
            request,
            await findByEmail(email),
            'reset_password',
            request.body.code,
            true,
          );
          const passwordHash = await hashPassword(request.body.new_password);
          await db.transaction(async (tx) => {
            const now = new Date();
            await tx
              .update(accounts)
              .set({
                passwordHash,
                emailVerifiedAt: account.emailVerifiedAt ?? now,
                tokensValidAfter: now,
                updatedAt: now,
              })
              .where(eq(accounts.id, account.id));
            await tx.delete(authCodes).where(eq(authCodes.accountId, account.id));
            await revokeAccount(tx, account.id, 'password_reset');
          });
          await forgiveLogin(db, email, request.ip);
          return reply.code(204).send();
        },
      );

      auth.post<{ Body: { refresh_token: string; device_id: string } }>(
        '/refresh',
        body(['refresh_token', 'device_id']),
        async (request) =>
          refreshSession(db, config, keys, request.body.refresh_token, request.body.device_id),
      );

      auth.post<{ Body: { refresh_token: string } }>(
        '/logout',
        body(['refresh_token']),
        async (request, reply) => {
          await endSession(db, request.body.refresh_token);
          return reply.code(204).send();
        },
      );
    },
    { prefix: '/v1/auth' },
  );

  app.get('/v1/account', async (request) => {
    const account = await authenticate(db, keys, request.headers.authorization);
    return {
      ...accountView(account),
      has_password: account.passwordHash !== null,
      google_linked: account.googleSub !== null,
    };
  });
}
