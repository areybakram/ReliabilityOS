import 'dotenv/config';
import 'reflect-metadata';

import { NestFactory } from '@nestjs/core';

import { AppModule } from './app/app.module';
import { APP_CONFIG, type AppConfig } from './platform/config/config';
import { AppLoggerService } from './platform/logging/app-logger.service';
import { OutboxRelayService } from './platform/outbox/outbox-relay.service';

async function bootstrap(): Promise<void> {
  const app = await NestFactory.createApplicationContext(AppModule, { logger: false });
  const relay = app.get(OutboxRelayService);
  const logger = app.get(AppLoggerService);
  const config = app.get<AppConfig>(APP_CONFIG);
  let polling = false;
  let stopped = false;

  const tick = async (): Promise<void> => {
    if (polling || stopped) {
      return;
    }
    polling = true;
    try {
      await relay.processAvailable(50);
    } catch (error) {
      logger.error('Outbox relay poll failed', {
        errorName: error instanceof Error ? error.name : 'unknown',
      });
    } finally {
      polling = false;
    }
  };

  const timer = setInterval(() => void tick(), config.outbox.pollIntervalMs);

  const shutdown = (): void => {
    stopped = true;
    clearInterval(timer);
    void app.close();
  };
  process.once('SIGINT', shutdown);
  process.once('SIGTERM', shutdown);

  logger.info('Outbox relay worker started', {
    pollIntervalMs: config.outbox.pollIntervalMs,
  });
}

void bootstrap().catch((error: unknown) => {
  process.stderr.write(
    `${error instanceof Error ? (error.stack ?? error.message) : String(error)}\n`,
  );
  process.exitCode = 1;
});
