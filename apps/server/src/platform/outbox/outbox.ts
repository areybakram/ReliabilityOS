export const EMAIL_SEND_TOPIC = 'email.send';

export interface OutboxEmailPayload {
  readonly to: string;
  readonly subject: string;
  readonly html: string;
  readonly text?: string;
}

export interface EnqueueOutboxMessage {
  readonly topic: string;
  readonly payload: Record<string, unknown>;
  readonly orgId?: string | null;
  readonly availableAt?: Date;
}

export class OutboxHandlerError extends Error {
  readonly code: string;
  readonly retryable: boolean;

  constructor(message: string, code: string, retryable: boolean) {
    super(message);
    this.name = 'OutboxHandlerError';
    this.code = code;
    this.retryable = retryable;
  }
}

export interface OutboxHandlerRegistration {
  readonly handle: (payload: Record<string, unknown>) => Promise<void>;
  readonly onDeadLetter?: (payload: Record<string, unknown>, errorCode: string) => Promise<void>;
}
