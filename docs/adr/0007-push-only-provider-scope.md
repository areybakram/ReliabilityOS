# ADR-0007: Push notifications first; other messaging providers deferred

- Status: Superseded in part by ADR-0008 (transactional email enabled via Resend); push-only remains the paging-channel rule
- Date: 2026-12-29
- Deciders: Project owner, implementation agent

## Context

The architecture document includes push, email, WhatsApp and voice (with SMS and Slack later). The owner wants the complete product built with push notifications only for now. The deferred channels need external accounts, templates, local-number verification, costs and compliance work that would slow the core incident-response product.

## Decision

- The current product scope delivers pages through Firebase Cloud Messaging (FCM) to Android and APNs through Firebase on iOS.
- Push-only includes token registration/removal, attempts, invalid-token handling, deep links, notification health and test pages.
- Email, WhatsApp, SMS, voice and Slack are deferred. They are listed with their requirements in `docs/backend/FUTURE_PROVIDERS.md`.
- No provider interface may expose a deferred channel as ready. No fake email/WhatsApp/voice attempt may appear in health or incident timelines.
- Invitations and password reset can still issue single-use tokens through authorised backend operations, but no email is sent and mobile must not claim that an email was sent.
- Adding a deferred provider later requires its own adapter, configuration, tests, attempt/callback rules and provider-specific approval steps.

## Consequences

- Push must never be described as a guarantee to wake a device; it cannot override silent mode. Voice remains a documented future fallback.
- Phone verification and quiet-hours rules that only matter to non-push channels are not needed for the push-only build, except data needed later.
- Self-service password reset and email invitations are not production-complete until an email provider is added. This is recorded in the deferred-provider file.
- Push credentials (Firebase project and APNs key) are required before real-device paging checks can pass.
