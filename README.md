# ReliabilityOS

ReliabilityOS is a mobile-first incident response platform for software houses and agencies that operate systems for multiple clients. This repository contains the architecture, product design, Flutter mobile application and NestJS backend. The web console and marketing site will live alongside them in this monorepo.

> `ReliabilityOS` is an internal codename. The name must be replaced and checked before any public release.

## Sources of truth

| Concern | Source |
| --- | --- |
| Behaviour, architecture and release scope | [`docs/spec.md`](docs/spec.md), exported from [`docs/ReliabilityOS_Production_Architecture_v2 (2).docx`](docs/ReliabilityOS_Production_Architecture_v2%20(2).docx) |
| Mobile visual design | [`ReliabilityOS_final_design/DESIGN_SPEC.md`](ReliabilityOS_final_design/DESIGN_SPEC.md) and the PNG references in `ReliabilityOS_final_design/mobile/` |
| Agent working rules | [`AGENTS.md`](AGENTS.md) |
| Current implementation state | [`docs/agent/IMPLEMENTATION.md`](docs/agent/IMPLEMENTATION.md) |
| API contract | [`packages/api_contracts/openapi.yaml`](packages/api_contracts/openapi.yaml) |
| Architecture decisions | [`docs/adr/`](docs/adr/) |

If code and the specification disagree, stop, decide which is correct, and update both in the same change.

## Repository layout

```text
apps/mobile/            Flutter application (Android and iOS)
apps/server/            NestJS/Fastify modular monolith, worker and scheduler roles
packages/design_system/ Visual language, components, icons and chart primitives
packages/api_contracts/ Generated OpenAPI contract, fixtures and generated client
infra/docker/           Local PostgreSQL and Redis containers
tools/feature_seal/     SHA-256 feature seals, impact analysis and session seals
docs/adr/               Architecture decision records
docs/agent/             Agent state, sessions, feature manifests and seals
docs/backend/           Deferred provider backlog and backend notes
```

## Current status

Phase 0, Stage A, Stage B and Stage C are complete. Stage C covers the backend catalog, durable ingestion and incident core plus the mobile services/client and incident screens with org-scoped Drift cache and offline acknowledgement queuing; Stage D is next.

- Backend: NestJS/Fastify API, validated config, PostgreSQL/Redis via Docker, migrations and forced RLS on tenant tables, Testcontainers tests, Resend email provider via transactional outbox worker, generated OpenAPI contract.
- Identity and tenancy (Stage B): owner registration, password login, TOTP MFA, refresh rotation with reuse grace, logout, `/v1/me`, session list/revoke, invitations, forgot/reset password, login/forgot rate limiting, append-only audit logs and outbox email dispatch.
- Stage C backend C1/C2: clients/projects/services/SLA targets/dependencies with archive, integrations with one-time/rotatable secrets and default service mapping, generic/Alertmanager/Uptime Kuma adapters, partitioned raw events with receipts/dedup and outbox processing, dead letters/replay, Redis-safe ingestion limits, alert dedup/ordering/flapping/auto-resolve, incident state machine/timeline/responders/actions, idempotency and version conflict handling.
- Mobile (Stages A–C): design system, shell, generated client, version gate and auth feature (sign-in, MFA, forgot/reset, invitations, org switch, secure token storage, single-flight refresh, session-expired/access-removed handling), services list/detail and client targets (M33–M35), incidents list/filters/detail/timeline/responders/linked alerts/alert detail and declare/ack/assign/severity/note/merge/resolve/reopen/responder actions (M13–M28 as applicable), with org-scoped Drift read cache, visible cache age and offline acknowledgement queue. See `docs/agent/ROADMAP.md` for Stage D next.
- Push notifications remain the only paging channel; transactional email via Resend is enabled; WhatsApp, SMS, voice and Slack stay deferred in [`docs/backend/FUTURE_PROVIDERS.md`](docs/backend/FUTURE_PROVIDERS.md).
- Phone verification, mobile deep-link platform registration (Q-008), paging/on-call (Stage D), reports/insights/reviews (Stage E), device smoke tests and remote CI remain unbuilt/unverified.

See `docs/agent/IMPLEMENTATION.md` and the latest file in `docs/agent/sessions/`.

## Local setup

Prerequisites: Flutter 3.50.4 (Dart 3.14.4), Node 24.13.0, pnpm 10.34.10, Python 3, Git and Docker Desktop with WSL2.

```powershell
# Backend
pnpm install
Copy-Item apps\server\.env.example apps\server\.env
pnpm infra:up
pnpm --filter @reliabilityos/server db:migrate
pnpm --filter @reliabilityos/server dev

# Backend checks
pnpm --filter @reliabilityos/server typecheck
pnpm --filter @reliabilityos/server lint
pnpm --filter @reliabilityos/server test
pnpm --filter @reliabilityos/server test:unit
pnpm --filter @reliabilityos/server test:integration
pnpm --filter @reliabilityos/server build
pnpm --filter @reliabilityos/server openapi:generate
pnpm api:dart:generate
pnpm --filter @reliabilityos/server email:test -- --to <address>

# Mobile
Set-Location apps\mobile
flutter pub get
flutter gen-l10n
flutter analyze
flutter test --exclude-tags golden
flutter test --tags golden
flutter run -t lib\main_dev.dart
Set-Location ..\..

# Feature seals
Set-Location tools\feature_seal
dart pub get
dart run bin\feature_seal.dart check --root ..\..
Set-Location ..\..
```

The development entrypoint defaults to `http://10.0.2.2:3000` for the API and `http://localhost:3000` for the web console. Staging and production require `API_BASE_URL` and `WEB_BASE_URL` through `--dart-define` or `--dart-define-from-file`.

The executable API contract at `packages/api_contracts/openapi.yaml` is generated from implemented backend DTOs. Do not edit it by hand. The planning backlog is `docs/api/mobile-openapi-draft.yaml`.

## Working in sessions

Every working session ends with one immutable session record in `docs/agent/sessions/`, an updated `docs/agent/IMPLEMENTATION.md`, updated seals where needed, and a SHA-256 record in `docs/agent/SESSIONS.sha256`. Read `AGENTS.md` before editing.
