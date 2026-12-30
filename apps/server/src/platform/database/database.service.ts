import { Inject, Injectable, type OnApplicationShutdown } from '@nestjs/common';
import { type PoolClient, Pool } from 'pg';

import { APP_CONFIG, type AppConfig } from '../config/config';

@Injectable()
export class DatabaseService implements OnApplicationShutdown {
  readonly pool: Pool;

  constructor(@Inject(APP_CONFIG) config: AppConfig) {
    this.pool = new Pool({
      connectionString: config.databaseUrl,
      max: config.databasePoolMax,
      connectionTimeoutMillis: 2000,
      application_name: 'reliabilityos-server',
    });
    this.pool.on('error', () => undefined);
  }

  async check(): Promise<void> {
    await this.pool.query('select 1');
  }

  async withUserContext<T>(
    userId: string,
    operation: (client: PoolClient) => Promise<T>,
  ): Promise<T> {
    return this.inTransaction(async (client) => {
      await client.query("select set_config('app.user_id', $1, true)", [userId]);
      return operation(client);
    });
  }

  async withOrgContext<T>(
    orgId: string,
    userId: string | null,
    operation: (client: PoolClient) => Promise<T>,
  ): Promise<T> {
    return this.inTransaction(async (client) => {
      await client.query("select set_config('app.org_id', $1, true)", [orgId]);
      if (userId !== null) {
        await client.query("select set_config('app.user_id', $1, true)", [userId]);
      }
      return operation(client);
    });
  }

  async withTransaction<T>(operation: (client: PoolClient) => Promise<T>): Promise<T> {
    return this.inTransaction(operation);
  }

  async setOrgContext(
    client: PoolClient,
    orgId: string,
    userId: string | null = null,
  ): Promise<void> {
    await client.query("select set_config('app.org_id', $1, true)", [orgId]);
    if (userId !== null) {
      await client.query("select set_config('app.user_id', $1, true)", [userId]);
    }
  }

  private async inTransaction<T>(operation: (client: PoolClient) => Promise<T>): Promise<T> {
    const client = await this.pool.connect();
    try {
      await client.query('begin');
      const result = await operation(client);
      await client.query('commit');
      return result;
    } catch (error) {
      await client.query('rollback');
      throw error;
    } finally {
      client.release();
    }
  }

  async onApplicationShutdown(): Promise<void> {
    await this.pool.end();
  }
}
