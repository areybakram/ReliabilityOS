# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-29 (session `S-0005`)

## Plain-English status

- **Stage A is complete.** The backend has a verified real infrastructure foundation, and the mobile app now has its design system, five-tab shell, generated API client and live version gate.
- Backend: Docker PostgreSQL/Redis healthy, roles and migration verified, Testcontainers tests passing, Resend email provider verified by provider acceptance, OpenAPI generated from implemented DTOs (`GET /v1/app/version`).
- Mobile: Outfit font/tokens, green-only design system, glass surfaces with solid fallback, severity badges, buttons, state views, floating navigation, lazy five-tab shell, generated Dart client and version/update gate are implemented. Tabs are honest "Not built yet" placeholders until their slices land.
- The generated Dart client is produced by OpenAPI Generator 7.29.0 (`dart-dio`) and is in sync with the contract. A live smoke call from both the generated client and the mobile data repository returned the backend version policy.
- Android debug APK builds successfully. No emulator/physical device UI run was performed.
- Stage B (identity/tenancy backend + sign-in/MFA/invitation/organisation mobile flows) has **not** started. Do not start until explicitly assigned.
- Push is the only paging channel; transactional email via Resend is enabled. WhatsApp, SMS, voice and Slack remain deferred in `docs/backend/FUTURE_PROVIDERS.md`.
- Seven feature seals exist after this change.

## Stage A exit state

| Area | State |
| --- | --- |
| Backend platform | Verified: PostgreSQL 17/Redis 7 Compose, role init, first migration, lazy clients, HTTP validation/errors/request IDs/server time, health live/ready, app-version endpoint, Drizzle outbox/inbox base, Pino logging, Resend provider. |
| Backend tests | 24 tests across 5 files: 19 unit/HTTP + 5 Testcontainers integration (migration, table ownership, runtime-role restrictions, outbox DML, HTTP readiness). |
| OpenAPI | Official contract generated to `packages/api_contracts/openapi.yaml` (OpenAPI 3.0.3), one operation, internal refs resolve, drift check passes. |
| Generated Dart client | OpenAPI Generator 7.29.0 (`dart-dio`, built_value) pinned in `openapitools.json`; generated package in `packages/api_contracts/lib`; generation is deterministic; `dart analyze`/2 tests pass. |
| Design system | Tokens, Outfit Light/Regular/Medium/SemiBold, 3-glow background, glass/solid surface, severity badges (text + bars + fill), buttons, brand mark, state views, floating nav bar. 5 widget tests + 1 tagged golden. |
| Mobile app | `ProviderScope` composition, `VersionGateScreen` (loading/error/retry/update-required/allowed), `AppShell` with lazy five tabs, localized strings. 24 tests + 1 tagged golden. |
| Version gate evidence | Unit tests for version/build logic; HTTP widget tests using fake repository; generated-client fake adapter test; live local backend smoke through generated client and through app `ApiVersionPolicyRepository` returned `minimum=0.1.0 build=1`. |
| Android compile | `flutter build apk --debug -t lib/main_dev.dart` passed (debug artifact at `apps/mobile/build/app/outputs/flutter-apk/app-debug.apk`, ignored). |
| CI | Updated for generated Dart client drift and a separate `windows-latest` golden job; normal Linux jobs exclude golden-tag tests. Not executed on GitHub. |

## Checks actually run

| Check | Actual result |
| --- | --- |
| `pnpm install --frozen-lockfile` | Pass |
| Backend format/typecheck/lint/build | Pass |
| Backend tests | 24 passed across 5 files |
| OpenAPI regeneration | No drift; live `/v1/app/version` smoke passed |
| Generated Dart client generation | Deterministic (file-tree hash unchanged on second run) |
| `packages/api_contracts` format/analyze/test | Pass; 2 tests |
| `packages/design_system` format/analyze | Pass |
| Design system non-golden tests | 5 passed |
| Design system golden (`--tags golden`) | 1 passed; baseline inspected |
| Mobile format/analyze | Pass; no issues |
| Mobile non-golden tests | 24 passed |
| Mobile golden (`--tags golden`) | 1 passed; baseline inspected |
| Android debug build | Pass |
| Seal tool | 6 tests; 7 features sealed (after reseal), no drift |
| Source export | `py tools/sync_spec.py --check` passes |
| Live generated-client smoke | Generated `AppApi` called local backend: `minimum=0.1.0 build=1` |
| Live app-repository smoke | Mobile `ApiVersionPolicyRepository` called local backend and mapped policy/update/web URLs |
| GitHub Actions run | Not executed remotely |

## Dependencies and decisions added in Stage A

- Design system: `material_ui 1.14.x`; bundled Outfit static weights `300/400/500/600` from the OFL variable font via `fontTools`; `assets/fonts/OFL.txt` included.
- Mobile: `package_info_plus 10.2.2` for installed version/build, `url_launcher 6.3.3` for update/web-console links, `material_ui` aligned to `^1.14.0`, generated `api_contracts` dependency now pulls `dio`, `built_value`, `built_collection 5.x`, `one_of`/`one_of_serializer`.
- Dart codegen: root dev dependency `@openapitools/openapi-generator-cli 2.45.0`, generator `7.29.0` in `openapitools.json`, `build_runner 2.16.2+1` (pinned below 2.17 because `built_value_generator 8.13.0` requires `build <5`), `built_value_generator 8.13.0`.
- ADR-0009 records the Dart client generator choice. D-014/D-015 record the client and version-gate dependencies.
- Riverpod automatic retry is disabled on the version gate so failures show a manual Retry action instead of repeated background requests.
- Golden tests are tagged `golden`; Linux CI excludes them and a Windows CI job runs them to match the committed Windows rendering.
- Runtime versions use `package_info_plus`; Stage A shows no incident data. `AppLocalizations` carries all user-facing shell/gate strings.

## Not built yet / next

- Stage B: registration, login, MFA TOTP/recovery codes, forgot/reset password, invitations, phone verification, refresh rotation, sessions, organisations, memberships, roles/permissions, audit, and corresponding mobile auth/org screens.
- Email flows through transactional outbox/worker (provider exists, no use case calls it yet); delivery webhooks/templates/verified production sender domain.
- Ingest/worker/scheduler/relay runtime processes, BullMQ queues, integration credentials/adapters.
- Catalog, alerts, incidents, on-call, notifications, reviews, reporting and audit modules.
- Charts/chart primitives (server aggregate slices).
- Real push/Firebase/APNs behavior and device verification.
- CI execution on GitHub, signed release builds, store assets.
- Rotate the Resend API key shared in chat and update the ignored `apps/server/.env`/secret store.

## Open questions

Q-001 resolved. Q-002 Insights/Reviews first-release scope; Q-003 design additions (recovery codes, override approval, page/on-call charts/page heatmap, re-page toggle); Q-004 final brand/app IDs + Firebase/APNs credentials; Q-005 SQLCipher; Q-006 visible solid-mode switch; Q-007 web console URLs.

## Next session starts with

1. Get explicit assignment to start Stage B.
2. Add identity/tenancy domain, schema, migrations, RLS and use cases; then auth endpoint contract and generated client refresh.
3. Build mobile auth feature against real endpoints: sign-in, second-step code, forgot password, invitation, authenticator setup, phone/notification setup, organisation switch and session/access gates.
4. Use Resend through the outbox for invitation/password-reset email; no provider call inside a DB transaction.
