import { createHash } from 'node:crypto';

import { HttpException, HttpStatus, Inject, Injectable } from '@nestjs/common';

import { RedisService } from '../../../platform/cache/redis.service';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';

interface LocalCounter {
  count: number;
  resetAtMs: number;
}

@Injectable()
export class AuthRateLimitService {
  private readonly local = new Map<string, LocalCounter>();

  constructor(
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly redis: RedisService,
  ) {}

  async assertLoginAllowed(email: string, ip: string | null): Promise<void> {
    const emailKey = this.key('login:email', email);
    await this.assertBelow(
      emailKey,
      this.config.auth.loginRateLimitMaxAttempts,
      this.config.auth.loginRateLimitWindowSeconds,
    );
    if (ip !== null && ip.length > 0) {
      await this.assertBelow(
        this.key('login:ip', ip),
        this.config.auth.loginRateLimitIpMaxAttempts,
        this.config.auth.loginRateLimitWindowSeconds,
      );
    }
  }

  async recordLoginFailure(email: string, ip: string | null): Promise<void> {
    await this.increment(
      this.key('login:email', email),
      this.config.auth.loginRateLimitWindowSeconds,
    );
    if (ip !== null && ip.length > 0) {
      await this.increment(this.key('login:ip', ip), this.config.auth.loginRateLimitWindowSeconds);
    }
  }

  async recordLoginSuccess(email: string): Promise<void> {
    await this.clear(this.key('login:email', email));
  }

  async assertForgotAllowed(email: string, ip: string | null): Promise<void> {
    const windowSeconds = this.config.auth.loginRateLimitWindowSeconds;
    await this.assertBelow(
      this.key('forgot:email', email),
      this.config.auth.forgotRateLimitMaxAttempts,
      windowSeconds,
    );
    if (ip !== null && ip.length > 0) {
      await this.assertBelow(
        this.key('forgot:ip', ip),
        this.config.auth.loginRateLimitIpMaxAttempts,
        windowSeconds,
      );
    }
  }

  async recordForgotAttempt(email: string, ip: string | null): Promise<void> {
    const windowSeconds = this.config.auth.loginRateLimitWindowSeconds;
    await this.increment(this.key('forgot:email', email), windowSeconds);
    if (ip !== null && ip.length > 0) {
      await this.increment(this.key('forgot:ip', ip), windowSeconds);
    }
  }

  private key(scope: string, value: string): string {
    const hash = createHash('sha256').update(value, 'utf8').digest('hex').slice(0, 32);
    return `auth:rl:${scope}:${hash}`;
  }

  private async assertBelow(key: string, limit: number, windowSeconds: number): Promise<void> {
    const snapshot = await this.readSnapshot(key, windowSeconds);
    if (snapshot.count >= limit) {
      throw new HttpException(
        {
          code: 'rate_limited',
          message: 'Too many attempts',
          details: { retryAfterSeconds: snapshot.retryAfterSeconds },
        },
        HttpStatus.TOO_MANY_REQUESTS,
      );
    }
  }

  private async increment(key: string, windowSeconds: number): Promise<void> {
    try {
      await this.redis.ensureConnected();
      const count = await this.redis.client.incr(key);
      if (count === 1) {
        await this.redis.client.expire(key, windowSeconds);
      }
      return;
    } catch {
      this.incrementLocal(key, windowSeconds);
    }
  }

  private async clear(key: string): Promise<void> {
    this.local.delete(key);
    try {
      await this.redis.ensureConnected();
      await this.redis.client.del(key);
    } catch {
      return;
    }
  }

  private async readSnapshot(
    key: string,
    windowSeconds: number,
  ): Promise<{ count: number; retryAfterSeconds: number }> {
    try {
      await this.redis.ensureConnected();
      const [rawCount, rawTtl] = await Promise.all([
        this.redis.client.get(key),
        this.redis.client.ttl(key),
      ]);
      const count = rawCount === null ? 0 : Number.parseInt(rawCount, 10);
      const ttl = rawTtl > 0 ? rawTtl : 0;
      return {
        count: Number.isFinite(count) ? count : 0,
        retryAfterSeconds: Math.max(1, ttl === 0 && count > 0 ? windowSeconds : ttl),
      };
    } catch {
      return this.readLocal(key, windowSeconds);
    }
  }

  private incrementLocal(key: string, windowSeconds: number): void {
    const now = Date.now();
    const existing = this.local.get(key);
    if (existing === undefined || existing.resetAtMs <= now) {
      this.local.set(key, { count: 1, resetAtMs: now + windowSeconds * 1000 });
      return;
    }
    existing.count += 1;
  }

  private readLocal(
    key: string,
    windowSeconds: number,
  ): { count: number; retryAfterSeconds: number } {
    const now = Date.now();
    const existing = this.local.get(key);
    if (existing === undefined || existing.resetAtMs <= now) {
      this.local.delete(key);
      return { count: 0, retryAfterSeconds: windowSeconds };
    }
    return {
      count: existing.count,
      retryAfterSeconds: Math.max(1, Math.ceil((existing.resetAtMs - now) / 1000)),
    };
  }
}
