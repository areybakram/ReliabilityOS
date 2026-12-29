import { Inject, Injectable } from '@nestjs/common';
import { Resend } from 'resend';

import { APP_CONFIG, type AppConfig } from '../config/config';
import { AppLoggerService } from '../logging/app-logger.service';
import {
  RESEND_CLIENT,
  type EmailMessage,
  type EmailSendErrorOptions,
  EmailSendError,
  type EmailSender,
  type EmailSendResult,
} from './email';

@Injectable()
export class ResendEmailSender implements EmailSender {
  private readonly client: Resend | null;
  private readonly from: string;

  constructor(
    @Inject(APP_CONFIG) config: AppConfig,
    @Inject(RESEND_CLIENT) client: Resend | null,
    private readonly logger: AppLoggerService,
  ) {
    this.client = client;
    this.from = config.email.from;
  }

  async send(message: EmailMessage): Promise<EmailSendResult> {
    if (this.client === null) {
      throw new EmailSendError('Email provider is not configured', {
        providerCode: 'email_not_configured',
        retryable: false,
      });
    }

    let result;
    try {
      const payload = {
        from: this.from,
        to: message.to,
        subject: message.subject,
        html: message.html,
        ...(message.text === undefined ? {} : { text: message.text }),
        ...(message.replyTo === undefined ? {} : { replyTo: message.replyTo }),
      };
      result =
        message.idempotencyKey === undefined
          ? await this.client.emails.send(payload)
          : await this.client.emails.send(payload, { idempotencyKey: message.idempotencyKey });
    } catch (error) {
      this.logger.error('Email provider request failed', {
        provider: 'resend',
        errorName: error instanceof Error ? error.name : 'unknown',
      });
      throw new EmailSendError('Email provider request failed', {
        providerCode: 'provider_request_failed',
        retryable: true,
      });
    }

    if (result.error !== null) {
      const statusCode = result.error.statusCode;
      const options: EmailSendErrorOptions = {
        providerCode: result.error.name,
        retryable: statusCode === null || statusCode === 429 || statusCode >= 500,
      };
      this.logger.warn('Email provider rejected the message', {
        provider: 'resend',
        providerCode: options.providerCode,
        statusCode,
      });
      throw new EmailSendError('Email provider rejected the message', options);
    }

    const messageId = result.data?.id;
    if (typeof messageId !== 'string' || messageId.length === 0) {
      throw new EmailSendError('Email provider returned no message id', {
        providerCode: 'provider_missing_message_id',
        retryable: false,
      });
    }

    this.logger.info('Email accepted by provider', {
      provider: 'resend',
      messageId,
    });
    return { provider: 'resend', messageId };
  }
}
