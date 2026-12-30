import { Inject, Injectable, type OnApplicationShutdown } from '@nestjs/common';
import Redis from 'ioredis';

import { APP_CONFIG, type AppConfig } from '../config/config';

@Injectable()
export class RedisService implements OnApplicationShutdown {
  readonly client: Redis;

  constructor(@Inject(APP_CONFIG) config: AppConfig) {
    this.client = new Redis(config.redisUrl, {
      lazyConnect: true,
      connectTimeout: 2000,
      maxRetriesPerRequest: 1,
      enableOfflineQueue: false,
    });
    this.client.on('error', () => undefined);
  }

  async check(): Promise<void> {
    await this.ensureConnected();
    await this.client.ping();
  }

  async ensureConnected(): Promise<void> {
    if (this.client.status === 'wait' || this.client.status === 'end') {
      await this.client.connect();
      return;
    }
    if (this.client.status === 'connecting' || this.client.status === 'connect') {
      await new Promise<void>((resolve, reject) => {
        const timer = setTimeout(() => {
          this.client.off('ready', onReady);
          this.client.off('error', onError);
          reject(new Error('Redis connection timed out'));
        }, 2000);
        const onReady = (): void => {
          clearTimeout(timer);
          this.client.off('error', onError);
          resolve();
        };
        const onError = (error: Error): void => {
          clearTimeout(timer);
          this.client.off('ready', onReady);
          reject(error);
        };
        this.client.once('ready', onReady);
        this.client.once('error', onError);
      });
    }
  }

  async onApplicationShutdown(): Promise<void> {
    if (this.client.status === 'ready') {
      await this.client.quit();
    } else {
      this.client.disconnect();
    }
  }
}
