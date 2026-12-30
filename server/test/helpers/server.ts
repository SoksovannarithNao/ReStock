import { randomBytes } from 'node:crypto';
import { PostgreSqlContainer } from '@testcontainers/postgresql';
import { sql } from 'drizzle-orm';
import { exportJWK, generateKeyPair } from 'jose';
import { v7 as uuidv7 } from 'uuid';
import { buildApp } from '../../src/app.js';
import { loadTokenKeys } from '../../src/auth/tokens.js';
import { loadConfig } from '../../src/config.js';
import { connect } from '../../src/db/client.js';
import { runMigrations } from '../../src/db/migrate.js';
import type { EmailKind, Language, Sender } from '../../src/sender.js';

export interface Sent {
  to: string;
  kind: EmailKind | 'phone_login';
  language?: Language;
  code?: string;
}

export async function startServer(env: Record<string, string> = {}) {
  const container = await new PostgreSqlContainer('postgres:17.12').start();
  const url = container.getConnectionUri();
  await runMigrations(url);

  const { privateKey } = await generateKeyPair('EdDSA', { crv: 'Ed25519', extractable: true });
  const jwk = { ...(await exportJWK(privateKey)), kid: 'test' };
  const config = loadConfig({
    APP_ENV: 'local',
    DATABASE_URL: url,
    JWT_PRIVATE_KEYS: JSON.stringify({ keys: [jwk] }),
    JWT_ISSUER: 'restock-test',
    CODE_HMAC_KEY: randomBytes(32).toString('base64'),
    GRACE_ENC_KEY: randomBytes(32).toString('base64'),
    EMAIL_SENDER: 'log',
    SMS_SENDER: 'log',
    ...env,
  });
  const { db, close } = connect(url);
  const keys = await loadTokenKeys(config.jwtPrivateKeys, config.jwtIssuer);
  const sent: Sent[] = [];
  const sender: Sender = {
    async email(to, kind, language, code) {
      sent.push({ to, kind, language, ...(code ? { code } : {}) });
    },
    async phoneCode(to, code) {
      sent.push({ to, kind: 'phone_login', code });
    },
  };
  const app = buildApp({}, { db, config, keys, sender });

  return {
    app,
    db,
    config,
    keys,
    sent,
    async post(path: string, payload: object, headers: Record<string, string> = {}) {
      const res = await app.inject({ method: 'POST', url: `/v1/auth/${path}`, payload, headers });
      const json = res.body ? res.json() : null;
      return { status: res.statusCode, code: json?.error?.code, json, headers: res.headers };
    },
    account: (token: string) =>
      app.inject({ url: '/v1/account', headers: { authorization: `Bearer ${token}` } }),
    lastCode: (to: string) => sent.filter((s) => s.to === to && s.code).at(-1)!.code!,
    clearLimits: () => db.execute(sql`delete from rate_limits`),
    async stop() {
      await app.close();
      await close();
      await container.stop();
    },
  };
}

export type TestServer = Awaited<ReturnType<typeof startServer>>;

export const newDevice = () => uuidv7();
export const newEmail = () => `${uuidv7()}@example.com`;
export const wrongCode = (code: string) => (code === '000000' ? '000001' : '000000');
