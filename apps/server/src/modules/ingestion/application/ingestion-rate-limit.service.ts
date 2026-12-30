import { createHash } from 'node:crypto';

import { HttpException, HttpStatus, Inject, Injectable } from '@nestjs/common';

import { RedisService } from '../../../platform/cache/redis.service';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';

@Injectable()
export class IngestionRateLimitService {
  private readonly local = new Map<string, { count: number; resetAtMs: number }>();

  constructor(
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly redis: RedisService,
  ) {}

  async assertAllowed(integrationId: string, orgId: string): Promise<void> {
    const limit = this.config.ingestion.rateLimitPerMinute;
    const keys = [`ingest:rl:integration:${hash(integrationId)}`, `ingest:rl:org:${hash(orgId)}`];
    for (const key of keys) {
      try {
        await this.redis.ensureConnected();
        const count = await this.redis.client.incr(key);
        if (count === 1) {
          await this.redis.client.expire(key, 60);
        }
        if (count > limit) {
          throw this.rateLimited();
        }
      } catch (error) {
        if (error instanceof HttpException) {
          throw error;
        }
        const local = this.local.get(key);
        const now = Date.now();
        if (local === undefined || local.resetAtMs <= now) {
          this.local.set(key, { count: 1, resetAtMs: now + 60_000 });
        } else {
          local.count += 1;
          if (local.count > limit) {
            throw this.rateLimited();
          }
        }
      }
    }
  }

  private rateLimited(): HttpException {
    return new HttpException(
      {
        code: 'rate_limited',
        message: 'Too many events',
        details: { retryAfterSeconds: 60 },
      },
      HttpStatus.SERVICE_UNAVAILABLE,
    );
  }
}

function hash(value: string): string {
  return createHash('sha256').update(value, 'utf8').digest('hex').slice(0, 24);
}
