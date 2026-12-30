import { randomBytes } from 'node:crypto';
import { existsSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { exportJWK, generateKeyPair } from 'jose';

const path = fileURLToPath(new URL('../.env', import.meta.url));
if (existsSync(path)) {
  console.log('server/.env already exists, nothing changed');
  process.exit(0);
}

const { privateKey } = await generateKeyPair('EdDSA', { crv: 'Ed25519', extractable: true });
const jwk = { ...(await exportJWK(privateKey)), kid: randomBytes(8).toString('hex'), alg: 'EdDSA' };
const url = 'postgres://restock:restock@127.0.0.1:5433/restock';

writeFileSync(
  path,
  [
    'APP_ENV=local',
    'PORT=3000',
    'LOG_LEVEL=info',
    `DATABASE_URL=${url}`,
    `DATABASE_URL_MIGRATE=${url}`,
    `JWT_PRIVATE_KEYS=${JSON.stringify({ keys: [jwk] })}`,
    'JWT_ISSUER=restock-local',
    `CODE_HMAC_KEY=${randomBytes(32).toString('base64')}`,
    `GRACE_ENC_KEY=${randomBytes(32).toString('base64')}`,
    'EMAIL_SENDER=log',
    'SMS_SENDER=log',
    'TRUST_PROXY=false',
    '',
  ].join('\n'),
);
console.log('server/.env created');
