import { createHash, randomBytes } from 'node:crypto';

import {
  BadRequestException,
  ConflictException,
  Inject,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import { AuditService } from '../../audit/application/audit.service';
import { TenancyService } from '../../tenancy/application/tenancy.service';
import { type OrganizationMembership as DomainMembership } from '../../tenancy/domain/membership';
import * as dto from '../interface/auth.dto';
import { type AuthContext } from './auth-context';
import { AuthRateLimitService } from './auth-rate-limit.service';
import { AuthRepository, type UserRecord } from '../infrastructure/auth.repository';
import { MfaSecretCipher } from '../infrastructure/mfa-secret.cipher';
import { PasswordHasher } from '../infrastructure/password-hasher';
import { TokenService, type MfaChallengeDevice } from '../infrastructure/token.service';
import { TotpService } from '../infrastructure/totp.service';

const mfaSetupTtlMs = 10 * 60 * 1000;

function normalizeEmail(email: string): string {
  return email.trim().toLowerCase();
}

function hashRecoveryCode(code: string): string {
  const normalized = code.replace(/[^A-Za-z0-9]/g, '').toUpperCase();
  return createHash('sha256').update(normalized, 'utf8').digest('hex');
}

function generateRecoveryCodes(): { codes: string[]; hashes: string[] } {
  const codes: string[] = [];
  const hashes: string[] = [];
  for (let index = 0; index < 10; index++) {
    const raw = randomBytes(12).toString('hex').toUpperCase();
    const groups = raw.match(/.{4}/g) ?? [raw];
    const code = groups.join('-');
    codes.push(code);
    hashes.push(hashRecoveryCode(code));
  }
  return { codes, hashes };
}

function mapMembership(membership: DomainMembership): dto.OrganizationMembership {
  return {
    organizationId: membership.organizationId,
    name: membership.name,
    role: membership.role,
    status: membership.status,
    permissions: [...membership.permissions],
  };
}

@Injectable()
export class AuthService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
    private readonly repository: AuthRepository,
    private readonly tenancy: TenancyService,
    private readonly passwords: PasswordHasher,
    private readonly tokens: TokenService,
    private readonly totp: TotpService,
    private readonly mfaCipher: MfaSecretCipher,
    private readonly rateLimiter: AuthRateLimitService,
    private readonly audit: AuditService,
  ) {}

  async register(input: dto.RegisterRequest, ip: string | null = null): Promise<dto.AuthSession> {
    const email = normalizeEmail(input.email);
    if ((await this.repository.findUserByEmail(email)) !== null) {
      throw new ConflictException({ code: 'email_taken', message: 'Email already registered' });
    }

    const now = this.clock.now();
    const userId = uuidv7();
    const passwordHash = await this.passwords.hash(input.password);
    const fullName = input.fullName.trim();
    const organizationName = input.organizationName.trim();

    try {
      await this.database.withTransaction(async (client: PoolClient) => {
        await this.repository.insertUser(client, {
          id: userId,
          email,
          fullName,
          passwordHash,
          createdAt: now,
        });
        const organizationId = await this.tenancy.createOwnerOrganization(
          client,
          userId,
          organizationName,
        );
        await this.audit.record(
          {
            orgId: organizationId,
            actorUserId: userId,
            action: 'auth.registered',
            targetType: 'user',
            targetId: userId,
            ip,
          },
          client,
        );
      });
    } catch (error) {
      if (this.isUniqueViolation(error)) {
        throw new ConflictException({ code: 'email_taken', message: 'Email already registered' });
      }
      throw error;
    }

    const user = await this.requireUserById(userId);
    return this.createSessionForUser(user, input.device);
  }

  async login(input: dto.LoginRequest, ip: string | null = null): Promise<dto.LoginResult> {
    const email = normalizeEmail(input.email);
    await this.rateLimiter.assertLoginAllowed(email, ip);
    const user = await this.repository.findUserByEmail(email);
    const passwordMatches =
      user === null ? false : await this.passwords.verify(user.passwordHash, input.password);
    if (user === null || !passwordMatches) {
      await this.rateLimiter.recordLoginFailure(email, ip);
      await this.audit.record({
        actorUserId: user?.id ?? null,
        action: 'auth.login_failed',
        targetType: 'user',
        targetId: user?.id ?? null,
        ip,
        data: { reason: 'invalid_credentials' },
      });
      throw new UnauthorizedException({
        code: 'invalid_credentials',
        message: 'Invalid email or password',
      });
    }

    await this.rateLimiter.recordLoginSuccess(email);
    await this.audit.record({
      actorUserId: user.id,
      action: 'auth.login_succeeded',
      targetType: 'user',
      targetId: user.id,
      ip,
    });

    if (user.mfaEnabledAt !== null) {
      const challenge = await this.tokens.issueMfaChallenge(
        user.id,
        this.toChallengeDevice(input.device),
      );
      return {
        status: 'mfa_required',
        challengeToken: challenge.token,
        challengeExpiresAt: challenge.expiresAt,
        mfaMethods: [dto.MfaMethod.Totp, dto.MfaMethod.RecoveryCode],
      };
    }

    const session = await this.createSessionForUser(user, input.device);
    return {
      ...session,
      status: 'authenticated',
    };
  }

  async verifyMfa(input: dto.MfaVerifyRequest, ip: string | null = null): Promise<dto.AuthSession> {
    const challenge = await this.verifyChallenge(input.challengeToken);
    const user = await this.requireUserById(challenge.userId);
    if (user.mfaEnabledAt === null || user.mfaSecretEncrypted === null) {
      throw new UnauthorizedException({ code: 'mfa_not_enabled', message: 'MFA is not enabled' });
    }
    const secret = this.mfaCipher.decrypt(user.mfaSecretEncrypted);
    if (!this.totp.verify(secret, user.email, input.code)) {
      throw new UnauthorizedException({ code: 'invalid_mfa_code', message: 'Invalid code' });
    }
    await this.audit.record({
      actorUserId: user.id,
      action: 'auth.mfa_verified',
      targetType: 'user',
      targetId: user.id,
      ip,
      data: { method: 'totp' },
    });
    return this.createSessionForUser(user, this.toDeviceContext(challenge.device));
  }

  async verifyRecovery(
    input: dto.MfaRecoveryRequest,
    ip: string | null = null,
  ): Promise<dto.AuthSession> {
    const challenge = await this.verifyChallenge(input.challengeToken);
    const user = await this.requireUserById(challenge.userId);
    if (user.mfaEnabledAt === null) {
      throw new UnauthorizedException({ code: 'mfa_not_enabled', message: 'MFA is not enabled' });
    }
    const consumed = await this.repository.consumeRecoveryCode(
      user.id,
      hashRecoveryCode(input.recoveryCode),
      this.clock.now(),
    );
    if (!consumed) {
      throw new UnauthorizedException({
        code: 'invalid_recovery_code',
        message: 'Invalid recovery code',
      });
    }
    await this.audit.record({
      actorUserId: user.id,
      action: 'auth.mfa_verified',
      targetType: 'user',
      targetId: user.id,
      ip,
      data: { method: 'recovery_code' },
    });
    return this.createSessionForUser(user, this.toDeviceContext(challenge.device));
  }

  async refresh(refreshToken: string): Promise<dto.TokenPair> {
    const nextRefresh = this.tokens.generateRefreshToken();
    const rotated = await this.repository.rotateRefreshToken({
      currentTokenHash: this.tokens.hashRefreshToken(refreshToken),
      newTokenId: uuidv7(),
      newTokenHash: nextRefresh.hash,
      now: this.clock.now(),
    });
    if (rotated === null) {
      throw new UnauthorizedException({ code: 'session_expired', message: 'Session expired' });
    }
    const access = await this.tokens.issueAccessToken(rotated.userId, rotated.sessionId);
    return {
      accessToken: access.token,
      accessTokenExpiresAt: access.expiresAt,
      refreshToken: nextRefresh.token,
      refreshTokenExpiresAt: rotated.refreshExpiresAt,
    };
  }

  async logout(refreshToken: string, ip: string | null = null): Promise<void> {
    const revoked = await this.repository.revokeSessionByRefreshHash(
      this.tokens.hashRefreshToken(refreshToken),
      'logout',
      this.clock.now(),
    );
    if (revoked !== null) {
      await this.audit.record({
        actorUserId: revoked.userId,
        action: 'auth.logout',
        targetType: 'session',
        targetId: revoked.sessionId,
        ip,
      });
    }
  }

  async validateAccessToken(token: string): Promise<AuthContext> {
    let payload: { userId: string; sessionId: string };
    try {
      payload = await this.tokens.verifyAccessToken(token);
    } catch {
      throw new UnauthorizedException({
        code: 'unauthenticated',
        message: 'Authentication required',
      });
    }
    const active = await this.repository.findActiveSession(
      payload.sessionId,
      payload.userId,
      this.clock.now(),
    );
    if (!active) {
      throw new UnauthorizedException({ code: 'session_expired', message: 'Session expired' });
    }
    return payload;
  }

  async me(auth: AuthContext): Promise<dto.MeResponse> {
    const user = await this.requireUserById(auth.userId);
    const organizations = await this.tenancy.listForUser(user.id);
    return {
      serverNow: this.clock.now(),
      user: this.toUserDto(user),
      organizations: organizations.map(mapMembership),
    };
  }

  async listSessions(auth: AuthContext): Promise<dto.SessionList> {
    const sessions = await this.repository.listSessions(auth.userId, this.clock.now());
    return {
      serverNow: this.clock.now(),
      items: sessions.map((session) => ({
        id: session.id,
        kind: 'mobile',
        deviceName: session.deviceName,
        platform: session.platform === 'ios' ? dto.DevicePlatform.Ios : dto.DevicePlatform.Android,
        locationLabel: null,
        current: session.id === auth.sessionId,
        createdAt: session.createdAt,
        lastSeenAt: session.lastSeenAt,
      })),
    };
  }

  async revokeSession(auth: AuthContext, sessionId: string): Promise<void> {
    const revoked = await this.repository.revokeSession(
      auth.userId,
      sessionId,
      'user_revoked',
      this.clock.now(),
    );
    if (!revoked) {
      throw new NotFoundException({ code: 'session_not_found', message: 'Session not found' });
    }
    await this.audit.record({
      actorUserId: auth.userId,
      action: 'session.revoked',
      targetType: 'session',
      targetId: sessionId,
    });
  }

  async revokeOtherSessions(auth: AuthContext): Promise<dto.RevokeOthersResponse> {
    const revokedCount = await this.repository.revokeOtherSessions(
      auth.userId,
      auth.sessionId,
      'user_revoked_others',
      this.clock.now(),
    );
    await this.audit.record({
      actorUserId: auth.userId,
      action: 'session.revoked_others',
      targetType: 'user',
      targetId: auth.userId,
      data: { revokedCount },
    });
    return { revokedCount };
  }

  async startTotpSetup(auth: AuthContext): Promise<dto.TotpSetup> {
    const user = await this.requireUserById(auth.userId);
    if (user.mfaEnabledAt !== null) {
      throw new ConflictException({
        code: 'mfa_already_enabled',
        message: 'MFA is already enabled',
      });
    }
    const now = this.clock.now();
    const secret = this.totp.generateSecret();
    const setupId = uuidv7();
    const expiresAt = new Date(now.getTime() + mfaSetupTtlMs);
    await this.repository.setPendingTotp(
      user.id,
      setupId,
      this.mfaCipher.encrypt(secret),
      expiresAt,
      now,
    );
    return {
      setupId,
      manualEntryKey: secret,
      otpauthUri: this.totp.otpauthUri(secret, user.email),
      expiresAt,
    };
  }

  async enableTotp(
    auth: AuthContext,
    input: dto.TotpEnableRequest,
  ): Promise<dto.MfaEnableResponse> {
    const user = await this.requireUserById(auth.userId);
    const now = this.clock.now();
    if (
      user.mfaEnabledAt !== null ||
      user.mfaSetupId !== input.setupId ||
      user.mfaPendingSecretEncrypted === null ||
      user.mfaPendingExpiresAt === null ||
      user.mfaPendingExpiresAt.getTime() < now.getTime()
    ) {
      throw new BadRequestException({ code: 'mfa_setup_expired', message: 'MFA setup expired' });
    }
    const secret = this.mfaCipher.decrypt(user.mfaPendingSecretEncrypted);
    if (!this.totp.verify(secret, user.email, input.code)) {
      throw new BadRequestException({ code: 'invalid_totp_code', message: 'Invalid code' });
    }
    const recovery = generateRecoveryCodes();
    const enabled = await this.repository.enableTotpAndReplaceRecoveryCodes(
      user.id,
      input.setupId,
      this.mfaCipher.encrypt(secret),
      now,
      recovery.hashes,
    );
    if (!enabled) {
      throw new ConflictException({ code: 'mfa_setup_expired', message: 'MFA setup expired' });
    }
    await this.audit.record({
      actorUserId: user.id,
      action: 'mfa.enabled',
      targetType: 'user',
      targetId: user.id,
    });
    return {
      enabledAt: now,
      recoveryCodes: { codes: recovery.codes, generatedAt: now },
    };
  }

  async regenerateRecoveryCodes(
    auth: AuthContext,
    input: dto.RegenerateRecoveryCodesRequest,
  ): Promise<dto.RecoveryCodeSet> {
    const user = await this.requireUserById(auth.userId);
    if (!(await this.passwords.verify(user.passwordHash, input.password))) {
      throw new UnauthorizedException({
        code: 'invalid_credentials',
        message: 'Invalid credentials',
      });
    }
    if (user.mfaEnabledAt === null || user.mfaSecretEncrypted === null) {
      throw new BadRequestException({ code: 'mfa_not_enabled', message: 'MFA is not enabled' });
    }
    const secret = this.mfaCipher.decrypt(user.mfaSecretEncrypted);
    if (!this.totp.verify(secret, user.email, input.totpCode)) {
      throw new BadRequestException({ code: 'invalid_totp_code', message: 'Invalid code' });
    }
    const now = this.clock.now();
    const recovery = generateRecoveryCodes();
    await this.repository.replaceRecoveryCodes(user.id, recovery.hashes, now);
    return { codes: recovery.codes, generatedAt: now };
  }

  async getUserSummary(
    userId: string,
  ): Promise<{ id: string; fullName: string; email: string } | null> {
    const user = await this.repository.findUserById(userId);
    return user === null ? null : { id: user.id, fullName: user.fullName, email: user.email };
  }

  async createSessionForUser(
    user: UserRecord,
    device: dto.DeviceContext,
    preferredOrganizationId: string | null = null,
  ): Promise<dto.AuthSession> {
    const now = this.clock.now();
    const sessionId = uuidv7();
    const refresh = this.tokens.generateRefreshToken();
    const refreshExpiresAt = this.tokens.refreshExpiry(now);
    const access = await this.tokens.issueAccessToken(user.id, sessionId);

    await this.repository.createSession({
      sessionId,
      userId: user.id,
      platform: device.platform === dto.DevicePlatform.Ios ? 'ios' : 'android',
      deviceName: device.deviceName ?? null,
      osVersion: device.osVersion ?? null,
      appVersion: device.appVersion,
      refreshTokenId: uuidv7(),
      refreshTokenHash: refresh.hash,
      now,
      expiresAt: refreshExpiresAt,
    });

    const organizations = await this.tenancy.listForUser(user.id);
    const activeOrganizationId =
      preferredOrganizationId !== null &&
      organizations.some((item) => item.organizationId === preferredOrganizationId)
        ? preferredOrganizationId
        : (organizations[0]?.organizationId ?? null);
    return {
      status: 'authenticated',
      accessToken: access.token,
      accessTokenExpiresAt: access.expiresAt,
      refreshToken: refresh.token,
      refreshTokenExpiresAt: refreshExpiresAt,
      user: this.toUserDto(user),
      organizations: organizations.map(mapMembership),
      activeOrganizationId,
    };
  }

  private async verifyChallenge(
    token: string,
  ): Promise<{ userId: string; device: MfaChallengeDevice }> {
    try {
      return await this.tokens.verifyMfaChallenge(token);
    } catch {
      throw new UnauthorizedException({
        code: 'invalid_mfa_challenge',
        message: 'Invalid MFA challenge',
      });
    }
  }

  private async requireUserById(userId: string): Promise<UserRecord> {
    const user = await this.repository.findUserById(userId);
    if (user === null) {
      throw new UnauthorizedException({
        code: 'unauthenticated',
        message: 'Authentication required',
      });
    }
    return user;
  }

  private toUserDto(user: UserRecord): dto.User {
    return {
      id: user.id,
      fullName: user.fullName,
      email: user.email,
      phoneE164: null,
      phoneVerified: false,
      mfaEnabled: user.mfaEnabledAt !== null,
      createdAt: user.createdAt,
    };
  }

  private toChallengeDevice(device: dto.DeviceContext): MfaChallengeDevice {
    return {
      installationId: device.installationId,
      platform: device.platform === dto.DevicePlatform.Ios ? 'ios' : 'android',
      deviceName: device.deviceName,
      osVersion: device.osVersion,
      appVersion: device.appVersion,
      locale: device.locale,
      timeZone: device.timeZone,
    };
  }

  private toDeviceContext(device: MfaChallengeDevice): dto.DeviceContext {
    const context = new dto.DeviceContext();
    context.installationId = device.installationId;
    context.platform =
      device.platform === 'ios' ? dto.DevicePlatform.Ios : dto.DevicePlatform.Android;
    context.deviceName = device.deviceName;
    context.osVersion = device.osVersion;
    context.appVersion = device.appVersion;
    context.locale = device.locale;
    context.timeZone = device.timeZone;
    return context;
  }

  private isUniqueViolation(error: unknown): boolean {
    return (
      typeof error === 'object' &&
      error !== null &&
      'code' in error &&
      (error as { code?: unknown }).code === '23505'
    );
  }
}
