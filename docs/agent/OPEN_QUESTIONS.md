# Open questions

These need product-owner answers. Do not silently choose an answer in code.

## Q-001 — Backend and real API availability (RESOLVED)

**Answer (2026-12-29):** The backend is built in this repository alongside the mobile app. It is a modular NestJS/Fastify monolith in `apps/server`, starting with platform/identity and then the mobile-facing slices. The executable OpenAPI contract is generated from implemented backend DTOs.

**Follow-up:** Real push credentials and external provider accounts remain under Q-004 and `docs/backend/FUTURE_PROVIDERS.md`; backend implementation itself is no longer blocked.

## Q-002 — First-release scope for Insights and Reviews

**Question:** Should Insights (`M11`–`M12`) and Reviews (`M36`–`M38`) be included in the first release?

**Why it matters:** Section 32 and Phase 9 of the architecture document defer analytics dashboards and the post-incident review workflow. The mobile design includes these screens.

**Default while open:** Build the core responder journey first. Implement Insights and Reviews later behind flags until the scope answer and required API aggregates exist.

**Blocks:** Phase 7 and Phase 8 planning of release scope, not the core responder flow.

## Q-003 — Design additions not confirmed by the architecture document

**Question:** Confirm or remove each item listed as an addition in `DESIGN_SPEC.md`:

1. Recovery codes.
2. Override approval.
3. Pages-by-hour and on-call-hours charts.
4. Request-time chart in Integrations.
5. Re-page toggle, default off.

**Why it matters:** The design screens already show recovery-code entry and on-call-hour shares. An approval step for overrides changes the on-call flow. The request-time chart is not in a mobile screen and appears web-only.

**Default while open:** Keep items that are visibly required by a mobile screen pending confirmation. Keep the request-time chart out of the mobile first phase because no mobile Integrations screen exists.

**Blocks:** Auth recovery flow, on-call override states, on-call/insights aggregates and notification re-page settings.

## Q-004 — Final name, identifiers and provider accounts

**Question:** What are the final product name, Android application ID, iOS bundle ID, Firebase project and Apple developer credentials?

**Why it matters:** `ReliabilityOS` conflicts with an existing industrial product and is an internal codename only. Push notification validation requires Firebase and APNs; store release requires final identifiers and signing.

**Default while open:** Keep `ReliabilityOS` in internal UI/docs. Use placeholder package identifiers. Do not publish or promise store availability.

**Blocks:** Push device tests, store metadata, signed release builds and public launch.

## Q-005 — Local cache encryption

**Question:** Approve SQLCipher for the Drift database, with its key in secure storage.

**Why it matters:** Cached incidents can contain customer impact text and internal notes. Drift's default SQLite file is protected by the app sandbox but is not application-level encrypted.

**Default while open:** Do not add the SQLCipher dependency. Design the cache layer so an encrypted executor can be plugged in before incident data is stored.

**Blocks:** Phase 3 local cache implementation.

## Q-006 — Solid-mode accessibility switch

**Question:** May a “Reduce transparency” switch be added to Profile, in addition to automatic solid surfaces under OS high-contrast and reduced-motion settings?

**Why it matters:** The design spec requires a solid no-blur fallback for high contrast, reduced motion, slow devices and accessibility settings, but none of the 52 screens shows a control for it.

**Default while open:** Implement automatic fallback from platform accessibility signals and a debug-only override. Do not add unapproved user-facing UI.

**Blocks:** Final accessibility acceptance in Phase 1/9.

## Q-007 — Web console destinations

**Question:** What URLs should “Open the full editor on web”, “Export from web”, web-console update links and report actions use before the web console exists?

**Why it matters:** The designs include actions that hand work to the web console. Hard-coded or dead URLs are not production-ready.

**Default while open:** Read destinations from environment configuration. Hide or disable actions when not configured; do not hard-code URLs.

**Blocks:** Release completeness for screens that link to the web console.

## Q-008 — Mobile deep links for invitation and reset emails

**Question:** Which production URLs and app-link scheme should open invitation and password-reset links directly in the mobile app?

**Why it matters:** The backend builds links from `INVITATION_LINK_BASE_URL` and `PASSWORD_RESET_LINK_BASE_URL`, and GoRouter routes `/accept-invitation` and `/reset-password` with a `token` query parameter. Android App Links and iOS Universal Links need final hosts, package/bundle identifiers and signing, which depend on Q-004.

**Default while open:** Keep link bases in environment configuration and query-token routes in the app. Do not hard-code production hosts or claim that email links open the installed app on a device until platform association is configured and verified.

**Blocks:** Direct from-email app handoff on Android/iOS; release verification of invitation and reset links on devices.
