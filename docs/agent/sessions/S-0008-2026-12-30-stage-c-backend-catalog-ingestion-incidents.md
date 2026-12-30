# Session S-0008 — Stage C backend: catalog, durable ingestion and incident core

- Date: 2026-12-30
- Phase: Stage C — Catalog, durable ingestion and incident core
- Status: Partial — backend C1/C2 complete and tested; mobile C3 services/incident screens and Drift cache not started
- Starting commit: `3e76a7e`
- Ending state: Stage C backend and regenerated contract/client in working tree; uncommitted
- Features: `server.catalog` (new), `server.integrations` (new), `server.ingestion` (new), `server.alerts` (new), `server.incidents` (new), `server.platform`, `server.tenancy`, `server.identity`, `api.contracts`, `repo.foundation`

## Read this first

The backend now has the catalog, integrations, durable ingestion, alert processing and incident core required for Stage C. Clients, projects, services (archive/dependencies/SLA targets), integrations with one-time/rotatable secrets, generic/Alertmanager/Uptime Kuma webhook adapters, partitioned raw events with dedup and outbox processing, dead-letter replay, alert dedup/ordering/flapping/auto-resolve, and incident actions with idempotency and version checks are implemented and covered by Testcontainers tests.

Stage C is **not complete yet**: the mobile services/incident screens, Drift cache and mobile tests/goldens (C3/C4) are not built. `docs/agent/ROADMAP.md` has the exact resume step. Do not mark Stage C complete until C3/C4 exit criteria and seals pass.

## What we built today

- ROADMAP.md created as the stage status and handoff source of truth.
- Catalog module: clients with SLA targets, projects, services with archive/owner team/links/auto-resolve, directed dependencies, RLS and setup APIs.
- Integrations module: endpoint id + hashed secret shown once and rotatable, default service/severity, generic/Alertmanager/Uptime Kuma adapters, test event.
- Ingestion module: partitioned raw_events, event_receipts dedup, transactional outbox `raw_event.process`, worker handler, 202-after-commit, content/nesting limits, malformed handling, rate limiting with Redis fail-open, dead-letter list/replay.
- Alerts module: dedup, provider timestamp ordering, occurrences, flapping, test events without incidents, auto-resolve, incident-alert read APIs and series.
- Incidents module: state machine, append-only timeline, responders, actions (declare/ack/assign/severity/note/merge/resolve/reopen), read APIs, idempotency keys, If-Match version checks (409 with current state), cursor pagination, service/client read views composed from catalog.
- OpenAPI and Dart client regenerated with Stage C operations (20 -> 56 operations).
- 7 Stage C Testcontainers integration tests; backend total 46 tests across 8 files.

## What is still not done

- Stage C mobile C3: services list/detail/client targets (M33–M35), incident list/filters/detail/timeline/responders/alerts/alert detail (M13–M22), incident actions (M23–M28), Drift cache with cache age and organisation isolation, ARB strings, states, tests/goldens.
- Mobile remains on Stage A/B app: Stage C screens are not wired; no on-call/notification health/insights/reviews/fake paging.
- HMAC signing for webhooks (bearer secret only); Alertmanager/Uptime Kuma signature verification; escalation policy linkage/paging (Stage D).
- Emulator/device/iOS checks, remote GitHub Actions, live provider webhook/delivery verification.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `docs/agent/ROADMAP.md` | New stage status/checklist/handoff source of truth (Stage C Partial) |
| `docs/adr/0012-stage-c-backend-catalog-ingestion-incident-core.md` | New Stage C backend decision record |
| `apps/server/src/modules/catalog/*` | Catalog schema/domain/repository/service/DTO/controller/module |
| `apps/server/src/modules/integrations/*` | Integration schema/domain adapters/service/DTO/controller/module |
| `apps/server/src/modules/ingestion/*` | Ingestion schema/repository/processor/rate limit/service/DTO/controllers/module/constants |
| `apps/server/src/modules/alerts/*` | Alert schema/domain/repository/service/DTO/controller/module |
| `apps/server/src/modules/incidents/*` | Incident schema/domain/repository/service/DTO/controllers/module |
| `apps/server/src/platform/idempotency/*` | RLS idempotency table service + global module |
| `apps/server/src/platform/database/schema/idempotency.schema.ts` | `idempotency_keys` schema |
| `apps/server/src/platform/domain/{severity,normalized-alert}.ts` | Shared pure domain types and webhook parse error |
| `apps/server/src/platform/outbox/outbox*.ts` | Generic topic handler registry, dead-letter callback, OutboxHandlerError |
| `apps/server/src/platform/security/{auth-context,current-auth.decorator}.ts` | Shared auth context/decorator for new modules |
| `apps/server/src/platform/config/config.ts` | Incident reopen, flapping and ingest rate-limit settings |
| `apps/server/src/app/app.module.ts` | Registers Idempotency, Catalog, Integrations, Incidents, Alerts, Ingestion |
| `apps/server/src/modules/tenancy/*` | Added catalog/integrations/ingestion permissions + requirePermission |
| `apps/server/src/modules/identity/application/auth.service.ts` | Added public user summary lookup |
| `apps/server/drizzle/0003_condemned_timeslip.sql` | 15 tables, RLS policies, partitioned raw_events + default partition, integration lookup function, timeline append-only trigger |
| `apps/server/drizzle/meta/0003_snapshot.json` | Drizzle snapshot |
| `apps/server/test/integration/stage-c.e2e.spec.ts` | 7 Stage C integration tests |
| `apps/server/test/integration/infrastructure.e2e.spec.ts` | Updated migration/table counts, RLS table list and raw_events partition check |
| `docs/agent/features/server.{catalog,integrations,ingestion,alerts,incidents}.yaml` | New feature manifests |
| `packages/api_contracts/*` | Regenerated OpenAPI + Dart client for Stage C operations |
| `docs/agent/{DECISIONS,IMPLEMENTATION,SESSIONS}.md`, `SESSIONS.sha256`, `SEALS_CHANGELOG.md`, `docs/agent/seals/*`, `AGENTS.md`, `README.md`, `apps/server/README.md` | Status/decisions/seals/docs |

### Behavior and contracts

- OpenAPI operations: 20 -> 56 (36 added). Client regenerated with pinned OpenAPI Generator 7.29.0 (`dart-dio`); drift hashes verified after regeneration (OpenAPI `2E87DE3B...`, Dart client tree `E6B2CB57...`).
- Catalog: `GET/POST/PATCH clients`, `POST projects`, `POST/PATCH services`, `POST services/:id/archive`, `PUT services/:id/dependencies`; read `GET services`, `GET services/:id`, `GET clients/:id`. Services archive (`archived_at`); dependencies flat directed edges (cycles allowed, self-dependency 409). All catalog tables forced RLS.
- Integrations: secret `int_<random>` hashed SHA-256, shown once on create/rotate; list never returns secret; endpoint lookup through `integration_lookup_by_endpoint` SECURITY DEFINER fixed search_path; auth = bearer endpoint secret (HMAC deferred).
- Ingestion: `POST /v1/ingest/{integrationId}` public; JSON only, nesting depth <=16, malformed returns 400 `malformed_event`; event receipt unique on integration+event hash and increments count for duplicates; one transaction inserts receipt + raw_event + outbox `raw_event.process` then returns 202. Outbox worker handler processes normalized alerts; raw_events state pending/processed/dead_lettered; retryable failures use outbox backoff, dead-letter callback marks raw event; dead-letter list/replay endpoints require `ingestion.manage`; replay resets state and enqueues new outbox row. Redis rate limiter fails open to storage with local cap, 503 when limited.
- Alerts: unique `(integration_id, dedup_key)`; provider timestamp ordering ignores older events; occurrences table; flapping when transitions exceed config threshold within window; test events `is_test` never create incidents; resolved alerts auto-resolve incident when service `auto_resolve=true` and all linked alerts resolved; reopen recent resolved incident within config window (`INCIDENT_REOPEN_WINDOW_MINUTES=30` default).
- Incidents: unique number per org via locked counter; partial unique open incident index on `(org_id, integration_id, dedup_key)`; versions increment on actions; `Idempotency-Key` validated 8-128 safe chars and required for declare/actions/responder; `If-Match` version required; stale -> 409 `version_conflict` with `details.current`; idempotency key reused with different request hash -> 409 `idempotency_conflict`; acknowledge idempotent when already acknowledged; resolve/reopen transitions enforced; merge marks duplicate `merged_into_incident_id`/resolved and appends timeline events; timeline append-only trigger; responders require active org member; no paging fields and declare rejects `pageOnCall=true` with 400 `paging_unavailable`.
- Read APIs return incident summaries with server-side SLA target clocks; service list summary counts (no sparkline trend yet); service detail dependencies and `escalationPolicy: null`; client detail targets/targetsMet/month counts with `report: null` until Stage E.

### Dependencies and configuration

- No new packages; lock files unchanged.
- New env vars: `INCIDENT_REOPEN_WINDOW_MINUTES` (30), `ALERT_FLAPPING_TRANSITIONS` (4), `ALERT_FLAPPING_WINDOW_MINUTES` (15), `INGEST_RATE_LIMIT_PER_MINUTE` (600).
- Migration count 4; public tables 28 (including partitioned raw_events + default partition).

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Repo state | git status/log, seals, docker ps | Clean at `3e76a7e`; 11 seals before changes; Postgres/Redis healthy |
| Format | `pnpm --filter @reliabilityos/server format` + check | Pass |
| Typecheck/lint/build | server scripts | Pass |
| Backend tests | `pnpm --filter @reliabilityos/server test` | 46 passed across 8 files |
| Stage C integration | `vitest run test/integration/stage-c.e2e.spec.ts` | 7 passed |
| Local migration | `db:migrate` | Applied `0003_condemned_timeslip` (4th migration) |
| OpenAPI drift | regenerate + SHA-256 compare | No drift (`2E87DE3B...`) |
| Dart client drift | `pnpm api:dart:generate` + lib tree hash | No drift (`E6B2CB57...`) |
| API contracts | format/analyze/test | Pass; 2 tests |
| Mobile | `flutter analyze`, `flutter test` | Pass; 54 tests (existing; Stage C mobile not built) |
| Design system | unchanged | 6 tests pass from prior session |
| Source export | `py tools/sync_spec.py --check` | OK |
| Feature seals | reseal affected + check | 16 features sealed; no drift |

### Not verified

- Stage C mobile screens/cache/tests/goldens (not built — next session).
- HMAC webhook signing and provider callback/webhook delivery.
- Device/emulator/iOS UI, Stage D/E/F, remote GitHub Actions.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `api.contracts` | `sha256:396fc58a…` | `sha256:aed6c7a81da7f0c08ae9ced581fd1e9856922569ff36ac4ea3d213e0162771ee` | Stage C contract/client regeneration |
| `repo.foundation` | `sha256:af59b742…` | `sha256:4f618260e5cd6c323d5b81286c398b553acefa2f9a64cc469ff4c40fbe7a64ea` | AGENTS/README status updates |
| `server.alerts` | none | `sha256:0ac48488a6d401ff0821d062e21c9e9c883a46fdf7d103b145f3826bb35eb219` | New alerts feature |
| `server.catalog` | none | `sha256:e84357cbbe4606b0e2524de0563bd0046115009c2d0ee253c27a2812c3e56062` | New catalog feature |
| `server.identity` | `sha256:4a05999c…` | `sha256:09214fa367a766aa47d651f08b734d43bfdd1b5fa4977b8d0b05490ad67eee92` | User summary lookup |
| `server.incidents` | none | `sha256:30e14b5eb6af4937b5197b47b953f0e79d49c7cdc0495a7ac8ad6cb97075ce7d` | New incidents feature + Stage C tests |
| `server.ingestion` | none | `sha256:150df9b780f5863c30a26531db63af0236d590c0233daba7b2c2035766a282f4` | New ingestion feature |
| `server.integrations` | none | `sha256:11e4b2d3c23b0bfed5d770f7b118e50fc2d89a000e0dd3918554365318ae964e` | New integrations feature |
| `server.platform` | `sha256:e55052d9…` | `sha256:0d53e18d682bd95c8cfc0914d5ae19dff2ab2471bcf2179cc831650a2085cbc9` | Idempotency/outbox/config/migration/tests |
| `server.tenancy` | `sha256:2b44da05…` | `sha256:5d7d4e47e6beb359d218f6cb9182e6be934d3a4d095541ae3488ace770094cb7` | New permissions and requirePermission |
| Unchanged features | — | `design_system.foundation`, `mobile.auth`, `mobile.bootstrap`, `mobile.system.version_gate`, `server.audit`, `tooling.feature_seal` | No changes |

- Session file SHA-256 recorded in `docs/agent/SESSIONS.sha256`.

## Problems and solutions

- Normalized alerts stored in `raw_events.normalized` JSON came back from PostgreSQL with date fields as ISO strings, causing `providerAt.getTime is not a function` on the second event; fixed by rehydrating `startedAt`/`endedAt` in `IngestionRepository.mapRawEvent`.
- Stage C integration test queried `severity=SEV1` after changing the incident to SEV2; fixed test to filter `SEV2`.
- Redis-outage test exceeded Vitest's 5s default timeout; increased that test timeout to 30s while keeping the fail-open assertion.
- Lint flagged unnecessary type assertions, async methods without await, untyped `stringArray` values and `only-throw-error` for `VersionConflict`; fixed (made VersionConflict extend Error and made DTO builders synchronous).
- Legacy `patch` of `docs/agent/IMPLEMENTATION.md` path/format handled; no rewrite of closed sessions.

## Decisions and open questions

- ADR-0012 accepted; D-019 added.
- Q-002/Q-003/Q-004/Q-005/Q-006/Q-007/Q-008 remain open; Q-005 keeps Drift cache strategy pluggable without SQLCipher for C3.
- Stage C remains Partial; not marked Complete per ROADMAP mandatory rule.

## Next session starts with

1. Read `docs/agent/ROADMAP.md` "Resume here" and implement Stage C mobile C3 using the regenerated client.
2. Build `apps/mobile/lib/features/catalog` and `apps/mobile/lib/features/incidents` (domain/application/data/presentation), Drift cache with age/organisation isolation, ARB strings, screens M13–M28/M33–M35, no on-call/notification health/insights/reviews/fake paging.
3. Add mobile unit/widget/golden tests, run all checks, update manifests/seals/IMPLEMENTATION/ROADMAP and write S-0009; only then mark Stage C Complete.

## Addendum (S-0009, 2026-12-30)

- Correction: the S-0008 working-tree changes were committed as `d17e164` (Implement Stage C backend catalog, ingestion and incident core). S-0009 started from a clean tree at `d17e164`; status lines in ROADMAP/IMPLEMENTATION written before that commit were corrected in S-0009. No original S-0008 content was rewritten.

