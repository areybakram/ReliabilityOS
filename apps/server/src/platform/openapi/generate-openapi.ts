import 'dotenv/config';
import 'reflect-metadata';

import { existsSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';

import { NestFactory } from '@nestjs/core';
import type { NestFastifyApplication } from '@nestjs/platform-fastify';
import { stringify } from 'yaml';

import { AppModule } from '../../app/app.module';
import { createFastifyAdapter } from '../http/fastify-adapter';
import { createOpenApiDocument } from './openapi';

function findRepositoryRoot(start: string): string {
  let current = resolve(start);
  while (true) {
    if (existsSync(join(current, 'pnpm-workspace.yaml'))) {
      return current;
    }
    const parent = dirname(current);
    if (parent === current) {
      throw new Error('Could not find repository root from the current directory.');
    }
    current = parent;
  }
}

async function generate(): Promise<void> {
  const app = await NestFactory.create<NestFastifyApplication>(AppModule, createFastifyAdapter(), {
    logger: false,
  });

  try {
    await app.init();
    const document = createOpenApiDocument(app);
    const output = process.env.OPENAPI_OUTPUT_FILE
      ? resolve(process.env.OPENAPI_OUTPUT_FILE)
      : join(findRepositoryRoot(process.cwd()), 'packages', 'api_contracts', 'openapi.yaml');
    writeFileSync(output, `${stringify(document, { aliasDuplicateObjects: false })}\n`, 'utf8');
    process.stdout.write(`Wrote ${output}\n`);
  } finally {
    await app.close();
  }
}

void generate().catch((error: unknown) => {
  process.stderr.write(
    `${error instanceof Error ? (error.stack ?? error.message) : String(error)}\n`,
  );
  process.exitCode = 1;
});
