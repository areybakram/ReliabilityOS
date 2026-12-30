import type { Severity } from '../../../platform/domain/severity';

export type AlertStatus = 'firing' | 'resolved';

export interface AlertRecord {
  readonly id: string;
  readonly integrationId: string;
  readonly serviceId: string | null;
  readonly dedupKey: string;
  readonly provider: string;
  readonly externalId: string | null;
  readonly status: AlertStatus;
  readonly title: string;
  readonly description: string;
  readonly severity: Severity;
  readonly serviceKey: string | null;
  readonly environment: string | null;
  readonly labels: Record<string, string>;
  readonly sourceUrl: string | null;
  readonly startedAt: Date | null;
  readonly endedAt: Date | null;
  readonly firstSeenAt: Date;
  readonly lastSeenAt: Date;
  readonly resolvedAt: Date | null;
  readonly lastProviderAt: Date | null;
  readonly count: number;
  readonly transitionWindowStartedAt: Date | null;
  readonly transitionCount: number;
  readonly flapping: boolean;
  readonly isTest: boolean;
}
