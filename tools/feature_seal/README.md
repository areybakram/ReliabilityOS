# feature_seal

Deterministic SHA-256 seals for ReliabilityOS features and session records.

## Commands

Run from the repository root or from `tools/feature_seal`.

```powershell
Set-Location tools\feature_seal
dart pub get
dart run bin\feature_seal.dart check --root ..\..
dart run bin\feature_seal.dart impact --root ..\.. --from HEAD~1 --to HEAD
dart run bin\feature_seal.dart reseal mobile.bootstrap --root ..\.. --reason "Explain the change"
dart run bin\feature_seal.dart seal-session ..\..\docs\agent\sessions\S-0001-2026-12-28-phase-0-foundation.md --root ..\..
Set-Location ..\..
```

`--root` is optional when the current directory is inside the repository.

## What is hashed

- Each manifest in `docs/agent/features/*.yaml` owns files or directories, contract operations and dependencies.
- Text files are hashed after normalising CRLF and CR to LF. Binary files are hashed as-is.
- Only files tracked by Git or untracked but not ignored are considered. Build output is never sealed.
- The aggregate seal is SHA-256 over canonical JSON containing the sorted file hashes, contract fingerprints and dependency list.
- Contract fingerprints for selected OpenAPI operations include the operation and the transitive closure of referenced components. Comments and whitespace do not affect them.
- Every file under `managed_roots` in `docs/agent/seal-config.yaml` must be owned by exactly one manifest.

## Guarantees and limits

- The check detects drift. It does not prove behaviour. Run the tests for every affected feature and the complete suite before a session closes.
- `reseal` writes the new seal and appends an old/new hash entry with the reason to `docs/agent/SEALS_CHANGELOG.md`.
- `seal-session` records a session file hash in `docs/agent/SESSIONS.sha256`. Rewriting an already recorded file requires `--replace`, which should only accompany an explicit addendum.
