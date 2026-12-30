# Feature seal changelog

Append-only log of reseals. Every entry needs passing tests and a reason.

## repo.foundation — 2026-12-28T12:47:04.087241Z

- Old: none
- New: `87d5dcd28fe3536a02ba55eb2c04aaa9d037c5cb5a924eac853451d573b8467a`
- Files: 8
- Contracts: 0
- Reason: Initial Phase 0 repository guardrails, source export tool and CI workflow

## api.contracts — 2026-12-28T12:47:13.219589Z

- Old: none
- New: `aa89d7b42b76e9c20789526cb0b2a26c4df9a078d8dea64d546b5130db54e62d`
- Files: 8
- Contracts: 1
- Reason: Initial mobile OpenAPI draft and gap report

## design_system.foundation — 2026-12-28T12:47:21.630560Z

- Old: none
- New: `ba6d7b9c78ec023ed60848b6bf9a28728c56a52e3bd9014b6f1fa2a8ab94d801`
- Files: 6
- Contracts: 0
- Reason: Initial design system package scaffold

## tooling.feature_seal — 2026-12-28T12:47:29.770380Z

- Old: none
- New: `66cd5eba79a2ebb37f85d476cd581417046d9b1cbb43471ae7b2a81a877ce504`
- Files: 7
- Contracts: 0
- Reason: Initial feature and session seal tool

## mobile.bootstrap — 2026-12-28T12:47:38.364701Z

- Old: none
- New: `2a791db2a6406ace15366ace30784fd1705e61a5eb890ead3f8bb36a2f8bbacd`
- Files: 79
- Contracts: 1
- Reason: Initial Flutter bootstrap, configuration and architecture tests

## repo.foundation — 2026-12-29T04:47:15.507100Z

- Old: `87d5dcd28fe3536a02ba55eb2c04aaa9d037c5cb5a924eac853451d573b8467a`
- New: `5be76029bc7655c6735c95486a578341fe21c1abb80f100cd93f14a932109da7`
- Files: 8
- Contracts: 0
- Reason: Mark Phase 0 complete and ignore Android Kotlin session output

## mobile.bootstrap — 2026-12-29T04:47:24.003348Z

- Old: `2a791db2a6406ace15366ace30784fd1705e61a5eb890ead3f8bb36a2f8bbacd`
- New: `5aa422d73273b88bbe45d8d15b51166c10037b363f5e9b796b4be5deb8d2d6ee`
- Files: 79
- Contracts: 1
- Reason: Configure Android compileSdk 37, desugaring and Windows Kotlin cache workaround; build verified

## server.platform — 2026-12-29T06:35:35.246188Z

- Old: none
- New: `4b33777accd304639baabbd6197cd231ee66743816fdab1ff4b7aa80c4c79414`
- Files: 49
- Contracts: 1
- Reason: Initial backend platform with API version endpoint, Docker infra, Drizzle base and tests

## api.contracts — 2026-12-29T06:35:43.717442Z

- Old: `aa89d7b42b76e9c20789526cb0b2a26c4df9a078d8dea64d546b5130db54e62d`
- New: `0d98a1d8a9bcee711263d753c44f574594dadddc76b09136e4fd4e3979952e36`
- Files: 8
- Contracts: 1
- Reason: Official contract generated from app-version endpoint; planning draft moved to docs and package test updated

## mobile.bootstrap — 2026-12-29T06:35:52.436023Z

- Old: `5aa422d73273b88bbe45d8d15b51166c10037b363f5e9b796b4be5deb8d2d6ee`
- New: `b220df7e6e12a9e9162e8282db46a15488f6186b412ab31aad9083d1adea15df`
- Files: 79
- Contracts: 1
- Reason: Manifest now declares dependencies on backend platform and repository foundation

## repo.foundation — 2026-12-29T06:36:01.119162Z

- Old: `5be76029bc7655c6735c95486a578341fe21c1abb80f100cd93f14a932109da7`
- New: `345eb7ee275325c5559a8160ca99f5e92db89c430b03e02a66ce73c8c0d75d8b`
- Files: 14
- Contracts: 0
- Reason: Add Node/pnpm workspace, backend CI, push-only decision links and updated project status

## server.platform — 2026-12-29T07:03:57.022054Z

- Old: `4b33777accd304639baabbd6197cd231ee66743816fdab1ff4b7aa80c4c79414`
- New: `780ddef0c191a501ad5a38f52f12c9712d2890f7251dd979ecf8be88a3247cd4`
- Files: 54
- Contracts: 1
- Reason: Add Resend email provider with env-only config, tests and CLI test command

## repo.foundation — 2026-12-29T07:04:06.023228Z

- Old: `345eb7ee275325c5559a8160ca99f5e92db89c430b03e02a66ce73c8c0d75d8b`
- New: `1f111560c6d3cc8e62c89410d92c6302b212d8a63d1b94a5fab8d8394a7d7f3c`
- Files: 14
- Contracts: 0
- Reason: Record Resend email decision, docs and dependency lock

## server.platform — 2026-12-29T07:57:05.645567Z

- Old: `780ddef0c191a501ad5a38f52f12c9712d2890f7251dd979ecf8be88a3247cd4`
- New: `5d7c435857f61704112b56329a8e581f8738779c006b376039daab734b8d032f`
- Files: 55
- Contracts: 1
- Reason: Add Testcontainers PostgreSQL/Redis integration coverage for migration and runtime role verification

## repo.foundation — 2026-12-29T07:57:22.179687Z

- Old: `1f111560c6d3cc8e62c89410d92c6302b212d8a63d1b94a5fab8d8394a7d7f3c`
- New: `c133aa4dba330bb29b0ba54467885a3f9c1ecabac4306bcca308da346d3c4584`
- Files: 14
- Contracts: 0
- Reason: Record verified Docker/Testcontainers stage state and test dependencies

## api.contracts — 2026-12-29T10:47:38.577366Z

- Old: `0d98a1d8a9bcee711263d753c44f574594dadddc76b09136e4fd4e3979952e36`
- New: `5e2f86bd0f446868b584e8ac2e2ade458d8a8a3fb711a5d746f2b60085cdcc29`
- Files: 30
- Contracts: 1
- Reason: Add pinned OpenAPI-generated Dart client package and contract tests

## design_system.foundation — 2026-12-29T10:47:47.791636Z

- Old: `ba6d7b9c78ec023ed60848b6bf9a28728c56a52e3bd9014b6f1fa2a8ab94d801`
- New: `e8018faf2472c5d01d8414fc65fdf5a6edb8e8102a75fdbfdc6384072d74fb25`
- Files: 26
- Contracts: 0
- Reason: Implement tokens, components, Outfit fonts and golden baseline

## mobile.bootstrap — 2026-12-29T10:47:56.238766Z

- Old: `b220df7e6e12a9e9162e8282db46a15488f6186b412ab31aad9083d1adea15df`
- New: `de2f002b8f2d68265bfdb0f2ff92a21eb2922700777af34ed06eb853685d84b5`
- Files: 83
- Contracts: 1
- Reason: Wire design system, version gate and five-tab shell with tests and golden

## mobile.system.version_gate — 2026-12-29T10:48:04.439330Z

- Old: none
- New: `e4a27915391afdead2c0ffa028338011662623df378e6e3067761bef76ef6189`
- Files: 12
- Contracts: 1
- Reason: Add version policy domain, generated client wiring, gate UI and tests

## repo.foundation — 2026-12-29T10:48:12.905230Z

- Old: `c133aa4dba330bb29b0ba54467885a3f9c1ecabac4306bcca308da346d3c4584`
- New: `9e4c0b2937a4a65d05b3a132b8bf78d1b82c8107bad262bd4cb6dd8b1b71c8e7`
- Files: 14
- Contracts: 0
- Reason: Record Stage A completion, client generator tooling and CI golden/drift checks

## server.tenancy — 2026-12-30T05:35:46.754312Z

- Old: none
- New: `139d7b60813e1008644451148de2cd57129a2c664df860ac4a2768e37647da5a`
- Files: 4
- Contracts: 0
- Reason: Add tenancy schema with forced RLS, role permissions and organization provisioning

## server.identity — 2026-12-30T05:36:04.855706Z

- Old: none
- New: `9ed3c6f7e8938835302104d53fb2894467bdf7bd31e725384b1609011d243f7c`
- Files: 14
- Contracts: 1
- Reason: Add password auth, MFA, token rotation, session endpoints, guards and auth tests

## api.contracts — 2026-12-30T05:36:23.283844Z

- Old: `5e2f86bd0f446868b584e8ac2e2ade458d8a8a3fb711a5d746f2b60085cdcc29`
- New: `cc224c91929319a66846bcc285ee969e4c3065a61bb363d6c672f8acb92eb43f`
- Files: 76
- Contracts: 1
- Reason: Regenerate contract and Dart client for auth core and me/session operations

## server.platform — 2026-12-30T05:36:49.330899Z

- Old: `5d7c435857f61704112b56329a8e581f8738779c006b376039daab734b8d032f`
- New: `4e7b832dc8d8095ff93ba2cd2653e6d65918b82dc79f7712820c969ba5c6fe3c`
- Files: 58
- Contracts: 1
- Reason: Add auth migration, config secrets, global guard integration and updated backend setup docs

## repo.foundation — 2026-12-30T05:37:10.160937Z

- Old: `9e4c0b2937a4a65d05b3a132b8bf78d1b82c8107bad262bd4cb6dd8b1b71c8e7`
- New: `6d3f58b5b2785e070dc1337b4c8d59f3d44f93771ce383d30ad2ee1747e0f5d8`
- Files: 14
- Contracts: 0
- Reason: Record Stage B backend auth slice, dependencies and status/CI docs

