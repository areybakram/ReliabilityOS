# Session S-0003 — Resend transactional email provider

- Date: 2026-12-29
- Phase: Stage A — backend platform foundation
- Status: Complete for this session; Stage A remains in progress
- Starting commit: `babbdca` (project initialization)
- Ending state: email provider implemented and tested; changes uncommitted
- Features: `server.platform`, `repo.foundation`

## Read this first

Transactional email is now set up through Resend. The backend can send an email from a provider-safe adapter, with the API key and sender address kept in environment configuration only.

A real test email was accepted by Resend. That proves provider acceptance, not inbox delivery. No recipient, API key or message content was written to the repo, docs or session records.

Email has been removed from the deferred-provider list. WhatsApp, SMS, voice and Slack remain deferred. The mobile app still has no product screens, and Windows still needs the pending reboot before Docker/PostgreSQL/Redis can be used.

**Security follow-up:** the API key was shared in chat during setup. Rotate it in Resend and replace the value in the git-ignored `apps/server/.env` or deployment secret store. The current key is not in git-tracked files.

## What we built today

- Added the Resend SDK and an `EmailSender` port with a `ResendEmailSender` adapter.
- Added environment settings `RESEND_API_KEY` and `EMAIL_FROM`; production requires both, development can omit the key and refuses to send until one is provided.
- Added safe provider errors with `providerCode` and `retryable` flags, Resend idempotency-key support and logs that omit recipients, subjects, bodies and keys.
- Added a server-side test command, `email:test`, that sends one test email without exposing a public API endpoint.
- Added unit tests for success, validation failure, rate-limit/network retryability and missing configuration.
- Removed email from `docs/backend/FUTURE_PROVIDERS.md`; added ADR-0008 and marked ADR-0007 superseded in part.
- Updated agent rules, README files and implementation state.

## What is still not done

- Email is not yet used by invitation, password-reset or notification flows; those modules do not exist yet.
- The outbox/worker dispatch path for email is not built yet. Identity flows must enqueue through outbox and call the provider outside a database transaction.
- Delivery webhooks/callbacks, bounce handling, templates and a verified production sending domain are future work.
- Docker Engine/PostgreSQL/Redis, migration application and Testcontainers tests remain unverified until the Windows reboot.
- No mobile design foundation or client-generation work happened in this session.
- No commit or push was made.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `apps/server/src/platform/config/config.ts` | Added `EmailSettings`, `RESEND_API_KEY`, `EMAIL_FROM`, development defaults and production requirements |
| `apps/server/src/platform/email/email.ts` | `EmailMessage`, `EmailSendResult`, `EmailSender`, tokens and `EmailSendError` |
| `apps/server/src/platform/email/resend-email.sender.ts` | Resend adapter, idempotency-key support, safe error mapping and logs |
| `apps/server/src/platform/email/email.module.ts` | Global module binding `RESEND_CLIENT` and `EMAIL_SENDER` |
| `apps/server/src/platform/email/send-test-email.ts` | CLI-only provider test command |
| `apps/server/src/platform/email/resend-email.sender.spec.ts` | Four provider unit tests |
| `apps/server/src/platform/config/config.spec.ts` | Added production Resend credential tests and email defaults |
| `apps/server/src/app/app.module.ts` | Registers `EmailModule` |
| `apps/server/package.json`, `pnpm-lock.yaml` | Added `resend 6.51.2` and `email:test` script |
| `apps/server/.env.example` | Added empty `RESEND_API_KEY` and local `EMAIL_FROM=onboarding@resend.dev` placeholder |
| `apps/server/.env` | Git-ignored local file containing the test key and local settings |
| `apps/server/README.md` | Documented Resend setup, local sender, secret rules and test command |
| `docs/backend/FUTURE_PROVIDERS.md` | Removed email from deferred providers; current scope is push paging + transactional email |
| `docs/adr/0008-transactional-email-via-resend.md` | Accepted email provider decision |
| `docs/adr/0007-push-only-provider-scope.md` | Marked superseded in part by ADR-0008 |
| `docs/agent/DECISIONS.md` | Added email decision D-013; updated D-011 |
| `AGENTS.md`, `README.md`, `docs/agent/IMPLEMENTATION.md` | Updated scope, secrets rule, commands and state |

### Behaviour and contracts

- `EmailSender.send(message)` accepts `to`, `subject`, `html`, optional `text`, optional `replyTo` and optional `idempotencyKey`.
- `ResendEmailSender` uses configured `EMAIL_FROM`; it passes a Resend request option `{ idempotencyKey }` only when supplied.
- Missing `RESEND_API_KEY` means `RESEND_CLIENT` is null; sending fails with `EmailSendError` code `email_not_configured`, non-retryable.
- Provider rejection returns a code from Resend's error name; 429 and 5xx (or no status code) are retryable, 4xx validation errors are not.
- Network/request exceptions become `provider_request_failed`, retryable.
- Logs contain provider name, provider message id on acceptance, and safe provider code/status on failure. They do not contain recipients, subject, HTML/text, or the API key.
- `email:test` loads `apps/server/.env`, takes `--to <address>` (required) and optional `--subject`, prints only the provider message id or a safe error code.
- No API endpoint, OpenAPI operation or mobile code changed. OpenAPI regeneration showed no drift.

### Dependencies and configuration

- Added `resend@6.51.2` to `apps/server`; lockfile updated.
- Local `.env` is ignored by `.gitignore` (verified with `git check-ignore`). `.env.example` contains no real key.
- Production config requires `RESEND_API_KEY` and `EMAIL_FROM`. Local development defaults `EMAIL_FROM` to `onboarding@resend.dev`; no key is defaulted.
- Local test used Resend's `onboarding@resend.dev` sender. Production must use a domain verified in Resend; the testing sender has recipient restrictions.
- A fresh-clone developer must copy `.env.example` to `.env` and provide their own key to send real email. All tests pass without a key because provider tests use fake clients and the HTTP surface does not send mail.
- Secret scan for the Resend key pattern found 0 matches outside the ignored `.env` (excluding dependency/build directories).
- No mobile dependency, provider package or deferred-channel package was added.

### Design decisions and deviations

- ADR-0008 makes email transactional only for now; it is still not a paging channel. Push remains the only paging channel.
- The provider was placed in `platform/email` rather than waiting for the notifications module. The port keeps it replaceable; notification/auth slices must call the port through outbox/jobs.
- The provider-specific manual test is a CLI command, not a public endpoint, to avoid abuse and to keep provider concerns out of the API contract.
- `onboarding@resend.dev` is allowed for local testing only. It is not a production sender.
- ADR-0007 remains as historical context and is marked superseded in part by ADR-0008.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Lock consistency | `pnpm install --frozen-lockfile` | Pass |
| Backend format | `pnpm --filter @reliabilityos/server format:check` | Pass |
| Backend typecheck | `pnpm --filter @reliabilityos/server typecheck` | Pass |
| Backend lint | `pnpm --filter @reliabilityos/server lint` | Pass |
| Backend tests | `pnpm --filter @reliabilityos/server test` | 19 passed (4 files) |
| Backend build | `pnpm --filter @reliabilityos/server build` | Pass |
| OpenAPI drift | Generate and compare SHA-256 | No drift |
| Live email command | `pnpm --filter @reliabilityos/server run email:test -- --to <owner-provided address>` | Resend accepted the email and returned a provider message id |
| API contracts package | format/analyze/test | Pass, 2 tests |
| Mobile | format/analyze/test | Pass, 11 tests |
| Design system | format/analyze/test | Pass, 1 test |
| Seal tool | format/analyze/test | Pass, 6 tests |
| Feature seals | `feature_seal check` | 6 sealed, no drift |
| Source export | `py tools/sync_spec.py --check` | Pass |
| Secret pattern scan | Resend key pattern outside ignored `.env` | 0 hits |
| Docker/DB/Redis | Not run | Reboot still required from previous session |

### Not verified

- Inbox delivery, bounce handling or webhooks for the Resend test message. Only provider acceptance was confirmed.
- Email usage through identity/notification outbox flows (not built).
- A verified custom sending domain in Resend; production sender is not configured yet.
- Docker/PostgreSQL/Redis and Testcontainers tests.
- Mobile design foundation and generated client.
- GitHub Actions run.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `server.platform` | `sha256:4b33777a…` | `sha256:780ddef0c191a501ad5a38f52f12c9712d2890f7251dd979ecf8be88a3247cd4` | Resend provider, config, tests and CLI |
| `repo.foundation` | `sha256:345eb7ee…` | `sha256:1f111560c6d3cc8e62c89410d92c6302b212d8a63d1b94a5fab8d8394a7d7f3c` | Email decision docs, agent/README rules and dependency lock |
| `api.contracts` | `sha256:0d98a1d8…` | unchanged | No contract change |
| `mobile.bootstrap` | `sha256:b220df7e…` | unchanged | No mobile change |
| `design_system.foundation` | `sha256:ba6d7b9c…` | unchanged | No code change |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No code change |

Session file SHA-256 is stored in `docs/agent/SESSIONS.sha256`.

## Problems and solutions

- **Email was previously deferred.** Removed it from `docs/backend/FUTURE_PROVIDERS.md`, documented push paging + transactional email scope, and added ADR-0008.
- **Provider key must never reach code/docs/logs.** Stored it only in the ignored local `.env`; production config requires env values; tests use fake clients and placeholders.
- **Resend integration hit a compile-blocking unused import in the provider.** Removed the unused `EMAIL_SENDER` import from the sender and reran checks.
- **The test provider call could log personal data.** Provider logs only message id/code/status; no recipient, subject, body or key.
- **The SDK's acceptance response is not delivery proof.** Recorded only provider acceptance. No "delivered" claim was made.
- **The key was shared in chat.** Flagged for rotation; no key was copied into tracked files, docs, logs or session records.

## Decisions and open questions

- ADR-0008 accepted; ADR-0007 superseded in part.
- D-011 updated; D-013 added.
- Q-001 remains resolved. Q-002 to Q-007 remain open. Firebase/APNs push credentials under Q-004 are still needed before real-device paging.
- Deferred messaging providers are now WhatsApp, SMS, voice and Slack only.

## Next session starts with

1. Reboot Windows, start Docker Desktop and verify `docker version`/`docker compose version`.
2. Run `pnpm infra:up`, copy `.env.example` to `.env` if starting fresh (the current machine has a local `.env`), run `pnpm --filter @reliabilityos/server db:migrate`, verify `/health/ready` is 200.
3. Add Testcontainers PostgreSQL/Redis integration tests and outbox/worker scaffolding.
4. Build the mobile Stage A design foundation and generated Dart client; wire the real version gate.
5. When identity begins, use `EmailSender` through the transactional outbox for invitations/password resets; never send inside a DB transaction.
6. Rotate the Resend key that was shared in chat and update the ignored local `.env`/deployment secret.
