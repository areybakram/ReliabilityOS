# Session S-0004 — Docker, migrations and Testcontainers verification

- Date: 2026-12-29
- Phase: Stage A — backend platform foundation
- Status: Complete for backend infrastructure verification; Stage A remains in progress
- Starting commit: `7af1449`
- Ending state: backend infrastructure verified locally; changes uncommitted
- Features: `server.platform`, `repo.foundation`

## Read this first

Docker is working and the backend infrastructure has now been tested for real. PostgreSQL 17 and Redis 7 start from Docker Compose, the database role script runs correctly, the first migration is applied, and the API reports ready with both dependencies up.

The new Testcontainers tests start their own temporary PostgreSQL and Redis, run the real role script and migration, check runtime-role limits and call the API health endpoint. They passed.

The mobile design foundation and generated Dart client are still next. The Resend key shared earlier still needs rotating.

## What we built today

- Started local PostgreSQL and Redis through Docker Compose and confirmed both are healthy.
- Verified the first-run role script creates the migrator and runtime roles.
- Applied the first Drizzle migration to the local Compose database.
- Verified by hand that the runtime role is non-privileged, cannot create tables, cannot read the migration schema and has only the intended table access.
- Started the API against live infrastructure and confirmed `/health/ready` and `/v1/app/version` return 200.
- Added a Testcontainers integration spec covering role bootstrap, repeated migrations, table ownership, runtime privileges, outbox insert/read, migration metadata and HTTP readiness.
- Added `test:unit` and `test:integration` scripts and documented them.

## What is still not done

- Mobile design system, five-tab shell, golden tests and generated Dart client.
- Identity/tenancy and all product modules.
- Outbox relay/worker, queues and auth email flows.
- CI execution on GitHub and production deployment.
- Resend key rotation after the key was shared in chat.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `apps/server/test/integration/infrastructure.e2e.spec.ts` | New 5-test Testcontainers suite for PostgreSQL/Redis infrastructure and HTTP readiness |
| `apps/server/package.json`, `pnpm-lock.yaml` | Added `@testcontainers/postgresql`, `@testcontainers/redis`, `testcontainers`, and unit/integration scripts |
| `apps/server/README.md` | Documented integration tests, Docker requirement and scripts |
| `README.md` | Updated current status; Docker/migrations/Testcontainers verified |
| `AGENTS.md`, `docs/agent/DECISIONS.md`, `docs/agent/IMPLEMENTATION.md` | Updated current phase/state and linked decisions |

### Infrastructure evidence

- Docker Engine `29.10.2`, Docker Compose `v5.8.1`.
- `docker compose -f infra/docker/compose.yaml up -d` started:
  - `docker-postgres-1` — `postgres:17-alpine`, healthy.
  - `docker-redis-1` — `redis:7-alpine`, healthy.
- PostgreSQL init log shows `CREATE ROLE`, grants and default privileges completed for `reliabilityos_app`.
- Role query confirmed:
  - `reliabilityos_app`: not superuser, cannot create roles/databases, no `BYPASSRLS`, can log in.
  - `reliabilityos_migrator`: owns created tables.
- After migration:
  - `inbox_messages` and `outbox_messages` exist and are owned by `reliabilityos_migrator`.
  - Runtime role has `SELECT, INSERT, UPDATE, DELETE` on both.
  - Runtime `CREATE TABLE` is denied with SQLSTATE `42501`.
  - Runtime read of `drizzle.__drizzle_migrations` is denied with SQLSTATE `42501`.
  - Migrator sees one applied migration.
- Local API against Compose:
  - `/health/ready` returned 200 with `{database: "up", redis: "up"}`.
  - `/v1/app/version` returned 200.
  - Local Windows startup to listen took about 20 seconds; recorded as local measurement, not a production claim.
- Testcontainers integration spec:
  - Starts disposable `postgres:17-alpine` and `redis:7-alpine`.
  - Copies and runs `infra/docker/postgres/init/001-roles.sh` into the Postgres container.
  - Runs Drizzle migrations twice; confirms one migration and two platform tables.
  - Checks owners, runtime grants, role flags, denied DDL and denied `drizzle` schema access.
  - Inserts and deletes an outbox row as the runtime role.
  - Boots the Nest Fastify test app against the containers and confirms `/health/ready` returns 200.
  - Total 5 integration tests passed.

### Dependencies and configuration

- Added dev dependencies `@testcontainers/postgresql 12.2.4`, `@testcontainers/redis 12.2.4`, `testcontainers 12.2.4`.
- pnpm reported ignored build scripts for optional native packages (`cpu-features`, `protobufjs`, `ssh2`); local Docker tests pass without them.
- Local Compose services are still running. The `.env` file remains ignored and contains the current Resend test key.
- No API/OpenAPI change and no mobile/design-system change.

### Design decisions and deviations

- Integration tests run in the normal `pnpm test` suite; therefore a running Docker Engine is now required for full backend tests. `test:unit` remains the fast no-Docker subset; `test:integration` runs the container suite only.
- The integration suite reuses the real Compose role script and Drizzle migration folder instead of duplicating schema/role setup in test code.
- Platform outbox/inbox tables are not RLS-protected yet because they are infrastructure tables and no org-scoped domain tables exist. RLS tests begin with the tenant-owned identity schema.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Compose start | `pnpm infra:up` | PostgreSQL and Redis created, started and healthy |
| Role init | Docker Postgres init log + `psql` queries | Role creation/grants succeeded; runtime role non-privileged |
| Migration | `pnpm --filter @reliabilityos/server db:migrate` | One migration applied successfully |
| Manual API readiness | Start compiled API, `GET /health/ready` | 200; database up, redis up |
| Manual app version | `GET /v1/app/version?...` | 200 |
| Integration tests | `vitest run test/integration/infrastructure.e2e.spec.ts` | 5 passed, 1 file; 74.6 s first run (image pull/startup) |
| Full backend tests | `pnpm --filter @reliabilityos/server test` | 24 passed across 5 files (19 unit/HTTP + 5 integration) |
| Backend format/typecheck/lint/build | server scripts | All pass |
| OpenAPI drift | Generate + hash | No drift |
| Source export | `py tools/sync_spec.py --check` | Pass |
| Seal check | `dart run bin/feature_seal.dart check --root ..\..` | 6 features sealed, no drift |
| Mobile/design/API/seal packages | Existing format/analyze/test | Unchanged in this session; last verified in S-0003 |
| GitHub Actions | Not run locally/remotely | Not verified |

### Not verified

- Mobile design system/shell and generated client.
- Identity/auth and any product behavior.
- CI on GitHub with Testcontainers/Docker.
- Email flows through outbox (provider exists; flows do not).
- Resend delivery beyond provider acceptance.
- Production deployment or scaling.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `server.platform` | `sha256:780ddef0…` | `sha256:5d7c435857f61704112b56329a8e581f8738779c006b376039daab734b8d032f` | Added Testcontainers integration suite and scripts |
| `repo.foundation` | `sha256:1f111560…` | `sha256:c133aa4dba330bb29b0ba54467885a3f9c1ecabac4306bcca308da346d3c4584` | Updated lockfile, README and agent state |
| `api.contracts` | `sha256:0d98a1d8…` | unchanged | No API change |
| `mobile.bootstrap` | `sha256:b220df7e…` | unchanged | No mobile change |
| `design_system.foundation` | `sha256:ba6d7b9c…` | unchanged | No design change |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No tool change |

Session file SHA-256 is stored in `docs/agent/SESSIONS.sha256`.

## Problems and solutions

- **Compose Postgres health wait/log noise** — container became healthy after the first init transaction; no code change needed.
- **Runtime role could not read `drizzle.__drizzle_migrations`** — expected and desirable; the migration schema is not granted to the runtime role. Verification now asserts this denial.
- **Testcontainers optional native packages have ignored build scripts** — no impact on local Docker tests; packages are optional transitive dependencies. Revisit only if a future test requires SSH Docker hosts.
- **First integration run took ~75 s** — mostly container startup/image readiness; subsequent full suite run took ~49 s. Acceptable locally; CI timing will be measured on GitHub.
- **API startup ~20 s on Windows** — still local module-load dominated; no production claim.

## Decisions and open questions

- D-012 updated to reflect verified Docker/migrations.
- Q-001 resolved; Q-002 to Q-007 remain open.
- Resend key rotation remains an owner security action.
- No new ADR required: Testcontainers was already required by the architecture and ADR-0005.

## Next session starts with

1. Build the mobile Stage A design foundation (tokens, Outfit font, glass/solid fallback, severity, shared state views, five-tab shell) and golden/accessibility tests.
2. Select/pin the Dart OpenAPI generator; generate the client from `packages/api_contracts/openapi.yaml`; wire the real version policy gate.
3. After Stage A exit, start Stage B identity/tenancy backend and mobile auth screens.
