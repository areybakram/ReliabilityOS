# ReliabilityOS server

Modular NestJS backend for ReliabilityOS. The mobile app and backend are built together in vertical slices; see the root [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md) and [`docs/agent/IMPLEMENTATION.md`](../../docs/agent/IMPLEMENTATION.md).

## Current state

Stage B backend identity slice in progress:

- NestJS with the Fastify adapter and strict TypeScript.
- Runtime entrypoint for the API process (`src/main.api.ts`); ingest, worker, scheduler and outbox-relay entrypoints arrive with their modules.
- Validated environment configuration using Zod.
- PostgreSQL and Redis connection services with readiness checks.
- Standard request IDs, server-time headers, validation errors, error shape and structured Pino logs.
- Identity core: owner registration, password login, TOTP MFA setup/verify/recovery codes, rotating refresh tokens, logout, `/v1/me` and session list/revoke.
- Forced row-level security on `organizations` and `memberships`; global identity tables are outside tenant RLS.
- `GET /v1/app/version` and internal `/health/live`/`/health/ready` endpoints.
- Drizzle schema and migrations for platform outbox/inbox plus identity/tenancy tables.
- OpenAPI generated from implemented DTOs into `packages/api_contracts/openapi.yaml`; generated Dart client is in sync.
- Transactional email provider through Resend behind an `EmailSender` port, with environment-only credentials and a CLI test command.
- Vitest unit and Fastify HTTP tests, plus Testcontainers integration tests for migrations, runtime-role limits, RLS context and auth flows.

Auth core still lacks invitations, forgot/reset email delivery through outbox, login rate limiting and audit persistence.

## Prerequisites

- Node 24.13.0 and pnpm 10.34.10 (versions are pinned at the repo root).
- Docker Desktop with WSL2 for PostgreSQL and Redis. The current Windows machine has Docker Engine running and the Compose services verified.

## Local setup

From the repository root:

```powershell
pnpm install
pnpm infra:up
Copy-Item apps\server\.env.example apps\server\.env
pnpm --filter @reliabilityos/server db:migrate
pnpm --filter @reliabilityos/server dev
```

Health checks:

```powershell
Invoke-RestMethod http://localhost:3000/health/live
Invoke-RestMethod http://localhost:3000/health/ready
Invoke-RestMethod "http://localhost:3000/v1/app/version?platform=android&version=0.1.0&build=1"
```

The generated contract is at `packages/api_contracts/openapi.yaml`. It is the API reference; a runtime Swagger UI is not served yet.

The Android emulator reaches the host API at `http://10.0.2.2:3000` (the mobile dev default). Physical devices need a LAN address passed through `API_BASE_URL`.

## Database roles

Docker Compose creates:

- `reliabilityos_migrator` — owns migrations and schema objects.
- `reliabilityos_app` — runtime role, cannot bypass RLS, receives DML privileges through default privileges.

The init role script runs only when the PostgreSQL volume is first created. Development defaults are not production secrets.

## Checks

```powershell
pnpm --filter @reliabilityos/server typecheck
pnpm --filter @reliabilityos/server lint
pnpm --filter @reliabilityos/server test
pnpm --filter @reliabilityos/server test:unit
pnpm --filter @reliabilityos/server test:integration
pnpm --filter @reliabilityos/server build
pnpm --filter @reliabilityos/server openapi:generate
pnpm --filter @reliabilityos/server db:generate
```

`test` runs unit/HTTP tests and Testcontainers integration tests together, so Docker must be running. `test:unit` is the fast subset; `test:integration` starts disposable PostgreSQL 17 and Redis 7 containers, runs the real role init script and migrations, and checks `/health/ready` through the HTTP application.

Generated OpenAPI is written to `../../packages/api_contracts/openapi.yaml`. Never edit it by hand. The planning backlog is `docs/api/mobile-openapi-draft.yaml`.

## Email through Resend

Set `RESEND_API_KEY` and `EMAIL_FROM` only in `apps/server/.env` or the deployment secret store. Never commit the key or log it. `onboarding@resend.dev` is for local testing only; production needs a verified sending domain. `RESEND_API_KEY` and `EMAIL_FROM` are required in production and optional in local development.

Send a manual provider test (this does not expose an API endpoint):

```powershell
pnpm --filter @reliabilityos/server run email:test -- --to <address>
```

The command prints only the provider message id or a safe error code. Provider acceptance is not delivery proof; delivery callbacks/webhooks are future work. Email flows still need to use the outbox/worker once identity and notification modules exist.

## Provider scope

Push notifications are the only paging channel. Transactional email is enabled through Resend; WhatsApp, SMS, voice and Slack remain deferred in `docs/backend/FUTURE_PROVIDERS.md`.
