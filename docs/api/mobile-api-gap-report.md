# Mobile API gap report

Status: **planning backlog for backend/product review**, not the executable contract.

As of 2026-12-29 the backend is built in this repository. The official contract at `packages/api_contracts/openapi.yaml` is generated from the implemented backend DTOs and is the only contract used to generate mobile clients. The 57-operation planning draft is preserved at `docs/api/mobile-openapi-draft.yaml` so it can be implemented slice by slice. The only implemented operation right now is `GET /v1/app/version`.

The architecture document defines API _groups_ and examples, not complete mobile operations. The planning draft fills the gaps needed by the 52 mobile screens. Each operation moves into the official contract only when its backend endpoint, validation, error shape and tests exist.

## How to read the planning draft

The planning file remains OpenAPI 3.1.0 as an early design sketch. The generated official contract currently uses OpenAPI 3.0.3 because that is what the selected NestJS generator emits; generator compatibility will be revisited if a tool needs a different version.

- Every timestamp is a UTC RFC 3339 instant. Schedule weeks, time-zone boundaries, SLA results and chart aggregates are server outputs.
- All protected calls require a bearer access token. `orgId` is always in the path for tenant-scoped data.
- Responses carry `X-Server-Time` and `X-Request-Id`. Countdown screens also read `serverNow` from the body.
- Incident and action-item mutations require `If-Match` with the current version and `Idempotency-Key` with a stable retry key. Stale versions return `409` with code `version_conflict` and the current record in `details.current`.
- Lists use opaque cursors. `limit` defaults to 30 and is capped at 100.
- Errors use one shape: `{code, message, details, requestId}`. The draft repeats only operation-specific errors. Standard `400/401/403/404/409/426/429/500` handling is documented once in `info`.
- Display copy comes from ARB files, not API responses. Codes and reasons are stable machine values. User-authored content (notes, summaries, action comments) is returned as text.

## Operations added beyond the architecture document

These are required by the mobile screens but are not listed as operations in the architecture document.

### App and identity

- `GET /v1/app/version` — minimum/recommended version, update destination and web-console destination for `M52`.
- Invitation preview and acceptance for `M04`.
- TOTP enrollment, confirmation and recovery-code regeneration for `M05`; recovery-code login for `M02` (pending Q-003).
- Phone verification for `M06`.
- Session list, single-session revoke and revoke-other-sessions for `M43`.
- Push-device registration/removal and notification health/test/preferences for `M40`–`M43`.
- Server-provided permission keys in memberships so the UI can hide actions without copying the server role matrix. Server checks remain authoritative.

### Charts and summaries

The design spec already notes that chart aggregates are missing from the architecture document.

- `GET /v1/orgs/{orgId}/overview` — active incidents, alert series, 30-day median acknowledgement, page counts and current/backup on-call.
- `GET /v1/orgs/{orgId}/insights/response` — acknowledgement and resolve medians/p90 by bucket, plus targets met by client (`M11`).
- `GET /v1/orgs/{orgId}/insights/volume-load` — alerts by source, severity mix, page heatmap and recurrence (`M12`).
- Incident `alert-series`, alert occurrence series, and service sparkline series for `M17`, `M22` and `M33`.
- Client targets, targets met, monthly incident counts and current report status for `M35`.
- On-call personal page aggregates, schedule weeks, on-call-hour shares and policy view for `M29`–`M32`.
- Review summary, my action items and review detail for `M36`–`M38`.

### On-call and collaboration

- Server-resolved schedule week and rotation rows. The client must not calculate daylight-saving boundaries.
- `POST /oncall/overrides` with an authoritative status. Whether approval is required is pending Q-003; the web console's approve/reject operations are not in this mobile contract.
- Incident responder upsert, assignment lookup via organisation members, timeline pagination, linked alerts and incident filter options.

## Pending product confirmation

| Open question | Effect on this contract |
| --- | --- |
| Q-001 Backend availability | Resolved: backend is built in `apps/server`; operations move into the generated contract slice by slice as they are implemented and tested. |
| Q-002 Insights and Reviews first-release scope | Operations for `M11`–`M12` and `M36`–`M38` are drafted but marked pending scope. |
| Q-003 Design additions | Recovery-code endpoints, override approval states, page heatmaps/on-call hours and re-page preferences are drafted pending confirmation. The Integrations request-time chart is web-only and is not in this mobile contract. |
| Q-004 Branding/providers | `api.dev.reliabilityos.invalid` is a placeholder. Push providers, APNs/Firebase payload details and production hosts are not selected. |
| Q-005 Cache encryption | Does not change the API contract; affects the mobile storage implementation only. |
| Q-006 Solid mode | No API impact. |
| Q-007 Web console destinations | `webEditorUrl`, `webConsoleUrl` and update links need real destinations or the actions must be hidden. |

## Gaps still open after this draft

1. **No generated Dart client.** No generator has been selected, pinned or tested. `packages/api_contracts/lib/` currently contains only contract identity constants.
2. **No fixtures yet.** Synthetic contract fixtures and contract tests must be added before feature development relies on response shapes.
3. **No backend validation.** An OpenAPI parser accepts the file and all internal references resolve, but no backend or OpenAPI linter has reviewed semantics, schemas or security.
4. **Standard errors are not repeated per operation.** Only operation-specific failure responses are listed. The generated client must still map every standard status to `ErrorResponse`.
5. **Error-code catalogue is open.** Examples include `version_conflict`, `already_acknowledged`, `access_removed`, `session_expired`, `app_update_required`, `idempotency_conflict`, `rate_limited`, `invitation_expired`, `override_overlap` and provider/notification failures. The final list belongs to the backend contract.
6. **Idempotency response replay is not specified.** The contract says keys are stable and retries reuse them, but does not yet say whether the server stores and replays the original response body. This must be defined and tested.
7. **Push payload schema and deep links are not defined here.** The architecture requires identifiers and a short non-sensitive title only. The exact FCM/APNs data fields and HTTPS/universal-link routes need a separate signed-off document before Phase 5.
8. **Rate-limit policy per operation.** `429`/`503` handling and `Retry-After` behaviour need concrete limits, especially for login, test page, phone verification and ingest-like bulk operations.
9. **Report preview/disposition.** `M35` shows a report preview status. It is unclear whether Preview opens the web console, a PDF or a native read-only screen. Only report status is modelled; no export/approval endpoint is in the mobile contract.
10. **Notification attempts and device-local health.** The backend returns channel readiness and provider attempt buckets. Battery optimisation, permission and token state are combined on-device. The exact merge rule belongs to the notification feature design.
11. **Service report and analytics filtering.** The draft supports `range` and `clientId` on insights. If the design needs additional grouping or date ranges, the contract must be extended before Phase 6/7.
12. **Generated client conventions.** Date/time parsing, enum unknown-value handling, cursor pagination helpers and nullable `$ref` handling must be decided with the generator spike.
13. **Examples and fixtures for privacy.** Fixtures must use synthetic data only. No production names, alert bodies, phone numbers or tokens may be copied into the repository.

## Suggested review order

1. Confirm Q-001 through Q-004.
2. Backend owner reviews auth, permission and tenant-scoping operations first.
3. Review incident mutation headers, version conflicts, idempotency replay and offline acknowledgement cases.
4. Review aggregate definitions with a hand-calculated example for each chart.
5. Pin the OpenAPI generator, generate the client and add contract tests.
