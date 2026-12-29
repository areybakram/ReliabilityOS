# design_system

Shared visual language for the ReliabilityOS mobile app.

## Included

- Tokens: green-only `AppColors`, `AppSpacing`, `AppRadii`, `AppSizes`, `AppMotion` and `ReliabilityTypography`.
- Outfit font assets (Light 300, Regular 400, Medium 500, SemiBold 600) with the OFL licence in `assets/fonts/OFL.txt`.
- `ReliabilityTheme.dark()` using the package font and green-only semantic colours.
- `GlowBackground`, `GlassSurface` with blur 24 and automatic solid fallback for high contrast/reduced motion, `BrandMark`.
- `SeverityBadge` with SEV text, bar count and fill pattern; never colour alone.
- `ReliabilityPrimaryButton`, `ReliabilitySecondaryButton`.
- `StateView` for loading, empty, error, offline and forbidden states.
- `FloatingNavBar` with semantic labels and optional badges.
- A golden baseline in `test/golden/goldens/design_system_gallery.png`.

Chart primitives are not implemented yet; they arrive with the server aggregate slices. They must use server data, show median and p90 where specified, and include accessible summaries.

No feature may define local design tokens or copy these widgets. Import from `package:design_system/design_system.dart`.

## Tests

```powershell
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test --exclude-tags golden
flutter test --tags golden
```

Golden tests are tagged `golden` and run on Windows to match the committed rendering baseline.
