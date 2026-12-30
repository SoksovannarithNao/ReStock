import { sql } from 'drizzle-orm';
import {
  type AnyPgColumn,
  check,
  customType,
  index,
  integer,
  pgTable,
  primaryKey,
  text,
  timestamp,
  uuid,
} from 'drizzle-orm/pg-core';

const bytea = customType<{ data: Buffer; driverData: Buffer }>({
  dataType: () => 'bytea',
  fromDriver: (value) => Buffer.from(value),
});

const time = (name: string) => timestamp(name, { withTimezone: true, mode: 'date' });

export const accounts = pgTable(
  'accounts',
  {
    id: uuid('id').primaryKey(),
    email: text('email').unique(),
    emailVerifiedAt: time('email_verified_at'),
    passwordHash: text('password_hash'),
    googleSub: text('google_sub').unique(),
    phone: text('phone').unique(),
    phoneVerifiedAt: time('phone_verified_at'),
    createdAt: time('created_at').notNull().defaultNow(),
    updatedAt: time('updated_at').notNull().defaultNow(),
    deletedAt: time('deleted_at'),
    tokensValidAfter: time('tokens_valid_after'),
  },
  (t) => [
    check('accounts_email_or_phone', sql`${t.email} is not null or ${t.phone} is not null`),
    check('accounts_email_lower', sql`${t.email} = lower(${t.email})`),
  ],
);

export const refreshTokens = pgTable(
  'refresh_tokens',
  {
    id: uuid('id').primaryKey(),
    accountId: uuid('account_id').references(() => accounts.id),
    deviceId: uuid('device_id').notNull(),
    tokenHash: bytea('token_hash').notNull().unique(),
    authTime: time('auth_time').notNull(),
    createdAt: time('created_at').notNull().defaultNow(),
    expiresAt: time('expires_at').notNull(),
    lastUsedAt: time('last_used_at'),
    revokedAt: time('revoked_at'),
    revokedReason: text('revoked_reason'),
    replacedBy: uuid('replaced_by').references((): AnyPgColumn => refreshTokens.id),
    nextTokenEnc: bytea('next_token_enc'),
  },
  (t) => [
    index('refresh_tokens_account_device').on(t.accountId, t.deviceId),
    index('refresh_tokens_replaced_by').on(t.replacedBy),
    check(
      'refresh_tokens_reason',
      sql`${t.revokedReason} in ('logout', 'rotation', 'password_reset', 'reuse_detected', 'account_deleted', 'account_erased')`,
    ),
  ],
);

export const devices = pgTable(
  'devices',
  {
    accountId: uuid('account_id')
      .notNull()
      .references(() => accounts.id),
    deviceId: uuid('device_id').notNull(),
    name: text('name'),
    updatedAt: time('updated_at').notNull().defaultNow(),
  },
  (t) => [primaryKey({ columns: [t.accountId, t.deviceId] })],
);

export const authCodes = pgTable(
  'auth_codes',
  {
    id: uuid('id').primaryKey(),
    accountId: uuid('account_id')
      .notNull()
      .references(() => accounts.id),
    purpose: text('purpose').notNull(),
    codeHash: text('code_hash').notNull(),
    attempts: integer('attempts').notNull().default(0),
    expiresAt: time('expires_at').notNull(),
    usedAt: time('used_at'),
    createdAt: time('created_at').notNull().defaultNow(),
  },
  (t) => [
    index('auth_codes_account_purpose').on(t.accountId, t.purpose),
    check(
      'auth_codes_purpose',
      sql`${t.purpose} in ('verify_email', 'reset_password', 'phone_login', 'confirm_delete')`,
    ),
  ],
);

export const rateLimits = pgTable('rate_limits', {
  key: text('key').primaryKey(),
  hits: integer('hits').notNull(),
  resetAt: time('reset_at').notNull(),
});
