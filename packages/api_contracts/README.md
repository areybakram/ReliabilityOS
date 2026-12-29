# api_contracts

Contract package for the ReliabilityOS mobile API.

- `openapi.yaml` is **generated** from the implemented backend DTOs and endpoints. It is the only contract used to generate the mobile client.
- `fixtures/` will hold contract fixtures used by tests and debug-only fake repositories.
- Generated Dart client code belongs in `lib/generated/`. Never hand-edit it.
- The generator choice is recorded before code generation starts.
- A fixture repository must never be used in a release build.

The 57-operation planning draft is `docs/api/mobile-openapi-draft.yaml`. Operations move into the generated contract only after the backend endpoint, validation, error shape and tests exist.

Known gaps and decisions are described in
[`docs/api/mobile-api-gap-report.md`](../../docs/api/mobile-api-gap-report.md).
