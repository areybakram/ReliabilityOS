# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-29 (session `S-0003`)

## Plain-English status

- Stage A is **in progress**. The backend platform foundation and email provider exist; the mobile design system and shell have not started yet.
- The backend is a NestJS/Fastify API with validated config, PostgreSQL and Redis connection services, health checks, a version-policy endpoint, Drizzle platform tables and a generated OpenAPI contract.
- Transactional email is enabled through **Resend**. The provider is behind an `EmailSender` port, uses environment-only credentials, supports idempotency keys and maps provider failures to safe error codes. A manual test email was accepted by Resend using the local `.env`; delivery itself was not independently confirmed.
- The official API contract contains one operation: `GET /v1/app/version`. The 57-operation planning draft is `docs/api/mobile-openapi-draft.yaml`.
- Docker Desktop `4.103.0` and WSL `3.0.5` are installed. Windows must be rebooted before WSL2/Docker Engine can run. PostgreSQL/Redis containers, the first migration and Testcontainers integration tests are **not verified yet**.
- The mobile app is still the localized Phase 0 bootstrap. No product screen exists.
- Paging scope is push notifications only. Transactional email via Resend is available for invitations, password reset and similar messages. WhatsApp, SMS, voice and Slack are deferred in `docs/backend/FUTURE_PROVIDERS.md`.
- There are six sealed features.

## Stage A state

| Area | Real state |
| --- | --- |
| Backend workspace | Root `package.json`, pnpm workspace, `.node-version`, `.npmrc`, root TypeScript base config and `pnpm-lock.yaml` exist. Node 24.13.0, pnpm 10.34.10. |
| Backend runtime | `apps/server` uses NestJS 12 with Fastify. Only `src/main.api.ts` exists so far; ingest/worker/scheduler/relay entrypoints arrive with their modules. |
| Configuration | Zod-validated environment with development defaults and mandatory production values. Production requires `RESEND_API_KEY` and `EMAIL_FROM`. Fails at startup on invalid config. |
| Platform checks | API/Redis pools are lazy. `/health/live` does not touch dependencies; `/health/ready` checks both and returns 503 when degraded. |
| HTTP contract | Request ID generation/echo, `X-Server-Time` on every response, unknown-field rejection, validation error details, one error shape and no stack traces to clients. |
| Version endpoint | `GET /v1/app/version` implemented with platform query, versions, update URLs and web-console URL from config. |
| Email | Resend SDK behind `EMAIL_SENDER`; `RESEND_API_KEY` and `EMAIL_FROM` only in environment. Production fails without them. Provider acceptance is not treated as delivery proof. Test CLI `email:test` exists; no public test-email API endpoint. |
| Database | PostgreSQL `pg` pool plus Drizzle config. Platform schema defines `outbox_messages` and `inbox_messages`; migration `apps/server/drizzle/0000_tan_leader.sql` is generated. Not applied yet. |
| Redis | Lazy ioredis client used for readiness checks; no queue module yet. |
| Docker infra | `infra/docker/compose.yaml` defines PostgreSQL 17 and Redis 7 with health checks; a first-run script creates migrator and runtime roles. Services have not been started. |
| OpenAPI | `pnpm --filter @reliabilityos/server openapi:generate` writes `packages/api_contracts/openapi.yaml` (OpenAPI 3.0.3). CI will fail on drift. |
| Mobile | Phase 0 bootstrap unchanged. Design tokens, components, shell and version gate are next. |
| Provider scope | Push paging + transactional email (Resend). WhatsApp/SMS/voice/Slack deferred; no deferred provider code or dependencies added. |

## Backend checks actually run

| Check | Actual result |
| --- | --- |
| `pnpm install --frozen-lockfile` | Pass |
| `pnpm --filter @reliabilityos/server format:check` | Pass |
| `pnpm --filter @reliabilityos/server typecheck` | Pass |
| `pnpm --filter @reliabilityos/server lint` | Pass |
| `pnpm --filter @reliabilityos/server test` | 19 tests passed across 4 files |
| `pnpm --filter @reliabilityos/server build` | Pass |
| OpenAPI regeneration | No drift; valid JSON/YAML with 1 path and 3 schemas |
| `pnpm --filter @reliabilityos/server email:test -- --to <owner-provided address>` | Resend accepted the test email and returned a provider message id |
| API contracts package | 2 tests passed; format and analysis pass |
| Design-system package | 1 test passed |
| Mobile | 11 tests passed; format and analysis pass |
| Seal tool | 6 tests passed |
| Feature seals | 6 sealed features, no drift |
| Source export | `py tools/sync_spec.py --check` passes |

## Email provider details

- Adapter: `apps/server/src/platform/email/resend-email.sender.ts`.
- Port/token: `EmailSender` / `EMAIL_SENDER` in `src/platform/email/email.ts`.
- Configuration: `RESEND_API_KEY` (secret, local `.env`/deployment secret only) and `EMAIL_FROM`.
- Local `.env` exists at `apps/server/.env` and is git-ignored. It contains the Resend key supplied by the owner; the key is never documented in the repository or session records.
- The API key was shared in chat during setup. **Rotate it in Resend and update the ignored local `.env`/deployment secret.** Do not commit the current key.
- `onboarding@resend.dev` is only for local/testing. Production needs a verified domain sender with SPF/DKIM/DMARC configured.
- Resend idempotency keys are passed through when a caller supplies one.
- Logs include only provider name, provider message id and safe error codes; recipients, subjects, bodies and the API key are never logged.
- The provider is not yet wired into identity/notification use cases or the outbox worker. That wiring comes with those slices and must happen outside database transactions.

## Not verified yet

- Docker Engine startup, `pnpm infra:up`, PostgreSQL/Redis readiness, role script, Drizzle migration apply, runtime role/RLS behavior.
- Testcontainers integration tests (not written yet; pending running Docker Engine).
- Full backend auth, database repositories and email outbox/worker dispatch.
- Runtime Swagger UI (disabled after NestJS 12 + Fastify hang before listen; generated contract is the reference).
- Mobile design system, components, shell and generated Dart client.
- Push, Firebase, APNs or real-device behavior.
- Actual inbox delivery of the Resend test email; only provider acceptance was confirmed.
- Git commit/push for this session (not performed).

## Toolchain notes

- Backend runtime dependencies include NestJS `12.7.6`, Fastify `5.12.10`, Drizzle ORM `0.45.4`, `pg 8.23.1`, ioredis `6.2.0`, Pino `10.4.0`, Zod `4.6.7`, class-validator `0.15.1`, Resend `6.51.2`.
- Backend dev/test: TypeScript `5.9.3` (pinned because current `typescript-eslint` rejects TypeScript 7), ESLint `10.17.0`, Prettier `3.10.3`, Vitest `5.1.2`, SWC, Drizzle Kit `0.31.11`.
- pnpm runs build scripts only for `@swc/core` and `esbuild`.
- Windows backend startup is about 13 seconds to listen (module loading dominates); no production performance claim is made from local Windows startup.
- Mobile Android continues to use `kotlin.incremental=false` for the Windows cross-drive Kotlin cache issue from Phase 0.

## Current feature seals

| Feature | Scope |
| --- | --- |
| `repo.foundation` | Root configs, Node/pnpm workspace, CI, source export tool |
| `api.contracts` | Generated OpenAPI, contract package test/README, API gap report |
| `design_system.foundation` | Design-system scaffold |
| `tooling.feature_seal` | Seal CLI and tests |
| `mobile.bootstrap` | Flutter bootstrap; depends on API contract, design system, repository foundation and backend platform |
| `server.platform` | Backend platform, email provider, app-version endpoint, Drizzle schema/migration, Docker infra and backend tests |

## Decisions and open questions

- ADR-0005: backend platform and paired delivery.
- ADR-0006: backend DTOs generate the checked-in OpenAPI contract.
- ADR-0007: push-only paging scope; superseded in part by ADR-0008.
- ADR-0008: transactional email through Resend with environment-only secrets.
- Q-001 (backend availability) resolved. Q-002 to Q-007 remain open.

## Next session starts with

1. Reboot Windows so WSL2 and Docker Desktop can start; launch Docker Desktop and confirm `docker version` works.
2. From repository root: `pnpm infra:up`; copy `apps/server/.env.example` to `apps/server/.env` if needed; run `pnpm --filter @reliabilityos/server db:migrate`; verify `/health/ready` is 200.
3. Add Testcontainers PostgreSQL/Redis integration tests for migrations and runtime-role checks, then run them.
4. Build the mobile Stage A design foundation (tokens, Outfit font, glass with solid fallback, severity, shared state views, five-tab shell) and connect the version gate through the generated Dart client.
5. Do not start identity/auth until Stage A exit criteria are met and the session explicitly assigns it.
