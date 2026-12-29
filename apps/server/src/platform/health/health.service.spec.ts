import { describe, expect, it, vi } from 'vitest';

import { RedisService } from '../cache/redis.service';
import { Clock } from '../clock/clock';
import { DatabaseService } from '../database/database.service';
import { HealthService } from './health.service';

const fixedNow = new Date('2027-01-02T03:04:05.000Z');
const clock: Clock = { now: () => fixedNow };

describe('HealthService', () => {
  it('reports ready when database and redis are available', async () => {
    const database = { check: vi.fn().mockResolvedValue(undefined) };
    const redis = { check: vi.fn().mockResolvedValue(undefined) };
    const service = new HealthService(
      database as unknown as DatabaseService,
      redis as unknown as RedisService,
      clock,
    );

    await expect(service.ready()).resolves.toEqual({
      status: 'ok',
      checks: { database: 'up', redis: 'up' },
      serverNow: fixedNow.toISOString(),
    });
  });

  it('reports degraded when one dependency fails without leaking errors', async () => {
    const database = { check: vi.fn().mockRejectedValue(new Error('connection refused')) };
    const redis = { check: vi.fn().mockResolvedValue(undefined) };
    const service = new HealthService(
      database as unknown as DatabaseService,
      redis as unknown as RedisService,
      clock,
    );

    await expect(service.ready()).resolves.toEqual({
      status: 'degraded',
      checks: { database: 'down', redis: 'up' },
      serverNow: fixedNow.toISOString(),
    });
  });

  it('reports live without touching dependencies', () => {
    const database = { check: vi.fn() };
    const redis = { check: vi.fn() };
    const service = new HealthService(
      database as unknown as DatabaseService,
      redis as unknown as RedisService,
      clock,
    );

    expect(service.live()).toEqual({ status: 'ok', serverNow: fixedNow.toISOString() });
    expect(database.check).not.toHaveBeenCalled();
    expect(redis.check).not.toHaveBeenCalled();
  });
});
