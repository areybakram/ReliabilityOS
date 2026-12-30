import type { Severity } from '../../../platform/domain/severity';

export type IncidentStatus = 'triggered' | 'investigating' | 'monitoring' | 'resolved';
export type ResponderRole = 'commander' | 'responder' | 'communicator';
export type TimelineEventType =
  | 'created'
  | 'alert_added'
  | 'acknowledged'
  | 'assigned'
  | 'severity_changed'
  | 'state_changed'
  | 'note'
  | 'resolved'
  | 'reopened'
  | 'merged';

export interface IncidentRecord {
  readonly id: string;
  readonly number: number;
  readonly title: string;
  readonly description: string;
  readonly status: IncidentStatus;
  readonly severity: Severity;
  readonly version: number;
  readonly serviceId: string;
  readonly clientId: string;
  readonly environment: string;
  readonly integrationId: string | null;
  readonly dedupKey: string | null;
  readonly createdByType: 'user' | 'system' | 'alert';
  readonly createdByUserId: string | null;
  readonly commanderUserId: string | null;
  readonly assigneeUserId: string | null;
  readonly acknowledgedAt: Date | null;
  readonly acknowledgedByUserId: string | null;
  readonly mitigatedAt: Date | null;
  readonly resolvedAt: Date | null;
  readonly reopenedAt: Date | null;
  readonly mergedIntoIncidentId: string | null;
  readonly createdAt: Date;
  readonly updatedAt: Date;
}

export interface TimelineEventRecord {
  readonly id: string;
  readonly incidentId: string;
  readonly seq: number;
  readonly type: TimelineEventType;
  readonly actorType: 'user' | 'system' | 'provider';
  readonly actorUserId: string | null;
  readonly note: string | null;
  readonly fromStatus: IncidentStatus | null;
  readonly toStatus: IncidentStatus | null;
  readonly fromSeverity: Severity | null;
  readonly toSeverity: Severity | null;
  readonly targetUserId: string | null;
  readonly referenceEventId: string | null;
  readonly mergedIncidentId: string | null;
  readonly createdAt: Date;
}

export interface ResponderRecord {
  readonly userId: string;
  readonly role: ResponderRole;
  readonly joinedAt: Date;
}
