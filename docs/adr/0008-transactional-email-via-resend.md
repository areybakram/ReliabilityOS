# ADR-0008: Transactional email through Resend

- Status: Accepted
- Date: 2026-12-29
- Deciders: Project owner, implementation agent

## Context

The owner enabled transactional email and selected Resend. The previous push-only scope (ADR-0007) deferred email, which blocked self-service invitations and password reset. Email is needed for account messages and low-severity records; it is not a paging channel in the current scope. Resend credentials must stay out of source control and logs, and email must never run inside a database transaction.

## Decision

- Use the Resend Node SDK only inside the backend provider adapter `ResendEmailSender`, behind the `EmailSender` port (`EMAIL_SENDER` token).
- Read `RESEND_API_KEY` and `EMAIL_FROM` from validated environment configuration. Production startup fails if either is missing. Secrets are never committed, printed or sent to the mobile app.
- Local development may use Resend's `onboarding@resend.dev` testing sender. Production requires a domain verified in Resend with appropriate SPF/DKIM/DMARC records.
- Support optional Resend idempotency keys on send requests so retries cannot duplicate an email.
- Map provider errors to `{providerCode, retryable}`:
  - rate limits and 5xx/provider/network failures are retryable;
  - validation and missing-key failures are not retryable.
- Log only safe fields: provider name, provider message id and error code/status. Never log API keys, recipient addresses, subject lines or message bodies.
- Acceptance by the provider is not proof of delivery. Delivery status requires provider callbacks/evidence and must not be claimed from the send response.
- Expose the provider through DI and a server-side CLI test command only; do not add a public test-email API endpoint.
- Email usage from identity/notification flows must go through the transactional outbox and worker, outside database transactions. That integration is added with those flows.
- Remove email from `docs/backend/FUTURE_PROVIDERS.md`. WhatsApp, SMS, voice and Slack remain deferred.

## Consequences

- Self-service invitation and password-reset emails can be built on this provider when their flows are implemented.
- The local environment can send a real test email through `pnpm --filter @reliabilityos/server run email:test -- --to <address>`.
- Unit tests cover success, validation failure, retryable failures and missing configuration without calling the network.
- The Resend account's testing sender has recipient restrictions until a domain is verified. Production configuration must set a verified sender.
- Webhook/callback delivery tracking, bounce handling and email templates remain future work for the notification/auth slices.
- The API key used during setup was shared in chat; it must be rotated in Resend and the ignored local `.env` updated. No key is stored in the repository.

## Alternatives considered

- Direct `fetch` calls to Resend API: rejected for now because the official SDK handles request shapes, idempotency headers and typed errors.
- Generic SMTP provider: rejected because the owner selected Resend and it adds operational mail infrastructure.
- Keep email deferred: rejected by the owner; push-only remains for paging, while email is enabled for transactional messages.
