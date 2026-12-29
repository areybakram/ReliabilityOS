export interface EmailMessage {
  readonly to: string | string[];
  readonly subject: string;
  readonly html: string;
  readonly text?: string;
  readonly replyTo?: string | string[];
  readonly idempotencyKey?: string;
}

export interface EmailSendResult {
  readonly provider: 'resend';
  readonly messageId: string;
}

export interface EmailSender {
  send(message: EmailMessage): Promise<EmailSendResult>;
}

export const EMAIL_SENDER = Symbol('EMAIL_SENDER');
export const RESEND_CLIENT = Symbol('RESEND_CLIENT');

export interface EmailSendErrorOptions {
  readonly providerCode: string;
  readonly retryable: boolean;
}

export class EmailSendError extends Error {
  readonly providerCode: string;
  readonly retryable: boolean;

  constructor(message: string, options: EmailSendErrorOptions) {
    super(message);
    this.name = 'EmailSendError';
    this.providerCode = options.providerCode;
    this.retryable = options.retryable;
  }
}
