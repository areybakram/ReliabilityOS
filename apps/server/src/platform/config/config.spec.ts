import { describe, expect, it } from 'vitest';

import { loadConfig } from './config';

describe('loadConfig', () => {
  it('provides safe local defaults for development and test', () => {
    const config = loadConfig({ NODE_ENV: 'test' });

    expect(config.nodeEnv).toBe('test');
    expect(config.isProduction).toBe(false);
    expect(config.apiPort).toBe(3000);
    expect(config.apiHost).toBe('0.0.0.0');
    expect(config.databaseUrl).toContain('reliabilityos_app');
    expect(config.redisUrl).toBe('redis://localhost:6379');
    expect(config.appVersion.android.minimumVersion).toBe('0.1.0');
    expect(config.appVersion.recommendedVersion).toBeNull();
    expect(config.email.resendApiKey).toBeNull();
    expect(config.email.from).toBe('onboarding@resend.dev');
    expect(config.auth.invitationLinkBaseUrl).toBe('https://app.reliabilityos.invalid/invitations');
    expect(config.auth.passwordResetLinkBaseUrl).toBe(
      'https://app.reliabilityos.invalid/reset-password',
    );
    expect(config.auth.invitationTtlHours).toBe(72);
    expect(config.auth.passwordResetTtlMinutes).toBe(60);
    expect(config.outbox.maxAttempts).toBe(8);
  });

  it('requires explicit production settings', () => {
    expect(() => loadConfig({ NODE_ENV: 'production' })).toThrow(
      /Invalid environment configuration/,
    );
  });

  it('requires Resend credentials in production', () => {
    expect(() =>
      loadConfig({
        NODE_ENV: 'production',
        DATABASE_URL: 'postgresql://app:secret@db.internal:5432/reliabilityos',
        REDIS_URL: 'rediss://redis.internal:6379',
        APP_UPDATE_URL_ANDROID: 'https://updates.example.com/android',
        APP_UPDATE_URL_IOS: 'https://updates.example.com/ios',
      }),
    ).toThrow(/RESEND_API_KEY is required in production/);
  });

  it('accepts a complete production environment', () => {
    const config = loadConfig({
      NODE_ENV: 'production',
      API_PORT: '8080',
      API_HOST: '127.0.0.1',
      LOG_LEVEL: 'warn',
      DATABASE_URL: 'postgresql://app:secret@db.internal:5432/reliabilityos',
      REDIS_URL: 'rediss://redis.internal:6379',
      APP_UPDATE_URL_ANDROID: 'https://updates.example.com/android',
      APP_UPDATE_URL_IOS: 'https://updates.example.com/ios',
      WEB_CONSOLE_URL: 'https://app.example.com',
      APP_RECOMMENDED_VERSION: '1.2.0',
      RESEND_API_KEY: 're_test_placeholder',
      EMAIL_FROM: 'ReliabilityOS <notifications@example.com>',
      JWT_SECRET: 'production-test-secret-that-is-long-enough-0123456789',
      MFA_ENCRYPTION_KEY: 'MDEyMzQ1Njc4OWFiY2RlZjAxMjM0NTY3ODlhYmNkZWY=',
      INVITATION_LINK_BASE_URL: 'https://app.example.com/invitations',
      PASSWORD_RESET_LINK_BASE_URL: 'https://app.example.com/reset-password',
    });

    expect(config.isProduction).toBe(true);
    expect(config.apiPort).toBe(8080);
    expect(config.apiHost).toBe('127.0.0.1');
    expect(config.appVersion.recommendedVersion).toBe('1.2.0');
    expect(config.appVersion.webConsoleUrl).toBe('https://app.example.com');
    expect(config.email.from).toBe('ReliabilityOS <notifications@example.com>');
    expect(config.email.resendApiKey).toBe('re_test_placeholder');
  });

  it('rejects invalid port and connection URLs', () => {
    expect(() =>
      loadConfig({ NODE_ENV: 'test', API_PORT: '70000', REDIS_URL: 'http://localhost:6379' }),
    ).toThrow(/Invalid environment configuration/);
  });
});
