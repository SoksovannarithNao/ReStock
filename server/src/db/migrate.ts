import { fileURLToPath } from 'node:url';
import { migrate } from 'drizzle-orm/postgres-js/migrator';
import { connect } from './client.js';

export async function runMigrations(url: string): Promise<void> {
  const { db, close } = connect(url);
  try {
    await migrate(db, {
      migrationsFolder: fileURLToPath(new URL('../../drizzle', import.meta.url)),
    });
  } finally {
    await close();
  }
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const url = process.env.DATABASE_URL_MIGRATE;
  if (!url) throw new Error('Missing environment variable DATABASE_URL_MIGRATE');
  await runMigrations(url);
}
