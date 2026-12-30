# ADR-0010: Identity auth foundation

- Status: Accepted
- Date: 2026-12-29
- Deciders: Implementation agent under the architecture document

## Context

Stage B starts with identity and tenancy. Passwords, session tokens, MFA secrets, recovery codes and tenant rows need safe defaults before product screens can rely on them. Docker/PostgreSQL/Redis and Testcontainers are now available for real verification.

## Decision

- Passwords use Argon2id (`memoryCost 19456`, `timeCost 2`, `parallelism 1`) via `argon2 0.45.3`; only hashes are stored.
- Access tokens are short-lived (10 minute) HS256 JWTs from `jose` signed with environment-only `JWT_SECRET`. Each token carries user id and session id.
- Refresh tokens are opaque 32-byte random values; only SHA-256 hashes are stored. Tokens rotate on use; a 30-second grace window allows concurrent refresh retries; use after the grace window revokes the session.
- Sessions are database rows with device metadata, expiry and revocation. Protected requests verify the JWT and confirm the session is still active, so logout/revocation takes effect immediately for new requests.
- TOTP secrets are encrypted with AES-256-GCM using environment-only `MFA_ENCRYPTION_KEY`; setup uses a short-lived pending secret and setup id.
- MFA recovery codes are 10 one-time codes with 96 bits of entropy, stored as SHA-256 hashes and consumed atomically.
- Tenant tables (`organizations`, `memberships`) enable and force row-level security. Policies use transaction-local `app.org_id` and `app.user_id`. Registration creates user, organisation and owner membership in one database transaction.
- MFA challenge tokens are short-lived JWTs (`typ: mfa`) and cannot be used as access tokens.
- Cookies/CORS are not involved; mobile clients use bearer tokens. Auth responses never include password hashes, TOTP secrets or recovery code hashes; recovery codes are returned only once from setup/enable.

## Consequences

- Login rate limiting, audit log persistence, password reset and invitations are not in this slice and must be added before production release.
- Session validation adds one indexed session lookup per protected request; this is intentional for immediate revocation.
- HS256 is sufficient for one backend signing authority; asymmetric keys and rotation belong with production key management.
- The migration enables/forces RLS and includes a member-read policy on organisations; FORCE statements and the member-read policy are reviewed SQL beyond Drizzle's snapshot-generated statements.

## Alternatives considered

- Long-lived JWT access tokens without session lookup: rejected because revocation would be delayed.
- JWT refresh tokens: rejected because opaque hashed tokens are easier to rotate and revoke.
- Plaintext TOTP secrets: rejected because a database leak would expose second factors.
