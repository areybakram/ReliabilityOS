# Session S-0002 — Backend platform foundation

- Date: 2026-12-29
- Phase: Stage A — backend platform foundation and mobile design foundation
- Status: Partial — backend platform foundation built; Windows reboot pending for Docker; mobile design foundation not started
- Starting commit: `babbdca` (project initialization)
- Ending state: working tree contains Phase 0 plus backend foundation; nothing committed
- Features: `server.platform` (new), `api.contracts`, `repo.foundation`, `mobile.bootstrap`

## Read this first

The backend now has a real starting point. It is a NestJS/Fastify API that loads checked configuration, starts, answers `GET /v1/app/version`, reports live/ready health, rejects unknown query fields with the standard error shape, and writes an OpenAPI contract generated from its own DTOs.

The mobile app has not changed yet. The next step is to reboot this Windows machine, start Docker Desktop, run PostgreSQL/Redis, apply the first migration and add database integration tests. After that comes the mobile design foundation and generated Dart client.

Only push notifications are in scope for now. Email, WhatsApp, SMS, voice and Slack are listed for later in `docs/backend/FUTURE_PROVIDERS.md`. Because there is no email yet, invitation and password-reset self-service cannot deliver messages; the mobile app must not claim they were sent.

## What we built today

- Installed WSL `3.0.5` and Docker Desktop `4.103.0` through an elevated installer. Windows must be rebooted before WSL2/Docker Engine can start.
- Recorded the push-only decision and deferred-provider backlog.
- Added the pnpm workspace and root Node/TypeScript tooling.
- Created `apps/server` with a strict NestJS/Fastify API foundation, platform config, logger, database/Redis services, health endpoints and the app-version endpoint.
- Added Docker Compose for PostgreSQL 17 and Redis 7, including migrator/runtime database roles.
- Added Drizzle platform schema for outbox/inbox tables and generated the first SQL migration.
- Replaced the hand-written official OpenAPI file with a generated contract from implemented DTOs; moved the 57-operation draft to `docs/api/mobile-openapi-draft.yaml`.
- Added unit and HTTP tests, generated-OpenAPI checks, backend CI steps and a backend feature manifest/seal.

## What is still not done

- Docker Engine has not run; PostgreSQL and Redis containers, the role script, migration application and runtime-role isolation are unverified.
- No Testcontainers integration tests exist yet.
- Mobile design system, five-tab shell and generated Dart client are not started.
- No auth, incidents, notifications, push or other product features exist.
- Q-002 to Q-007 remain open.
- No commit or push was made.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml`, `.node-version`, `.npmrc`, `tsconfig.base.json` | Root pnpm workspace and Node/TS settings |
| `.gitignore` | Added Node/dist/env patterns; docs, design files and root README/AGENTS remain tracked |
| `apps/server/package.json` | Backend package, scripts and pinned dependencies |
| `apps/server/src/main.api.ts` | API process bootstrap; validates config through Nest and listens |
| `apps/server/src/app/app.module.ts` | Root module importing platform modules and app-version |
| `apps/server/src/app/app-version/` | Query/response DTOs, service, controller and module for `GET /v1/app/version` |
| `apps/server/src/platform/config/` | Zod environment validation, dev defaults, production fail-fast |
| `apps/server/src/platform/clock/` | Injectable clock port and system clock |
| `apps/server/src/platform/logging/` | Pino logger wrapper with redaction paths |
| `apps/server/src/platform/database/` | `pg` pool service, Drizzle schema index, outbox/inbox tables |
| `apps/server/src/platform/cache/` | Lazy ioredis client and check method |
| `apps/server/src/platform/health/` | Live/ready controller, service and unit tests; health excluded from OpenAPI |
| `apps/server/src/platform/http/` | Fastify request IDs, validation pipe, exception filter, header/request-log hooks |
| `apps/server/src/platform/openapi/` | Swagger document builder, response headers and generator script |
| `apps/server/drizzle/` | First Drizzle SQL migration and metadata |
| `apps/server/test/app-version.e2e.spec.ts` | Fastify HTTP tests for version, validation, errors, health live and OpenAPI shape |
| `apps/server/drizzle.config.ts`, `vitest.config.mts`, `eslint.config.mjs`, `.swcrc`, `.prettierrc.json` | Backend tooling config |
| `apps/server/.env.example` | Local non-secret defaults; `.env` stays ignored |
| `apps/server/README.md` | Backend setup, roles, checks and provider note |
| `infra/docker/compose.yaml`, `infra/docker/postgres/init/001-roles.sh` | Local PostgreSQL/Redis services and role bootstrap |
| `packages/api_contracts/openapi.yaml` | Generated Official OpenAPI 3.0.3 contract (one operation) |
| `packages/api_contracts/test/api_contracts_test.dart` | Verifies official contract contains implemented operation only |
| `docs/api/mobile-openapi-draft.yaml` | Preserved 57-operation planning draft |
| `docs/api/mobile-api-gap-report.md` | Updated to generated-contract workflow and resolved Q-001 |
| `docs/backend/FUTURE_PROVIDERS.md` | Deferred email/WhatsApp/SMS/voice/Slack requirements |
| `docs/adr/0005`, `0006`, `0007` | Backend platform, generated OpenAPI, push-only scope |
| `docs/agent/features/server.platform.yaml`, `seal-config.yaml` | New backend ownership manifest, managed roots and dependencies |
| `AGENTS.md`, `README.md` | Backend working rules, commands and current state |

### Behaviour and contracts

- `GET /v1/app/version` requires `platform` and semantic `version`; accepts optional `build`. It returns server time, platform, minimum version/build, optional recommended version, platform update URL and nullable web-console URL.
- Request validation uses `class-validator` with `whitelist` and `forbidNonWhitelisted`; unknown fields return 400 `validation_error`.
- Every response gets `X-Request-Id` and `X-Server-Time`. Incoming valid request IDs are echoed; otherwise a UUID is generated.
- Errors use `{code, message, details, requestId}`. 5xx responses hide internal details and log safe structured context.
- `/health/live` is dependency-free. `/health/ready` checks PostgreSQL and Redis with a 1.5 s timeout per dependency and returns 503 when either is down.
- OpenAPI generation uses NestJS Swagger -> OpenAPI 3.0.3 -> `packages/api_contracts/openapi.yaml`. The generated document has one path, `AppVersionPolicy`/`ErrorResponse`/`Platform` schemas and explicit server/request headers on responses.
- Runtime Swagger UI was disabled. Calling `SwaggerModule.setup` before `listen` hung with NestJS 12 + Fastify in the local check. The generated contract is the current API reference; revisit a runtime UI later if needed.
- Platform Drizzle schema currently has `outbox_messages` (pending partial index) and `inbox_messages` (composite primary key). These are foundation tables; the outbox relay/worker are not implemented yet.

### Dependencies and configuration

- Node `24.13.0`, pnpm `10.34.10` pinned. Root scripts cover infra and server commands.
- Backend runtime: NestJS `12.7.6`, `@nestjs/platform-fastify 12.7.6`, `@nestjs/swagger 12.2.0`, Fastify `5.12.10`, Drizzle ORM `0.45.4`, `pg 8.23.1`, ioredis `6.2.0`, Pino `10.4.0`, Zod `4.6.7`, class-validator `0.15.1`, `uuid 14.0.3`.
- Dev tooling: TypeScript pinned to `5.9.3` (latest TypeScript 7 is outside current `typescript-eslint` peer range), ESLint `10.17.0`, Prettier `3.10.3`, Vitest `5.1.2`, Drizzle Kit `0.31.11`, SWC transform for decorators.
- pnpm only runs build scripts for `@swc/core` and `esbuild`.
- PostgreSQL compose defaults use local-only role names/passwords from `.env.example`; production credentials are not committed.
- Compose images are `postgres:17-alpine` and `redis:7-alpine` for local development. No managed production service is configured.
- No SQLCipher decision was applied to mobile. No deferred provider package was added.

### Design decisions and deviations

- ADR-0005 accepts paired backend/mobile delivery and the modular NestJS/Fastify monolith.
- ADR-0006, explicitly approved by the owner, makes backend DTOs the source of the generated OpenAPI contract. The one-endpoint official contract now lives in `packages/api_contracts/openapi.yaml`; the planning draft remains separate.
- ADR-0007 records push-only scope. Email is also deferred, with the consequence that self-service reset/invite delivery is not available yet.
- Backend CORS is not configured; native mobile does not need it, and web console work is later.
- The backend currently exposes only the API runtime. Ingest/worker/scheduler/relay entrypoints are intentionally deferred until their modules exist.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Root lock consistency | `pnpm install --frozen-lockfile` | Pass |
| Backend format | `pnpm --filter @reliabilityos/server format:check` | Pass |
| Backend typecheck | `pnpm --filter @reliabilityos/server typecheck` | Pass |
| Backend lint | `pnpm --filter @reliabilityos/server lint` | Pass |
| Backend tests | `pnpm --filter @reliabilityos/server test` | 14 tests passed (3 files) |
| Backend build | `pnpm --filter @reliabilityos/server build` | Pass |
| OpenAPI drift | Generate then compare SHA-256 | No drift |
| API contracts package | `dart format`, `dart analyze`, `dart test` in package | Pass, 2 tests |
| Design-system package | `dart format`, `flutter analyze`, `flutter test` | Pass, 1 test |
| Mobile | `dart format`, `flutter analyze`, `flutter test` | Pass, 11 tests |
| Seal tool | `dart format`, `dart analyze`, `dart test` | Pass, 6 tests |
| Seal check | `dart run bin\feature_seal.dart check --root ..\..` | 6 features sealed, no drift |
| Source export | `py tools\sync_spec.py --check` | Pass |
| Official OpenAPI parse | Python YAML parse + local ref check | 1 path, 3 schemas, 0 ref errors |
| Manual API startup | Start compiled API, call endpoints | `/v1/app/version` 200; `/health/live` 200; `/health/ready` 503 with DB/Redis absent |
| Docker Engine / DB / Redis | Not run | Reboot required after WSL/Docker install |
| Migration apply | Not run | Blocked on Docker Engine |
| GitHub Actions | Not run | Workflow updated; no remote push |
| Mobile client generation | Not run | Generator not selected yet |

### Not verified

- WSL2/Docker Engine startup after reboot, Compose services, role script, migration application and runtime-role permissions.
- PostgreSQL/Redis connectivity through the server (`/health/ready` 200 requires Docker services).
- Testcontainers integration tests (not yet written).
- Runtime Swagger UI (disabled).
- Backend cold-start performance on Linux; local Windows startup took about 13 seconds to listen.
- Any push provider, Firebase/APNs credential or real-device behavior.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `repo.foundation` | `sha256:5be76029…` | `sha256:345eb7ee275325c5559a8160ca99f5e92db89c430b03e02a66ce73c8c0d75d8b` | Node/pnpm workspace, backend CI and project status |
| `api.contracts` | `sha256:aa89d7b4…` | `sha256:0d98a1d8a9bcee711263d753c44f574594dadddc76b09136e4fd4e3979952e36` | Official generated contract, package test and README |
| `mobile.bootstrap` | `sha256:5aa422d7…` | `sha256:b220df7e6e12a9e9162e8282db46a15488f6186b412ab31aad9083d1adea15df` | Manifest dependencies updated to include backend and repo foundation |
| `server.platform` | none | `sha256:4b33777accd304639baabbd6197cd231ee66743816fdab1ff4b7aa80c4c79414` | New backend platform feature |
| `design_system.foundation` | `sha256:ba6d7b9c…` | unchanged | No code change |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No code change |

Session file SHA-256 is stored in `docs/agent/SESSIONS.sha256`. Detailed seal history is in `docs/agent/SEALS_CHANGELOG.md`.

## Problems and solutions

- **Docker missing and WSL not installed.** Ran an elevated installer: `wsl --install --no-distribution` then `winget install Docker.DockerDesktop`. WSL `3.0.5`, Docker Desktop `4.103.0` and Docker CLI `29.10.2` are now installed. Windows needs a reboot before WSL2/engine work. `wsl --status` currently reports virtualization unavailable until the pending changes take effect.
- **`tsc` configuration error for root config files.** Removed `rootDir` from the typecheck tsconfig and kept `rootDir: src` only in `tsconfig.build.json`.
- **ESLint typed rules ran on JavaScript config files.** Scoped `recommendedTypeChecked` to `.ts`/`.mts` files only.
- **Vitest warning about ESM config in CJS package.** Renamed `vitest.config.ts` to `vitest.config.mts` and updated tsconfig includes.
- **Server did not listen when Swagger UI setup was called before listen with NestJS 12/Fastify.** Removed runtime Swagger UI setup; OpenAPI is generated by a script into the committed contract. Server then started and answered requests.
- **pnpm ignored native build scripts for SWC and esbuild.** Added `onlyBuiltDependencies` in `pnpm-workspace.yaml` and rebuilt them.
- **Latest TypeScript 7 conflicts with `typescript-eslint` 8.79 peer range.** Pinned TypeScript to `5.9.3`; NestJS Swagger still generates correctly.
- **Local Windows backend startup is slow (~13 s).** Module loading dominates; recorded as a local measurement. Recheck as optimized Linux container startup later; no production claim yet.

## Decisions and open questions

- ADR-0005, 0006, 0007 added. ADR-0003 marked superseded in part by ADR-0006.
- Q-001 resolved: backend lives in this repo and is built alongside mobile.
- Q-002 (Insights/Reviews first-release scope), Q-003 (design additions), Q-004 (brand/identifiers/Firebase/APNs), Q-005 (SQLCipher), Q-006 (solid-mode switch), Q-007 (web URLs) remain open.
- Push-only decision is recorded; deferred providers remain unwired by design.

## Next session starts with

1. Reboot Windows. Launch Docker Desktop once and confirm `docker version` and `docker compose version` work.
2. From the repo root: `pnpm infra:up`; copy `apps/server/.env.example` to `apps/server/.env`; run `pnpm --filter @reliabilityos/server db:migrate`; verify `/health/ready` returns 200.
3. Add Testcontainers PostgreSQL/Redis tests for migration/role separation and readiness, then run them.
4. Start the mobile Stage A design foundation and generated Dart client setup, including the version gate.
5. Only after Stage A exits, begin identity/auth with the owner's explicit assignment.
