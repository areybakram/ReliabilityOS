# ADR-0002: Server-authoritative mobile client

- Status: Accepted
- Date: 2026-12-28
- Deciders: Project owner (architecture document), implementation agent

## Context

ReliabilityOS handles incident state, permissions, paging, on-call schedules, time zones, escalations and SLA targets. These rules must be identical for every client and must be enforced where they cannot be bypassed. A mobile client can be modified, run with a wrong clock, or lose connectivity.

## Decision

- The backend is the authority for authentication, authorization, incident state transitions, escalation, schedules, overrides, SLA calculations, report approval and chart aggregates.
- The mobile app may format server results and compute countdowns from server timestamps using a server-time offset.
- The app does not calculate rotation boundaries, on-call hours, SLA compliance or analytics aggregates. The API returns resolved results.
- Critical actions are never shown as successful before server confirmation. Acknowledgement is not optimistic.
- Cached reads are shown with their age. Cached data is not treated as proof of current server state.
- Only acknowledgement may be queued while offline. All other mutations require connectivity.
- Every incident mutation carries the incident version. Retried actions reuse the same idempotency key.

## Consequences

- Several aggregate endpoints are required beyond the examples listed in the architecture document. They are tracked in `docs/api/mobile-api-gap-report.md` and the OpenAPI draft.
- API responses must include server time or a reliable server-time signal for countdowns.
- Tests must use fake repositories and fake clocks and verify stale data, conflict, duplicate and offline behaviour.
- Release builds can never use fake repositories.

## Alternatives considered

- Client-side calculation of schedules and SLA: rejected because it duplicates server rules and produces different answers across devices.
- Optimistic acknowledgement: rejected because another responder and escalation timers could see a conflicting state.
