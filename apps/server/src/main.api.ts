import 'dotenv/config';
import 'reflect-metadata';

import { NestFactory } from '@nestjs/core';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';

import { AppModule } from './app/app.module';
import { APP_CONFIG, type AppConfig } from './platform/config/config';
import { configureApplication } from './platform/http/configure-application';
import { createFastifyAdapter } from './platform/http/fastify-adapter';
import { AppLoggerService } from './platform/logging/app-logger.service';

async function bootstrap(): Promise<void> {
  const app = await NestFactory.create<NestFastifyApplication>(AppModule, createFastifyAdapter(), {
    logger: false,
  });

  await configureApplication(app);

  const config = app.get<AppConfig>(APP_CONFIG);
  const logger = app.get(AppLoggerService);
  app.enableShutdownHooks();
  await app.listen(config.apiPort, config.apiHost);

  logger.info('API process listening', {
    host: config.apiHost,
    port: config.apiPort,
  });
}

void bootstrap().catch((error: unknown) => {
  process.stderr.write(
    `${error instanceof Error ? (error.stack ?? error.message) : String(error)}\n`,
  );
  process.exitCode = 1;
});
