# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-29 (session `S-0004`)

## Plain-English status

- Stage A is **in progress**. The backend platform foundation and email provider are working against real Docker infrastructure. The mobile design system and shell have not started yet.
- Docker Desktop/WSL2 are running. PostgreSQL 17 and Redis 7 are up locally, the migrator/app role bootstrap script ran successfully, the first Drizzle migration is applied, and the API returns `200` from `/health/ready` with both dependencies up.
- Testcontainers integration tests now verify migrations, table ownership, runtime-role restrictions, outbox DML, repeated migration runs and HTTP readiness against disposable real PostgreSQL/Redis containers.
- Transactional email is enabled through Resend behind an `EmailSender` port with environment-only credentials. A live send was accepted by Resend; delivery is not claimed without provider proof.
- The official API contract contains one operation: `GET /v1/app/version`. The 57-operation planning draft is at `docs/api/mobile-openapi-draft.yaml`.
- The mobile app is still the localized Phase 0 bootstrap. No product screen exists.
- Paging scope is push notifications only. Transactional email via Resend is enabled. WhatsApp, SMS, voice and Slack remain deferred in `docs/backend/FUTURE_PROVIDERS.md`.
- There are six sealed features.

## Stage A state

| Area | Real state |
| --- | --- |
| Backend workspace | Root `package.json`, pnpm workspace, `.node-version`, `.npmrc`, `tsconfig.base.json`, `pnpm-lock.yaml`. Node 24.13.0, pnpm 10.34.10. |
| Runtime | `apps/server` uses NestJS 12 + Fastify. Only `src/main.api.ts` exists so far; ingest/worker/scheduler/relay arrive with their modules. |
| Config | Zod-validated environment; dev defaults and production fail-fast. Production requires `RESEND_API_KEY` and `EMAIL_FROM`. |
| Docker infra | `infra/docker/compose.yaml` services are running: PostgreSQL 17 and Redis 7, both healthy. First-run role script created `reliabilityos_migrator` and non-privileged `reliabilityos_app`. |
| Database | First Drizzle migration applied to local Compose PostgreSQL. `outbox_messages` and `inbox_messages` are owned by the migrator; runtime role has DML but cannot create tables, create roles, bypass RLS or read the `drizzle` migration schema. |
| Health | `/health/live` is dependency-free; `/health/ready` returned 200 with `database: up`, `redis: up` via the real API process and via Testcontainers HTTP test. |
| API surface | `GET /v1/app/version`; request IDs, server-time headers, unknown-field rejection, standard error shape and Pino logs. |
| Email | Resend provider behind `EMAIL_SENDER`; env-only key; tests with fake clients; live CLI test accepted by Resend. |
| OpenAPI | Generated from implemented backend DTOs into `packages/api_contracts/openapi.yaml` (OpenAPI 3.0.3). CI will fail on drift. Planning draft remains separate. |
| Mobile | Phase 0 bootstrap unchanged. Design tokens, components, shell, generated Dart client and version gate are next. |
| Provider scope | Push paging + transactional email (Resend). WhatsApp/SMS/voice/Slack deferred; no provider code added. |

## Checks actually run locally

| Check | Actual result |
| --- | --- |
| `pnpm install --frozen-lockfile` | Pass |
| `pnpm --filter @reliabilityos/server format:check` | Pass |
| `pnpm --filter @reliabilityos/server typecheck` | Pass |
| `pnpm --filter @reliabilityos/server lint` | Pass |
| `pnpm --filter @reliabilityos/server test` | 24 tests passed across 5 files (19 unit/HTTP + 5 Testcontainers integration) |
| `pnpm --filter @reliabilityos/server test:integration` | 5 tests passed (PostgreSQL 17 + Redis 7 Testcontainers) |
| `pnpm --filter @reliabilityos/server build` | Pass |
| Live API against Compose | `/health/ready` 200, `/v1/app/version` 200; local Windows startup ~20 s to listen |
| Live migration | `pnpm --filter @reliabilityos/server db:migrate` applied one migration |
| OpenAPI generation | No drift; one path, three schemas, internal refs resolve |
| API contracts package | 2 tests passed |
| Mobile | 11 tests passed; format/analysis pass |
| Design system | 1 test passed; format/analysis pass |
| Seal tool | 6 tests passed |
| Source export | `py tools/sync_spec.py --check` passes |

Note: `pnpm test` now runs Testcontainers and therefore requires a running Docker Engine. `test:unit` skips integration; `test:integration` runs only the Testcontainers spec.

## Email provider details

- Adapter: `apps/server/src/platform/email/resend-email.sender.ts`; port/token in `email.ts`; DI module `email.module.ts`.
- Local `.env` is git-ignored and contains the current test key; `.env.example` has an empty placeholder.
- The key shared in chat should be rotated in Resend and replaced in the ignored local `.env`/deployment secret. No key is in tracked files, docs or session records.
- `onboarding@resend.dev` is local/testing only. Production needs a verified custom domain.
- The provider is not yet called from identity/notification flows; that wiring must use the transactional outbox/worker outside database transactions.
- Resend acceptance is not delivery proof; webhooks/callbacks are still future work.

## Not built yet

- Mobile design foundation: tokens, Outfit font, glass + solid fallback, severity, shared state views, five-tab shell, generated Dart client and version gate.
- Ingest/worker/scheduler/relay runtimes, outbox relay, BullMQ queues and cache/rate-limit layers beyond the lazy Redis client.
- Identity, tenancy, catalog, integrations, alerts, incidents, on-call, notifications, reviews, reporting and audit modules.
- Real push/Firebase/APNs behavior; actual email flows through outbox; delivery webhooks.
- Signed release builds, CI execution on GitHub and device verification.

## Open product questions

- Q-001 resolved (backend is built here).
- Q-002 Insights/Reviews first-release scope.
- Q-003 recovery codes, override approval, page heatmap/on-call hours, re-page toggle.
- Q-004 final brand/app IDs, Firebase and APNs credentials; rotate Resend key.
- Q-005 SQLCipher local cache encryption.
- Q-006 visible solid-mode switch.
- Q-007 web console URLs.

## Next session starts with

1. Build the mobile Stage A design foundation and five-tab shell against the reference design.
2. Pin and test a Dart OpenAPI generator; generate the Dart client from `packages/api_contracts/openapi.yaml`; connect the real version policy gate.
3. Add golden/accessibility tests for the design foundation and update the mobile bootstrap feature seal.
4. Then begin Stage B identity/tenancy backend + auth mobile screens, using the Resend provider through the outbox for invitation/password-reset email.
