# ReliabilityOS Roadmap and Handoff

This file is the single source for stage status and session-to-session continuity. It must be updated at the start of every session and before the end of every session (or before the context/window is nearly exhausted).

- Last updated: 2026-12-30
- Last completed stage: Stage B — Identity and tenancy + mobile auth (phone verification deferred)
- Last completed session: `S-0008` (`docs/agent/sessions/S-0008-2026-12-30-stage-c-backend-catalog-ingestion-incidents.md`)
- Last commit: `3e76a7e` (Stage C changes are uncommitted; do not commit unless asked)
- Active stage: Stage C — Catalog, durable ingestion and incident core (Partial: backend C1/C2 complete; mobile C3 pending)

## Stage status

| Stage | Description | Status |
| --- | --- | --- |
| Stage A | Backend platform + mobile foundation | Complete |
| Stage B | Identity and tenancy + mobile auth | Complete (phone verification deferred) |
| Stage C | Catalog, durable ingestion and incident core | Partial (backend C1/C2 complete; mobile C3 pending) |
| Stage D | On-call, escalation, paging and push notifications | Not started |
| Stage E | Overview, insights, reviews and reports | Not started |
| Stage F | Hardening, scale and release | Not started |

## Stage C detailed checklist

### C1 — Backend catalog and durable ingestion

- [x] Clients, projects, and services with archive-instead-of-delete for services with history.
- [x] Service dependencies (directed edges, cycles safe) and service links (repo/dashboard/runbook); owner team field; client SLA targets per severity.
- [x] Forced RLS on all tenant-owned catalog tables; setup/admin APIs plus mobile read APIs.
- [x] Integrations: per-integration endpoint/secret (secret shown once and rotatable), default service mapping, test event.
- [x] Adapters: generic webhook, Prometheus Alertmanager, Uptime Kuma (bearer secret; HMAC signing not implemented yet).
- [x] Durable ingestion: partitioned `raw_events`, `event_receipts` deduplication, transactional outbox row, outbox worker handler, size/content/nesting limits, malformed-event rejection, dead letters and replay.
- [x] Preserve 202-after-commit and Redis-outage behaviour (verified by integration test).
- [x] Permission checks, cross-tenant RLS tests and Testcontainers coverage.

### C2 — Backend alerts and incidents

- [x] Alert deduplication, provider timestamp ordering, auto-resolve, flapping protection.
- [x] Incident state machine (triggered/investigating/monitoring/resolved), timestamps, versioning, append-only timeline, responders/roles.
- [x] Actions: declare, acknowledge, assign, severity change, add note, merge, resolve, reopen.
- [x] Read APIs: cursor-paginated list with filters, filter options, detail, timeline, responders, linked alerts, alert detail, alert series, services/client read views.
- [x] Incident version checks (`If-Match`) and idempotency keys (`Idempotency-Key`); 409 with current state on version conflict.
- [x] Permission checks, cross-tenant RLS tests, concurrency tests.
- [x] No on-call schedules, escalation timers or paging; declare accepts `pageOnCall=false` only and rejects true with `paging_unavailable`.

### C3 — Mobile catalog and incident core (NEXT SESSION)

- [ ] Services list, service detail, client targets (M33–M35).
- [ ] Incident list, filters, detail, timeline, responders, linked alerts, alert detail (M13–M22).
- [ ] Core incident actions: declare, acknowledge, assign, severity change, add note, merge, resolve, reopen (M23–M28 as applicable).
- [ ] Real generated endpoints; Drift cache with cache age and organisation isolation (no SQLCipher dependency while Q-005 is open).
- [ ] Do not build on-call, notification health, insights or reviews.
- [ ] Do not show fake paging fields or page attempts; mark those pending Stage D.
- [ ] All strings in ARB; loading/empty/error/offline/forbidden states; tests and goldens where appropriate.

### C4 — Tests, contract and docs

- [x] Backend DTOs -> regenerate OpenAPI -> regenerate Dart client (done for all Stage C backend operations).
- [x] Backend formatting, typecheck, lint, build, all tests (46 passed), OpenAPI/client drift checks.
- [ ] Mobile implementation + mobile tests/goldens for C3, then full mobile/design/contract checks.
- [ ] Full feature seals after C3; update session/IMPLEMENTATION/ROADMAP for completion.
- [ ] Exit criteria: cross-tenant tests pass, concurrency tests pass, Redis-down ingestion still commits events, no fake paging/on-call surfaces, mobile catalog/incident screens use real endpoints and Drift cache.

## Current handoff

- Resume here: **Start Stage C mobile C3 only** (`apps/mobile/lib/features/catalog` and `apps/mobile/lib/features/incidents` plus app wiring/router/ARB/Drift cache). Backend C1/C2 is complete and tested; do not rebuild it.
- Backend API available to mobile (generated client regenerated):
  - Catalog: `listClients`, `createClient`, `updateClient`, `createProject`, `createService`, `updateService`, `archiveService`, `setServiceDependencies`; reads: `listServices` (`GET /v1/orgs/{orgId}/services`), `getService` (`GET /v1/orgs/{orgId}/services/{serviceId}`), `getClient` (`GET /v1/orgs/{orgId}/clients/{clientId}`).
  - Incidents: `listIncidents`, `createIncident` (`pageOnCall` must be false), `getIncidentFilterOptions`, `getIncident`, `listIncidentTimeline`, `getIncidentResponders`, `acknowledgeIncident`, `assignIncident`, `changeIncidentSeverity`, `addIncidentNote`, `mergeDuplicateIncident`, `resolveIncident`, `reopenIncident`, `upsertIncidentResponder`.
  - Alerts: `listIncidentAlerts`, `getIncidentAlert`, `getIncidentAlertSeries`.
  - Ingestion/integrations are admin/worker only; no mobile screens needed in C3.
  - Incident actions require `Idempotency-Key` (8–128 safe chars) and `If-Match` incident version; retry same key; 409 `version_conflict` returns `details.current`; 403 `access_removed` uses auth flow.
- Remaining tasks: all unchecked C3 and C4 items above. After C3, run full mobile/design/contract/server checks, update ARB/goldens, update feature manifests/seals, `IMPLEMENTATION.md`, this ROADMAP, and write S-0009.
- Known backend limitations to keep documented: no HMAC request signing (bearer secret only); no incident alert merge/transfer of links beyond incident_alerts table; service/client read `report` is null and escalationPolicy is null until later stages; no paging fields; no on-call.
- Blockers: Q-002 (Insights/Reviews scope), Q-003 (design additions), Q-005 (SQLCipher not approved; keep Drift cache executor pluggable), Q-004/Q-008 (deep links/platform identifiers). No technical blocker for C3.
- Last session: `S-0008` (`docs/agent/sessions/S-0008-2026-12-30-stage-c-backend-catalog-ingestion-incidents.md`, SHA-256 `869dc35ff66d3f1406d46042825b989c0758cf2e2f4033d60f833cbab8e37445`, recorded in `docs/agent/SESSIONS.sha256`).
- Commit: `3e76a7e` (working tree has uncommitted Stage C changes).

## Mandatory handoff rule

1. At the start of every session, read `docs/agent/ROADMAP.md`, `docs/agent/IMPLEMENTATION.md` and the newest session file in `docs/agent/sessions/`, plus `AGENTS.md`, `DECISIONS.md` and `OPEN_QUESTIONS.md`.
2. At the end of every session — or before the context/window is nearly exhausted — update this stage table, mark finished stages `Complete`, mark partial stages `Partial`, write the exact next task under "Resume here", and link the new session file and its SHA-256 hash.
3. Never leave a stage marked `In progress` or `Partial` without a concrete resume step for the next agent.
4. Do not mark a stage `Complete` until its exit criteria, tests and feature seals pass.
5. Record stage transitions in the session file and `docs/agent/SESSIONS.md`; never rewrite a closed session file silently.
