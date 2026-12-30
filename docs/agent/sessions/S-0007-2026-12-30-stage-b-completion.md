# Session S-0007 — Stage B completion: invitations, email outbox, rate limits, audit and mobile auth

- Date: 2026-12-30
- Phase: Stage B — identity and tenancy
- Status: Complete (for buildable scope; phone verification deferred with SMS/voice providers)
- Starting commit: `9eac0cc`
- Ending state: Stage B backend and mobile auth feature in working tree; changes uncommitted
- Features: `server.identity`, `server.audit` (new), `server.tenancy`, `server.platform`, `api.contracts`, `design_system.foundation`, `mobile.auth` (new), `mobile.bootstrap`, `mobile.system.version_gate`, `repo.foundation`

## Read this first

Stage B is finished for everything that does not need an SMS or voice provider. The backend now supports inviting someone into an organisation, accepting that invitation, requesting and completing a password reset, rate-limiting repeated login/forgot attempts, recording security audit events, and sending invitation/reset email through the outbox worker using Resend outside database transactions.

The mobile app now has real auth against the generated client: sign-in, two-step code or recovery code, forgot/reset password, invitation preview and acceptance, organisation switching, secure refresh-token storage, single-flight refresh with one retry, and clear session-expired/access-removed handling. Phone verification was intentionally left out because SMS/voice providers are deferred. Invitation and reset email links use environment-configured URLs and app routes, but platform App Links/Universal Links still depend on Q-004/Q-008.

## What we built today

- Invitations: create, preview, accept (new account or existing account with current password), revoke, and expiry; owner/admin permission checks and owner-only owner grants.
- Forgot/reset password with single-use expiring tokens and session revocation.
- Environment-configured invitation/reset link base URLs and TTLs.
- Transactional outbox relay and worker process for `email.send` rows: Resend outside transactions, retry backoff, dead-lettering, idempotency key per outbox row, payload clearing after publish.
- Login/forgot rate limiting backed by Redis with local fallback and `retryAfterSeconds`.
- Append-only, RLS-scoped audit log persistence with a security-event record.
- Testcontainers coverage for the new flows and updated OpenAPI + generated Dart client (5 new operations).
- Mobile auth feature using the generated client only: secure refresh-token storage, in-memory access token, single-flight refresh, Dio interceptor refresh-once/retry, generated error mapping, ARB strings, design-system shared text field, and auth/org-switch/session-expired/access-removed screens.

## What is still not done

- Phone verification (SMS/voice deferred in `docs/backend/FUTURE_PROVIDERS.md`).
- Live Resend delivery for invitation/reset email, provider webhooks/delivery proof.
- Platform deep-link association (Android App Links/iOS Universal Links) for email links (Q-008/Q-004).
- Push flows, incident/on-call etc. later stages (not assigned).
- Device/emulator smoke test, iOS build, GitHub Actions remote run.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `apps/server/src/modules/identity/infrastructure/schema.ts` | Added `invitations` (RLS) and `password_reset_tokens` |
| `apps/server/src/modules/identity/infrastructure/invitation.repository.ts` | Invitation CRUD, preview/accept security-definer lookups, lock/mark accepted |
| `apps/server/src/modules/identity/infrastructure/password-reset.repository.ts` | Single-use token insert/consume/revoke |
| `apps/server/src/modules/identity/application/invitation.service.ts` | Create/preview/accept/revoke with permission checks, outbox enqueue, audit |
| `apps/server/src/modules/identity/application/password-reset.service.ts` | Forgot (always 202) and reset with session revocation/audit |
| `apps/server/src/modules/identity/application/auth-rate-limit.service.ts` | Redis + local fallback counters for login/forgot |
| `apps/server/src/modules/identity/application/auth-email-templates.ts` | Invitation/reset link builder and email payloads |
| `apps/server/src/modules/identity/application/auth.service.ts` | Audit + rate limit integration; public session creation with preferred org |
| `apps/server/src/modules/identity/interface/auth.controller.ts` | Password forgot/reset and invitation preview/accept endpoints |
| `apps/server/src/modules/identity/interface/org-invitation.controller.ts` | Create/revoke org invitation endpoints |
| `apps/server/src/modules/identity/interface/auth.dto.ts` | DTOs: forgot/reset, invitation summary/preview/accept, org role enum |
| `apps/server/src/modules/audit/*` | New audit module: schema, entry type, write service through SQL function |
| `apps/server/src/modules/tenancy/application/tenancy.service.ts` | Membership lookup for permission checks and add-member helper |
| `apps/server/src/modules/tenancy/domain/membership.ts` | Added `org.manage_members` and `audit.view` permissions for owner/admin |
| `apps/server/src/platform/outbox/*` | Outbox enqueue service, relay worker service with retry/dead-letter/idempotency |
| `apps/server/src/platform/cache/redis.service.ts` | Added `ensureConnected` |
| `apps/server/src/platform/config/config.ts` | Link bases, TTLs, rate-limit and outbox settings; production link requirements |
| `apps/server/src/main.worker.ts` | Relay worker entrypoint; package script `worker` |
| `apps/server/drizzle/0002_chilly_madripoor.sql` | Tables, indexes, FKs, RLS, append-only trigger, security-definer functions |
| `apps/server/test/integration/infrastructure.e2e.spec.ts` | Updated migration/table counts, RLS checks and append-only audit test |
| `apps/server/test/integration/identity-email.e2e.spec.ts` | 8 Testcontainers tests for invitations/reset/outbox/rate-limit/audit |
| `apps/server/src/platform/config/config.spec.ts` | New defaults/production settings |
| `apps/server/test/app-version.e2e.spec.ts` | OpenAPI path/schema assertions updated |
| `apps/mobile/lib/features/auth/*` | New feature: domain ports/models, token manager/controller, generated-client repository, secure store, device info, cleaner, interceptor, screens |
| `apps/mobile/lib/app/app.dart`, `router` composition | GoRouter auth routes, gate/auth redirects, version gate child composition |
| `apps/mobile/lib/app/bootstrap.dart` | Wires generated APIs, secure storage, token manager and interceptor |
| `apps/mobile/lib/app/shell/app_shell.dart` | Optional org-switch chip and sign-out action |
| `apps/mobile/lib/features/system/version_gate_screen.dart` | Optional child instead of hardcoded shell |
| `apps/mobile/lib/l10n/app_en.arb` | Auth strings and placeholders; regenerated localizations |
| `packages/design_system/lib/src/components/reliability_text_field.dart` | Shared text field component/tokens |
| `apps/mobile/test/features/auth/*` | Fakes, token-manager, controller, interceptor and widget tests |
| `apps/mobile/test/app/app_test.dart`, golden test | Updated for auth gate/signed-in shell and golden AppShell harness |
| `docs/adr/0011-...`, `docs/agent/DECISIONS.md`, `OPEN_QUESTIONS.md`, `IMPLEMENTATION.md`, manifests, README status | Decisions/status/Q-008/manifests/readme |

### Contracts and behaviour

- New OpenAPI operations (14 -> 20 implemented): `POST /v1/auth/password/forgot`, `POST /v1/auth/password/reset`, `GET /v1/auth/invitations/{token}`, `POST /v1/auth/invitations/{token}/accept`, `POST /v1/orgs/{orgId}/invitations`, `DELETE /v1/orgs/{orgId}/invitations/{invitationId}`; generated client updated. Verified via OpenAPI drift hash and Dart client tree hash.
- Invitation tokens `inv_<32-byte base64url>` hashed SHA-256; reset tokens `pr_...`; both expiry checked on preview/accept/consume. Unknown/expired/revoked invitation returns stable errors (`invitation_not_found` 404, `invitation_expired` 410); duplicate pending returns `invitation_exists`; existing member `already_member`; non-member org access `access_removed` 403.
- Outbox: `email.send` row in same transaction; relay claim leases rows with `FOR UPDATE SKIP LOCKED`, increments attempts, calls `EmailSender` with `outbox-<row id>` idempotency key, exponential backoff `base * 2^(attempts-1)` capped 60 min, dead-letters non-retryable or attempts >= max, clears payload to `{}` on publish. Worker polls at configured interval; API process does not poll.
- Rate limits: failed login per email (default 8/900s) and per IP (30/900s); forgot per email (5/900s) and IP; 429 `rate_limited` with `retryAfterSeconds`.
- Audit: `write_audit_log` function + append-only trigger; `audit_logs` RLS-scoped by org; actions include register/login success/failure/logout/MFA verify/enable/session revoke/invitation create/accept/revoke/password reset requested/completed; no secrets/passwords/tokens in events.
- Mobile: token manager single-flight refresh; access token in memory; refresh only in secure storage; interceptor attaches bearer, skips login/mfa/refresh/logout/password/invitation public calls, refreshes once on 401 and retries; 403 `access_removed` raises access-removed event; session expiry clears secure storage+cache and routes to sign-in with notice; org switch/logout clears org-scoped storage keys (`org.cache.*`) through cleaner port; all screens ARB localized; phone verification absent.

### Configuration and dependencies

- New env vars: `INVITATION_LINK_BASE_URL`, `PASSWORD_RESET_LINK_BASE_URL` (required in production), `INVITATION_TTL_HOURS`, `PASSWORD_RESET_TTL_MINUTES`, `LOGIN_RATE_LIMIT_MAX_ATTEMPTS`, `LOGIN_RATE_LIMIT_WINDOW_SECONDS`, `LOGIN_RATE_LIMIT_IP_MAX_ATTEMPTS`, `FORGOT_RATE_LIMIT_MAX_ATTEMPTS`, `OUTBOX_MAX_ATTEMPTS`, `OUTBOX_RETRY_BASE_DELAY_SECONDS`, `OUTBOX_LEASE_SECONDS`, `OUTBOX_POLL_INTERVAL_MS`.
- No new packages; lock files unchanged. Resend remains environment-only; tests use fake `EmailSender`.
- No real secrets committed; `.env.example` updated with placeholders.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Compose + migration | `pnpm infra:up` (containers healthy), `pnpm --filter @reliabilityos/server db:migrate` | Migration `0002_chilly_madripoor` applied |
| Backend format | `pnpm --filter @reliabilityos/server format:check` | Pass |
| Backend typecheck | `pnpm --filter @reliabilityos/server typecheck` | Pass |
| Backend lint | `pnpm --filter @reliabilityos/server lint` | Pass |
| Backend tests | `pnpm --filter @reliabilityos/server test` | 39 passed across 7 files; identity-email 8 passed |
| Backend build | `pnpm --filter @reliabilityos/server build` | Pass |
| OpenAPI drift | regenerate + SHA-256 compare | No drift (`611ADF6A...`) |
| Dart client drift | `pnpm api:dart:generate` + tree hash compare | No drift (`3F43063B...`) |
| API contracts | `dart format --set-exit-if-changed`, `dart analyze`, `dart test` | Pass; 2 tests passed |
| Mobile format/analyze | `dart format --set-exit-if-changed .`, `flutter analyze` | Pass |
| Mobile tests | `flutter test` | 54 passed (app, architecture, config, auth unit/interceptor/widget, golden) |
| Design system | `dart format --set-exit-if-changed`, `flutter analyze`, `flutter test` | Pass; 6 tests passed |
| Seal tool | `feature_seal check` after reseal | 11 features sealed; no drift |
| GitHub Actions | not run | Remote CI not verified |

### Not verified

- Live Resend invitation/reset email delivery (fake sender in tests only); delivery callbacks/webhooks.
- Device/emulator run, iOS build, deep-link opening on a device.
- Phone verification and later-stage features.
- Remote GitHub Actions.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `server.identity` | `sha256:9ed3c6f7…` | `sha256:4a05999c1b79fdcc33020ee573d629c4c5ca92aa227e7f144abd9880e6df95e0` | Invitations/reset/rate limit/audit integration/tests |
| `server.audit` | none | `sha256:e19e1bd3d5736da8ce78b6f38ea2268d9dd969602a1dc58784a6b19f390017a0` | New audit module |
| `server.tenancy` | `sha256:139d7b60…` | `sha256:2b44da0545a9d2e46a1410d9c2e00ef8691c51a4193b401e5b0d3d8a37923905` | Membership permissions/lookup/add |
| `server.platform` | `sha256:4e7b832d…` | `sha256:e55052d955d2fcf10adfadf380fe539a9c27f948cac56764129d02ac58a7c179` | Outbox/config/worker/migration/tests |
| `api.contracts` | `sha256:cc224c91…` | `sha256:396fc58ad3393dd8026314cade27800698c00b9be0c36a821478b75be7a55858` | Regenerated contract/client |
| `design_system.foundation` | `sha256:e8018faf…` | `sha256:6571ef4d6f4984dae40b4e8a7e9941724e712fa58acba10955217c4ce4214e50` | New shared text field |
| `mobile.auth` | none | `sha256:fb015287a3a443dcbdbeae82e20c79473cb589761b42efd5b17a82170ab7f205` | New auth feature |
| `mobile.bootstrap` | `sha256:de2f002b…` | `sha256:9c6c24f32eff1d52dd12fcb00bf166be444540819f8241e89e4141650ed67fe2` | Router/bootstrap/l10n/app tests |
| `mobile.system.version_gate` | `sha256:e4a27915…` | `sha256:3bc72233ed9e216fbc3709ad398a62d8af3de25e67d362d432d1d05ff2079bc8` | Version gate child composition |
| `repo.foundation` | `sha256:6d3f58b5…` | `sha256:af59b742650c243c46b9c1107d268a386ad645b92f055b8c3cf44c98ba60b0ed` | README/AGENTS state |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No change |

- Session file SHA-256: recorded in `docs/agent/SESSIONS.sha256` via `seal-session`.
- Exact seal hashes are in each `docs/agent/seals/<feature>.json` and `SEALS_CHANGELOG.md`.

## Problems and solutions

- `identity-email` audit query compared `target_id` text with a UUID parameter; fixed with `$1::text`.
- Mobile `flutter analyze` found Riverpod 3 `AsyncValue` has no `valueOrNull`; switched to `.value`, typed `Override` issue avoided by constructing `ProviderScope` inline, and fixed generated `mfaMethods` null-safe mapping.
- Lint flagged `async` fake email sender without `await`; changed to Promise-returning implementation.
- `identity-email` outbox relay test initially could pick prior pending rows; drained earlier outbox rows and cleared captured fake messages before retry assertions.
- Generated model constructor names (`ApiAuthRepository(authApi, meApi)` positional; device nested builder uses `.replace`).
- Session start docs typo path corrected by moving file to `docs/agent/IMPLEMENTATION.md`.

## Decisions and open questions

- ADR-0011 accepted; D-017 and D-018 added.
- Q-008 added (mobile deep links for invitation/reset emails; default env link bases + query-token routes; blocked by Q-004 platform identifiers).
- Q-001 resolved; Q-002/Q-003/Q-005/Q-006/Q-007 unchanged.

## Next session starts with

1. Review/explicitly assign the next stage; do not start later stages without assignment.
2. Resolve Q-004/Q-008 for mobile deep-link device verification and rotate Resend key.
3. Configure production secrets/link base URLs and verify live Resend email acceptance on a real address.

## Addendum 1 — filename correction

The technical record table above lists `apps/mobile/test/app/app.test.dart`; the actual path is `apps/mobile/test/app/app_test.dart`.
