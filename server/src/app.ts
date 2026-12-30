import Fastify, { type FastifyInstance, type FastifyServerOptions } from 'fastify';
import { type AuthDeps, authRoutes } from './auth/routes.js';
import { ApiError } from './errors.js';

export function buildApp(options: FastifyServerOptions = {}, deps?: AuthDeps): FastifyInstance {
  const app = Fastify({
    bodyLimit: 1024 * 1024,
    ...options,
    ajv: { customOptions: { coerceTypes: false, removeAdditional: false } },
  });

  app.setErrorHandler((error: Error & { statusCode?: number }, request, reply) => {
    if (error instanceof ApiError) {
      request.log.info(`request refused: ${error.code} (${error.message})`);
      if (error.extra.retryAfter) reply.header('retry-after', error.extra.retryAfter);
      const { reason } = error.extra;
      return reply
        .code(error.status)
        .send({ error: { code: error.code, message: error.message, ...(reason && { reason }) } });
    }
    const status = error.statusCode ?? 500;
    if (status < 500) {
      return reply
        .code(status)
        .send({ error: { code: 'invalid_input', message: 'Request not valid' } });
    }
    request.log.error({ err: error }, 'request failed');
    return reply.code(500).send({ error: { code: 'server_error', message: 'Server error' } });
  });

  app.setNotFoundHandler((_request, reply) =>
    reply.code(404).send({ error: { code: 'not_found', message: 'Not found' } }),
  );

  app.get('/v1/health', async () => ({ status: 'ok' }));

  if (deps) authRoutes(app, deps);

  return app;
}
