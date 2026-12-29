# ReliabilityOS mobile app

Flutter application for Android and iOS. This is a production application, not a demo. See the root [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md) and [`docs/agent/IMPLEMENTATION.md`](../../docs/agent/IMPLEMENTATION.md).

## Current state

Phase 0 bootstrap only. The app validates runtime configuration and shows a localized placeholder. Product features begin in later phases.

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
flutter test
```

## Folders

- `lib/app/` — bootstrap, router and DI composition root.
- `lib/core/` — cross-cutting configuration, network, storage, session and platform services.
- `lib/features/<feature>/` — product modules with `domain`, `application`, `data` and `presentation` layers.
- `lib/l10n/` — ARB source strings and generated localization files.
- `test/architecture/` — import-boundary checks.

## Package identifiers

`com.reliabilityos.reliabilityos_mobile` / `com.reliabilityos.reliabilityosMobile` are temporary until the final product name and identifiers are selected (open question Q-004). Do not publish a store release with these identifiers.

## Android build notes

- `compileSdk` is 37 and core-library desugaring is enabled because `flutter_local_notifications` 23.2.0 requires both.
- `android/gradle.properties` sets `kotlin.incremental=false` because Kotlin 2.4 incremental caches fail on Windows when the Pub cache (`C:`) and this repository (`D:`) are on different drives. Remove it only after verifying the toolchain fix on Windows.

## SQLCipher

Local cache encryption with SQLCipher is pending approval (open question Q-005) and is not installed yet.
