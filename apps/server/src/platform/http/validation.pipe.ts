import { BadRequestException, ValidationPipe, type ValidationError } from '@nestjs/common';

interface ValidationIssue {
  field: string;
  constraints: string[];
}

function flattenErrors(errors: readonly ValidationError[], parent = ''): ValidationIssue[] {
  const flattened: ValidationIssue[] = [];
  for (const error of errors) {
    const field = parent === '' ? error.property : `${parent}.${error.property}`;
    if (error.constraints !== undefined) {
      flattened.push({
        field,
        constraints: Object.values(error.constraints),
      });
    }
    if (error.children !== undefined && error.children.length > 0) {
      flattened.push(...flattenErrors(error.children, field));
    }
  }
  return flattened;
}

export function createValidationPipe(): ValidationPipe {
  return new ValidationPipe({
    whitelist: true,
    forbidNonWhitelisted: true,
    transform: true,
    stopAtFirstError: false,
    exceptionFactory: (errors: ValidationError[]) =>
      new BadRequestException({
        code: 'validation_error',
        message: 'Request validation failed',
        details: { issues: flattenErrors(errors) },
      }),
  });
}
