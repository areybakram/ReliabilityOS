# api_contracts

Generated Dart client for the ReliabilityOS mobile API.

- `openapi.yaml` is generated from implemented backend DTOs/endpoints by the server.
- `lib/` is generated from `openapi.yaml` by OpenAPI Generator 7.29.0 using the `dart-dio` generator. Do not hand-edit it.
- The generated package uses `dio`, `built_value` and `built_collection`.
- `test/` contains contract checks and a mocked generated-client request test.
- Debug-only fake repositories live in the app, not in this package; release builds must use the real client.

Regenerate from the repository root after the backend contract changes:

```powershell
pnpm --filter @reliabilityos/server openapi:generate
pnpm api:dart:generate
```

The generator is pinned in `openapitools.json`; the package version constraints are in `pubspec.yaml`.

Known gaps and decisions are described in
[`docs/api/mobile-api-gap-report.md`](../../docs/api/mobile-api-gap-report.md).
