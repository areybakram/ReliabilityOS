# ADR-0004: Feature seals and per-session implementation records

- Status: Accepted
- Date: 2026-12-28
- Deciders: Project owner (plan approval), implementation agent

## Context

The product will be built over many sessions and by more than one agent role. A change in one feature can silently alter a shared contract, a golden image or a feature relied on by another screen. The project owner also needs a readable record of what was built and what remains, without reading every code diff.

## Decision

- Every feature has a manifest in `docs/agent/features/` that records owned files, contract operations and dependencies.
- The seal tool records per-file SHA-256 hashes and one aggregate SHA-256 for each feature. Text files are normalised to LF; build output is excluded; tests and golden files are included.
- A check fails when a sealed file changes, a file disappears or a managed-root file has no owner.
- Impact analysis selects dependent features from manifests. Shared changes trigger dependent tests and normally the full suite.
- A feature is resealed only after its required tests pass, with a written reason recorded in `docs/agent/SEALS_CHANGELOG.md`.
- One working session produces one append-only file in `docs/agent/sessions/`. The file starts with a plain-English status and then records technical detail, verification output, seal changes and unresolved risks.
- Session files are hashed into `docs/agent/SESSIONS.sha256` and indexed in `docs/agent/SESSIONS.md`.
- `docs/agent/IMPLEMENTATION.md` is the evergreen current-state document and is updated every session.

## Consequences

- Hashes detect drift but do not prove correctness; tests, golden baselines and review remain mandatory.
- New files under managed roots fail the seal check until a manifest owns them.
- Agent logs are not sealed as product features, but their integrity is tracked separately.

## Alternatives considered

- Relying only on Git history: rejected because it does not show feature ownership, dependencies or readable session outcomes.
- Hashing the whole repository into one digest: rejected because it cannot identify the affected feature.
