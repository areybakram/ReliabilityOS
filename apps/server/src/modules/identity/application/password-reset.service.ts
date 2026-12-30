import { BadRequestException, Inject, Injectable } from '@nestjs/common';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { APP_CONFIG, type AppConfig } from '../../../platform/config/config';
import { DatabaseService } from '../../../platform/database/database.service';
import { EMAIL_SEND_TOPIC } from '../../../platform/outbox/outbox';
import { OutboxService } from '../../../platform/outbox/outbox.service';
import { AuditService } from '../../audit/application/audit.service';
import * as dto from '../interface/auth.dto';
import { buildAuthLink, buildPasswordResetEmail } from './auth-email-templates';
import { AuthRateLimitService } from './auth-rate-limit.service';
import { AuthRepository } from '../infrastructure/auth.repository';
import { PasswordResetRepository } from '../infrastructure/password-reset.repository';
import { PasswordHasher } from '../infrastructure/password-hasher';
import { TokenService } from '../infrastructure/token.service';

function normalizeEmail(email: string): string {
  return email.trim().toLowerCase();
}

@Injectable()
export class PasswordResetService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    @Inject(APP_CONFIG) private readonly config: AppConfig,
    private readonly database: DatabaseService,
    private readonly authRepository: AuthRepository,
    private readonly resetTokens: PasswordResetRepository,
    private readonly passwords: PasswordHasher,
    private readonly tokens: TokenService,
    private readonly outbox: OutboxService,
    private readonly audit: AuditService,
    private readonly rateLimiter: AuthRateLimitService,
  ) {}

  async requestReset(input: dto.ForgotPasswordRequest, ip: string | null = null): Promise<void> {
    const email = normalizeEmail(input.email);
    await this.rateLimiter.assertForgotAllowed(email, ip);
    await this.rateLimiter.recordForgotAttempt(email, ip);

    const user = await this.authRepository.findUserByEmail(email);
    if (user === null) {
      return;
    }

    const now = this.clock.now();
    const expiresAt = new Date(
      now.getTime() + this.config.auth.passwordResetTtlMinutes * 60 * 1000,
    );
    const generated = this.tokens.generateOpaqueToken('pr');
    const link = buildAuthLink(this.config.auth.passwordResetLinkBaseUrl, generated.token);
    const emailPayload = buildPasswordResetEmail({ to: user.email, link, expiresAt });

    await this.database.withTransaction(async (client) => {
      await this.resetTokens.revokeActiveTokensForUser(client, user.id, now);
      await this.resetTokens.insertToken(client, {
        id: uuidv7(),
        userId: user.id,
        tokenHash: generated.hash,
        createdAt: now,
        expiresAt,
      });
      await this.outbox.enqueue(client, {
        topic: EMAIL_SEND_TOPIC,
        orgId: null,
        payload: { ...emailPayload },
      });
      await this.audit.record(
        {
          orgId: null,
          actorUserId: user.id,
          action: 'password.reset_requested',
          targetType: 'user',
          targetId: user.id,
          ip,
        },
        client,
      );
    });
  }

  async resetPassword(input: dto.ResetPasswordRequest, ip: string | null = null): Promise<void> {
    if (input.token.length < 20 || input.token.length > 256) {
      throw new BadRequestException({
        code: 'invalid_reset_token',
        message: 'Reset token is invalid or expired',
      });
    }
    const now = this.clock.now();
    const tokenHash = this.tokens.hashOpaqueToken(input.token);
    const passwordHash = await this.passwords.hash(input.newPassword);

    await this.database.withTransaction(async (client) => {
      const userId = await this.resetTokens.consumeToken(client, tokenHash, now);
      if (userId === null) {
        throw new BadRequestException({
          code: 'invalid_reset_token',
          message: 'Reset token is invalid or expired',
        });
      }
      await this.authRepository.updatePasswordHash(client, userId, passwordHash, now);
      await this.authRepository.revokeAllSessionsForUser(client, userId, 'password_reset', now);
      await this.resetTokens.revokeActiveTokensForUser(client, userId, now);
      await this.audit.record(
        {
          orgId: null,
          actorUserId: userId,
          action: 'password.reset_completed',
          targetType: 'user',
          targetId: userId,
          ip,
        },
        client,
      );
    });
  }
}
