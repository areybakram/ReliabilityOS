# ADR-0013: Stage C mobile catalog, incidents, Drift cache and offline acknowledgements

- Status: Accepted
- Date: 2026-12-30
- Deciders: Implementation agent under ADR-0001, ADR-0002 and ADR-0006

## Context

Stage C backend C1/C2 was complete in S-0008, but the mobile app only had authentication and the version gate. Stage C C3/C4 requires services, service detail and client targets plus incident list, detail, timeline, responders, linked alerts, alert detail and the core incident actions. The design expects cache-first reads with visible cache age, offline acknowledgement queuing and incident version/idempotency handling while SQLCipher approval (Q-005) is still open.

## Decision

- Add feature modules `mobile.catalog` and `mobile.incidents` with pure `domain`, `application`, `data` and `presentation` layers. Shared time, API failure mapping and Drift primitives live in `mobile.core` under `apps/mobile/lib/core`.
- All API access uses the generated client in `packages/api_contracts`. The only contract change is an optional `NoteOnlyRequest` body on resolve/reopen so the internal resolution/reopen note shown in M27/M28 is actually sent; the contract and Dart client were regenerated from the backend DTOs.
- Cache reads with Drift in `apps/mobile/lib/core/cache`. The database accepts an injected `QueryExecutor` and `AppDatabase.open(executor: ...)` so an encrypted executor can replace the default later without changing repositories. No SQLCipher dependency is added while Q-005 is open. Cached documents are keyed by `org_id` plus a feature cache key, store the fetch time/server time, and are cleared by the existing `OrgScopedDataCleaner` composition on organisation switch, logout, session expiry and access removal.
- Pending acknowledgements are stored in Drift with `org_id`, `user_id`, incident id, incident version and the original idempotency key. Only acknowledgement may be queued offline; all other incident actions fail with an offline state and require connectivity. A pending acknowledgement blocks organisation switching and sign-out through a `PendingActionGuard` port, and only the same user's pending action is ever sent. A different user can never flush another user's pending work because the queue is scoped by user id and cleared on access removal/session expiry.
- Every incident mutation sends `Idempotency-Key` (generated once per action, reused on timeout retry and queued acknowledgement flush) and `If-Match` with the server incident version. A `409 version_conflict` is mapped from `details.current`, the detail is refetched and the latest server state is shown. Acknowledgement is never optimistically displayed; the detail shows "Confirming..." until the server responds.
- Incident actions use the generated client: declare (`pageOnCall` always false, no paging toggle/UI), acknowledge, assign, severity change, note, merge, resolve, reopen and responder upsert. Responder/person pickers only show real data already available from responders/current user; there is no fake member directory or on-call/paging UI. Investigators/observers receive no action dock and server authorization remains authoritative.
- Add responsive and state handling for loading, empty, error, offline, forbidden and stale cached states with ARB strings, injectable clocks, semantics labels, touch targets, reduced-motion-safe surfaces and severity badges that always include text and bar count.
- Promote already-locked transitive packages `path_provider` and `built_collection` to direct dependencies for cache path lookup and generated-list request parameters; versions in the lockfile do not change. Record the decision here.

## Consequences

- Stage C mobile uses real generated endpoints, organisation-scoped Drift caches and offline acknowledgement queuing; Stage C exit criteria can close once tests and seals pass.
- Offline acknowledgement flushing happens from incident detail (queued banner Retry) and retries keep the stored key/version; a version conflict clears the pending item and shows the reconciled incident.
- Charts only plot server-provided aggregates (client monthly incident counts and alert/incident occurrence series); no fake availability, latency, CPU, deployment, paging or escalation data is rendered.
- `escalationPolicy` and client `report` stay null and are shown honestly until Stage D/E.
- Revisit the cache executor and SQLCipher when Q-005 is answered.

## Alternatives considered

- Optimistic incident mutations: rejected by ADR-0002 and server version rules.
- Storing pending acknowledgements in secure storage only: rejected because Drift already owns org-scoped cache lifecycle and composite clearing; secure storage remains for tokens/active org.
- Adding SQLCipher now: rejected while Q-005 is open; the executor seam keeps the option open.
- Hand-written HTTP endpoints in feature data layers: rejected by ADR-0006/ADR-0009.
