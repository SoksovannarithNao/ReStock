import { inArray, sql } from 'drizzle-orm';
import type { Db } from './db/client.js';
import { rateLimits } from './db/schema.js';
import { ApiError } from './errors.js';

interface Tier {
  key: string;
  limit: number;
  seconds: number;
}

const minute = 60;
const hour = 60 * minute;
const day = 24 * hour;

const codeTiers = (to: string): Tier[] => [
  { key: `code:min:${to}`, limit: 1, seconds: minute },
  { key: `code:hour:${to}`, limit: 5, seconds: hour },
  { key: `code:day:${to}`, limit: 10, seconds: day },
];

const loginTiers = (email: string): Tier[] => [
  { key: `login_fail:5m:email:${email}`, limit: 5, seconds: 5 * minute },
  { key: `login_fail:hour:email:${email}`, limit: 10, seconds: hour },
  { key: `login_fail:day:email:${email}`, limit: 30, seconds: day },
];

const ipFailTiers = (ip: string): Tier[] => [
  { key: `auth_fail:5m:ip:${ip}`, limit: 50, seconds: 5 * minute },
  { key: `auth_fail:hour:ip:${ip}`, limit: 200, seconds: hour },
];

async function hit(db: Db, tier: Tier): Promise<number> {
  const resetAt = sql`now() + make_interval(secs => ${tier.seconds})`;
  const [row] = await db
    .insert(rateLimits)
    .values({ key: tier.key, hits: 1, resetAt })
    .onConflictDoUpdate({
      target: rateLimits.key,
      set: {
        hits: sql`case when ${rateLimits.resetAt} < now() then 1 else ${rateLimits.hits} + 1 end`,
        resetAt: sql`case when ${rateLimits.resetAt} < now() then ${resetAt} else ${rateLimits.resetAt} end`,
      },
    })
    .returning({
      hits: rateLimits.hits,
      wait: sql<number>`ceil(extract(epoch from ${rateLimits.resetAt} - now()))::int`,
    });
  return row!.hits > tier.limit ? Math.max(1, row!.wait) : 0;
}

async function enforce(db: Db, tiers: Tier[]): Promise<void> {
  for (const tier of tiers) {
    const retryAfter = await hit(db, tier);
    if (retryAfter > 0) throw new ApiError('rate_limited', 'Too many requests', { retryAfter });
  }
}

export const limitCodes = (db: Db, to: string) => enforce(db, codeTiers(to));

export const limitIp = (db: Db, ip: string) =>
  enforce(db, [{ key: `auth:hour:ip:${ip}`, limit: 1000, seconds: hour }]);

export const countLoginTry = (db: Db, email: string, ip: string) =>
  enforce(db, [...ipFailTiers(ip), ...loginTiers(email)]);

export const countCodeTry = (db: Db, ip: string) => enforce(db, ipFailTiers(ip));

export async function forgiveIp(db: Db, ip: string): Promise<void> {
  await db
    .update(rateLimits)
    .set({ hits: sql`greatest(${rateLimits.hits} - 1, 0)` })
    .where(
      inArray(
        rateLimits.key,
        ipFailTiers(ip).map((t) => t.key),
      ),
    );
}

export async function forgiveLogin(db: Db, email: string, ip: string): Promise<void> {
  await db.delete(rateLimits).where(
    inArray(
      rateLimits.key,
      loginTiers(email).map((t) => t.key),
    ),
  );
  await forgiveIp(db, ip);
}
