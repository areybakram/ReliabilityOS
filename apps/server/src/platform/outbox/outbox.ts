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
