import type { Severity } from './severity';

export type AlertStatus = 'firing' | 'resolved';

export interface NormalizedAlert {
  readonly provider: string;
  readonly externalId: string | null;
  readonly dedupKey: string;
  readonly status: AlertStatus;
  readonly title: string;
  readonly description: string;
  readonly severity: Severity;
  readonly serviceKey: string | null;
  readonly environment: string | null;
  readonly labels: Record<string, string>;
  readonly startedAt: Date | null;
  readonly endedAt: Date | null;
  readonly sourceUrl: string | null;
}

export class WebhookParseError extends Error {
  constructor(message: string) {
    super(message);
    this.name = 'WebhookParseError';
  }
}
