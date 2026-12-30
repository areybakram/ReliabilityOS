# Session S-0006 — Stage B backend identity slice

- Date: 2026-12-30
- Phase: Stage B — identity and tenancy
- Status: Partial — backend identity core complete; invitations/email/ratelimit/audit and mobile auth not started
- Starting commit: `c6f6ce9`
- Ending state: backend auth slice in working tree; changes uncommitted
- Features: `server.identity` (new), `server.tenancy` (new), `server.platform`, `api.contracts`, `repo.foundation`

## Read this first

The backend now has real accounts. An owner can register with an organisation, sign in with email/password, enrol TOTP MFA and recovery codes, refresh rotating tokens, log out, see their profile/organisations and manage sessions. Organisations and memberships use forced row-level security.

This is only the **backend half** of Stage B. Mobile sign-in/MFA/invitation screens are not built. Invitations, forgot/reset password, email outbox delivery, login rate limiting and audit persistence are still missing. The app still opens the Stage A five-tab placeholder shell after the version gate.

Docker had stopped when this session began; it was restarted and the new migration was applied locally. All backend tests (30), API client tests and Stage A mobile/design tests pass.

## What we built today

- New tenancy schema (`organizations`, `memberships`) with forced RLS, permission mapping and a tenancy service.
- New identity schema (`users`, `sessions`, `refresh_tokens`, `mfa_recovery_codes`), migration `0001_big_harry_osborn.sql`.
- Registration (owner + org atomic), login, TOTP setup/enable, MFA verify/recovery, recovery-code regeneration, refresh rotation/grace/reuse protection, logout, `/v1/me`, sessions list/revoke.
- Global auth guard with public route metadata; DB-checked sessions; short-lived JWT access tokens; Argon2id password hashes; AES-256-GCM-encrypted TOTP secrets; hashed one-time recovery codes.
- Config validation additions `JWT_SECRET` and `MFA_ENCRYPTION_KEY` (production required).
- Auth DTOs/OpenAPI operations (13) and regenerated Dart client.
- Auth Testcontainers suite (5 tests) plus RLS/migration checks; all backend tests 30 passed.
- ADR-0010 and decisions D-016; feature manifests for identity/tenancy.

## What is still not done

- Invitations (create/preview/accept/revoke) and forgot/reset password.
- Email outbox relay/worker using Resend; currently auth flows send no email.
- Login rate limiting and audit persistence.
- Phone verification (SMS/voice deferred).
- Mobile auth screens, session persistence/refresh in app, org switch UI.
- No emulator/physical-device run, no iOS build, no GitHub Actions run.
- No push flows.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `apps/server/src/modules/tenancy/domain/membership.ts` | Role/permission mapping and membership types |
| `apps/server/src/modules/tenancy/infrastructure/schema.ts` | `organizations`, `memberships` Drizzle schema + RLS policies |
| `apps/server/src/modules/tenancy/application/tenancy.service.ts` | Org owner provisioning and membership listing with user context |
| `apps/server/src/modules/identity/infrastructure/schema.ts` | Users, sessions, refresh tokens, recovery codes |
| `apps/server/src/modules/identity/infrastructure/auth.repository.ts` | SQL auth/session/recovery/MFA persistence operations |
| `apps/server/src/modules/identity/infrastructure/password-hasher.ts` | Argon2id hash/verify |
| `apps/server/src/modules/identity/infrastructure/token.service.ts` | JWT access/MFA challenge tokens, refresh tokens/hash/expiry, TTL constants |
| `apps/server/src/modules/identity/infrastructure/mfa-secret.cipher.ts` | AES-256-GCM TOTP secret envelope |
| `apps/server/src/modules/identity/infrastructure/totp.service.ts` | TOTP secret/URI/validation via `otpauth` |
| `apps/server/src/modules/identity/application/auth.service.ts` | All auth/me/session use cases |
| `apps/server/src/modules/identity/interface/auth.dto.ts` | Validation + Swagger DTOs for auth/me/sessions |
| `apps/server/src/modules/identity/interface/auth.controller.ts` | Auth and Me controllers |
| `apps/server/src/modules/identity/interface/auth.guard.ts` | Global JWT + active-session guard |
| `apps/server/src/modules/identity/interface/current-auth.decorator.ts` | Auth context param decorator |
| `apps/server/src/platform/security/public.decorator.ts` | Public-route metadata |
| `apps/server/src/platform/database/database.service.ts` | Transaction/user/org context helpers |
| `apps/server/src/platform/config/config.ts` | Added JWT/MFA secrets and production checks |
| `apps/server/src/app/app.module.ts` | Registers identity/tenancy; app-version/health marked Public |
| `apps/server/drizzle/0001_big_harry_osborn.sql` | New tables/indexes/FKs/RLS/forced RLS/member-read policy |
| `apps/server/test/integration/auth.e2e.spec.ts` | 5 auth integration tests |
| `apps/server/test/integration/infrastructure.e2e.spec.ts` | Updated for 2 migrations/8 tables + forced RLS no-context checks |
| `packages/api_contracts/*` | Regenerated OpenAPI + Dart client (auth/me models/APIs), updated contract test |
| `apps/server/package.json`, `pnpm-lock.yaml` | Added argon2, jose, otpauth; approved argon2 build |
| `docs/adr/0010-identity-auth-foundation.md` | Auth/session/RLS decisions |
| `docs/agent/features/server.{identity,tenancy}.yaml` | New backend feature manifests |
| READMEs, AGENTS, implementation/decisions | Stage B backend slice status |

### Security and behaviour

- Passwords: Argon2id, memory 19456 KiB, timeCost 2, parallelism 1; hashes only.
- Access JWT: HS256, 10 minutes, claims `typ=access`, `sub=userId`, `sid=sessionId`; secret from `JWT_SECRET`.
- Refresh token: opaque `rt_<32 random bytes base64url>`, SHA-256 hash stored; 30-day session/token expiry.
- Rotation: current token rotates to a new row; the previous token can retry inside a 30-second grace window; reuse after grace revokes the session. A concurrent grace retry revokes the previous replacement and issues a newer token.
- Guard: global; `@Public` bypass for version, health and public auth routes; protected routes verify JWT and require an active, unexpired, non-revoked session row.
- MFA: TOTP setup id + 10-minute pending secret; enable confirms code and replaces recovery codes; secret encrypted AES-256-GCM with `MFA_ENCRYPTION_KEY`.
- Recovery codes: 10 codes, 96 bits entropy via `randomBytes(12)`, formatted 6 groups, hashed SHA-256, consumed atomically once.
- MFA challenge: 5-minute JWT `typ=mfa`; carries device context; cannot pass access-token verification.
- Registration: normalized lowercase email, unique index; user/org/owner membership in one transaction; duplicate email → 409 `email_taken`.
- RLS: `organizations` and `memberships` enabled + forced. Policies use `app.org_id`/`app.user_id`; member-read policy lets a user read own organisation names for membership listing. Without context both tables return 0 rows.
- `/v1/me` returns user + organisations with role/status/permissions. `/v1/me/sessions` marks the current session; revoke-others leaves current active; single revoke checks ownership.
- Logout by refresh token revokes its session; access token immediately fails via DB guard.
- Unknown fields rejected by validation pipe; auth errors use `{code, message, requestId}`.

### Dependencies and configuration

- Added `argon2@0.45.3`, `jose@6.3.1`, `otpauth@9.6.0`; `argon2` added to pnpm onlyBuiltDependencies and rebuilt.
- New config: `JWT_SECRET`, `MFA_ENCRYPTION_KEY`; docs/example use local placeholders; production requires both and rejects a non-32-byte MFA key.
- No new secret was committed. Existing local `.env` does not define JWT/MFA, so dev defaults are used; production must set fresh random values.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Compose + migration | `pnpm infra:up`, `pnpm --filter @reliabilityos/server db:migrate` | Containers healthy; migration 0001 applied (Docker had been stopped and was restarted) |
| Backend format/typecheck/lint | server scripts | Pass |
| Backend tests | `pnpm --filter @reliabilityos/server test` | 30 passed across 6 files: 19 unit/HTTP + 6 infrastructure integration + 5 auth integration |
| Auth Testcontainers suite | `vitest run test/integration/auth.e2e.spec.ts` | 5 passed |
| Infrastructure Testcontainers suite | `vitest run test/integration/infrastructure.e2e.spec.ts` | 6 passed, including RLS enabled/forced |
| Backend build | `pnpm --filter @reliabilityos/server build` | Pass |
| OpenAPI generation drift | regenerate + hash | No drift |
| API contracts package | analyze + test | 2 passed |
| Mobile Stage A tests | analyze + non-golden/golden | 24 + 1 passed (prior checks; generated client still compiles) |
| Design system | analyze + tests | 5 + 1 passed (unchanged) |
| Seal tool | tests | 6 passed |
| Feature seals | check | 9 features sealed, no drift |

### Not verified

- Invitation/password-reset/email delivery flows.
- Rate-limit/reuse-after-grace abuse testing (grace path and revoke tested; waiting past 30s not).
- Mobile auth UI/session handling and org switching.
- GitHub Actions run.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `server.identity` | none | `sha256:9ed3c6f7e8938835302104d53fb2894467bdf7bd31e725384b1609011d243f7c` | New identity feature |
| `server.tenancy` | none | `sha256:139d7b60813e1008644451148de2cd57129a2c664df860ac4a2768e37647da5a` | New tenancy feature |
| `server.platform` | `sha256:5d7c4358…` | `sha256:4e7b832dc8d8095ff93ba2cd2653e6d65918b82dc79f7712820c969ba5c6fe3c` | Migration/config/guard wiring/docs |
| `api.contracts` | `sha256:5e2f86bd…` | `sha256:cc224c91929319a66846bcc285ee969e4c3065a61bb363d6c672f8acb92eb43f` | Regenerated contract/client |
| `repo.foundation` | `sha256:9e4c0b29…` | `sha256:6d3f58b5b2785e070dc1337b4c8d59f3d44f93771ce383d30ad2ee1747e0f5d8` | Lockfile/CI/docs state |
| `design_system.foundation` | `sha256:e8018faf…` | unchanged | No change |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No change |
| `mobile.bootstrap` | `sha256:de2f002b…` | unchanged | No change |
| `mobile.system.version_gate` | `sha256:e4a27915…` | unchanged | No change |

Session SHA-256 is in `docs/agent/SESSIONS.sha256`.

## Problems and solutions

- **Docker Desktop stopped between sessions**, causing the first migration attempt to fail. Restarted Docker Desktop, ran `pnpm infra:up`, then migration succeeded.
- **Nested device DTO was rejected as unknown field.** Added `@ValidateNested()` to Register/Login device contexts; auth tests pass.
- **Argon2 build scripts are blocked by pnpm 10 by default.** Added `argon2` to `onlyBuiltDependencies` and rebuilt; hashing verified.
- **Drizzle `.link(table)` policy syntax type error.** Removed `.link` usage inside table callback; migration was already generated with policies, and forced-RLS/member-read policy were added as reviewed SQL.
- **Existing OpenAPI e2e test expected one path.** Updated to assert implemented auth/me paths and new schemas.
- **Lint enum comparison warning** between DB string and DTO enum; compare with `'ios'` literal.
- **Recovery code entropy** increased from 48 to 96 bits before testing.

## Decisions and open questions

- ADR-0010 accepted; D-016 added.
- Q-001 resolved; Q-002 to Q-007 unchanged.
- Stage B remaining decisions: invite/reset link destination, email outbox worker design, rate-limit policy, audit storage.

## Next session starts with

1. Finish backend Stage B: invitations, password reset, outbox worker + Resend email, login rate limiting, audit persistence.
2. Regenerate OpenAPI and Dart client; implement mobile auth feature against real endpoints.
3. Rotate Resend key shared in chat.
