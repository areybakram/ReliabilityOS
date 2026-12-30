# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-30 (session `S-0008`)

## Plain-English status

- **Stage A and Stage B are complete. Stage C is partial: backend C1/C2 is complete; mobile C3 services/incident screens and Drift cache are not built yet.** Do not mark Stage C complete until C3/C4 exit criteria, tests and seals pass. Exact resume step is in `docs/agent/ROADMAP.md`.
- Stage B backend identity/tenancy and mobile auth remain complete from S-0007 (37/39 tests there plus Stage C now total 46 backend tests).
- Stage C backend now provides:
  - Catalog: clients with SLA targets per severity, projects, services (archive instead of delete, owner team, links, auto-resolve setting), directed service dependencies (cycles allowed, flat edges), setup/admin APIs and RLS on every catalog table.
  - Integrations: endpoint id, one-time/rotatable hashed secret, default service/severity, list/create/rotate APIs, test event.
  - Adapters: generic webhook, Prometheus Alertmanager, Uptime Kuma (pure server-side parsing; bearer secret only, no HMAC signing yet).
  - Ingestion: monthly RANGE-partitioned `raw_events`, `event_receipts` dedup/count, transactional outbox row `raw_event.process`, 202-after-commit, content-type/1MB body/nesting limits, malformed event rejection, outbox worker processing, dead letters list/replay, Redis outage fail-open to storage with local cap.
  - Alerts: dedup by integration+dedup key, provider timestamp ordering, occurrence series, flapping detection, test events never create incidents, auto-resolve via per-service setting when all linked alerts resolved, incident-alert read APIs and alert series.
  - Incidents: state machine (triggered/investigating/monitoring/resolved), versioning, append-only timeline (DB trigger), responders, actions (declare, acknowledge, assign, severity, note, merge, resolve, reopen), cursor-paginated list/filter options/detail/timeline/responders, `Idempotency-Key` with advisory-locked `idempotency_keys`, `If-Match` version checks returning 409 with current state, `pageOnCall=false` only (no fake paging), service/client read composition.
- Migration `0003_condemned_timeslip.sql` (4th migration) adds Stage C tables, forced RLS, partitioned raw events, integration lookup `SECURITY DEFINER` function and timeline append-only trigger. It is applied to local Compose DB and Testcontainers tests. Backend tests: 46 passed across 8 files.
- OpenAPI contract and generated Dart client regenerated with 36 new Stage C operations (20 -> 56 operations). Mobile currently still uses only Stage A/B operations; Stage C mobile is next.
- Eleven existing feature seals from Stage B plus five new Stage C backend features will be sealed in S-0008 (`server.catalog`, `server.integrations`, `server.ingestion`, `server.alerts`, `server.incidents`).
- Messaging scope unchanged: push-only paging (Stage D), Resend transactional email via outbox, WhatsApp/SMS/voice/Slack deferred.

## Stage C backend completed in S-0008

### C1 Catalog, integrations and durable ingestion

- Modules: `catalog`, `integrations`, `ingestion`; platform additions: `IdempotencyModule`, generic outbox topic handler registry with dead-letter callbacks, severity/normalized-alert shared pure domain types, config values for reopen window/flapping/ingest rate limit.
- Catalog APIs: `GET/POST /v1/orgs/{orgId}/clients`, `PATCH /clients/{clientId}`, `POST /projects`, `POST/PATCH /services`, `POST /services/{serviceId}/archive`, `PUT /services/{serviceId}/dependencies`.
- Policy: catalog manage/integration manage/ingest manage permissions added for owner/admin; read APIs require `service.view`/`incident.view`.
- Ingestion APIs: `POST /v1/ingest/{integrationId}` (public, bearer secret), `POST /v1/orgs/{orgId}/integrations/{integrationId}/test`, `GET /v1/orgs/{orgId}/ingestion/dead-letters`, `POST /v1/orgs/{orgId}/ingestion/dead-letters/{rawEventId}/replay`.
- `raw_events` is partitioned by month with a default partition; `event_receipts` enforces unique integration+event hash; duplicate deliveries increment receipt count only. Processing runs through the outbox worker (`raw_event.process`), with retry backoff and dead-letter callbacks; replay re-enqueues.
- Redis rate limiting fails open to storage with a local cap and returns 503 when limited; MIME type must be JSON, nesting depth <=16, malformed payloads return 400 `malformed_event` and are not stored.

### C2 Alerts and incident core

- Alerts module tables: `alerts`, `alert_occurrences`, `incident_alerts` (all forced RLS). Alert processing dedups on `(integration_id, dedup_key)`, respects provider timestamps (`startedAt`/`endedAt`), records occurrence series, marks flapping after configured transitions in window, skips incidents for `is_test`, and triggers incident auto-resolve only when service setting is on and all linked alerts are resolved.
- Incidents module tables: `incidents`, `incident_counters`, `incident_timeline_events` (append-only trigger), `incident_responders` (all forced RLS). Unique open incident index on `(org_id, integration_id, dedup_key)`; reopen of recent resolved incident within configured window; declare requires `pageOnCall=false`.
- Incident APIs: list (cursor/filter/q/status/severity/service/client), filter options, detail (SLA target clocks computed server-side), timeline (cursor), responders, actions with `Idempotency-Key` + `If-Match`, responder upsert, read views `GET /services`, `GET /services/{serviceId}`, `GET /clients/{clientId}`.
- Concurrency/idempotency: `IdempotencyService` uses `pg_advisory_xact_lock` on org+scope+key and stores responses in `idempotency_keys`; same key+hash returns stored response, different hash -> 409 `idempotency_conflict`; stale incident version -> 409 `version_conflict` with `details.current`; concurrent severity action test yields [200, 409].
- No on-call/escalation/paging fields exist in Stage C; incident detail omits paging, responders view omits page attempts, service detail returns `escalationPolicy: null`, client detail `report: null` until later stages.

### Contract/client

- OpenAPI regenerated (56 operations total) and Dart client regenerated with OpenAPI Generator 7.29.0 (`dart-dio`).

## Stage B completed in S-0007 (summary)

- Backend: registration/login/MFA/refresh/logout/me/sessions, invitations, forgot/reset password, env link bases, outbox email worker (Resend), login/forgot rate limits, append-only audit logs, forced RLS on organisations/memberships/invitations/audit_logs.
- Mobile: auth feature (sign-in, MFA/recovery, forgot/reset, accept invitation, org switch, secure refresh token, in-memory access token, single-flight refresh, interceptors, session-expired/access-removed, org cache cleaner) and ARB strings; no phone verification (deferred).

## Verification (S-0008)

| Check | Actual result |
| --- | --- |
| Docker/Compose | PostgreSQL/Redis containers healthy at start |
| Local migration | `db:migrate` applied `0003_condemned_timeslip` (4 migrations) |
| Backend format/typecheck/lint | Prettier, tsc, eslint pass |
| Backend tests | 46 passed across 8 files; Stage C file 7 passed |
| Stage C integration coverage | catalog/permissions/cross-tenant, integrations/validation/test-event, generic/Alertmanager/Uptime Kuma ingestion + dedup/resolve/auto-resolve, flapping/ordering, incident actions/version/idempotency/merge, concurrency/append-only timeline, dead-letter replay/Redis outage |
| Backend build | Pass |
| OpenAPI/client regeneration | Regenerated from backend DTOs; drift checked in session S-0008 |
| API contracts | Format/analyze pass; 2 tests pass |
| Mobile | `flutter analyze` pass; 54 tests pass (existing auth/app/golden; unchanged) |
| Design system | 6 tests pass (unchanged) |
| GitHub Actions | Not run |

### Not done / not verified

- Stage C mobile C3 (all services/incident screens, Drift cache, ARB, tests/goldens) — next session.
- HMAC request signing for webhook adapters (bearer secret only).
- OpenAPI drift hash verification and feature seal reseal after this session's doc edits — run before closing session.
- Emulator/device/iOS checks, push/on-call Stage D, insights/reviews/reports Stage E, release hardening Stage F.
- Q-002/Q-003/Q-004/Q-005/Q-006/Q-007/Q-008 remain open; Q-005 keeps Drift cache without SQLCipher for now.

## Feature seals

Existing: `repo.foundation`, `api.contracts`, `design_system.foundation`, `tooling.feature_seal`, `server.platform`, `server.tenancy`, `server.identity`, `server.audit`, `mobile.bootstrap`, `mobile.system.version_gate`, `mobile.auth`.

New in S-0008 (pending reseal): `server.catalog`, `server.integrations`, `server.ingestion`, `server.alerts`, `server.incidents`.

## Next steps

1. Follow `docs/agent/ROADMAP.md` "Resume here": implement Stage C mobile C3 against generated endpoints with Drift cache + organisation isolation, no on-call/insights/reviews/fake paging.
2. Run full mobile/design/contract checks, update ARB/goldens, manifests/seals, IMPLEMENTATION, ROADMAP and session S-0009 to mark Stage C Complete only when exit criteria pass.
