import type { INestApplication } from '@nestjs/common';
import { DocumentBuilder, type OpenAPIObject, SwaggerModule } from '@nestjs/swagger';

export function createOpenApiDocument(app: INestApplication): OpenAPIObject {
  const config = new DocumentBuilder()
    .setTitle('ReliabilityOS Mobile API')
    .setDescription(
      [
        'Generated from the implemented backend endpoints.',
        '',
        'Conventions:',
        '- Timestamps are RFC 3339 UTC instants. Server-resolved rules and aggregates are authoritative.',
        '- Protected operations use a short-lived bearer access token.',
        '- Organisation-scoped operations include orgId in the path.',
        '- Every response carries X-Server-Time and X-Request-Id.',
        '- Errors use {code, message, details, requestId}.',
      ].join('\n'),
    )
    .setVersion('0.1.0-draft')
    .setOpenAPIVersion('3.0.3')
    .addBearerAuth({ type: 'http', scheme: 'bearer', bearerFormat: 'JWT' }, 'bearerAuth')
    .addServer('https://api.dev.reliabilityos.invalid', 'Placeholder. Replace after API review.')
    .addTag('App', 'Application version and compatibility.')
    .build();

  const document = SwaggerModule.createDocument(app, config);
  return {
    openapi: document.openapi,
    info: document.info,
    ...(document.servers === undefined ? {} : { servers: document.servers }),
    ...(document.tags === undefined ? {} : { tags: document.tags }),
    paths: document.paths,
    ...(document.components === undefined ? {} : { components: document.components }),
    ...(document.security === undefined ? {} : { security: document.security }),
    ...(document.externalDocs === undefined ? {} : { externalDocs: document.externalDocs }),
  };
}
