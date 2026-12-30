import type { Severity } from '../../../platform/domain/severity';

export type Criticality = 'critical' | 'high' | 'medium' | 'low';

export interface SlaTarget {
  readonly severity: Severity;
  readonly ackMinutes: number;
  readonly resolveMinutes: number;
}

export interface ClientRecord {
  readonly id: string;
  readonly name: string;
  readonly targets: readonly SlaTarget[];
  readonly archivedAt: Date | null;
  readonly createdAt: Date;
  readonly updatedAt: Date;
}

export interface ProjectRecord {
  readonly id: string;
  readonly clientId: string;
  readonly clientName: string;
  readonly name: string;
  readonly archivedAt: Date | null;
}

export interface ServiceRecord {
  readonly id: string;
  readonly clientId: string;
  readonly clientName: string;
  readonly projectId: string;
  readonly projectName: string;
  readonly name: string;
  readonly description: string | null;
  readonly type: string;
  readonly criticality: Criticality;
  readonly ownerTeam: string | null;
  readonly environment: string;
  readonly repositoryUrl: string | null;
  readonly dashboardUrl: string | null;
  readonly runbookUrl: string | null;
  readonly escalationPolicyId: string | null;
  readonly autoResolve: boolean;
  readonly archivedAt: Date | null;
  readonly createdAt: Date;
  readonly updatedAt: Date;
}

export interface DependencyEdge {
  readonly serviceId: string;
  readonly dependsOnServiceId: string;
}
