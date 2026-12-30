import { Module } from '@nestjs/common';
import { APP_GUARD } from '@nestjs/core';

import { TenancyModule } from '../tenancy/tenancy.module';
import { AuthService } from './application/auth.service';
import { AuthRepository } from './infrastructure/auth.repository';
import { MfaSecretCipher } from './infrastructure/mfa-secret.cipher';
import { PasswordHasher } from './infrastructure/password-hasher';
import { TokenService } from './infrastructure/token.service';
import { TotpService } from './infrastructure/totp.service';
import { AuthController, MeController } from './interface/auth.controller';
import { AuthGuard } from './interface/auth.guard';

@Module({
  imports: [TenancyModule],
  controllers: [AuthController, MeController],
  providers: [
    AuthService,
    AuthRepository,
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
