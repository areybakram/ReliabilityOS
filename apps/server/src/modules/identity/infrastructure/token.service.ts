import { createHash, randomBytes } from 'node:crypto';

import { Inject, Injectable } from '@nestjs/common';
import { jwtVerify, SignJWT } from 'jose';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';

export interface AccessTokenPayload {
  readonly userId: string;
  readonly sessionId: string;
}

export interface MfaChallengePayload {
  readonly userId: string;
  readonly device: MfaChallengeDevice;
}

export interface MfaChallengeDevice {
  readonly installationId: string;
  readonly platform: 'android' | 'ios';
  readonly deviceName?: string;
  readonly osVersion?: string;
  readonly appVersion: string;
  readonly locale?: string;
  readonly timeZone?: string;
}

export interface IssuedToken {
  readonly token: string;
  readonly expiresAt: Date;
}

export interface GeneratedRefreshToken {
  readonly token: string;
  readonly hash: string;
}

export const accessTokenTtlSeconds = 10 * 60;
export const mfaChallengeTtlSeconds = 5 * 60;
export const refreshTokenTtlSeconds = 30 * 24 * 60 * 60;
export const refreshTokenGraceSeconds = 30;

@Injectable()
export class TokenService {
  private readonly secret: Uint8Array;

  constructor(
    @Inject(APP_CONFIG) config: AppConfig,
    @Inject(APP_CLOCK) private readonly clock: Clock,
  ) {
    this.secret = new TextEncoder().encode(config.auth.jwtSecret);
    if (this.secret.length < 32) {
      throw new Error('JWT secret must contain at least 32 bytes');
    }
  }

  async issueAccessToken(userId: string, sessionId: string): Promise<IssuedToken> {
    const now = this.clock.now();
    const expiresAt = new Date(now.getTime() + accessTokenTtlSeconds * 1000);
    const token = await new SignJWT({ typ: 'access', sid: sessionId })
      .setProtectedHeader({ alg: 'HS256', typ: 'JWT' })
      .setSubject(userId)
      .setIssuedAt(Math.floor(now.getTime() / 1000))
      .setExpirationTime(Math.floor(expiresAt.getTime() / 1000))
      .sign(this.secret);
    return { token, expiresAt };
  }

  async issueMfaChallenge(userId: string, device: MfaChallengeDevice): Promise<IssuedToken> {
    const now = this.clock.now();
    const expiresAt = new Date(now.getTime() + mfaChallengeTtlSeconds * 1000);
    const token = await new SignJWT({ typ: 'mfa', device })
      .setProtectedHeader({ alg: 'HS256', typ: 'JWT' })
      .setSubject(userId)
      .setIssuedAt(Math.floor(now.getTime() / 1000))
      .setExpirationTime(Math.floor(expiresAt.getTime() / 1000))
      .sign(this.secret);
    return { token, expiresAt };
  }

  async verifyAccessToken(token: string): Promise<AccessTokenPayload> {
    const { payload } = await jwtVerify(token, this.secret, {
      algorithms: ['HS256'],
      currentDate: this.clock.now(),
    });
    if (
      payload.typ !== 'access' ||
      typeof payload.sub !== 'string' ||
      typeof payload.sid !== 'string'
    ) {
      throw new Error('Invalid access token');
    }
    return { userId: payload.sub, sessionId: payload.sid };
  }

  async verifyMfaChallenge(token: string): Promise<MfaChallengePayload> {
    const { payload } = await jwtVerify(token, this.secret, {
      algorithms: ['HS256'],
      currentDate: this.clock.now(),
    });
    if (
      payload.typ !== 'mfa' ||
      typeof payload.sub !== 'string' ||
      typeof payload.device !== 'object'
    ) {
      throw new Error('Invalid MFA challenge');
    }
    return {
      userId: payload.sub,
      device: payload.device as unknown as MfaChallengeDevice,
    };
  }

  generateRefreshToken(): GeneratedRefreshToken {
    return this.generateOpaqueToken('rt');
  }

  generateOpaqueToken(prefix: string): GeneratedRefreshToken {
    const token = `${prefix}_${randomBytes(32).toString('base64url')}`;
    return { token, hash: this.hashOpaqueToken(token) };
  }

  hashRefreshToken(token: string): string {
    return this.hashOpaqueToken(token);
  }

  hashOpaqueToken(token: string): string {
    return createHash('sha256').update(token, 'utf8').digest('hex');
  }

  refreshExpiry(now: Date = this.clock.now()): Date {
    return new Date(now.getTime() + refreshTokenTtlSeconds * 1000);
  }
}
