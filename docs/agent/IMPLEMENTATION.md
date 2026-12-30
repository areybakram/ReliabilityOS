# Implementation state

> Read this first. It always describes the real current state of the repository, not the target state.

Last updated: 2026-12-30 (session `S-0006`)

## Plain-English status

- **Stage A is complete. Stage B is in progress — backend identity slice only.**
- Backend now has real user accounts, owner registration with an organisation, password login, TOTP MFA setup/verify and recovery codes, rotating refresh tokens with a 30-second grace window, logout, `/v1/me`, and session list/revoke.
- `organizations` and `memberships` use forced PostgreSQL row-level security driven by transaction-local `app.org_id`/`app.user_id`; registration creates user + organisation + owner membership atomically.
- The new identity migration is applied to the local Compose database and exercised by auth integration tests with disposable PostgreSQL 17 + Redis 7 containers. Backend tests: 30 passed.
- The API contract and generated Dart client were regenerated with the 13 new auth/me operations. Mobile **auth UI has not been built yet** — the app still shows the Stage A five-tab "Not built yet" shell after the version gate.
- Still missing from Stage B: invitations, forgot/reset password endpoints and email outbox delivery, login rate limiting, audit persistence, phone verification (blocked by no SMS provider), and all mobile auth/organisation screens.
- Messaging scope unchanged: push is the only paging channel; Resend transactional email provider exists but is not yet called by auth flows. WhatsApp, SMS, voice and Slack are deferred.
- Nine feature seals exist after this change.

## What was built in S-0006

### Backend identity and tenancy

- Drizzle schema: `users`, `sessions`, `refresh_tokens`, `mfa_recovery_codes`, `organizations`, `memberships`; migration `0001_big_harry_osborn.sql` includes forced RLS and member-read policy on organisations.
- Tenant context helpers: `DatabaseService.withUserContext`, `withOrgContext`, `withTransaction`, `setOrgContext`.
- Tenancy module: organisation provisioning, membership listing, role → permission mapping.
- Identity module:
  - `POST /v1/auth/register` (email, password, fullName, organisationName, device) → owner account + org + session.
  - `POST /v1/auth/login` → session or MFA challenge.
  - `POST /v1/auth/mfa/verify`, `POST /v1/auth/mfa/recovery`.
  - `POST /v1/auth/refresh`, `POST /v1/auth/logout`.
  - `POST /v1/auth/mfa/totp/setup`, `POST /v1/auth/mfa/totp/enable`, `POST /v1/auth/mfa/recovery-codes/regenerate`.
  - `GET /v1/me`, `GET /v1/me/sessions`, `POST /v1/me/sessions/revoke-others`, `DELETE /v1/me/sessions/{sessionId}`.
- Global auth guard with `@Public()` exceptions for app version, health and public auth endpoints. Protected requests verify the JWT and confirm the DB session is active, so logout/revocation takes effect immediately.
- Password hashing Argon2id; JWT access tokens 10 minutes; opaque refresh tokens stored as SHA-256 hashes; rotation + reuse handling; MFA secrets AES-256-GCM encrypted; 96-bit recovery codes stored hashed and consumed atomically.
- Config additions: `JWT_SECRET`, `MFA_ENCRYPTION_KEY` (production required; local defaults). New dependencies: `argon2 0.45.3`, `jose 6.3.1`, `otpauth 9.6.0`.

### Contract/client

- OpenAPI regenerated with the 13 new operations and auth/me schemas; generated Dart client regenerated into `packages/api_contracts/lib`.
- Existing app version gate still compiles/tests against the regenerated client.

## Verification

| Check | Actual result |
| --- | --- |
| Local migration | `db:migrate` applied migration 0001 to Compose DB |
| Backend format/typecheck/lint | Pass |
| Backend tests | 30 passed across 6 files (19 unit/HTTP + 6 infrastructure integration + 5 auth integration) |
| Auth integration tests | 5 passed: register/duplicate/me, bad/good login, MFA enrollment/verify/recovery single-use, refresh/grace/revoke-others/logout, unknown fields/tampered JWT |
| Infrastructure integration tests | 6 passed incl. RLS enabled/forced and zero rows without context |
| Backend build | Pass |
| OpenAPI drift | No drift |
| API contracts | 2 tests pass; analyze passes |
| Mobile Stage A tests | 24 non-golden + 1 golden pass; analyze passes |
| Design system | 5 non-golden + 1 golden pass |
| Seal tool | 6 tests pass |
| Source export | Pass |
| GitHub Actions | Not run remotely |

### Not done / not verified

- Forgot/reset password, invitations and email outbox relay/worker (Resend not yet called by auth).
- Login rate limiting and audit-log persistence.
- Mobile auth screens, secure token storage/single-flight refresh in app, org switch UI.
- Phone verification (SMS/voice deferred).
- Emulator/device UI; iOS build; CI remote run.
- Rotate Resend key shared in chat.

## Feature seals

- `repo.foundation`
- `api.contracts`
- `design_system.foundation`
- `tooling.feature_seal`
- `server.platform`
- `server.tenancy` (new)
- `server.identity` (new)
- `mobile.bootstrap`
- `mobile.system.version_gate`

## Next steps

1. Finish remaining Stage B backend: invitations, forgot/reset password, outbox worker email dispatch, login rate limiting, audit persistence, sessions endpoint polish.
2. Build mobile auth feature (sign-in, MFA code/recovery, accept invitation, forgot/reset, org switch, secure session storage + single-flight refresh) against regenerated client.
3. Regenerate client per endpoint additions; run full affected tests and seals.
