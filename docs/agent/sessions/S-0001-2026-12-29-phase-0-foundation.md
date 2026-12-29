# Session S-0001 — Phase 0 foundation

- Date: 2026-12-29
- Phase: Phase 0 — guardrails, repository foundation and first API contract draft
- Status: Complete
- Starting commit: `babbdca` (project initialization)
- Ending state: all Phase 0 files exist in the working tree; changes are not committed
- Features: `repo.foundation`, `api.contracts`, `design_system.foundation`, `tooling.feature_seal`, `mobile.bootstrap`

## Read this first

Phase 0 is finished. The repository now has readable source documentation, agent rules, a draft API contract, an empty Flutter app, strict quality checks and a SHA-256 seal tool that notices when a feature changes.

There is still **no product screen or feature**. The app only starts, validates its environment and shows a localized placeholder.

The next person should get an explicit Phase 1 assignment, read `ReliabilityOS_final_design/DESIGN_SPEC.md` and the relevant mobile reference images, and begin the design system and five-tab shell. Before real data work, the backend questions in `docs/agent/OPEN_QUESTIONS.md` need answers.

## What we built today

- Replaced the placeholder root ignore file with full repository ignores and line-ending rules. The original `docs/` and `ReliabilityOS_final_design/` files are now trackable instead of ignored.
- Exported the architecture `.docx` to `docs/spec.md` and recorded SHA-256 hashes for the source document and all 90 design files.
- Added root instructions for agents (`AGENTS.md`, `CLAUDE.md`), a repository README, four accepted ADRs, implementation state, decisions, open questions, glossary, session template and session index.
- Wrote a mobile-facing OpenAPI 3.1 draft with 55 paths, 57 operations and 112 schemas, plus a gap report listing missing backend work and open questions.
- Created the Flutter app bootstrap for development, staging and production; added localized English ARB strings, environment validation and architecture import-rule tests.
- Created empty `design_system` and `api_contracts` packages with pinned lock files.
- Built a Dart seal CLI with `check`, `impact`, `reseal` and `seal-session`, including six tests.
- Added a GitHub Actions workflow for source checks, seal checks, package checks and mobile checks.
- Configured Android to compile the installed notification plugin and proved a debug APK builds.

## What is still not done

- No backend, generated Dart API client, fixtures or contract tests against a server exist.
- No design-system tokens, widgets, charts, icons, fonts, golden images or navigation shell exist yet.
- No auth, incidents, on-call, services, reviews, notifications or analytics screens exist yet.
- iOS has not been compiled on this Windows machine. No emulator or physical device has run the app.
- The GitHub Actions workflow has not run on GitHub.
- Open questions Q-001 to Q-007 remain unanswered.
- This session's changes are uncommitted; the owner should review and commit them.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `.gitignore`, `.gitattributes`, `.editorconfig` | Complete ignore rules, LF normalisation and editor settings; source docs/design no longer ignored; local secrets/build output ignored |
| `README.md`, `AGENTS.md`, `CLAUDE.md` | Repository guide and agent operating rules; Phase 0 marked complete, Phase 1 not started |
| `docs/spec.md` | Deterministic Markdown export of the architecture document |
| `tools/sync_spec.py` | Standard-library Python exporter and source hash manifest writer |
| `docs/agent/SOURCES.sha256` | SHA-256 baseline for the architecture `.docx` and 90 design files (91 total) |
| `docs/adr/0001`–`0004` | Feature-first architecture, server-authoritative client, contract-first API, feature/session seals |
| `docs/agent/` | Implementation state, decisions, open questions, glossary, session files, manifests, seal config, seals and changelog |
| `packages/api_contracts/` | Pure Dart package scaffold and `openapi.yaml` draft; tests for contract identity |
| `docs/api/mobile-api-gap-report.md` | Operations added beyond the architecture document, pending decisions and open gaps |
| `packages/design_system/` | Flutter package scaffold; one version test |
| `apps/mobile/` | Flutter 3.50.4 app with three entrypoints, `AppConfig`, `AppEnvironment`, `bootstrap`, localized placeholder, strict lints, 11 tests |
| `apps/mobile/lib/l10n/` | `app_en.arb` and generated `app_localizations*.dart` |
| `apps/mobile/test/architecture/import_rules_test.dart` | Enforces layer direction and feature isolation through imports |
| `tools/feature_seal/` | Dart seal engine, CLI, README and six tests |
| `.github/workflows/ci.yml` | CI for source check, seal tool, seals, design system, API contracts and mobile |
| `docs/agent/features/*.yaml`, `docs/agent/seals/*.json` | Five manifests and seals; all managed-root files are owned |

### Behaviour and contracts

- The mobile API draft documents bearer auth, refresh rotation, organisation-scoped paths, `serverNow`/`X-Server-Time`, `Idempotency-Key`, `If-Match` versioning, `409` conflict semantics, cursor pagination, one error shape and stable permission keys.
- Operations cover app version policy; auth, MFA, phone and invitations; sessions/devices; notification health/test/preferences; org members; overview and insight aggregates; incident read and mutation endpoints; services; on-call schedules/policies/overrides; reviews and action items.
- OpenAPI structure was parsed with PyYAML: 55 paths, 57 operations, 112 schemas, unique operationIds, declared path parameters and zero unresolved internal references. An external OpenAPI linter and backend semantic review have not run.
- Operation-scoped contract fingerprints exist in the seal tool and are tested. The `mobile.bootstrap` manifest seals `GET /v1/app/version`; `api.contracts` seals the whole draft file.

### Dependencies and configuration

- Mobile runtime dependencies resolved and pinned by `apps/mobile/pubspec.lock`: `flutter_riverpod 3.5.0`, `go_router 18.2.1`, `dio 5.12.0`, `drift 2.36.0`, `flutter_secure_storage 11.2.0`, `firebase_core 5.3.0`, `firebase_messaging 17.2.0`, `flutter_local_notifications 23.2.0`, `freezed_annotation 3.1.0`, `sentry_flutter 10.10.0`, `material_ui 1.1.0`, plus local packages.
- Dev dependencies: `build_runner 2.17.2`, `freezed 4.0.3`, `json_serializable 6.15.2`, `drift_dev 2.36.0`, `flutter_lints 6.0.0`.
- `design_system` pins `flutter_lints 6.0.0`; `api_contracts` pins `test 1.34.0` and `lints 6.1.0`; `feature_seal` pins `args 2.7.0`, `crypto 3.0.8`, `path 1.9.1`, `yaml 3.1.4`, `test 1.34.0`.
- Android: `compileSdk = 37`, core-library desugaring enabled with `desugar_jdk_libs 2.1.4`, Java/Kotlin target 17. Needed for `flutter_local_notifications` 23.2.0.
- Android: `kotlin.incremental=false` in `android/gradle.properties`. Kotlin 2.4 incremental caches failed on Windows because the Pub cache is on `C:` and the repo is on `D:`. This is a documented toolchain workaround; CI runs on Ubuntu and has not been tested yet.
- No SQLCipher, Firebase project config, APNs key, signing key or backend environment values were added.
- Package identifiers remain placeholders: Android `com.reliabilityos.reliabilityos_mobile`, iOS `com.reliabilityos.reliabilityosMobile`.

### Design decisions and deviations

- ADR-0001 to ADR-0004 were accepted from the approved plan. Open product decisions remain documented rather than silently chosen.
- The repository started with `docs/` and `ReliabilityOS_final_design/` ignored. That was changed so the sources of truth are versioned with the code. Local build outputs, editor files, secrets, keystores, Firebase config files and Kotlin/Gradle session output are ignored instead.
- `material_ui` is the Material package generated by Flutter 3.50.4; the scaffold uses it rather than importing an older path.
- Android build fix was technical only; it did not alter product behaviour.

## Verification

| Check | Command | Actual result |
| --- | --- | --- |
| Source export | `py tools\sync_spec.py --check` | Pass; spec export and 91 source hashes match |
| Tool formatting | `dart format --output=none --set-exit-if-changed .` in `tools/feature_seal` | Pass, 0 changed |
| Tool analysis | `dart analyze` in `tools/feature_seal` | No issues |
| Tool tests | `dart test` in `tools/feature_seal` | 6 passed |
| Seal check | `dart run bin\feature_seal.dart check --root ..\..` | 5 features sealed, no drift |
| Design-system format/analyze | `dart format ...`, `flutter analyze` | Pass, no issues |
| Design-system tests | `flutter test` | 1 passed |
| API package format/analyze | `dart format ...`, `dart analyze` | Pass, no issues |
| API package tests | `dart test` | 1 passed |
| Mobile localisation/format | `flutter gen-l10n`, `dart format ...` | Pass, 0 changed |
| Mobile analysis | `flutter analyze` | No issues |
| Mobile tests | `flutter test` | 11 passed |
| Android debug compile | `flutter build apk --debug -t lib\main_dev.dart` | Pass; built `build/app/outputs/flutter-apk/app-debug.apk` |
| OpenAPI structure | Python YAML parse and reference/path parameter checks | 55 paths, 57 ops, 112 schemas, unique opIds, 0 unresolved refs; no external OpenAPI linter |
| CI workflow | Not run | Not verified on GitHub |
| iOS build | Not run | Windows host has no iOS build toolchain |
| Device/emulator run | Not run | No device available in this session |
| Real push/network | Not run | No backend, Firebase or APNs credentials |

### Not verified

- GitHub Actions workflow on a remote runner.
- External OpenAPI linter and backend review of the draft contract.
- iOS compilation, signing or device behaviour.
- Real device boot and visual check of the placeholder.
- Any production API, push provider or notification delivery.
- Git commit or push (not performed).

## Feature seals and hashes

| Feature | Before | After | Note |
| --- | --- | --- | --- |
| `repo.foundation` | none | `sha256:5be76029bc7655c6735c95486a578341fe21c1abb80f100cd93f14a932109da7` | Resealed after final Phase 0 docs and ignore update |
| `api.contracts` | none | `sha256:aa89d7b42b76e9c20789526cb0b2a26c4df9a078d8dea64d546b5130db54e62d` | Whole OpenAPI draft + package |
| `design_system.foundation` | none | `sha256:ba6d7b9c78ec023ed60848b6bf9a28728c56a52e3bd9014b6f1fa2a8ab94d801` | Scaffold only |
| `tooling.feature_seal` | none | `sha256:66cd5eba79a2ebb37f85d476cd581417046d9b1cbb43471ae7b2a81a877ce504` | Seal engine, CLI, tests and lock file |
| `mobile.bootstrap` | none | `sha256:5aa422d73273b88bbe45d8d15b51166c10037b363f5e9b796b4be5deb8d2d6ee` | Resealed after Android build configuration |

Intermediate seal hash changes were recorded in `docs/agent/SEALS_CHANGELOG.md`. Session file SHA-256 is stored in `docs/agent/SESSIONS.sha256`. No source architecture or design file changed; their hashes remain in `docs/agent/SOURCES.sha256`.

## Problems and solutions

- **Source docs were ignored by the initial `.gitignore`.** Replaced the two-line file with full ignore rules and kept docs/design tracked.
- **Android build initially warned that `flutter_local_notifications` required compileSdk 37.** Set `compileSdk = 37`, enabled core-library desugaring with `desugar_jdk_libs 2.1.4`, and rebuilt.
- **Android build timed out on first Gradle run while downloading SDK/Gradle/plugins.** The first long run installed SDK platforms and warmed Gradle caches; later runs completed.
- **Kotlin builds failed with “Could not close incremental caches” for plugin modules.** Root cause: Kotlin 2.4 incremental cache path handling on Windows with Pub cache on `C:` and project on `D:`. Set `kotlin.incremental=false` and rebuilt cleanly. Track this as a toolchain cleanup item when Kotlin/Flutter fixes cross-drive handling.
- **Large single-file OpenAPI write attempt was too large for the editing tool.** The contract was written in sections and then parsed successfully. No content was lost.

## Decisions and open questions

- ADRs added: `0001-feature-first-flutter-architecture`, `0002-server-authoritative-mobile-client`, `0003-contract-first-client-and-fixtures`, `0004-feature-seals-and-session-records`.
- Open questions Q-001 to Q-007 are recorded in `docs/agent/OPEN_QUESTIONS.md`; none were closed.
- No product decision was assumed to close a question.

## Next session starts with

1. Wait for explicit assignment of Phase 1; do not start it automatically.
2. Read `AGENTS.md`, `docs/agent/IMPLEMENTATION.md`, the newest session, `ReliabilityOS_final_design/DESIGN_SPEC.md` and the mobile reference images.
3. Run `dart run bin\feature_seal.dart check --root ..\..` from `tools/feature_seal`.
4. In Phase 1, create the design tokens/components package and the shell, with golden tests for the layout, severity and accessibility requirements.
5. Ask the owner for answers to Q-001 (backend/API), Q-003 (design additions) and Q-004 (brand/identifiers) before touching those areas.
