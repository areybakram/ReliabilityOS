# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-30 (session `S-0007`)

## Plain-English status

- **Stage B is complete for the buildable scope.** Phone verification is not built because SMS/voice providers remain deferred.
- Backend identity/tenancy now covers owner registration, password login, TOTP MFA setup/verify/recovery codes, rotating refresh tokens with grace, logout, `/v1/me`, session list/revoke, invitations (create/preview/accept/revoke/expiry), forgot/reset password with single-use expiring tokens, login/forgot rate limiting, append-only audit logs and Resend email delivery through a transactional outbox relay.
- Invitation and password-reset links are built from environment-configured base URLs; invitation/reset email rows are enqueued inside the identity transaction and sent by a separate outbox worker outside database transactions with retries, dead-lettering and idempotency keys. Automated tests use a fake email sender and never call Resend.
- Migration `0002_chilly_marzipoor` adds `invitations`, `password_reset_tokens`, `audit_logs`, outbox `dead_lettered_at`, forced RLS on `invitations`/`audit_logs`, append-only audit trigger and narrow `SECURITY DEFINER` invitation/audit functions. It is applied to the local Compose database and exercised by Testcontainers integration tests. Backend tests: 39 passed across 7 files.
- The API contract and generated Dart client were regenerated with 6 additional operations (password reset request/complete, invitation preview/accept, invitation create/revoke).
- Mobile auth feature is built against the generated client: sign-in, MFA code/recovery, forgot/reset password, accept invitation, organisation switch, secure refresh-token storage, in-memory access tokens, single-flight refresh with one 401 retry, session-expired/access-removed handling, and org-scoped cache clearing on switch/logout. All user-facing strings are in ARB files.
- Mobile **phone verification is not built**. Push flows and later-stage incident features are not built. The app still uses the Stage A five-tab placeholder shell after sign-in. Direct from-email deep-link handoff is awaiting platform link registration (Q-008/Q-004).
- Eleven feature seals exist after this change (adds `server.audit` and `mobile.auth`).
- Messaging scope unchanged: push is the only paging channel; Resend transactional email is enabled server-side; WhatsApp, SMS, voice and Slack remain deferred.

## Backend Stage B completed in S-0007

### Invitations and password reset

- Identity schema/migration `0002_chilly_madripoor.sql`: `invitations` (org-scoped, forced RLS, token hash, expiry/accept/revoke fields), `password_reset_tokens` (token hash, single-use), `audit_logs` (RLS read by org context, append-only trigger), outbox `dead_lettered_at` column and dispatch index.
- Invitation operations:
  - `POST /v1/orgs/{orgId}/invitations` (owner/admin `org.manage_members`; owner-only grant of owner role; duplicate pending/existing member conflicts; enqueues email in same transaction; audits).
  - `DELETE /v1/orgs/{orgId}/invitations/{invitationId}` (owner/admin; revoke; audits).
  - `GET /v1/auth/invitations/{token}` public preview through `auth_invitation_preview` `SECURITY DEFINER` function.
  - `POST /v1/auth/invitations/{token}/accept` public acceptance through `auth_invitation_for_accept` locking function; creates or links account (existing accounts must re-enter current password), adds membership atomically, marks accepted, audits, starts session on the invited organisation.
- Password reset:
  - `POST /v1/auth/password/forgot` always returns 202 (rate limited; unknown addresses identical; known accounts get a new single-use token + outbox email in one transaction and older tokens revoked).
  - `POST /v1/auth/password/reset` consumes token once (expiry/reuse enforced), updates password hash, revokes all sessions and remaining reset tokens, audits.
- Link bases/TTLs config: `INVITATION_LINK_BASE_URL`, `PASSWORD_RESET_LINK_BASE_URL` (required in production), `INVITATION_TTL_HOURS`, `PASSWORD_RESET_TTL_MINUTES`.

### Outbox relay and email worker

- `platform/outbox`: `OutboxService` inserts `email.send` rows; `OutboxRelayService` claims due rows with `FOR UPDATE SKIP LOCKED` + lease, calls `EmailSender` outside the transaction with idempotency key `outbox-<id>`, retries retryable failures with exponential backoff, dead-letters permanent/exhausted failures, clears payload after publish and publishes a Redis notification hint.
- `src/main.worker.ts` runs the relay loop in a separate process (`pnpm --filter @reliabilityos/server worker`); the API process does not poll the outbox. Config: `OUTBOX_MAX_ATTEMPTS`, `OUTBOX_RETRY_BASE_DELAY_SECONDS`, `OUTBOX_LEASE_SECONDS`, `OUTBOX_POLL_INTERVAL_MS`.

### Rate limiting and audit

- `AuthRateLimitService` uses Redis counters with in-process fallback; failed logins counted per email and IP, forgot-password per email and IP; 429 `rate_limited` includes `details.retryAfterSeconds`; successful login clears the email counter.
- `AuditModule`/`AuditService` writes through `write_audit_log` `SECURITY DEFINER` function; `audit_logs` is append-only (trigger rejects update/delete). Events recorded: register, login success/failure, logout, MFA verify/enable, session revoke/revoke-others, invitation create/accept/revoke, password reset requested/completed. No passwords, raw tokens or recovery codes are stored.

### Contract/client

- OpenAPI regenerated with new operations and schemas; generated Dart client regenerated with pinned OpenAPI Generator 7.29.0 (`dart-dio`).

## Mobile auth feature completed in S-0007

- Feature-first module `apps/mobile/lib/features/auth`: pure `domain`, `application`, `data`, `presentation`.
- Domain ports/models: auth user/session/tokens/MFA/invitation/profile, failure codes, repository, token store, device info, org-scoped data cleaner, injectable clock.
- `AuthTokenManager`: refresh token written only to secure storage, access token kept in memory, single-flight refresh, clears storage on session expiry.
- `AuthController` (Riverpod): restore session from refresh token + `/v1/me`, sign-in and MFA/recovery, forgot/reset, invitation preview/accept, organisation switch, sign-out, session-expired and access-removed handlers; clears org-scoped storage keys through the cleaner port.
- Dio `AuthHttpInterceptor`: attaches bearer tokens, skips public auth endpoints, refreshes and retries once on 401, raises session-expired/access-removed events, preserves network errors.
- Generated-client repository (`ApiAuthRepository`) maps generated models/errors only.
- `flutter_secure_storage` store for refresh token, active organisation id and installation UUID; `package_info_plus` device context provider.
- Screens: sign-in (M01), MFA code/recovery (M02), forgot/reset password, accept invitation preview/form (M04), organisation switch sheet (M08), access removed (M50-style), session-expired notice on sign-in (M51-style); GoRouter routes and gate/version composition in `lib/app`.
- Design system: added shared `ReliabilityTextField` component/tokens; no local visual tokens in auth screens.
- All user-facing strings in `apps/mobile/lib/l10n/app_en.arb`; generated localization files updated.

## Verification

| Check | Actual result |
| --- | --- |
| Local migration | `db:migrate` applied `0002_chilly_madripoor` to Compose DB |
| Backend format/typecheck/lint | Prettier check, tsc, eslint pass |
| Backend tests | 39 passed across 7 files (unit/HTTP + infrastructure + auth + identity-email integration) |
| Identity-email integration tests | 8 passed: invitation create/preview/accept, permissions/duplicates, revoke/expiry, existing-account link, forgot/reset/session revocation, outbox retry/idempotency/dead-letter, login rate limit, audit persistence/redaction |
| Backend build | Pass |
| OpenAPI drift | No drift (regenerate hash unchanged) |
| Dart client drift | No drift (regenerate tree hash unchanged) |
| API contracts package | Format/analyze pass; 2 tests pass |
| Mobile format/analyze | Format check and `flutter analyze` pass |
| Mobile tests | 54 passed across app, architecture, config, auth unit/interceptor/widget, golden shell |
| Design system | Format/analyze pass; 6 tests pass including golden |
| Seal tool | Checks run; 11 features sealed after reseal |
| Source export / CI | `sync_spec` not re-run unless CI; GitHub Actions not run remotely |

### Not done / not verified

- Phone verification (SMS/voice providers deferred).
- Live Resend send for invitation/reset flows; provider webhooks/delivery proof absent.
- Mobile deep-link platform association (App Links/Universal Links) pending Q-004/Q-008.
- Emulator/device UI run, iOS build, push flows, later-stage incident/on-call features.
- GitHub Actions remote run; Resend key rotation from prior session remains an operational follow-up.

## Feature seals

- `repo.foundation`
- `api.contracts`
- `design_system.foundation`
- `tooling.feature_seal`
- `server.platform`
- `server.tenancy`
- `server.identity`
- `server.audit`
- `mobile.bootstrap`
- `mobile.system.version_gate`
- `mobile.auth`

## Next steps

1. Decide next stage assignment; do not start later stages without assignment.
2. Resolve Q-004 (final identifiers/providers) and Q-008 (mobile deep links) before device verification of invitation/reset email links.
3. Configure production `INVITATION_LINK_BASE_URL`, `PASSWORD_RESET_LINK_BASE_URL`, `RESEND_API_KEY`, `EMAIL_FROM`, `JWT_SECRET`, `AUTH` secrets, then rotate Resend key.
4. Add push notification flows when assigned.
