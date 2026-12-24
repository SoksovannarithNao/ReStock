import { describe, expect, it } from 'vitest';
import { buildApp } from '../src/app.js';

describe('GET /v1/health', () => {
  it('answers ok without a token or app version', async () => {
    const app = buildApp();
    const res = await app.inject({ method: 'GET', url: '/v1/health' });
    expect(res.statusCode).toBe(200);
    expect(res.json()).toEqual({ status: 'ok' });
    await app.close();
  });
});
