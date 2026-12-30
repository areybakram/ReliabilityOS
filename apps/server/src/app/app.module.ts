import { Module } from '@nestjs/common';

import { AppVersionModule } from './app-version/app-version.module';
import { IdentityModule } from '../modules/identity/identity.module';
import { RedisModule } from '../platform/cache/redis.module';
import { ClockModule } from '../platform/clock/clock.module';
import { PlatformConfigModule } from '../platform/config/config.module';
import { DatabaseModule } from '../platform/database/database.module';
import { EmailModule } from '../platform/email/email.module';
import { HealthModule } from '../platform/health/health.module';
import { LoggingModule } from '../platform/logging/logging.module';

@Module({
  imports: [
    PlatformConfigModule,
    ClockModule,
    LoggingModule,
    DatabaseModule,
    RedisModule,
    EmailModule,
    IdentityModule,
    AppVersionModule,
    HealthModule,
  ],
})
export class AppModule {}
