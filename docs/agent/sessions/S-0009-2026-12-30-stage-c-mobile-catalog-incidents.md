# Session S-0009 — Stage C completion: mobile catalog, incidents, Drift cache and offline acknowledgement

- Date: 2026-12-30
- Phase: Stage C — Catalog, durable ingestion and incident core
- Status: Complete
- Starting commit: `d17e164`
- Ending state: Stage C mobile C3/C4 implemented and tested; backend contract fix for resolve/reopen optional note body; Stage C complete in working tree (uncommitted)
- Feature(s): `mobile.core` (new), `mobile.catalog` (new), `mobile.incidents` (new), `mobile.bootstrap`, `mobile.auth`, `api.contracts`, `server.incidents`, `repo.foundation`

## Read this first

Stage C is finished. Responders can now open Services (list, detail, dependencies, links, honest missing escalation policy), client targets and monthly incident counts, and Incidents (list/filters, detail with server target clocks, timeline, responders, linked alerts, alert detail and occurrence charts). They can declare, acknowledge, assign, change severity, add notes, merge duplicates, resolve, reopen and update responders against the real generated client.

Every incident mutation sends the server version (`If-Match`) and a reused idempotency key. Acknowledgement never shows as confirmed before the server answers; only acknowledgement can be queued offline, queued work is user/org scoped and blocks organisation switching and sign-out. Reads are cached in Drift with visible age and cleared on org switch, logout, session expiry and access removal. No SQLCipher was added while Q-005 is open; the cache executor is pluggable.

The next stage is Stage D (on-call, escalation, paging and push notifications) when explicitly assigned. Read `docs/agent/ROADMAP.md` and `AGENTS.md` before starting it; no Stage D, E or F features were built in this session.

## What we built today

- Services list with summary counts, search, client/critical/open/archived filters, open-incident state and cache age; service detail with client/project, owner team, criticality, environment, repository/dashboard/runbook links, dependencies and open incidents; client detail with targets, targets met and monthly incident bars. `escalationPolicy: null` and `report: null` are rendered honestly with no fake policy or report.
- Incidents list with active/resolved tabs, search, and filter sheet backed by `getIncidentFilterOptions`; detail with server-side target clocks and status steps; timeline, responders, linked alerts and alert detail with occurrence series; declare form with no paging option (`pageOnCall: false` always); actions for acknowledge, assign, severity change, add note, merge duplicate, resolve, reopen and responder upsert; observers get no action dock.
- Shared mobile core: injectable clock, API failure mapping, Drift cache with pluggable `QueryExecutor`, pending acknowledgement store, and composite org-scoped cleaner.
- Offline acknowledgement queue: queues only acknowledgements when offline, never displays acknowledged until server confirms, retries timeouts with the same key, flushes with the original version/key, clears on version conflict or access/session loss, and blocks org switch/sign-out while pending.
- Real generated client mapping and cache codecs; backend contract fix adding optional `NoteOnlyRequest` request bodies to resolve/reopen so M27/M28 notes are actually sent.
- Unit/controller/widget/golden tests, ARB strings, docs, manifests and seals.

## What is still not done

- Stage D on-call/escalation/paging/push notifications are not built; no paging fields, attempts, escalation timers or notification health UI exist.
- Stage E overview/insights/reviews/reports and client report UI are not built; `report` and `escalationPolicy` remain null/honestly unavailable.
- Device/emulator/iOS rendering, live backend UI smoke, push/notification verification and GitHub Actions are not run.
- HMAC webhook signing remains deferred; webhook bearer secret only.
- Q-002, Q-003, Q-004, Q-005, Q-006, Q-007, Q-008 remain open; Q-005 still blocks SQLCipher (executor is pluggable).

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `apps/mobile/lib/core/{clock,errors,domain,cache}/*` | New shared clock, `ApiFailure` mapping, shared severity/status domain, Drift `AppDatabase` (pluggable executor, generated `app_database.g.dart`), `DocumentCache`, `PendingAckStore`, `AppCacheCleaner` |
| `apps/mobile/lib/features/catalog/*` | New catalog domain models/repository, controllers, generated-client repository, DTO mapper + cache codec, services/detail/client screens, widgets |
| `apps/mobile/lib/features/incidents/*` | New incident domain models/repository, controllers (list, filter options, detail/actions, timeline, responders, alerts, alert detail, declare), generated-client repository, DTO mapper + cache codec, list/detail/tabs/alert detail/declare screens, filter and action sheets |
| `apps/mobile/lib/features/auth/*` | Added `PendingActionGuard` port/provider and pending-acknowledgement error mapping; switch/sign-out block on pending actions; sign-out error snackbar handled in app shell |
| `apps/mobile/lib/app/*` | New `AuthenticatedShell` wiring real Incidents/Services tabs into existing `AppShell`; authenticated nested routes for incident/alert/service/client/declare; bootstrap constructs Drift cache, repositories and cleaners; redirect allows `/app/...`; composite cleaner + pending guard |
| `apps/mobile/lib/l10n/app_en.arb`, generated l10n | Added all Stage C strings (services, clients, incidents, actions, states, timeline, charts, cache age, pending ack, errors) |
| `apps/mobile/pubspec.yaml`, `pubspec.lock` | Promoted already-locked `path_provider` and `built_collection` to direct dependencies; no new package versions |
| `apps/mobile/test/*` | New core cache tests, catalog controller/API/widget tests, incident controller/API/widget tests, pending-guard auth test, Stage C service/incident goldens; updated app shell test for real incident tab |
| `apps/server/src/modules/incidents/interface/incidents.controller.ts` | Added optional `@ApiBody(NoteOnlyRequest)` on resolve/reopen |
| `packages/api_contracts/*` | Regenerated OpenAPI + Dart client for `NoteOnlyRequest` bodies on resolve/reopen |
| `docs/adr/0013-stage-c-mobile-catalog-incidents-cache.md`, `docs/agent/DECISIONS.md` | Mobile Stage C decision D-020 |
| `docs/agent/features/mobile.{core,catalog,incidents,bootstrap}.yaml`, `docs/agent/seals/*` | New/updated manifests and seals |
| `docs/agent/{IMPLEMENTATION,ROADMAP,SESSIONS}.md`, `SESSIONS.sha256`, `SEALS_CHANGELOG.md`, `AGENTS.md`, `README.md`, `apps/mobile/README.md`, S-0008 addendum | Status, handoff, session and seal records |

### Behaviour and contracts

- Generated client only in data layers; domain pure Dart; presentation -> application -> domain <- data; import-rule test passes.
- Catalog operations used: `GET /v1/orgs/{orgId}/clients` (client filter choices), `GET /v1/orgs/{orgId}/services` with q/clientId/openIncident/critical/archived/cursor/limit, `GET /services/{serviceId}`, `GET /clients/{clientId}`. Cache keys include org id and filter/cursor.
- Incident operations used: list/filter/detail/timeline/responders/alerts/alert detail/alert series, declare, acknowledge, assign, severity, notes, merge, resolve, reopen, responder upsert. `DeclareIncidentRequest.pageOnCall` is always `false`.
- Mutations generate one idempotency key (`mob_` + 32 URL-safe random chars) per action, retry once on timeout with the same key, send `If-Match` with the incident version, and map `409 version_conflict` + `details.current` into a conflict state, refetch and reconcile.
- Resolve/reopen send optional `NoteOnlyRequest` body; backend DTO/controller and OpenAPI/client regenerated. OpenAPI drift hash and Dart client tree hash were identical on regeneration.
- Drift cache stores org-scoped JSON documents with fetched/server times; cache age is displayed in screens using the injectable clock. Pending acknowledgements are stored per org+user+incident with version and idempotency key; flush only sends the current user's pending item and clears on success, conflict, forbidden/access-removed/not-found. Org switch/sign-out throw `pending_acknowledgement`.
- No fake paging, page attempts, escalation timers, on-call, notification health, insights or reviews. No fake charts: client month bars use server `incidentsByMonth`; alert charts use server time series; incident detail target cards use server `ackTarget`/`resolveTarget` and `serverNow` with client clock offset for countdowns.
- Design system tokens/components only; list rows avoid per-row blur; severity badges always include text and bars; active status is conveyed by text + fill, never colour alone.

### Dependencies and configuration

- No new package versions: `path_provider` 2.1.7 and `built_collection` 5.1.2 promoted from transitive to direct in `apps/mobile/pubspec.lock` (needed for cache file path and generated built lists).
- Drift `sqlite3` native assets are used as already locked by `drift`; no SQLCipher dependency added (Q-005).
- No new environment variables or native permission changes.
- Generated Drift code `lib/core/cache/app_database.g.dart` committed; generated l10n files regenerated via `flutter gen-l10n`; Dart API client regenerated with OpenAPI Generator 7.29.0 (`dart-dio`).

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Repo state | `git status`, `git log`, `docker ps` | Clean at `d17e164` at start; postgres/redis healthy |
| Pre-edit seals | `dart run bin\feature_seal.dart check --root ..\..` | 16 features sealed, no drift |
| Source export | `py tools/sync_spec.py --check` | OK spec export + source hashes |
| Server format/typecheck/lint/build | server scripts | All pass |
| Server tests | `pnpm --filter @reliabilityos/server test` | 46 passed across 8 files |
| OpenAPI drift | regenerate + SHA-256 compare | `8A3E8151...` before/after match |
| Dart client drift | `pnpm api:dart:generate` + tree SHA-256 compare | `B73FE288...` before/after match |
| API contracts | format/analyze/test | Pass; 2 tests passed |
| Design system | format/analyze/test | Pass; 5 tests passed |
| Mobile format/analyze | `dart format --output=none --set-exit-if-changed .`, `flutter analyze` | Pass; no issues |
| Mobile tests | `flutter test --exclude-tags golden` | 101 passed |
| Mobile goldens | `flutter test --tags golden` | 3 passed (shell + services + incident detail) |
| Feature seals | reseal affected/new + check | 19 features sealed; no drift |

### Not verified

- Device/emulator/iOS UI, real backend end-to-end smoke, push/Stage D behaviour, remote GitHub Actions.
- Live Resend/provider checks and HMAC webhook signing (out of C3 scope/deferred).
- SQLCipher cache encryption (Q-005 open).

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `api.contracts` | `aed6c7a8…` | `57d59b00ef897dfcfe8cbe536ca54cb3e748bd9441c7f84d667965f40abcb7b4` | Regenerated contract/client with optional resolve/reopen note body |
| `mobile.auth` | `fb015287…` | `4beeff064296a31e1f90ac37ef24ad3d2b4b0cb05592a0378e6b9dde8792514b` | Pending ack guard/error mapping and sign-out error handling |
| `mobile.bootstrap` | `9c6c24f3…` | `df733feaca5869328d3d6ce2808a10c36d3008e88826aaf26b867b0dd3fd8259` | App wiring/routes/shell/l10n/bootstrap/goldens/deps/docs |
| `server.incidents` | `30e14b5e…` | `0cdca14e7f8d00f06a85ecfb1c6586eca53d887114e974bbc4958328ae40c148` | Optional resolve/reopen request body in controller/contract |
| `repo.foundation` | `4f618260…` | `0ed15851d65cfcaeed2e54ac75008d9107f850f2256812c36ad9c36493bce7f1` | AGENTS/README Stage C completion status |
| `mobile.core` | none | `537cfb2fad2fddace85258177a2e1245731c0ff17b97d5c3ffdc1b0acb7d4850` | New shared mobile core (clock, errors, Drift cache, pending ack store) |
| `mobile.catalog` | none | `806377fe4236c2150f8af085d4ddf25541d2403cd7ee338557fef5138b82bc39` | New Stage C catalog feature and tests |
| `mobile.incidents` | none | `0073076aa8f9ebd9356166b51f29bf86397258f91cfa5b8fae1210de46ba2158` | New Stage C incidents feature and tests |
| Unchanged | — | `design_system.foundation`, `mobile.system.version_gate`, `server.alerts`, `server.audit`, `server.catalog`, `server.identity`, `server.ingestion`, `server.integrations`, `server.platform`, `server.tenancy`, `tooling.feature_seal` | No file changes |

- Session S-0008 addendum recorded; new hash `26ee84a2a938ed3882826baf90d1ad19ef99fa6011502afee30532490836f521`.
- S-0009 hash recorded in `docs/agent/SESSIONS.sha256` via `seal-session`.

## Problems and solutions

- Drift returns `DateTime` columns in local time; cache codecs normalise to UTC ISO strings on write/read so cache age and tests stay timezone-safe.
- Generated incident list filter parameters require `BuiltList<String>`; promoted already-locked `built_collection` to a direct dependency and added the mapping test.
- Generated `ServiceListResponseDto.summary` is a `JsonObject` and filter-option services are `JsonObject` maps; mapping unwraps `.value` and was verified with real generated-client tests.
- Backend resolve/reopen controller accepted an optional note body in code but OpenAPI omitted it; added `@ApiBody(NoteOnlyRequest, required: false)`, regenerated OpenAPI and Dart client, and resealed `server.incidents`/`api.contracts`.
- Widget tests initially missed off-screen slivers; tests now use a tall test viewport for full-screen content, and list/detail screens keep scrollable layouts for real 393×852 phones.
- Service row nested client `InkWell` was removed from the row card (client detail remains reachable from service detail) so row semantics are a single labelled button.

## Decisions and open questions

- Added ADR-0013 / D-020 covering mobile Stage C architecture, Drift cache executor, offline ack queue, contract fix and direct-dependency promotions.
- Q-002/Q-003/Q-004/Q-005/Q-006/Q-007/Q-008 remain open; Q-005 continues to block SQLCipher only, not the pluggable cache.
- Stage C marked Complete; Stage D remains Not started.

## Next session starts with

1. Read `AGENTS.md`, `docs/agent/ROADMAP.md`, `docs/agent/IMPLEMENTATION.md`, `AGENTS` session protocol and the latest session file (S-0009).
2. Run `feature_seal check` from `tools/feature_seal` before editing; then, only when assigned, start Stage D planning/implementation using the Stage D checklist and existing design M29–M32/M40–M42/M16/M23 paging context without adding paging UI to Stage C surfaces until the Stage D backend/policy endpoints exist.
