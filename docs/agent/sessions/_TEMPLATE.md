# Session template

Use one new file per working session in `docs/agent/sessions/`. Name it `S-0000-YYYY-MM-DD-short-slug.md`. Start with plain English, then technical detail. Do not rewrite a closed session; append a correction only.

```markdown
# Session S-0000 — Title

- Date: YYYY-MM-DD
- Phase: Phase N — name
- Status: Complete | Partial | Blocked
- Starting commit: `hash`
- Ending state: describe without guessing
- Feature(s): `feature.id`

## Read this first

Three to six short sentences in everyday language. Where is the project now? What changed for a user? What should the next person do first?

## What we built today

- User-visible outcome.
- Another outcome.

## What is still not done

- Honest gap or blocker.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `path` | What and why |

### Behaviour and contracts

- API operations changed or added.
- Domain rules, states, error handling, cache rules.
- Generated code and generator version.

### Dependencies and configuration

- Packages added, removed or upgraded; lock-file impact.
- Environment variables, flavours, native settings.

### Design decisions and deviations

- ADR or decision entry.
- Any deviation from the spec or design, with reason and approval.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Format | `...` | Pass/fail and counts |
| Analysis | `...` | Pass/fail and warnings |
| Tests | `...` | Pass/fail and counts |
| Seal check | `...` | Pass/fail |
| Manual/device | Describe | What was and was not verified |

### Not verified

- Anything not run, with the reason.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `feature.id` | `sha256:...` | `sha256:...` | Why resealed |

- Session file SHA-256: recorded in `docs/agent/SESSIONS.sha256`.
- Source/design changes: list if any.

## Problems and solutions

- Problem, cause, fix, follow-up.

## Decisions and open questions

- Added or changed question IDs.

## Next session starts with

1. First concrete command or file to inspect.
2. First task to perform.
```

After finishing:

1. Update `docs/agent/IMPLEMENTATION.md`.
2. Add a row to `docs/agent/SESSIONS.md`.
3. Run the tool from `tools/feature_seal`:
   `dart run bin\feature_seal.dart seal-session ..\..\docs\agent\sessions\<file>.md --root ..\..`
   This writes or updates the line in `docs/agent/SESSIONS.sha256`.
