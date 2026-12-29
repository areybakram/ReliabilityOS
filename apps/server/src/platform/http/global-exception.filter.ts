import { type ArgumentsHost, Catch, type ExceptionFilter, HttpException } from '@nestjs/common';
import type { FastifyReply, FastifyRequest } from 'fastify';

import type { AppLoggerService } from '../logging/app-logger.service';

interface ErrorPayload {
  code: string;
  message: string;
  details?: Record<string, unknown>;
}

const defaultCodes: Readonly<Record<number, string>> = {
  400: 'bad_request',
  401: 'unauthenticated',
  403: 'forbidden',
  404: 'not_found',
  409: 'conflict',
  410: 'gone',
  412: 'precondition_failed',
  422: 'unprocessable_entity',
  426: 'app_update_required',
  429: 'rate_limited',
  500: 'internal_error',
  503: 'service_unavailable',
};

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null;
}

function readHttpException(exception: HttpException, status: number): ErrorPayload {
  const response = exception.getResponse();
  if (typeof response === 'string') {
    return { code: defaultCodes[status] ?? 'error', message: response };
  }
  if (!isRecord(response)) {
    return { code: defaultCodes[status] ?? 'error', message: exception.message };
  }

  const code =
    typeof response.code === 'string' ? response.code : (defaultCodes[status] ?? 'error');
  let message = typeof response.message === 'string' ? response.message : exception.message;
  if (
    Array.isArray(response.message) &&
    response.message.every((item) => typeof item === 'string')
  ) {
    message = response.message.join('; ');
  }
  const details = isRecord(response.details) ? response.details : undefined;

  return {
    code,
    message,
    ...(details === undefined ? {} : { details }),
  };
}

@Catch()
export class GlobalExceptionFilter implements ExceptionFilter {
  constructor(private readonly logger: AppLoggerService) {}

  catch(exception: unknown, host: ArgumentsHost): void {
    const http = host.switchToHttp();
    const request = http.getRequest<FastifyRequest>();
    const reply = http.getResponse<FastifyReply>();
    const status = exception instanceof HttpException ? exception.getStatus() : 500;

    let payload: ErrorPayload;
    if (exception instanceof HttpException && status < 500) {
      payload = readHttpException(exception, status);
    } else {
      payload = {
        code: 'internal_error',
        message: 'Internal server error',
      };
    }

    if (status >= 500) {
      this.logger.error('Request failed with server error', {
        requestId: request.id,
        method: request.method,
        route: request.routeOptions?.url ?? 'unmatched',
        err: exception instanceof Error ? exception : { message: String(exception) },
      });
    }

    reply.header('X-Request-Id', request.id);
    reply.status(status).send({
      ...payload,
      requestId: request.id,
    } satisfies ErrorPayload & { requestId: string });
  }
}
