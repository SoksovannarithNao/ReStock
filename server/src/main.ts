import { buildApp } from './app.js';
import { loadTokenKeys } from './auth/tokens.js';
import { loadConfig } from './config.js';
import { connect } from './db/client.js';
import { logSender } from './sender.js';

const config = loadConfig();
const { db, close } = connect(config.databaseUrl);
const keys = await loadTokenKeys(config.jwtPrivateKeys, config.jwtIssuer);

const app = buildApp(
  {
    trustProxy: config.trustProxy,
    logger: {
      level: config.logLevel,
      ...(config.appEnv === 'local' && {
        transport: {
          target: 'pino-pretty',
          options: { ignore: 'pid,hostname', translateTime: 'HH:MM:ss' },
        },
      }),
    },
  },
  { db, config, keys, sender: logSender((line) => app.log.info(line)) },
);
app.addHook('onClose', close);

for (const signal of ['SIGINT', 'SIGTERM'] as const) {
  process.once(signal, () => void app.close().then(() => process.exit(0)));
}

await app.listen({ host: '0.0.0.0', port: config.port });
