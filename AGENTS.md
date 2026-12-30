# AGENTS.md — ReliabilityOS

This file is the operating manual for every AI agent working in this repository. Read it completely before changing anything.

## 1. Read order

Start every session in this order:

1. `AGENTS.md`
2. `docs/agent/IMPLEMENTATION.md`
3. `docs/agent/OPEN_QUESTIONS.md` and `docs/agent/DECISIONS.md`
4. The newest file in `docs/agent/sessions/`
5. The relevant sections of `docs/spec.md` and `ReliabilityOS_final_design/DESIGN_SPEC.md`
6. The relevant OpenAPI operation in `packages/api_contracts/openapi.yaml` and the current UI reference PNGs

Then run `feature_seal check` from `tools/feature_seal` before editing. If it fails, stop and report the mismatch before starting new work.

## 2. Sources of truth

- Behaviour and architecture: `docs/spec.md`, exported from the architecture document.
- Visual design: `ReliabilityOS_final_design/DESIGN_SPEC.md` and the PNG files in `ReliabilityOS_final_design/mobile/`.
- API contract: `packages/api_contracts/openapi.yaml`.
- Current implementation state: `docs/agent/IMPLEMENTATION.md`.
- Accepted decisions: `docs/adr/` and `docs/agent/DECISIONS.md`.
- Unanswered product questions: `docs/agent/OPEN_QUESTIONS.md`.

If the specification, design and code disagree, stop and record the conflict. Do not silently choose a side.

## 3. Current phase

Phase 0, Stage A and Stage B are complete. Stage C (catalog, durable ingestion and incident core) is in progress/partial: backend C1/C2 (catalog clients/projects/services/dependencies/SLA targets, integrations + generic/Alertmanager/Uptime Kuma adapters, durable partitioned raw events + receipts + outbox processing + dead letters/replay, alerts dedup/ordering/flapping/auto-resolve, incident state machine/versioning/timeline/responders/actions/read APIs) is complete and tested; Stage C mobile services and incident screens/cache are not built yet. Phone verification is not built because SMS/voice providers are deferred, and on-call/escalation/paging belongs to Stage D. Read `docs/agent/ROADMAP.md` for the exact resume step; do not start later stages until explicitly assigned.

Docker Desktop and WSL2 are running on the current Windows machine; PostgreSQL/Redis Compose services, migrations and Testcontainers integration tests are verified.

The mobile app is a production application, not a demo. The backend is the source of truth for authentication, permissions, incident transitions, schedules, escalation, aggregates and reports. The mobile app must never duplicate those rules as authority.

## 4. Repository and module rules

- Monorepo layout: `apps/mobile`, `apps/server`, `packages/design_system`, `packages/api_contracts`, `infra/docker`, `tools/feature_seal`, `docs`.
- Feature-first modules live under `apps/mobile/lib/features/<feature>/`.
- Each feature uses `domain`, `application`, `data` and `presentation` layers.
- `domain` is pure Dart: no Flutter, Riverpod, Dio, Drift, Sentry or platform imports.
- Dependency direction is `presentation -> application -> domain <- data`.
- `presentation` must not call APIs, databases or platform services directly.
- `data` implements repository ports declared in `domain`; it must not import `presentation`.
- A feature must not import another feature's `presentation` or `data` directories. Cross-feature work goes through an application port or shared core package.
- Shared visual language belongs in `packages/design_system`. Generated API code belongs in `packages/api_contracts`.
- Do not add a package, service, state-management pattern or architectural layer without recording the decision. Ask first when the choice is not already covered by an ADR.
- Pin dependency versions through the lock files. Commit lock files for applications and the tool. Confirm that a new package is maintained before adding it.
- Do not hand-edit generated files. Regenerate them and record the generator version.

### Backend module rules

- Backend lives in `apps/server`. It is a modular NestJS monolith using the Fastify adapter, pnpm, strict TypeScript and Drizzle. Runtime roles are API, ingest, worker, scheduler and outbox relay.
- Each backend module uses `domain`, `application`, `infrastructure` and `interface` layers. Dependency direction is `interface -> application -> domain <- infrastructure`.
- Backend `domain` is pure TypeScript: no NestJS, Drizzle, Redis, I/O or framework imports.
- One use case owns one transaction. External network or provider calls never run inside a database transaction; use outbox rows and jobs.
- A module exposes public application services and domain events. It must not import another module's repositories or query another module's tables. Enforce boundaries in lint and CI.
- PostgreSQL is the source of truth. Deadlines, outbox and inbox rows live in PostgreSQL; Redis is queue, cache and rate limiting only.
- Org-scoped tables use row-level security. The runtime database role must not own tables, be a superuser or have `BYPASSRLS`. Set `app.org_id` only transaction-locally. Pre-organisation lookups use narrow `SECURITY DEFINER` functions.
- Request DTOs use `class-validator`/`class-transformer` and reject unknown fields. Environment configuration uses Zod and fails at startup.
- The executable OpenAPI contract is generated from implemented backend DTOs/controllers. Do not hand-edit `packages/api_contracts/openapi.yaml`; run the generator. The planning draft lives at `docs/api/mobile-openapi-draft.yaml` and is not an executable contract.
- New backend modules need a manifest in `docs/agent/features/`, tests under `test/` or beside source, and session records. Backend tests use Vitest, Nest testing utilities and Testcontainers with real PostgreSQL/Redis from the database slice onward.
- The current paging channel is push notifications only (ADR-0007). Transactional email is enabled server-side through Resend (ADR-0008). WhatsApp, SMS, voice and Slack remain deferred in `docs/backend/FUTURE_PROVIDERS.md`; do not add their providers or show them as ready. `RESEND_API_KEY` and other secrets live only in environment configuration.

## 5. Mobile architecture rules

- State management: Riverpod. Navigation: GoRouter. HTTP: Dio. Local database: Drift. Tokens and database keys: `flutter_secure_storage`.
- The app is cache-first for reads. Show cached data with its age and refresh from the API.
- The server is authoritative. Incident state, role permissions, schedules, time zones, overrides, SLA calculations, escalation state and chart aggregates are server results. The client may format them and compute countdowns from server time.
- Only acknowledgement may be queued offline. Resolve, reopen, merge, severity changes, assignment and notes require connectivity unless a later approved decision changes this.
- Push notifications are the only paging channel. Transactional email is sent server-side through Resend. Never mark email, WhatsApp, SMS or voice as delivered without server/provider proof; never mark deferred channels as ready.
- Never display "acknowledged" before the server confirms it. Never display "delivered" without provider proof.
- Never promise that the app can override silent mode or full-screen restrictions. Voice calling is the dependable wake-up channel.
- Observers never receive an action dock. Server authorization is still required for every action.
- Every mutation that changes an incident carries the incident version. Retried actions reuse the same idempotency key.
- On timeout: retry with the same key, then refetch. On `409`, refetch and reconcile. On `403`, follow the access-removed flow. On session expiry, refresh once and resume safely.
- Refresh tokens are stored only in secure storage. Access tokens stay in memory. Refresh is single-flight.
- A pending acknowledgement blocks organisation switching and sign-out. A different user must never send another user's pending action.
- Organisation switch, logout, access removal and session revocation clear or isolate organisation-scoped cached data and pending work.
- No secrets, tokens, alert bodies, internal notes or personal data in logs, analytics, crash breadcrumbs or push payloads. Push payloads carry identifiers and a short non-sensitive title.
- All user-facing strings belong in ARB localisation files. No hard-coded copy in widgets.
- Use an injectable clock. Do not call `DateTime.now()` directly in business or presentation code.
- Tests must use fake repositories, fake clocks and contract fixtures. Fixture data is allowed only in tests and debug builds. Release builds must use the real API.

## 6. Visual and accessibility rules

- Colours, glass surfaces, radii, typography and spacing come from `packages/design_system`. No feature invents local design tokens.
- Severity is never shown by colour alone. Use the severity text, bar count and fill pattern. The palette is green-only; do not introduce red for errors.
- Do not put one `BackdropFilter` per list row. Use blur only on a small number of large surfaces and provide a solid fallback for high contrast, reduced motion, slow devices and accessibility settings.
- Every screen handles loading, empty, error, offline, forbidden and stale-data states where relevant.
- Charts show only data ReliabilityOS stores: alerts, incidents, pages, attempts, timestamps, targets, action items and ingest timing. Never invent CPU, client latency, deployment, availability or error-budget charts.
- Charts use server aggregates, show median and p90 where specified, include loading and empty states, and provide a screen-reader text summary.
- Respect text scaling to at least 200%, minimum touch targets, reduced motion, screen-reader labels and keyboard focus.
- Do not add motion or visual effects that are not in the design spec without approval.

## 7. API contract rules

- Backend request/response DTOs are the source for implemented operations. `pnpm --filter @reliabilityos/server openapi:generate` writes the executable `packages/api_contracts/openapi.yaml`; commit the generated result after review. Never hand-edit that file.
- Generate the Dart client from the committed contract and never hand-write endpoints in feature code. OpenAPI Generator 7.29.0 with `dart-dio` is pinned in `openapitools.json`; run `pnpm api:dart:generate`. Generated files in `packages/api_contracts/lib` are never hand-edited; see ADR-0009.
- `docs/api/mobile-openapi-draft.yaml` is a planning backlog only. An operation moves into the executable contract only with its backend endpoint, validation, error shape, permission checks, tenant handling and tests.
- Validate inputs and reject unknown fields on our API. Ingest adapters are server-side and outside the mobile app.
- Use cursor pagination, `Idempotency-Key` on creating and action requests, and the single error shape `{code, message, details, requestId}`.
- API operations needed by the app but absent from the architecture document must be listed in `docs/api/mobile-api-gap-report.md`.
- Do not mark a screen complete against fixtures alone. Its real API operation, error mapping and authorization path must exist before release.
- CI fails on generated OpenAPI drift and generated client drift.

## 8. Feature seals and change control

- Every source file under managed roots must belong to exactly one feature manifest in `docs/agent/features/`.
- Seals cover production source, tests, golden files, relevant contract operations and dependency locks. They do not cover build output or agent logs.
- Run `feature_seal check` before and after a change.
- Use `feature_seal impact` to select affected feature tests. Run the complete suite before closing a session.
- To change a sealed feature, update its manifest and seal only after the required tests pass: `feature_seal reseal <feature> --reason "..."`.
- Never weaken or delete a failing test to make a seal pass. Never reseal to hide an unexplained regression.
- Hashes detect drift; tests prove behaviour. Both are required.

## 9. Session protocol

At the end of every working session:

1. Run formatting, analysis, all tests and `feature_seal check`.
2. Reseal only features intentionally changed, with a written reason.
3. Update `docs/agent/IMPLEMENTATION.md` so it reflects the real current state.
4. Write one new session file from `docs/agent/sessions/_TEMPLATE.md` in plain English first, then technical detail.
5. Add its SHA-256 to `docs/agent/SESSIONS.sha256` and add a row to `docs/agent/SESSIONS.md`.
6. Report what was built, what was verified, and what remains unverified.

Session files are append-only. If a closed session needs a correction, add an addendum and record the new hash. Never rewrite history silently.

## 10. Commands

Run from the repository root unless a working directory is shown.

```powershell
# Feature seals and session hashes
Set-Location tools\feature_seal
dart pub get
dart run bin\feature_seal.dart check --root ..\..
dart run bin\feature_seal.dart impact --root ..\.. --from HEAD~1 --to HEAD
dart run bin\feature_seal.dart reseal <feature> --root ..\.. --reason "..."
dart run bin\feature_seal.dart seal-session <file> --root ..\..
Set-Location ..\..

# Backend
pnpm install
pnpm --filter @reliabilityos/server typecheck
pnpm --filter @reliabilityos/server lint
pnpm --filter @reliabilityos/server test
pnpm --filter @reliabilityos/server build
pnpm --filter @reliabilityos/server openapi:generate
pnpm --filter @reliabilityos/server email:test -- --to <address>
pnpm infra:up
pnpm --filter @reliabilityos/server db:migrate
pnpm --filter @reliabilityos/server dev

# Mobile
Set-Location apps\mobile
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
Set-Location ..\..

# Design system
Set-Location packages\design_system
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
Set-Location ..\..

# API contracts package
Set-Location packages\api_contracts
dart format --output=none --set-exit-if-changed .
dart analyze
dart test
Set-Location ..\..
```

Report real command output. Never claim a test, build or device check passed unless it was actually run.

## 11. Never

- Bypass server authorization, row-level security or tenant scoping.
- Never put secrets, real customer data, production tokens, signing keys, API keys or private credentials in the repository, logs, docs or session records.
- Disable a test, analyzer rule or seal check to make a change pass.
- Add dependencies, services or patterns without a decision record.
- Query another feature's tables or import another feature's data layer.
- Run destructive commands, rewrite git history or touch production systems.
- Claim production readiness while the real API, signing, push credentials or device verification are missing.
- Promise to override device silent mode or full-screen restrictions.
- Show "acknowledged" or "delivered" without server/provider proof.

## 12. Definition of done

A change is done only when:

- Acceptance criteria are met and demonstrated.
- Tests cover success, failure, permission, duplicate, offline and conflict cases where relevant.
- Formatting, analysis, architecture tests, unit/widget/golden tests and feature seals pass.
- Tenant scoping, authorization and secret handling were reviewed.
- Logs, metrics and error mapping contain no sensitive data.
- Contract, ADRs, runbook or agent state are updated when the change affects them.
- The developer can read the complete diff and explain it.
- Human review is completed for authentication, authorization, migrations, secrets, escalation/notification logic, deletion, billing, IAM and network configuration.
