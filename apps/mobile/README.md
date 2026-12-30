# ReliabilityOS mobile app

Flutter application for Android and iOS. This is a production application, not a demo. See the root [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md) and [`docs/agent/IMPLEMENTATION.md`](../../docs/agent/IMPLEMENTATION.md).

## Current state

Phases through Stage C are complete:

- Design system, Outfit typography, glass surfaces with solid fallback, severity badges, buttons, state views and floating navigation are wired.
- The app checks the backend version policy from `GET /v1/app/version` through the generated Dart client before opening the five-tab shell.
- Auth (Stages A/B) is complete: sign-in, MFA/recovery, forgot/reset password, invitations, session restore, secure token storage, single-flight refresh, org switching and access-removed handling.
- Stage C mobile is complete: services list/detail and client targets (M33–M35), incidents list/filters/detail/timeline/responders/linked alerts/alert detail and core incident actions (declare, acknowledge, assign, severity, note, merge, resolve, reopen, responder upsert) against the generated client. Reads use an org-scoped Drift cache with visible cache age. Only acknowledgement may queue offline and pending acknowledgements block org switch/sign-out.
- On-call/escalation/paging (Stage D), overview/insights/reviews/reports (Stage E), notification health and profile (later slices) are not built yet; non-Stage-C tabs remain honest placeholders. `escalationPolicy` and client `report` are shown as not available yet rather than faked.

## Entrypoints

| Environment | Entrypoint | URL configuration |
| --- | --- | --- |
| Development | `lib/main_dev.dart` | Defaults to emulator API `http://10.0.2.2:3000` and web `http://localhost:3000` |
| Staging | `lib/main_staging.dart` | Requires `API_BASE_URL` and `WEB_BASE_URL`, HTTPS only |
| Production | `lib/main_prod.dart` | Requires `API_BASE_URL` and `WEB_BASE_URL`, HTTPS only |

Pass staging or production values at build time, for example:

```powershell
flutter run -t lib\main_staging.dart --dart-define=API_BASE_URL=https://api.staging.example --dart-define=WEB_BASE_URL=https://app.staging.example
```

Do not commit local configuration containing credentials or private endpoints.

## Commands

```powershell
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --exclude-tags golden
flutter test --tags golden
```

Regenerate the generated Dart API client from the backend contract (from the repository root):

```powershell
pnpm --filter @reliabilityos/server openapi:generate
pnpm api:dart:generate
```

## Folders

- `lib/app/` — bootstrap, app root, composition providers and the five-tab shell.
- `lib/core/` — cross-cutting configuration and future network/storage/session services.
- `lib/features/<feature>/` — product modules with `domain`, `application`, `data` and `presentation` layers.
  - `features/system/` — app version policy, update gate and generated client mapping.
- `lib/l10n/` — ARB source strings and generated localization files.
- `test/architecture/` — import-boundary checks.
- `test/golden/` — tagged golden tests (run on Windows to match the committed baseline).

## Package identifiers

`com.reliabilityos.reliabilityos_mobile` / `com.reliabilityos.reliabilityosMobile` are temporary until the final product name and identifiers are selected (open question Q-004). Do not publish a store release with these identifiers.

## Android build notes

- `compileSdk` is 37 and core-library desugaring is enabled because `flutter_local_notifications` 23.2.0 requires both.
- `android/gradle.properties` sets `kotlin.incremental=false` because Kotlin 2.4 incremental caches fail on Windows when the Pub cache (`C:`) and this repository (`D:`) are on different drives. Remove it only after verifying the toolchain fix on Windows.

## Local cache

Drift stores org-scoped read caches and pending acknowledgements in `lib/core/cache`. The database accepts an injected `QueryExecutor` so an encrypted executor can be plugged in later. SQLCipher cache encryption is still pending approval (open question Q-005); do not add SQLCipher until that question is answered. Cache and pending work are cleared on organisation switch, logout, session expiry and access removal through the composed org-scoped cleaner.
