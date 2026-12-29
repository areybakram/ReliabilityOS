import { Global, Module } from '@nestjs/common';
import { Resend } from 'resend';

import { APP_CONFIG, type AppConfig } from '../config/config';
import { EMAIL_SENDER, RESEND_CLIENT } from './email';
import { ResendEmailSender } from './resend-email.sender';

@Global()
@Module({
  providers: [
    {
      provide: RESEND_CLIENT,
      inject: [APP_CONFIG],
      useFactory: (config: AppConfig): Resend | null =>
        config.email.resendApiKey === null ? null : new Resend(config.email.resendApiKey),
    },
    {
      provide: EMAIL_SENDER,
      useClass: ResendEmailSender,
    },
  ],
  exports: [EMAIL_SENDER],
})
export class EmailModule {}
