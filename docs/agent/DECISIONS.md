# Decisions

Accepted decisions that affect implementation. Detailed records live in `docs/adr/`.

## Current decisions

| ID | Decision | Record |
| --- | --- | --- |
| D-001 | Flutter app uses feature-first modules with `domain`, `application`, `data` and `presentation` layers. Local packages hold the design system and API contract. | ADR-0001 |
| D-002 | Riverpod, GoRouter, Dio, Drift, secure storage, Firebase Messaging, local notifications, Freezed and Sentry are the mobile stack from the architecture document. Versions are pinned in lock files. | ADR-0001 |
| D-003 | The server is authoritative for state, permissions, schedules, SLA, aggregates and reports. Client computes countdowns from server time only. | ADR-0002 |
| D-004 | Only acknowledgement may be queued offline; all other mutations require connectivity. | ADR-0002 |
| D-005 | OpenAPI is the contract. Generated Dart client code is isolated in `packages/api_contracts`; fixtures are debug/test only. | ADR-0003, ADR-0006 |
| D-006 | Sealed features use SHA-256 manifests and per-session records with session hashes. Resealing requires a reason and passing tests. | ADR-0004 |
| D-007 | Section 32/Phase 9 of the architecture defers analytics and review workflow; the mobile design includes them. Their first-release inclusion is an open product decision. Implementation work on them waits for that answer. | Open question Q-002 |
| D-008 | Internal codename `ReliabilityOS` stays in code and documents until a final public name is selected. Store identifiers are placeholders. | Open question Q-004 |
| D-009 | Backend and mobile are built side by side in this repository using vertical slices. Backend lives in `apps/server` as a modular NestJS/Fastify monolith with pnpm; PostgreSQL is authority, Redis is transport/cache only. | ADR-0005 |
| D-010 | The executable OpenAPI file is generated from implemented backend DTOs and checked in. The 57-operation draft is a planning backlog. CI detects contract drift and generated clients come from the committed file. | ADR-0006 |
| D-011 | Push notifications are the only paging channel. Transactional email is enabled through Resend; WhatsApp, SMS, voice and Slack remain deferred in `docs/backend/FUTURE_PROVIDERS.md`. | ADR-0007, ADR-0008 |
| D-012 | Local backend development uses PostgreSQL and Redis from Docker Compose. Docker Desktop/WSL2 are running; Compose role bootstrap, migrations and Testcontainers integration tests are verified. | ADR-0005 |
| D-013 | Email uses the Resend SDK behind the `EmailSender` port. `RESEND_API_KEY` and `EMAIL_FROM` are environment-only secrets; `onboarding@resend.dev` is for local/testing only; provider acceptance is not delivery proof. | ADR-0008 |

## How to add a decision

1. Write an ADR using `docs/adr/_TEMPLATE.md`.
2. Add a row here.
3. Update `docs/agent/IMPLEMENTATION.md` if the decision changes current state.
4. If an earlier decision is replaced, mark it Superseded and link the new ADR.
