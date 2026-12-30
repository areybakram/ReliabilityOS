import { Module } from '@nestjs/common';
import { APP_GUARD } from '@nestjs/core';

import { AuditModule } from '../audit/audit.module';
import { TenancyModule } from '../tenancy/tenancy.module';
import { OutboxModule } from '../../platform/outbox/outbox.module';
import { AuthRateLimitService } from './application/auth-rate-limit.service';
import { AuthService } from './application/auth.service';
import { InvitationService } from './application/invitation.service';
import { PasswordResetService } from './application/password-reset.service';
import { AuthRepository } from './infrastructure/auth.repository';
import { InvitationRepository } from './infrastructure/invitation.repository';
import { MfaSecretCipher } from './infrastructure/mfa-secret.cipher';
import { PasswordHasher } from './infrastructure/password-hasher';
import { PasswordResetRepository } from './infrastructure/password-reset.repository';
import { TokenService } from './infrastructure/token.service';
import { TotpService } from './infrastructure/totp.service';
import { AuthController, MeController } from './interface/auth.controller';
import { AuthGuard } from './interface/auth.guard';
import { OrgInvitationsController } from './interface/org-invitations.controller';

@Module({
  imports: [TenancyModule, AuditModule, OutboxModule],
  controllers: [AuthController, MeController, OrgInvitationsController],
  providers: [
    AuthService,
    InvitationService,
    PasswordResetService,
    AuthRateLimitService,
    AuthRepository,
    InvitationRepository,
    PasswordResetRepository,
    TokenService,
    TotpService,
    MfaSecretCipher,
    PasswordHasher,
    {
      provide: APP_GUARD,
      useClass: AuthGuard,
    },
  ],
  exports: [AuthService],
})
export class IdentityModule {}
