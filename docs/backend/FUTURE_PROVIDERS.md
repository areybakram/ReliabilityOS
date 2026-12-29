# Deferred messaging providers

- Status: Accepted
- Date: 2026-12-29 (updated)
- Owner decision: Push notifications are the only paging channel. Transactional email is now implemented through Resend.
- Deferred channels: WhatsApp, SMS, voice call and Slack.

This file is the backlog for messaging channels intentionally left out of the current build. Email is no longer listed here: it is implemented as a server-side Resend provider (ADR-0008). Do not silently add any deferred channel, provider package or credential before this decision is revisited.

## Current scope

### Push notifications

- Firebase Cloud Messaging for Android and iOS token delivery through Firebase Messaging and APNs.
- Device/push-token registration, token refresh, invalid-token removal and unregister on logout.
- Paging attempts record push queue/accepted/delivered/failed states. `delivered` appears only when the provider proves delivery.
- Push payloads carry identifiers and a short non-sensitive title only. Fetch details after authorisation.
- Push cannot override silent mode or full-screen restrictions. Do not promise that it can.

### Transactional email

- Resend SDK on the backend only. The API key lives only in environment configuration (`RESEND_API_KEY`), never in app code, docs, logs, analytics or the mobile app.
- The sender address comes from `EMAIL_FROM`. `onboarding@resend.dev` is for local/testing only; production requires a verified sending domain.
- All email goes through the `EmailSender` port and `ResendEmailSender` adapter, never directly from domain or application code.
- Provider acceptance is not delivery proof. Do not show “delivered” without provider callback evidence.
- Logs must not contain the API key, recipient address, subject or body. Only a provider message id or safe error code may be logged.
- The provider is tested through unit mocks and a server CLI test command, not a public API endpoint.
- Invitation, password-reset and other email flows must still enqueue through outbox/jobs; no provider network call runs inside a database transaction.

## Deferred provider requirements

### WhatsApp

- Business opt-in and verified phone number.
- Meta-approved utility templates for pages and test pages.
- Verify webhook signatures; store provider message IDs and callbacks.
- Per-message cost, daily organisation caps and an allow-list country policy.
- Skip the channel when not opted in or template rejected; never block push because WhatsApp is unavailable.
- One-tap acknowledgement links require sign-in or a short-lived signed token limited to one action.

### SMS

- Pakistan requires sender-ID pre-registration; standard routes do not support replies.
- Never rely on reply-to-acknowledge.
- Provider fallback and country allow-list.
- Rate limits, spend caps and delivery-receipt handling where available.

### Voice call

- Used for unacknowledged SEV1/SEV2 pages once enabled.
- Verify delivery to Pakistani numbers before selecting a provider.
- Callback/call-status ingestion, retry and fallback policy, per-organisation daily call caps.
- Voice is the dependable wake-up channel; do not replace it with a promise about overriding silent mode.

### Slack (later)

- Team visibility and acknowledgement.
- Verify Slack request signatures and map Slack users to members.
- Keep Slack out until explicitly scheduled; it is a later-phase feature in the architecture document.

## Shared rules for every future provider

1. Implement one provider port with adapters; no provider SDK calls from domain or application code.
2. Record queued, sent, provider-accepted, delivered-if-proven, and failed states separately.
3. Use provider idempotency/callbacks and unique attempt keys so retries cannot double-send.
4. Store every attempt and callback with safe error codes only.
5. Add circuit-breaker/fallback behaviour and per-tenant caps before enabling a critical channel.
6. Use config flags to keep a deferred provider completely inactive until its tests and credentials exist.
7. Update this file, `docs/agent/DECISIONS.md`, an ADR if the architecture changes, and the API contract when a provider is enabled.

## Suggested order when work resumes

1. Voice (critical wake-up fallback for SEV1/SEV2).
2. WhatsApp (requires Meta approval and opt-in).
3. SMS (requires Pakistan sender-ID setup).
4. Slack (later-phase collaboration).
