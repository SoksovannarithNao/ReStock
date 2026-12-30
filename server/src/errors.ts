const statuses = {
  invalid_input: 400,
  invalid_phone: 400,
  token_missing: 401,
  token_expired: 401,
  token_invalid: 401,
  token_revoked: 401,
  login_failed: 401,
  code_wrong: 401,
  code_expired: 401,
  email_not_verified: 403,
  account_deleted: 403,
  not_found: 404,
  email_not_found: 404,
  rate_limited: 429,
  phone_login_unavailable: 503,
} as const;

export type ErrorCode = keyof typeof statuses;

export class ApiError extends Error {
  readonly status: number;

  constructor(
    readonly code: ErrorCode,
    message: string,
    readonly extra: { retryAfter?: number; reason?: string } = {},
  ) {
    super(message);
    this.status = statuses[code];
  }
}
