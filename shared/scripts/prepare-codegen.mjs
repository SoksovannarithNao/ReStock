import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';

const schema = JSON.parse(readFileSync(new URL('../schema/sync_op.schema.json', import.meta.url), 'utf8'));

schema.properties.payload = {};
delete schema.properties.edited_at.format;

for (const dir of ['../build/', '../../server/src/gen/', '../../mobile/lib/gen/']) {
  mkdirSync(new URL(dir, import.meta.url), { recursive: true });
}
writeFileSync(new URL('../build/sync_op.codegen.json', import.meta.url), JSON.stringify(schema, null, 2));
