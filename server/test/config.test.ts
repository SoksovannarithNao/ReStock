import { describe, expect, it } from 'vitest';
import { loadConfig } from '../src/config.js';

describe('settings', () => {
  it('never starts in prod with codes written to the log', () => {
    expect(() => loadConfig({ APP_ENV: 'prod', EMAIL_SENDER: 'log' })).toThrow('prod');
    expect(() => loadConfig({ EMAIL_SENDER: 'log' })).toThrow('prod');
  });
});
