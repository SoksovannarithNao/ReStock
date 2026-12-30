import { createCipheriv, createDecipheriv, createHash, randomBytes } from 'node:crypto';
import { type CryptoKey, errors, importJWK, type JWK, jwtVerify, SignJWT } from 'jose';
import { ApiError } from '../errors.js';

const accountTokenSeconds = 15 * 60;

export interface AccountClaims {
  accountId: string;
  deviceId: string;
  authTime: number;
  issuedAt: number;
}

export async function loadTokenKeys(json: string, issuer: string) {
  const { keys } = JSON.parse(json) as { keys: JWK[] };
  const loaded = await Promise.all(
    keys.map(async (jwk) => {
      if (!jwk.kid) throw new Error('Every key in JWT_PRIVATE_KEYS needs a kid');
      const publicJwk: JWK = { kty: jwk.kty!, crv: jwk.crv!, x: jwk.x! };
      return {
        kid: jwk.kid,
        privateKey: (await importJWK(jwk, 'EdDSA')) as CryptoKey,
        publicKey: (await importJWK(publicJwk, 'EdDSA')) as CryptoKey,
      };
    }),
  );
  const newest = loaded[0];
  if (!newest) throw new Error('JWT_PRIVATE_KEYS has no key');

  return {
    async signAccountToken(accountId: string, deviceId: string, authTime: Date) {
      const issuedAt = Math.floor(Date.now() / 1000);
      const expiresAt = issuedAt + accountTokenSeconds;
      const token = await new SignJWT({
        typ: 'account',
        did: deviceId,
        auth_time: Math.floor(authTime.getTime() / 1000),
      })
        .setProtectedHeader({ alg: 'EdDSA', kid: newest.kid })
        .setIssuer(issuer)
        .setAudience('restock-account')
        .setSubject(accountId)
        .setIssuedAt(issuedAt)
        .setExpirationTime(expiresAt)
        .sign(newest.privateKey);
      return { token, expiresAt: new Date(expiresAt * 1000) };
    },

    async verifyAccountToken(token: string): Promise<AccountClaims> {
      try {
        const { payload } = await jwtVerify(
          token,
          (header) => {
            const key = loaded.find((k) => k.kid === header.kid);
            if (!key) throw new Error('Unknown key');
            return key.publicKey;
          },
          {
            algorithms: ['EdDSA'],
            issuer,
            audience: 'restock-account',
            requiredClaims: ['sub', 'iat', 'exp', 'did', 'auth_time'],
          },
        );
        if (payload.typ !== 'account') throw new Error('Wrong token type');
        return {
          accountId: payload.sub!,
          deviceId: payload.did as string,
          authTime: payload.auth_time as number,
          issuedAt: payload.iat!,
        };
      } catch (error) {
        if (error instanceof errors.JWTExpired) {
          throw new ApiError('token_expired', 'Token expired');
        }
        throw new ApiError('token_invalid', 'Token not valid');
      }
    },
  };
}

export type TokenKeys = Awaited<ReturnType<typeof loadTokenKeys>>;

export const newRefreshToken = () => randomBytes(32).toString('base64url');

export const hashRefreshToken = (token: string) => createHash('sha256').update(token).digest();

export function encryptToken(key: Buffer, token: string): Buffer {
  const iv = randomBytes(12);
  const cipher = createCipheriv('aes-256-gcm', key, iv);
  const body = Buffer.concat([cipher.update(token, 'utf8'), cipher.final()]);
  return Buffer.concat([iv, cipher.getAuthTag(), body]);
}

export function decryptToken(key: Buffer, data: Buffer): string {
  const decipher = createDecipheriv('aes-256-gcm', key, data.subarray(0, 12));
  decipher.setAuthTag(data.subarray(12, 28));
  return Buffer.concat([decipher.update(data.subarray(28)), decipher.final()]).toString('utf8');
}
