export interface AuditEntry {
  readonly orgId?: string | null;
  readonly actorUserId?: string | null;
  readonly action: string;
  readonly targetType?: string | null;
  readonly targetId?: string | null;
  readonly ip?: string | null;
  readonly data?: Record<string, unknown>;
}
