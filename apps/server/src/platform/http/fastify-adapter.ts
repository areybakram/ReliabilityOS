import { randomUUID } from 'node:crypto';
import type { IncomingMessage } from 'node:http';

import { FastifyAdapter } from '@nestjs/platform-fastify';

const requestIdPattern = /^[A-Za-z0-9._-]{8,128}$/;

export function createFastifyAdapter(): FastifyAdapter {
  return new FastifyAdapter({
    bodyLimit: 1024 * 1024,
    genReqId: (request: IncomingMessage): string => {
      const header = request.headers['x-request-id'];
      const candidate = Array.isArray(header) ? header[0] : header;
      return candidate !== undefined && requestIdPattern.test(candidate) ? candidate : randomUUID();
    },
  });
}
