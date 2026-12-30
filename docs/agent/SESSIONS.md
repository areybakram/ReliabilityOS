# Session index

One row per working session. Session files are append-only and their hashes live in `SESSIONS.sha256`.

| Session | Date | Phase | Status | Summary | Session file |
| --- | --- | --- | --- | --- | --- |
| S-0001 | 2026-12-29 | Phase 0 | Complete | Repository guardrails, spec export, API draft, Flutter scaffold and feature-seal tool | [S-0001](sessions/S-0001-2026-12-29-phase-0-foundation.md) |
| S-0002 | 2026-12-29 | Stage A | Partial | Backend platform foundation, Docker install and push-only provider decision; reboot required | [S-0002](sessions/S-0002-2026-12-29-backend-platform-foundation.md) |
| S-0003 | 2026-12-29 | Stage A | Complete | Resend transactional email provider, env-only secret, accepted live test and deferred-provider update | [S-0003](sessions/S-0003-2026-12-29-resend-email-provider.md) |
| S-0004 | 2026-12-29 | Stage A | Complete | Docker PostgreSQL/Redis, role init, migration, live readiness and Testcontainers integration verification | [S-0004](sessions/S-0004-2026-12-29-docker-testcontainers-verification.md) |
| S-0005 | 2026-12-29 | Stage A | Complete | Design system, five-tab shell, generated Dart client and real version gate; Stage A exit | [S-0005](sessions/S-0005-2026-12-29-stage-a-mobile-foundation.md) |
| S-0006 | 2026-12-30 | Stage B | Partial | Backend identity core: register/login, MFA, session rotation, RLS, auth tests; mobile auth and email flows pending | [S-0006](sessions/S-0006-2026-12-30-identity-backend-slice.md) |
| S-0007 | 2026-12-30 | Stage B | Complete | Invitations, password reset, outbox email worker, rate limits, audit logs, mobile auth feature; Stage B complete (phone deferred) | [S-0007](sessions/S-0007-2026-12-30-stage-b-completion.md) |
| S-0008 | 2026-12-30 | Stage C | Partial | Backend catalog, integrations, durable ingestion, alerts and incident core; Stage C mobile C3 pending (addendum: committed as d17e164) | [S-0008](sessions/S-0008-2026-12-30-stage-c-backend-catalog-ingestion-incidents.md) |
| S-0009 | 2026-12-30 | Stage C | Complete | Mobile catalog/incidents C3/C4, Drift cache and age, offline ack queue, resolve/reopen note contract fix, tests/goldens, 19 seals; Stage C complete | [S-0009](sessions/S-0009-2026-12-30-stage-c-mobile-catalog-incidents.md) |
