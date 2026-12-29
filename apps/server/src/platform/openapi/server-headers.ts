export const serverResponseHeaders = {
  'X-Server-Time': {
    description: 'RFC 3339 UTC server time at response creation.',
    schema: { type: 'string', format: 'date-time' },
  },
  'X-Request-Id': {
    description: 'Request identifier safe to log for support.',
    schema: { type: 'string' },
  },
} as const;
