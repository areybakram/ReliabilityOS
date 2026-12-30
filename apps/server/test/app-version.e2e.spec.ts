import 'reflect-metadata';

import type { NestFastifyApplication } from '@nestjs/platform-fastify';
import { Test } from '@nestjs/testing';
import { afterAll, beforeAll, describe, expect, it } from 'vitest';

import { AppModule } from '../src/app/app.module';
import { APP_CLOCK, type Clock } from '../src/platform/clock/clock';
import { APP_CONFIG, loadConfig, type AppConfig } from '../src/platform/config/config';
import { configureApplication } from '../src/platform/http/configure-application';
import { createFastifyAdapter } from '../src/platform/http/fastify-adapter';
import { createOpenApiDocument } from '../src/platform/openapi/openapi';

const fixedNow = new Date('2027-01-09T10:00:00.000Z');
const fixedClock: Clock = { now: () => fixedNow };
const config: AppConfig = loadConfig({ NODE_ENV: 'test', LOG_LEVEL: 'silent' });

interface ErrorBody {
  code: string;
  message: string;
  requestId: string;
  details?: { issues?: { field: string; constraints: string[] }[] };
}

interface VersionBody {
  serverNow: string;
  platform: string;
  minimumVersion: string;
  minimumBuild: number;
  updateUrl: string;
  webConsoleUrl: string | null;
}

describe('API HTTP surface', () => {
  let app: NestFastifyApplication;

  beforeAll(async () => {
    const moduleRef = await Test.createTestingModule({ imports: [AppModule] })
      .overrideProvider(APP_CONFIG)
      .useValue(config)
      .overrideProvider(APP_CLOCK)
      .useValue(fixedClock)
      .compile();

    app = moduleRef.createNestApplication<NestFastifyApplication>(createFastifyAdapter(), {
      logger: false,
    });
    await configureApplication(app);
    await app.init();
    await app.getHttpAdapter().getInstance().ready();
  });

  afterAll(async () => {
    await app.close();
  });

  it('returns the version policy with server time and request headers', async () => {
    const response = await app.inject({
      method: 'GET',
      url: '/v1/app/version?platform=android&version=0.1.0&build=1',
      headers: { 'x-request-id': 'test-request-123' },
    });

    expect(response.statusCode).toBe(200);
    expect(response.headers['x-request-id']).toBe('test-request-123');
    expect(response.headers['x-server-time']).toBe(fixedNow.toISOString());

    const body = JSON.parse(response.body) as VersionBody;
    expect(body).toMatchObject({
      serverNow: fixedNow.toISOString(),
      platform: 'android',
      minimumVersion: '0.1.0',
      minimumBuild: 1,
      updateUrl: 'https://updates.reliabilityos.invalid/android',
      webConsoleUrl: 'https://app.reliabilityos.invalid',
    });
  });

  it('uses the platform-specific policy and generates a request id when missing', async () => {
    const response = await app.inject({
      method: 'GET',
      url: '/v1/app/version?platform=ios&version=0.1.0',
    });

    expect(response.statusCode).toBe(200);
    expect(response.headers['x-request-id']).toMatch(/^[0-9a-f-]{36}$/);
    const body = JSON.parse(response.body) as VersionBody;
    expect(body.platform).toBe('ios');
    expect(body.updateUrl).toBe('https://updates.reliabilityos.invalid/ios');
  });

  it('rejects unknown query fields using the standard error shape', async () => {
    const response = await app.inject({
      method: 'GET',
      url: '/v1/app/version?platform=android&version=0.1.0&unexpected=value',
      headers: { 'x-request-id': 'validation-request-1' },
    });

    expect(response.statusCode).toBe(400);
    expect(response.headers['x-request-id']).toBe('validation-request-1');
    const body = JSON.parse(response.body) as ErrorBody;
    expect(body.code).toBe('validation_error');
    expect(body.message).toBe('Request validation failed');
    expect(body.requestId).toBe('validation-request-1');
    expect(body.details?.issues?.length).toBeGreaterThan(0);
  });

  it('rejects missing required query values', async () => {
    const response = await app.inject({ method: 'GET', url: '/v1/app/version' });
    expect(response.statusCode).toBe(400);
    const body = JSON.parse(response.body) as ErrorBody;
    expect(body.code).toBe('validation_error');
    expect(body.details?.issues?.map((issue) => issue.field)).toEqual(
      expect.arrayContaining(['platform', 'version']),
    );
  });

  it('returns live health without checking dependencies', async () => {
    const response = await app.inject({ method: 'GET', url: '/health/live' });
    expect(response.statusCode).toBe(200);
    expect(JSON.parse(response.body)).toEqual({
      status: 'ok',
      serverNow: fixedNow.toISOString(),
    });
  });

  it('returns a safe 404 error shape for an unknown route', async () => {
    const response = await app.inject({
      method: 'GET',
      url: '/v1/unknown',
      headers: { 'x-request-id': 'missing-route-123' },
    });

    expect(response.statusCode).toBe(404);
    const body = JSON.parse(response.body) as ErrorBody;
    expect(body).toMatchObject({ code: 'not_found', requestId: 'missing-route-123' });
    expect(body.message).not.toContain('stack');
  });

  it('documents implemented public and protected operations in OpenAPI', () => {
    const document = createOpenApiDocument(app);
    const paths = document.paths as Record<string, unknown>;

    expect(document.openapi).toBe('3.0.3');
    expect(paths).toHaveProperty('/v1/app/version');
    expect(paths).toHaveProperty('/v1/auth/login');
    expect(paths).toHaveProperty('/v1/auth/password/forgot');
    expect(paths).toHaveProperty('/v1/auth/password/reset');
    expect(paths).toHaveProperty('/v1/auth/invitations/{token}');
    expect(paths).toHaveProperty('/v1/auth/invitations/{token}/accept');
    expect(paths).toHaveProperty('/v1/orgs/{orgId}/invitations');
    expect(paths).toHaveProperty('/v1/me');
    expect(document.components?.schemas).toHaveProperty('AppVersionPolicy');
    expect(document.components?.schemas).toHaveProperty('LoginResult');
    expect(document.components?.schemas).toHaveProperty('InvitationPreview');
    expect(document.components?.schemas).toHaveProperty('ErrorResponse');
  });
});
