import helmet from '@fastify/helmet';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';

import { APP_CLOCK, type Clock } from '../clock/clock';
import { AppLoggerService } from '../logging/app-logger.service';
import { GlobalExceptionFilter } from './global-exception.filter';
import { createValidationPipe } from './validation.pipe';

export async function configureApplication(app: NestFastifyApplication): Promise<void> {
  const clock = app.get<Clock>(APP_CLOCK);
  const logger = app.get(AppLoggerService);
  const fastify = app.getHttpAdapter().getInstance();

  app.useGlobalPipes(createValidationPipe());
  app.useGlobalFilters(new GlobalExceptionFilter(logger));

  fastify.addHook('onRequest', (request, reply, done) => {
    reply.header('X-Request-Id', request.id);
    done();
  });

  fastify.addHook('onSend', (_request, reply, payload, done) => {
    reply.header('X-Server-Time', clock.now().toISOString());
    done(null, payload);
  });

  fastify.addHook('onResponse', (request, reply, done) => {
    const route = request.routeOptions?.url ?? 'unmatched';
    if (!route.startsWith('/health')) {
      logger.info('request completed', {
        requestId: request.id,
        method: request.method,
        route,
        statusCode: reply.statusCode,
        durationMs: Math.round(reply.elapsedTime),
      });
    }
    done();
  });

  await app.register(helmet, {
    contentSecurityPolicy: false,
  });

  logger.info('HTTP application configured', {
    helmet: true,
  });
}
