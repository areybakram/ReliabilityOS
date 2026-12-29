# ADR-0001: Feature-first Flutter architecture with local design and contract packages

- Status: Accepted
- Date: 2026-12-28
- Deciders: Project owner (plan approval), implementation agent

## Context

The mobile application must remain maintainable as incident response, on-call, services, reviews, notifications and analytics are added. The architecture document requires feature modules, clean layering and a shared visual language. It also requires generated API clients rather than hand-written endpoints in feature code.

## Decision

- The Flutter application lives in `apps/mobile`.
- Product features live under `apps/mobile/lib/features/<feature>/` with `domain`, `application`, `data` and `presentation` layers.
- Dependency direction is `presentation -> application -> domain <- data`.
- `domain` is pure Dart and contains entities, policies and repository ports.
- `data` implements repository ports and owns DTOs, mappers, API access and local Drift access.
- Feature code may not import another feature's `data` or `presentation` directories. Cross-feature work goes through an application port or shared core package.
- The visual language lives in `packages/design_system`.
- The OpenAPI contract, fixtures and generated Dart client live in `packages/api_contracts`.
- Riverpod is the state-management library, GoRouter is the navigation library, Dio is the HTTP client and Drift is the local database, as required by the architecture document.

## Consequences

- A boundary test must enforce layer and cross-feature import rules.
- Adding a feature requires a manifest that records its owned files, dependencies and contract operations.
- Shared changes require impact analysis because many features may depend on design-system or contract files.
- UI code never talks directly to Dio, Drift, Firebase or platform services.

## Alternatives considered

- Layer-first folders (`screens/`, `services/`, `models/`): rejected because feature ownership and boundaries become unclear.
- One large shared package for all app code: rejected because unrelated features become coupled.
- Hand-written API clients in each feature: rejected because the contract would drift from the server.
