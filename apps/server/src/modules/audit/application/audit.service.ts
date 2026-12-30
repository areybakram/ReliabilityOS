import { Inject, Injectable } from '@nestjs/common';
import type { PoolClient } from 'pg';
import { v7 as uuidv7 } from 'uuid';

import { APP_CLOCK, type Clock } from '../../../platform/clock/clock';
import { DatabaseService } from '../../../platform/database/database.service';
import type { AuditEntry } from '../domain/audit-entry';

@Injectable()
export class AuditService {
  constructor(
    @Inject(APP_CLOCK) private readonly clock: Clock,
    private readonly database: DatabaseService,
  ) {}

  async record(entry: AuditEntry, client?: PoolClient): Promise<void> {
    const parameters = [
      uuidv7(),
      entry.orgId ?? null,
      entry.actorUserId ?? null,
      entry.action,
      entry.targetType ?? null,
      entry.targetId ?? null,
      entry.ip ?? null,
      JSON.stringify(entry.data ?? {}),
      this.clock.now(),
    ];
    const sql = `select public.write_audit_log($1, $2, $3, $4, $5, $6, $7, $8::jsonb, $9)`;
    if (client === undefined) {
      await this.database.pool.query(sql, parameters);
      return;
    }
    await client.query(sql, parameters);
  }
}
