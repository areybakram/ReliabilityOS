# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-30 (session `S-0009`)

## Plain-English status

- **Stages A, B and C are complete.** Stage C includes the backend catalog/integrations/ingestion/alerts/incident core and the mobile catalog (`services`, service detail, client targets) and incidents (`incidents`, filters, detail, timeline, responders, linked alerts, alert detail, declare/ack/assign/severity/note/merge/resolve/reopen/responder) features with org-scoped Drift cache, visible cache age and offline acknowledgement queue. Stage D is next but not started; read `docs/agent/ROADMAP.md` and do not start it until assigned.
- Stage B backend identity/tenancy and mobile auth remain complete from S-0007; Stage C backend from S-0008 (committed at `d17e164`, with S-0008 addendum correction).
- Stage C backend provides:
  - Catalog: clients with SLA targets per severity, projects, services (archive instead of delete, owner team, links, auto-resolve setting), directed service dependencies (cycles allowed, flat edges), setup/admin APIs and RLS on every catalog table.
  - Integrations: endpoint id, one-time/rotatable hashed secret, default service/severity, list/create/rotate APIs, test event.
  - Adapters: generic webhook, Prometheus Alertmanager, Uptime Kuma (pure server-side parsing; bearer secret only, no HMAC signing yet).
  - Ingestion: monthly RANGE-partitioned `raw_events`, `event_receipts` dedup/count, transactional outbox row `raw_event.process`, 202-after-commit, content-type/1MB body/nesting limits, malformed event rejection, outbox worker processing, dead letters list/replay, Redis outage fail-open to storage with local cap.
  - Alerts: dedup by integration+dedup key, provider timestamp ordering, occurrence series, flapping detection, test events never create incidents, auto-resolve via per-service setting when all linked alerts resolved, incident-alert read APIs and alert series.
  - Incidents: state machine (triggered/investigating/monitoring/resolved), versioning, append-only timeline (DB trigger), responders, actions (declare, acknowledge, assign, severity, note, merge, resolve, reopen), cursor-paginated list/filter options/detail/timeline/responders, `Idempotency-Key` with advisory-locked `idempotency_keys`, `If-Match` version checks returning 409 with current state, `pageOnCall=false` only (no fake paging), service/client read composition.
- Stage C mobile (S-0009) provides:
  - `mobile.core`: injectable clock, `ApiFailure` mapping, shared severity/status domain, Drift `AppDatabase` with pluggable `QueryExecutor`, org-scoped `DocumentCache`, `PendingAckStore` and `AppCacheCleaner`.
  - `mobile.catalog`: services list (`GET /services` with q/clientId/openIncident/critical/archived/cursor/limit and summary counts), service detail (`GET /services/{id}`, links/dependencies/open incidents, honest null escalation policy), client detail (`GET /clients/{id}`, targets/targetsMet/incidentsByMonth, honest null report), client filter choices (`GET /clients`), cache age and refresh.
  - `mobile.incidents`: incident list (`GET /incidents` with status/severity/serviceId/clientId/q/cursor/limit), filter sheet (`GET /incidents/filter-options`), detail (`GET /incidents/{id}` with server target clocks), timeline (`GET /timeline`), responders (`GET /responders`), linked alerts (`GET /alerts`), alert detail (`GET /alerts/{alertId}` with occurrences), alert series (`GET /alert-series`), declare (`POST /incidents`, `pageOnCall:false`), acknowledge, assign, severity, add note, merge, resolve, reopen, responder upsert. Mutations send `If-Match` + reused `Idempotency-Key`; 409 `version_conflict` maps `details.current`, refetches and reconciles; acknowledgement shows "Confirming..." until server confirms.
  - Offline acknowledgement queue: only acknowledgement may queue offline (Drift pending store per org+user+incident with version/key); pending work blocks org switch and sign-out via `PendingActionGuard`; queued retry reuses key/version; cleared on success/conflict/forbidden/not-found and on org switch/logout/session expiry/access removal via composite cleaner; other incident actions require connectivity.
  - Observers get no action dock; no paging/on-call/notification health/insights/reviews/fake charts or escalation timers. Resolve/reopen send optional `NoteOnlyRequest` body (backend controller/OpenAPI/client updated for S-0009).
  - Tests/goldens: 101 non-golden mobile tests and 3 golden tests pass; Stage C services and incident detail goldens added.
- Migration `0003_condemned_timeslip.sql` (4th migration) adds Stage C tables, forced RLS, partitioned raw events, integration lookup `SECURITY DEFINER` function and timeline append-only trigger. It is applied to local Compose DB and Testcontainers tests.
- OpenAPI contract and generated Dart client regenerated with 36 Stage C operations (20 -> 56 operations) plus optional `NoteOnlyRequest` bodies on resolve/reopen in S-0009.
- Messaging scope unchanged: push-only paging (Stage D), Resend transactional email via outbox, WhatsApp/SMS/voice/Slack deferred.
- Open questions Q-002/Q-003/Q-004/Q-005/Q-006/Q-007/Q-008 remain open. Q-005 keeps Drift without SQLCipher; cache executor is pluggable for later encryption.

## Stage C mobile completed in S-0009

### C3 Mobile catalog and incident core

- New features: `mobile.core` (`apps/mobile/lib/core`), `mobile.catalog` (`lib/features/catalog`), `mobile.incidents` (`lib/features/incidents`).
- App wiring: `AuthenticatedShell` feeds real Incidents and Services tabs into the existing `AppShell`; nested authenticated GoRoutes for `/app/incidents/:id`, `/app/incidents/:id/alerts/:alertId`, `/app/services/:id`, `/app/clients/:id`, `/app/declare-incident`; redirect keeps `/app/...`; bootstrap wires Drift cache/repositories/clocks/guard/cleaner. Auth/session/org-switch/version gate preserved.
- Drift cache: `AppDatabase(QueryExecutor)` / `AppDatabase.open(executor: ...)` keeps executor pluggable; tables `cached_documents` (org_id + cache key, payload JSON, fetched/server times) and `pending_acknowledgements` (org_id, user_id, incident_id, version, key, created_at). No SQLCipher while Q-005 is open.
- Contract fix: `server.incidents` controller exposes optional `NoteOnlyRequest` body for resolve/reopen; OpenAPI and Dart client regenerated (pinned OpenAPI Generator 7.29.0, `dart-dio`). Direct dependencies promoted at already-locked versions: `path_provider 2.1.7`, `built_collection 5.1.2`.

### C4 Tests, contract, docs

- Server format/typecheck/lint/build: pass; server tests 46 passed (8 files).
- OpenAPI regeneration drift hash match (`8A3E8151...`); Dart client regeneration tree hash match (`B73FE288...`).
- API contracts format/analyze/test: pass (2 tests).
- Design system format/analyze/test: pass (5 tests).
- Mobile format/analyze: pass; `flutter test --exclude-tags golden`: 101 passed; `flutter test --tags golden`: 3 passed (shell + Stage C services + Stage C incident detail).
- `py tools/sync_spec.py --check`: pass.
- Feature seals: 19 features sealed, no drift. New seals: `mobile.core`, `mobile.catalog`, `mobile.incidents`. Resealed: `api.contracts`, `mobile.auth`, `mobile.bootstrap`, `server.incidents`, `repo.foundation`.
- Docs updated: ADR-0013 (D-020), AGENTS, README, apps/mobile README, IMPLEMENTATION, ROADMAP, SESSIONS, S-0008 addendum, S-0009.

## Feature seals

All 19 features sealed with no drift: `api.contracts`, `design_system.foundation`, `mobile.auth`, `mobile.bootstrap`, `mobile.catalog`, `mobile.core`, `mobile.incidents`, `mobile.system.version_gate`, `repo.foundation`, `server.alerts`, `server.audit`, `server.catalog`, `server.identity`, `server.incidents`, `server.ingestion`, `server.integrations`, `server.platform`, `server.tenancy`, `tooling.feature_seal`.

## Verification (S-0009)

| Check | Actual result |
| --- | --- |
| Start state | Clean at `d17e164`; postgres/redis healthy; 16 seals OK |
| Server format/typecheck/lint/build | Pass |
| Server tests | 46 passed across 8 files |
| OpenAPI/client drift | Regeneration hashes matched; no additional drift |
| API contracts | format/analyze pass; 2 tests pass |
| Design system | format/analyze pass; 5 tests pass |
| Mobile | format/analyze pass; 101 non-golden tests + 3 goldens pass |
| Source export | `py tools/sync_spec.py --check` OK |
| Feature seals | 19 features sealed; no drift |

### Not done / not verified

- Device/emulator/iOS UI, live backend UI smoke and GitHub Actions.
- Stage D on-call/escalation/paging/push notifications; Stage E overview/insights/reviews/reports; notification health/profile later slices.
- HMAC webhook signing (bearer secret only); live provider webhook/delivery verification.
- Q-002/Q-003/Q-004/Q-005/Q-006/Q-007/Q-008 remain open; Q-005 keeps Drift cache without SQLCipher (executor pluggable).

## Next steps

1. Follow `docs/agent/ROADMAP.md` "Resume here": Stage D is not started; wait for explicit assignment before building on-call/escalation/paging/push.
2. Start by reading AGENTS.md, ROADMAP.md, IMPLEMENTATION.md and S-0009; run `feature_seal check` before editing.
