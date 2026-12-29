# ADR-0006: Backend DTOs generate the checked-in OpenAPI contract

- Status: Accepted
- Date: 2026-12-29
- Deciders: Project owner (explicit approval), implementation agent

## Context

Hand-maintaining a large OpenAPI file and a separate set of backend DTOs creates two sources of truth. Changes drift, validation differs from documentation, and generated clients can call shapes the server does not implement. The owner approved generating the executable contract from the backend while keeping it checked in and reviewable.

## Decision

- Backend request and response DTOs/controllers are the source for implemented API operations.
- NestJS Swagger generates `packages/api_contracts/openapi.yaml`. The generated file is committed and reviewed.
- The contract is generated as OpenAPI 3.0.3 for generator compatibility. The planning draft remains OpenAPI 3.1.0 only as a design sketch.
- The official contract contains only implemented operations with tested validation and error responses. The 57-operation planning draft lives at `docs/api/mobile-openapi-draft.yaml` and is a backlog, not the client contract.
- CI runs the generator and fails if the committed contract differs.
- Dart (and later TypeScript) clients are generated from the committed contract. Generated code is never hand-edited.
- The Dart generator choice and version are recorded before mobile feature code consumes generated models.

## Consequences

- ADR-0003 is superseded in part: hand-authoring the executable OpenAPI file first is replaced by backend-typed generation. The contract-first review of each slice's operation shape still happens before UI work consumes it.
- Deleting an implemented endpoint or changing its schema produces a visible contract diff.
- Features seal the contract operations they depend on so schema changes trigger affected tests.
- A single endpoint implemented now (`GET /v1/app/version`) is the first proof of the pipeline.

## Alternatives considered

- Keep hand-writing OpenAPI and duplicate validation in Nest DTOs: rejected because drift and double maintenance grow with every slice.
- Do not check in the generated contract: rejected because mobile builds and reviewers need a stable, reviewable artifact.
- Generate server code from an OpenAPI-first tool: deferred because NestJS integration is less direct and slows the paired mobile/backend delivery; revisit only if code-first generation causes real pain.
