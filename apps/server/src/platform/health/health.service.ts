import { Inject, Injectable } from '@nestjs/common';

import { RedisService } from '../cache/redis.service';
import { APP_CLOCK, type Clock } from '../clock/clock';
import { DatabaseService } from '../database/database.service';

export interface LivenessResponse {
  status: 'ok';
  serverNow: string;
}

export interface ReadinessResponse {
  status: 'ok' | 'degraded';
  checks: {
    database: 'up' | 'down';
    redis: 'up' | 'down';
  };
  serverNow: string;
}

const checkTimeoutMs = 1500;

@Injectable()
export class HealthService {
  constructor(
    private readonly database: DatabaseService,
    private readonly redis: RedisService,
    @Inject(APP_CLOCK) private readonly clock: Clock,
  ) {}

  live(): LivenessResponse {
    return { status: 'ok', serverNow: this.clock.now().toISOString() };
  }

  async ready(): Promise<ReadinessResponse> {
    const [database, redis] = await Promise.all([
      this.isAvailable(() => this.database.check()),
      this.isAvailable(() => this.redis.check()),
    ]);

    return {
      status: database && redis ? 'ok' : 'degraded',
      checks: {
        database: database ? 'up' : 'down',
        redis: redis ? 'up' : 'down',
      },
      serverNow: this.clock.now().toISOString(),
    };
  }

  private async isAvailable(operation: () => Promise<void>): Promise<boolean> {
    let timer: NodeJS.Timeout | undefined;
    try {
      await Promise.race([
        operation(),
        new Promise<never>((_, reject) => {
          timer = setTimeout(() => reject(new Error('health check timed out')), checkTimeoutMs);
          timer.unref();
        }),
      ]);
      return true;
    } catch {
      return false;
    } finally {
      if (timer !== undefined) {
        clearTimeout(timer);
      }
    }
  }
}
