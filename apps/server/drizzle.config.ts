import 'dotenv/config';

import { defineConfig } from 'drizzle-kit';

export default defineConfig({
  schema: [
    './src/platform/database/schema/index.ts',
    './src/modules/tenancy/infrastructure/schema.ts',
    './src/modules/identity/infrastructure/schema.ts',
    './src/modules/audit/infrastructure/schema.ts',
    './src/modules/catalog/infrastructure/schema.ts',
    './src/modules/integrations/infrastructure/schema.ts',
    './src/modules/alerts/infrastructure/schema.ts',
    './src/modules/incidents/infrastructure/schema.ts',
    './src/modules/ingestion/infrastructure/schema.ts',
  ],
  out: './drizzle',
  dialect: 'postgresql',
  dbCredentials: {
    url: process.env.MIGRATION_DATABASE_URL ?? '',
  },
  strict: true,
  verbose: true,
});
