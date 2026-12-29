# Session S-0005 — Stage A mobile foundation and generated client

- Date: 2026-12-29
- Phase: Stage A — backend platform foundation and mobile design foundation
- Status: Complete
- Starting commit: `19280c2`
- Ending state: Stage A complete in working tree; changes uncommitted
- Features: `design_system.foundation`, `api.contracts`, `mobile.bootstrap`, `mobile.system.version_gate` (new), `repo.foundation`

## Read this first

Stage A is finished. The mobile app now has the shared design system, a five-tab shell, a generated API client, and a real version/update gate. The gate calls the backend `GET /v1/app/version` through the generated client; it shows loading, retryable error, forced update and allowed states. The five tabs are honest “Not built yet” placeholders until their own slices arrive.

The version policy was checked live against the local backend through both the generated client and the mobile repository. The Android debug APK builds. No emulator/phone UI run was done yet.

Stage B (identity and tenancy backend + auth mobile screens) has not started. The Resend key shared in chat still needs rotating.

## What we built today

- Implemented the design system package: tokens, Outfit static fonts and licence, dark green-only theme, glow background, glass surface with automatic solid fallback, primary/secondary buttons, severity badges, state views, brand mark and floating nav bar.
- Built the mobile app shell: provider composition, generated Dio/AppApi wiring, version gate screen, update-required screen with link launching, and a lazy five-tab shell with localized labels and placeholder states.
- Added the version policy domain: semantic version parsing/comparison, build-number gate, repository port, use case, mapping repository and app build info from installed package.
- Pinned OpenAPI Generator 7.29.0 (`dart-dio`) in `openapitools.json`; generated the Dart client into `packages/api_contracts/lib`, added built_value build_runner generation and contract/client tests.
- Added Riverpod DI for the version gate, with automatic retry disabled so failures show one manual Retry action.
- Added unit, widget, accessibility and golden tests for design system and app shell; loaded real fonts in tests from `FontManifest`.
- Updated CI: generated Dart client drift check; Linux test jobs exclude tagged goldens; a separate Windows job runs golden tests.
- Updated docs, ADR-0009, decisions, READMEs and feature manifests.

## What is still not done

- Stage B identity/tenancy and all product feature screens.
- Emulator or physical-device UI run; only widget/golden tests and debug APK build.
- CI execution on GitHub.
- Push notifications, charts, incident modules, email flows through outbox.
- Resend key rotation.

## Technical record

### Files and modules

| Path | Change |
| --- | --- |
| `packages/design_system/lib/src/tokens/*` | `AppColors`, `AppSpacing`, `AppRadii`, `AppSizes`, `AppMotion`, `ReliabilityTypography` |
| `packages/design_system/lib/src/theme/reliability_theme.dart` | Dark green-only Material theme with packaged Outfit fonts |
| `packages/design_system/lib/src/components/*` | `GlowBackground`, `GlassSurface`, `ReliabilityPrimaryButton`, `ReliabilitySecondaryButton`, `SeverityBadge`, `StateView`, `FloatingNavBar`, `BrandMark` |
| `packages/design_system/assets/fonts/*` | Outfit Light/Regular/Medium/SemiBold static instances + `OFL.txt` |
| `packages/design_system/test/*` | 5 component/theme tests, font loader config, golden baseline `goldens/design_system_gallery.png` |
| `apps/mobile/lib/app/app.dart`, `bootstrap.dart` | Theme/shell entrypoint and ProviderScope overrides for version gate |
| `apps/mobile/lib/app/shell/app_shell.dart` | Five-tab lazy shell with localized `FloatingNavBar` and placeholder pages |
| `apps/mobile/lib/features/system/domain/*` | `VersionNumber`, `AppBuildInfo`, `VersionPolicy`, `AppUpdateDecision`, repository port |
| `apps/mobile/lib/features/system/application/*` | `CheckAppVersion`, version gate providers/controller |
| `apps/mobile/lib/features/system/data/*` | `ApiVersionPolicyRepository`, `readAppBuildInfo` |
| `apps/mobile/lib/features/system/presentation/version_gate_screen.dart` | Loading/error/update/allowed gate screens with external link launch |
| `apps/mobile/lib/l10n/app_en.arb` | Version gate, navigation and placeholder strings |
| `apps/mobile/test/*` | Version logic, gate states, tab switching, tap-target/label accessibility, font loader, shell golden |
| `packages/api_contracts/*` | Generated `lib/`, `.openapi-generator` metadata, `.openapi-generator-ignore`, generated-client tests and README |
| `openapitools.json`, root `package.json` | OpenAPI Generator 7.29.0 CLI pin and `api:dart:generate` script |
| `.github/workflows/ci.yml` | Client drift check and Windows golden job |
| `docs/adr/0009-*`, manifest/config/docs | Generator ADR and feature ownership/state updates |

### Behaviour and contracts

- `VersionGateController` reads installed build info, calls `GET /v1/app/version`, maps the policy, and checks version then build number. `minimumVersion`/`minimumBuild` gate; `recommendedVersion` does not force update.
- Version gate states: loading, error with Retry, update required with Update now (+ web console when provided), allowed -> `AppShell`.
- `AppShell` starts on Overview; each tab is created on first visit, offstage tabs keep state, and `TickerMode` pauses inactive tabs.
- Generated Dart client is used at the data boundary only; domain classes are pure. No handwritten endpoint paths in app code.
- Generator command: `pnpm api:dart:generate`; regeneration twice produced an identical file-tree hash.
- Official OpenAPI contract unchanged (`GET /v1/app/version`); client regeneration produced no OpenAPI drift.
- User-facing strings are in ARB; placeholder tabs use “Not built yet” and a localized slice message.
- Fonts/golden: tests load Outfit (as `packages/design_system/Outfit`) and MaterialIcons from `FontManifest`; golden tests are tagged `golden`. Linux CI excludes them; Windows CI runs them.

### Dependencies and configuration

- Design system: `material_ui ^1.14.x`.
- Mobile: added `package_info_plus 10.2.2`, `url_launcher 6.3.3`; `material_ui` aligned to `^1.14.0`; generated client brings `dio 5.12.0`, `built_value 8.13.1`, `built_collection 5.1.2`, `one_of 1.5.0`, `one_of_serializer 1.5.0`.
- API contracts dev: `build_runner 2.16.2+1` (pinned `<2.17` for `built` compatibility), `built_value_generator 8.13.0`.
- Root dev: `@openapitools/openapi-generator-cli 2.45.0`; generator pinned `7.29.0` in `openapitools.json`.
- Outfit static instances derived from Google Fonts OFL variable font with fontTools; licence included in package assets.
- No new secret or provider configuration was added.

### Design decisions and deviations

- ADR-0009 accepts OpenAPI Generator 7.29.0 with `dart-dio`/built_value and checked-in generated code, with CI drift checking.
- D-014/D-015 record generator and version-gate dependencies.
- Riverpod 3 automatic retry disabled on the gate; manual Retry only.
- Goldens are Windows-rendered; Linux CI excludes them and a Windows CI job runs them. This avoids cross-platform raster differences.
- Placeholder tabs are intentionally honest; no fake data or production screen claims.
- Android build still uses `kotlin.incremental=false` for the previously documented Windows cache issue.

## Verification

| Check | Actual result |
| --- | --- |
| Backend format/typecheck/lint/build | Pass |
| Backend tests | 24 passed (19 unit/HTTP + 5 Testcontainers integration) |
| OpenAPI generation drift | No drift |
| Generated Dart client determinism | File-tree SHA-256 unchanged on second generation |
| `packages/api_contracts` format/analyze/test | Pass; 2 tests (contract + fake-adapter client deserialization) |
| `packages/design_system` format/analyze | Pass |
| Design system non-golden tests | 5 passed |
| Design system golden (`--tags golden`) | 1 passed; image inspected |
| `apps/mobile` format/analyze | Pass |
| Mobile non-golden tests | 24 passed including accessibility guidelines |
| Mobile golden (`--tags golden`) | 1 passed; app shell image inspected |
| Android debug build | Pass (`flutter build apk --debug -t lib\main_dev.dart`) |
| Live generated-client smoke | Local backend `GET /v1/app/version` returned policy; client reported `minimum=0.1.0 build=1` |
| Live mobile-repository smoke | App `ApiVersionPolicyRepository` mapped policy and web URL from local backend |
| Seal tool tests | 6 passed |
| Feature seals | 7 sealed, no drift |
| Source export | Pass |
| CI on GitHub | Not executed |

### Not verified

- Emulator/physical-device UI and actual runtime permission/link taps.
- iOS build and real device behavior.
- Stage B identity, auth and email flows.
- GitHub Actions runs (both Linux verify and Windows golden jobs).
- Production performance or scale.

## Feature seals and hashes

| Feature | Before | After | Reason |
| --- | --- | --- | --- |
| `api.contracts` | `sha256:0d98a1d8…` | `sha256:5e2f86bd0f446868b584e8ac2e2ade458d8a8a3fb711a5d746f2b60085cdcc29` | Generated Dart client, generator config and package tests |
| `design_system.foundation` | `sha256:ba6d7b9c…` | `sha256:e8018faf2472c5d01d8414fc65fdf5a6edb8e8102a75fdbfdc6384072d74fb25` | Tokens, components, fonts and goldens |
| `mobile.bootstrap` | `sha256:b220df7e…` | `sha256:de2f002b8f2d68265bfdb0f2ff92a21eb2922700777af34ed06eb853685d84b5` | Shell, root app/DI, tests, golden and manifest dependencies |
| `mobile.system.version_gate` | none | `sha256:e4a27915391afdead2c0ffa028338011662623df378e6e3067761bef76ef6189` | New version policy feature and gate |
| `repo.foundation` | `sha256:c133aa4d…` | `sha256:9e4c0b2937a4a65d05b3a132b8bf78d1b82c8107bad262bd4cb6dd8b1b71c8e7` | Stage A docs, generator tooling, CI and lockfile |
| `server.platform` | `sha256:5d7c4358…` | unchanged | No backend source change |
| `tooling.feature_seal` | `sha256:66cd5eba…` | unchanged | No tool change |

Session file SHA-256 is stored in `docs/agent/SESSIONS.sha256`.

## Problems and solutions

- **Generated client initially conflicted on built_value/build_runner versions.** Pinned `built_collection 5.x`, `build_runner 2.16.2+1` and `built_value_generator 8.13.0`; generation and analyze pass.
- **Golden text/icons rendered as blocks.** Flutter tests use test fonts unless loaded. Added font loaders from `FontManifest` in both packages, tagged goldens, regenerated and visually inspected.
- **Riverpod 3 automatically retried failed gate requests many times.** Disabled automatic retry on the gate provider; explicit Retry invalidates once.
- **`defaultTargetPlatform` was not exported by `material_ui`.** Imported it from `flutter/foundation.dart` in the build-info reader.
- **API contract generated client analysis produced generated-code lint noise.** Excluded generated `lib/**` from package analyzer while tests still compile and exercise it; generator/CI drift remains enforced.
- **`dart format --output=none` check caught an unformatted design test config.** Ran formatter and reran design tests before sealing.
- **CI goldens would differ across Windows/Linux rasterization.** Tagged goldens and added a Windows CI job; Linux verify excludes them.

## Next session starts with

1. Rotate the Resend key shared in chat and update ignored local `.env`/secret configuration.
2. Wait for explicit Stage B assignment.
3. Build identity/tenancy backend foundation (schema, RLS, auth, MFA, invitations, sessions, roles, audit) with the generated contract updated per operation.
4. Build mobile auth flows against real endpoints and Resend/outbox email.
