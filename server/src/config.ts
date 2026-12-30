export type AppEnv = 'local' | 'staging' | 'prod';

export interface Config {
  appEnv: AppEnv;
  port: number;
  logLevel: string;
  databaseUrl: string;
  jwtPrivateKeys: string;
  jwtIssuer: string;
  codeHmacKey: Buffer;
  graceEncKey: Buffer;
  emailSender: 'log';
  phoneLoginEnabled: boolean;
  trustProxy: boolean;
}

function required(env: NodeJS.ProcessEnv, name: string): string {
  const value = env[name];
  if (!value) throw new Error(`Missing environment variable ${name}`);
  return value;
}

function secretBytes(env: NodeJS.ProcessEnv, name: string): Buffer {
  const bytes = Buffer.from(required(env, name), 'base64');
  if (bytes.length !== 32) throw new Error(`${name} must be 32 bytes in base64`);
  return bytes;
}

export function loadConfig(env: NodeJS.ProcessEnv = process.env): Config {
  const appEnv = (env.APP_ENV || 'prod') as AppEnv;
  if (!['local', 'staging', 'prod'].includes(appEnv)) {
    throw new Error('APP_ENV must be local, staging or prod');
  }
  if (env.EMAIL_SENDER !== 'log') {
    throw new Error('EMAIL_SENDER must be log: no real email sender is built yet');
  }
  if (appEnv === 'prod') {
    throw new Error('EMAIL_SENDER=log is not allowed in prod');
  }
  return {
    appEnv,
    port: Number(env.PORT || 3000),
    logLevel: env.LOG_LEVEL || 'info',
    databaseUrl: required(env, 'DATABASE_URL'),
    jwtPrivateKeys: required(env, 'JWT_PRIVATE_KEYS'),
    jwtIssuer: required(env, 'JWT_ISSUER'),
    codeHmacKey: secretBytes(env, 'CODE_HMAC_KEY'),
    graceEncKey: secretBytes(env, 'GRACE_ENC_KEY'),
    emailSender: 'log',
    phoneLoginEnabled: env.SMS_SENDER === 'log',
    trustProxy: env.TRUST_PROXY === 'true',
  };
}
