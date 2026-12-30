import { eq, sql } from 'drizzle-orm';
import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest';
import { accounts, refreshTokens } from '../src/db/schema.js';
import { newDevice, newEmail, startServer, type TestServer, wrongCode } from './helpers/server.js';

let s: TestServer;
const password = 'correct horse';

beforeAll(async () => {
  s = await startServer();
}, 60_000);
afterAll(async () => s?.stop());
beforeEach(async () => s.clearLimits());

async function signUp(email = newEmail(), device_id = newDevice()) {
  await s.post('register', { email, password, device_id });
  const res = await s.post('verify-email', { email, code: s.lastCode(email), device_id });
  expect(res.status).toBe(200);
  await s.clearLimits();
  return { email, device_id, ...res.json };
}

describe('register', () => {
  it('gives no tokens until the emailed code is typed', async () => {
    const email = newEmail();
    const device_id = newDevice();
    const res = await s.post(
      'register',
      { email: ` ${email.toUpperCase()} `, password, device_id },
      { 'accept-language': 'en' },
    );
    expect(res).toMatchObject({ status: 202, json: null });
    expect(s.sent.at(-1)).toMatchObject({ to: email, kind: 'verify_email', language: 'en' });

    const verified = await s.post('verify-email', { email, code: s.lastCode(email), device_id });
    expect(verified.status).toBe(200);
    expect(verified.json.account).toMatchObject({ email, phone: null, deleted_at: null });
    const account = await s.account(verified.json.account_token);
    expect(account.json()).toMatchObject({ email, has_password: true });
  });

  it('writes in Khmer when no language is sent', async () => {
    const email = newEmail();
    await s.post('register', { email, password, device_id: newDevice() });
    expect(s.sent.at(-1)!.language).toBe('km');
  });

  it('refuses a short password and a bad email', async () => {
    const device_id = newDevice();
    const short = await s.post('register', { email: newEmail(), password: '1234567', device_id });
    const bad = await s.post('register', { email: 'nobody', password, device_id });
    expect([short.status, short.code]).toEqual([400, 'invalid_input']);
    expect([bad.status, bad.code]).toEqual([400, 'invalid_input']);
  });

  it('never shows that an email has an account, and keeps its password', async () => {
    const { email } = await signUp();
    const res = await s.post('register', {
      email,
      password: 'attacker password',
      device_id: newDevice(),
    });
    expect(res).toMatchObject({ status: 202, json: null });
    expect(s.sent.at(-1)).toEqual({ to: email, kind: 'already_registered', language: 'km' });
    const login = await s.post('login', { email, password, device_id: newDevice() });
    expect(login.status).toBe(200);
  });

  it('replaces the password and code of an email that was never verified', async () => {
    const email = newEmail();
    const device_id = newDevice();
    await s.post('register', { email, password: 'first password', device_id });
    const oldCode = s.lastCode(email);
    await s.clearLimits();
    await s.post('register', { email, password, device_id });
    const newCode = s.lastCode(email);
    if (oldCode !== newCode) {
      expect((await s.post('verify-email', { email, code: oldCode, device_id })).code).toBe(
        'code_wrong',
      );
    }
    expect((await s.post('verify-email', { email, code: newCode, device_id })).status).toBe(200);
    const old = await s.post('login', { email, password: 'first password', device_id });
    expect(old.code).toBe('login_failed');
  });
});

describe('login', () => {
  it('works with the right password only', async () => {
    const { email } = await signUp();
    const device_id = newDevice();
    const ok = await s.post('login', { email, password, device_id, device_name: 'Galaxy A15' });
    expect(ok.status).toBe(200);
    const wrong = await s.post('login', { email, password: 'wrong password', device_id });
    const unknown = await s.post('login', { email: newEmail(), password, device_id });
    expect(wrong.status).toBe(401);
    expect(wrong.json).toEqual(unknown.json);
    expect(wrong.code).toBe('login_failed');
  });

  it('sends a fresh code when the email is not verified', async () => {
    const email = newEmail();
    const device_id = newDevice();
    await s.post('register', { email, password, device_id });
    await s.clearLimits();
    const before = s.sent.length;
    const wrong = await s.post('login', { email, password: 'wrong password', device_id });
    expect(wrong.code).toBe('login_failed');
    expect(s.sent.length).toBe(before);
    const res = await s.post('login', { email, password, device_id });
    expect([res.status, res.code]).toEqual([403, 'email_not_verified']);
    expect(s.sent.length).toBe(before + 1);
    const verified = await s.post('verify-email', { email, code: s.lastCode(email), device_id });
    expect(verified.status).toBe(200);
  });

  it('makes too many wrong passwords wait, also with the right one', async () => {
    const { email } = await signUp();
    const device_id = newDevice();
    const tries = await Promise.all(
      Array.from({ length: 8 }, () => s.post('login', { email, password: 'wrong', device_id })),
    );
    expect(tries.filter((t) => t.code === 'login_failed')).toHaveLength(5);
    const blocked = await s.post('login', { email, password, device_id });
    expect([blocked.status, blocked.code]).toEqual([429, 'rate_limited']);
    expect(Number(blocked.headers['retry-after'])).toBeGreaterThan(0);
    const other = await signUp();
    expect((await s.post('login', { ...pick(other), password })).status).toBe(200);
  });
});

const pick = ({ email, device_id }: { email: string; device_id: string }) => ({
  email,
  device_id,
});

describe('codes', () => {
  it('dies after 5 wrong tries, also when they arrive at once', async () => {
    const email = newEmail();
    const device_id = newDevice();
    await s.post('register', { email, password, device_id });
    const code = s.lastCode(email);
    const tries = await Promise.all(
      Array.from({ length: 5 }, () =>
        s.post('verify-email', { email, code: wrongCode(code), device_id }),
      ),
    );
    expect(tries.every((t) => t.code === 'code_wrong')).toBe(true);
    expect((await s.post('verify-email', { email, code, device_id })).code).toBe('code_wrong');
  });

  it('says expired only for the right code', async () => {
    const email = newEmail();
    const device_id = newDevice();
    await s.post('register', { email, password, device_id });
    const code = s.lastCode(email);
    await s.db.execute(sql`update auth_codes set expires_at = now() - interval '1 second'
      where account_id = (select id from accounts where email = ${email})`);
    const wrong = await s.post('verify-email', { email, code: wrongCode(code), device_id });
    const right = await s.post('verify-email', { email, code, device_id });
    expect([wrong.code, right.code]).toEqual(['code_wrong', 'code_expired']);
  });

  it('works once, and only one of two requests at once wins', async () => {
    const email = newEmail();
    const device_id = newDevice();
    await s.post('register', { email, password, device_id });
    const code = s.lastCode(email);
    const results = await Promise.all([
      s.post('verify-email', { email, code, device_id }),
      s.post('verify-email', { email, code, device_id }),
    ]);
    expect(results.map((r) => r.status).sort()).toEqual([200, 401]);
  });

  it('sends at most 1 a minute', async () => {
    const { email } = await signUp();
    expect((await s.post('forgot-password', { email })).status).toBe(202);
    const again = await s.post('resend-code', { email, purpose: 'reset_password' });
    expect([again.status, again.code]).toEqual([429, 'rate_limited']);
  });
});

describe('change the password with an emailed code', () => {
  it('changes it, logs every phone out and refuses the old password', async () => {
    const { email, account_token, refresh_token, device_id } = await signUp();
    await s.post('forgot-password', { email });
    const code = s.lastCode(email);
    expect((await s.post('check-reset-code', { email, code })).status).toBe(204);
    const wrong = await s.post('check-reset-code', { email, code: wrongCode(code) });
    expect(wrong.code).toBe('code_wrong');

    const new_password = 'a new password';
    const short = await s.post('reset-password', { email, code, new_password: 'x', device_id });
    expect(short.code).toBe('invalid_input');
    const reset = await s.post('reset-password', { email, code, new_password, device_id });
    expect(reset).toMatchObject({ status: 204, json: null });
    const twice = await s.post('reset-password', { email, code, new_password, device_id });
    expect(twice.code).toBe('code_wrong');

    expect((await s.account(account_token)).statusCode).toBe(401);
    const refresh = await s.post('refresh', { refresh_token, device_id });
    expect(refresh.json.error).toMatchObject({ code: 'token_revoked', reason: 'password_reset' });
    expect((await s.post('login', { email, password, device_id })).code).toBe('login_failed');
    const login = await s.post('login', { email, password: new_password, device_id });
    expect(login.status).toBe(200);
    expect((await s.account(login.json.account_token)).statusCode).toBe(200);
  });

  it('says when no account uses the email, each time, and sends nothing', async () => {
    const email = newEmail();
    const before = s.sent.length;
    for (let i = 0; i < 2; i++) {
      const res = await s.post('forgot-password', { email });
      expect([res.status, res.code]).toEqual([404, 'email_not_found']);
    }
    expect(s.sent.length).toBe(before);
    expect((await s.post('check-reset-code', { email, code: '123456' })).code).toBe('code_wrong');
  });

  it('makes one phone that tries many unknown emails wait', async () => {
    for (let i = 0; i < 50; i++) await s.post('forgot-password', { email: newEmail() });
    const res = await s.post('forgot-password', { email: newEmail() });
    expect([res.status, res.code]).toEqual([429, 'rate_limited']);
  });
});

describe('phone login', () => {
  it('signs up and logs in with the same step, however the number is typed', async () => {
    const device_id = newDevice();
    const digits = `12${Math.floor(100000 + Math.random() * 899999)}`;
    const e164 = `+855${digits}`;
    const ids = new Set<string>();
    for (const typed of [`0${digits}`, digits, `+855 ${digits}`, `+8550${digits}`]) {
      await s.clearLimits();
      expect((await s.post('phone/send-code', { phone: typed, device_id })).status).toBe(202);
      const res = await s.post('phone/verify', { phone: typed, code: s.lastCode(e164), device_id });
      expect(res.json.account).toMatchObject({ phone: e164, email: null });
      ids.add(res.json.account.id);
    }
    expect(ids.size).toBe(1);
  });

  it('refuses a number that is not valid', async () => {
    const res = await s.post('phone/send-code', { phone: '012 34', device_id: newDevice() });
    expect([res.status, res.code]).toEqual([400, 'invalid_phone']);
  });
});

describe('staying logged in', () => {
  it('swaps the refresh token, and a lost answer can be asked again', async () => {
    const { refresh_token, device_id } = await signUp();
    const first = await s.post('refresh', { refresh_token, device_id });
    const again = await s.post('refresh', { refresh_token, device_id });
    expect(first.status).toBe(200);
    expect(first.json.refresh_token).not.toBe(refresh_token);
    expect(again.json.refresh_token).toBe(first.json.refresh_token);
    expect((await s.account(first.json.account_token)).statusCode).toBe(200);
  });

  it('treats an old token as stolen once the new one was used', async () => {
    const { refresh_token, device_id } = await signUp();
    const first = await s.post('refresh', { refresh_token, device_id });
    const second = await s.post('refresh', { refresh_token: first.json.refresh_token, device_id });
    const stolen = await s.post('refresh', { refresh_token, device_id });
    expect(stolen.json.error).toMatchObject({ code: 'token_revoked', reason: 'reuse_detected' });
    const owner = await s.post('refresh', { refresh_token: second.json.refresh_token, device_id });
    expect(owner.code).toBe('token_revoked');
    expect((await s.account(second.json.account_token)).statusCode).toBe(401);
  });

  it('treats an old token as stolen after 60 seconds', async () => {
    const { refresh_token, device_id, account } = await signUp();
    await s.post('refresh', { refresh_token, device_id });
    await s.db
      .update(refreshTokens)
      .set({ revokedAt: new Date(Date.now() - 61_000) })
      .where(eq(refreshTokens.revokedReason, 'rotation'));
    const stolen = await s.post('refresh', { refresh_token, device_id });
    expect(stolen.json.error.reason).toBe('reuse_detected');
    const [row] = await s.db.select().from(accounts).where(eq(accounts.id, account.id));
    expect(row).toBeDefined();
  });

  it('refuses the token on another phone', async () => {
    const { refresh_token } = await signUp();
    const res = await s.post('refresh', { refresh_token, device_id: newDevice() });
    expect(res.code).toBe('token_invalid');
  });

  it('log out ends this phone at once and leaves the other one', async () => {
    const { email, refresh_token, device_id, account_token } = await signUp();
    const other = await s.post('login', { email, password, device_id: newDevice() });
    expect((await s.post('logout', { refresh_token })).status).toBe(204);
    expect((await s.account(account_token)).statusCode).toBe(401);
    expect((await s.post('refresh', { refresh_token, device_id })).json.error.reason).toBe(
      'logout',
    );
    expect((await s.account(other.json.account_token)).statusCode).toBe(200);
  });

  it('refuses a missing or changed token', async () => {
    const { account_token } = await signUp();
    const missing = await s.app.inject({ url: '/v1/account' });
    expect(missing.json().error.code).toBe('token_missing');
    const [head, payload, signature] = account_token.split('.');
    const claims = JSON.parse(Buffer.from(payload, 'base64url').toString());
    claims.did = newDevice();
    const forged = Buffer.from(JSON.stringify(claims)).toString('base64url');
    const changed = await s.account(`${head}.${forged}.${signature}`);
    expect(changed.json().error.code).toBe('token_invalid');
  });
});
