# ReliabilityOS mobile app

Flutter application for Android and iOS. This is a production application, not a demo. See the root [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md) and [`docs/agent/IMPLEMENTATION.md`](../../docs/agent/IMPLEMENTATION.md).

## Current state

Stage A foundation is complete:

- Design system, Outfit typography, glass surfaces with solid fallback, severity badges, buttons, state views and floating navigation are wired.
- The app checks the backend version policy from `GET /v1/app/version` through the generated Dart client before opening the five-tab shell.
- The shell tabs are honest "Not built yet" placeholders until their vertical slices land.
- Product features (auth, incidents, on-call, services, reviews, notifications, profile data) are not built yet.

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

Drift and secure storage are installed, but SQLCipher cache encryption is pending approval (open question Q-005).
