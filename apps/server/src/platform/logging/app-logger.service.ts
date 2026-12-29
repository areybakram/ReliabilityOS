import { Inject, Injectable } from '@nestjs/common';
import pino, { type Logger as PinoLogger } from 'pino';

import { APP_CONFIG, type AppConfig } from '../config/config';

@Injectable()
export class AppLoggerService {
  private readonly pino: PinoLogger;

  constructor(@Inject(APP_CONFIG) config: AppConfig) {
    this.pino = pino({
      level: config.logLevel,
      base: {
        service: 'reliabilityos-server',
        environment: config.nodeEnv,
      },
      redact: {
        paths: [
          'req.headers.authorization',
          'req.headers.cookie',
          'res.headers["set-cookie"]',
          'password',
          'token',
          'refreshToken',
          'accessToken',
        ],
        censor: '[redacted]',
      },
    });
  }

  debug(message: string, fields?: Record<string, unknown>): void {
    this.write('debug', message, fields);
  }

  info(message: string, fields?: Record<string, unknown>): void {
    this.write('info', message, fields);
  }

  warn(message: string, fields?: Record<string, unknown>): void {
    this.write('warn', message, fields);
  }

  error(message: string, fields?: Record<string, unknown>): void {
    this.write('error', message, fields);
  }

  private write(
    level: 'debug' | 'info' | 'warn' | 'error',
    message: string,
    fields?: Record<string, unknown>,
  ): void {
    if (fields === undefined) {
      this.pino[level](message);
      return;
    }
    this.pino[level](fields, message);
  }
}
