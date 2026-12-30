# ReliabilityOS Roadmap and Handoff

This file is the single source for stage status and session-to-session continuity. It must be updated at the start of every session and before the end of every session (or before the context/window is nearly exhausted).

- Last updated: 2026-12-30
- Last completed stage: Stage C — Catalog, durable ingestion and incident core
- Last completed session: `S-0009` (`docs/agent/sessions/S-0009-2026-12-30-stage-c-mobile-catalog-incidents.md`)
- Last commit: `d17e164` (Stage C mobile C3/C4 changes are uncommitted; do not commit unless asked)
- Active stage: None assigned — Stage D is next (Not started)

## Stage status

| Stage | Description | Status |
| --- | --- | --- |
| Stage A | Backend platform + mobile foundation | Complete |
| Stage B | Identity and tenancy + mobile auth | Complete (phone verification deferred) |
| Stage C | Catalog, durable ingestion and incident core | Complete |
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

### C3 — Mobile catalog and incident core

- [x] Services list, service detail, client targets (M33–M35).
- [x] Incident list, filters, detail, timeline, responders, linked alerts, alert detail (M13–M22).
- [x] Core incident actions: declare, acknowledge, assign, severity change, add note, merge, resolve, reopen (M23–M28 as applicable) plus responder upsert.
- [x] Real generated endpoints; Drift cache with cache age and organisation isolation (no SQLCipher dependency while Q-005 is open; executor pluggable).
- [x] Do not build on-call, notification health, insights or reviews.
- [x] Do not show fake paging fields or page attempts; mark those pending Stage D.
- [x] All strings in ARB; loading/empty/error/offline/forbidden states; tests and goldens where appropriate.

### C4 — Tests, contract and docs

- [x] Backend DTOs -> regenerate OpenAPI -> regenerate Dart client (Stage C backend operations + optional resolve/reopen note body in S-0009).
- [x] Backend formatting, typecheck, lint, build, all tests, OpenAPI/client drift checks.
- [x] Mobile implementation + mobile tests/goldens for C3, then full mobile/design/contract checks.
- [x] Full feature seals after C3; update session/IMPLEMENTATION/ROADMAP for completion.
- [x] Exit criteria: cross-tenant tests pass, concurrency tests pass, Redis-down ingestion still commits events, no fake paging/on-call surfaces, mobile catalog/incident screens use real endpoints and Drift cache.

## Current handoff

- Resume here: **Stage D is Not started — wait for explicit assignment.** When assigned, start with Stage D planning/ADRs for on-call schedules/rotations/overrides, escalation policies, paging attempts and push notifications, using the mobile reference screens M16/M29–M32/M40–M42 and architecture sections; do not add paging/on-call UI to Stage C screens until the Stage D backend contracts exist.
- Backend API available to mobile (generated client regenerated):
  - Catalog: `listClients`, `createClient`, `updateClient`, `createProject`, `createService`, `updateService`, `archiveService`, `setServiceDependencies`; reads: `listServices` (`GET /v1/orgs/{orgId}/services`), `getService` (`GET /v1/orgs/{orgId}/services/{serviceId}`), `getClient` (`GET /v1/orgs/{orgId}/clients/{clientId}`).
  - Incidents: `listIncidents`, `createIncident` (`pageOnCall` must be false), `getIncidentFilterOptions`, `getIncident`, `listIncidentTimeline`, `getIncidentResponders`, `acknowledgeIncident`, `assignIncident`, `changeIncidentSeverity`, `addIncidentNote`, `mergeDuplicateIncident`, `resolveIncident` (optional note), `reopenIncident` (optional note), `upsertIncidentResponder`.
  - Alerts: `listIncidentAlerts`, `getIncidentAlert`, `getIncidentAlertSeries`.
  - Ingestion/integrations are admin/worker only; no mobile screens needed yet.
  - Incident actions require `Idempotency-Key` (8–128 safe chars) and `If-Match` incident version; retry same key; 409 `version_conflict` returns `details.current`; 403 `access_removed` uses auth flow.
- Mobile now has: version gate, auth/session/org-switch/access-removed flows, Stage C catalog/incident screens wired into the shell and routes, managed Drift read cache + pending acknowledgement queue, and tests/goldens.
- Known backend limitations to keep documented: no HMAC request signing (bearer secret only); no incident alert merge/transfer of links beyond incident_alerts table; service/client read `report` is null and escalationPolicy is null until later stages; no paging fields; no on-call.
- Blockers: Q-002 (Insights/Reviews scope), Q-003 (design additions), Q-005 (SQLCipher not approved; keep Drift cache executor pluggable), Q-004/Q-008 (deep links/platform identifiers). No technical blocker for Stage C (complete) or Stage D planning.
- Last session: `S-0009` (`docs/agent/sessions/S-0009-2026-12-30-stage-c-mobile-catalog-incidents.md`, SHA-256 `488546590c1d2f31491bc62b8083f11851c2d5b752e996caa560ddf04aab74f1`, recorded in `docs/agent/SESSIONS.sha256`).
- Prior session correction: `S-0008` addendum records S-0008 was committed at `d17e164`; addendum hash `26ee84a2a938ed3882826baf90d1ad19ef99fa6011502afee30532490836f521`.
- Commit: `d17e164` (working tree has uncommitted Stage C mobile C3/C4 changes; do not commit unless asked).

## Mandatory handoff rule

1. At the start of every session, read `docs/agent/ROADMAP.md`, `docs/agent/IMPLEMENTATION.md` and the newest session file in `docs/agent/sessions/`, plus `AGENTS.md`, `DECISIONS.md` and `OPEN_QUESTIONS.md`.
2. At the end of every session — or before the context/window is nearly exhausted — update this stage table, mark finished stages `Complete`, mark partial stages `Partial`, write the exact next task under "Resume here", and link the new session file and its SHA-256 hash.
3. Never leave a stage marked `In progress` or `Partial` without a concrete resume step for the next agent.
4. Do not mark a stage `Complete` until its exit criteria, tests and feature seals pass.
5. Record stage transitions in the session file and `docs/agent/SESSIONS.md`; never rewrite a closed session file silently.
