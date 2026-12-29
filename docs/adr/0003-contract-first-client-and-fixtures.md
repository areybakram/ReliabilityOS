# ADR-0003: Contract-first API client and debug-only fixtures

- Status: Superseded in part by ADR-0006 (executable OpenAPI is generated from backend DTOs; fixtures/debug-only rules remain)
- Date: 2026-12-28
- Deciders: Project owner (plan approval), implementation agent

## Context

No backend or API contract exists in the repository yet. The mobile screens depend on operations that are only named as examples in the architecture document. Building screens against private fake contracts would create code that cannot be connected safely to a real backend later. Shipping debug fixtures in a release build would be dangerous.

## Decision

- `packages/api_contracts/openapi.yaml` is the draft contract for mobile-facing operations. It is reviewed and accepted before real-data features are marked complete.
- Dart API code is generated from OpenAPI and committed in `packages/api_contracts`. Generated files are never hand-edited.
- Hand-written feature code maps generated DTOs to domain entities and does not define endpoints itself.
- A generator is selected and pinned before Phase 2. The choice is recorded in an ADR or decision entry.
- Fixture repositories are allowed in tests and debug builds only. A release build must fail configuration if it is asked to use fixture data.
- Missing server operations are recorded in `docs/api/mobile-api-gap-report.md`; a screen verified only against fixtures is not complete for release.

## Consequences

- Phase 0 cannot finish with a production-ready API integration because no backend exists. It can finish with an agreed draft and a clear gap list.
- Contract changes are visible in feature seals and trigger affected tests.
- The mobile team must not silently invent server behaviour when the contract is unclear.

## Alternatives considered

- Let each feature write its own Dio calls: rejected because endpoints, error handling and DTOs would diverge.
- Build a permanent mock server as the app backend: rejected because it can hide missing production requirements.
