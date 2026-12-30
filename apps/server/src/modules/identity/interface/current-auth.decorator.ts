import { createParamDecorator, type ExecutionContext } from '@nestjs/common';

import type { AuthContext } from '../application/auth-context';

export const CurrentAuth = createParamDecorator(
  (_data: unknown, context: ExecutionContext): AuthContext => {
    const request = context.switchToHttp().getRequest<{ auth?: AuthContext }>();
    if (request.auth === undefined) {
      throw new Error('Authenticated route is missing AuthGuard context');
    }
    return request.auth;
  },
);
