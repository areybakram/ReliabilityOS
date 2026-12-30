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

## api.contracts — 2026-12-30T07:01:10.744137Z

- Old: `cc224c91929319a66846bcc285ee969e4c3065a61bb363d6c672f8acb92eb43f`
- New: `396fc58ad3393dd8026314cade27800698c00b9be0c36a821478b75be7a55858`
- Files: 91
- Contracts: 1
- Reason: Regenerated OpenAPI contract and Dart client for Stage B invitation/password-reset operations

## design_system.foundation — 2026-12-30T07:01:21.217519Z

- Old: `e8018faf2472c5d01d8414fc65fdf5a6edb8e8102a75fdbfdc6384072d74fb25`
- New: `6571ef4d6f4984dae40b4e8a7e9941724e712fa58acba10955217c4ce4214e50`
- Files: 27
- Contracts: 0
- Reason: Added shared ReliabilityTextField component for auth forms

## mobile.auth — 2026-12-30T07:01:31.523540Z

- Old: none
- New: `fb015287a3a443dcbdbeae82e20c79473cb589761b42efd5b17a82170ab7f205`
- Files: 33
- Contracts: 1
- Reason: New mobile auth feature with generated-client flows, token management, routing and tests

## mobile.bootstrap — 2026-12-30T07:01:41.711044Z

- Old: `de2f002b8f2d68265bfdb0f2ff92a21eb2922700777af34ed06eb853685d84b5`
- New: `9c6c24f32eff1d52dd12fcb00bf166be444540819f8241e89e4141650ed67fe2`
- Files: 83
- Contracts: 1
- Reason: Updated app router, bootstrap wiring, localisations, app tests and golden harness for auth

## mobile.system.version_gate — 2026-12-30T07:01:51.841252Z

- Old: `e4a27915391afdead2c0ffa028338011662623df378e6e3067761bef76ef6189`
- New: `3bc72233ed9e216fbc3709ad398a62d8af3de25e67d362d432d1d05ff2079bc8`
- Files: 12
- Contracts: 1
- Reason: Version gate now composes with auth routing via optional child

## repo.foundation — 2026-12-30T07:02:01.496174Z

- Old: `6d3f58b5b2785e070dc1337b4c8d59f3d44f93771ce383d30ad2ee1747e0f5d8`
- New: `af59b742650c243c46b9c1107d268a386ad645b92f055b8c3cf44c98ba60b0ed`
- Files: 14
- Contracts: 0
- Reason: Updated README, AGENTS current phase and root state after Stage B completion

## server.audit — 2026-12-30T07:02:12.156300Z

- Old: none
- New: `e19e1bd3d5736da8ce78b6f38ea2268d9dd969602a1dc58784a6b19f390017a0`
- Files: 4
- Contracts: 0
- Reason: New append-only audit module and schema

## server.identity — 2026-12-30T07:02:21.601652Z

- Old: `9ed3c6f7e8938835302104d53fb2894467bdf7bd31e725384b1609011d243f7c`
- New: `4a05999c1b79fdcc33020ee573d629c4c5ca92aa227e7f144abd9880e6df95e0`
- Files: 22
- Contracts: 1
- Reason: Completed Stage B invitations, password reset, outbox email enqueue, rate limiting, audit calls and tests

## server.platform — 2026-12-30T07:02:31.240034Z

- Old: `4e7b832dc8d8095ff93ba2cd2653e6d65918b82dc79f7712820c969ba5c6fe3c`
- New: `e55052d955d2fcf10adfadf380fe539a9c27f948cac56764129d02ac58a7c179`
- Files: 65
- Contracts: 1
- Reason: Added outbox relay worker, config/link/outbox settings, migration 0002 and updated infrastructure tests

## server.tenancy — 2026-12-30T07:02:41.395116Z

- Old: `139d7b60813e1008644451148de2cd57129a2c664df860ac4a2768e37647da5a`
- New: `2b44da0545a9d2e46a1410d9c2e00ef8691c51a4193b401e5b0d3d8a37923905`
- Files: 4
- Contracts: 0
- Reason: Added member management permissions and membership lookup/add helpers for invitations

## api.contracts — 2026-12-30T08:32:17.406775Z

- Old: `396fc58ad3393dd8026314cade27800698c00b9be0c36a821478b75be7a55858`
- New: `aed6c7a81da7f0c08ae9ced581fd1e9856922569ff36ac4ea3d213e0162771ee`
- Files: 210
- Contracts: 1
- Reason: Regenerated OpenAPI contract and Dart client for Stage C catalog, integrations, ingestion, incident and alert operations

## repo.foundation — 2026-12-30T08:32:27.027447Z

- Old: `af59b742650c243c46b9c1107d268a386ad645b92f055b8c3cf44c98ba60b0ed`
- New: `4f618260e5cd6c323d5b81286c398b553acefa2f9a64cc469ff4c40fbe7a64ea`
- Files: 14
- Contracts: 0
- Reason: Updated AGENTS/README current Stage C partial status

## server.alerts — 2026-12-30T08:32:36.623750Z

- Old: none
- New: `0ac48488a6d401ff0821d062e21c9e9c883a46fdf7d103b145f3826bb35eb219`
- Files: 7
- Contracts: 1
- Reason: New alert dedup, ordering, flapping, auto-resolve and incident-alert read feature

## server.catalog — 2026-12-30T08:32:46.327981Z

- Old: none
- New: `e84357cbbe4606b0e2524de0563bd0046115009c2d0ee253c27a2812c3e56062`
- Files: 7
- Contracts: 1
- Reason: New catalog clients/projects/services/dependencies/SLA feature

## server.identity — 2026-12-30T08:32:56.241595Z

- Old: `4a05999c1b79fdcc33020ee573d629c4c5ca92aa227e7f144abd9880e6df95e0`
- New: `09214fa367a766aa47d651f08b734d43bfdd1b5fa4977b8d0b05490ad67eee92`
- Files: 22
- Contracts: 1
- Reason: Added public user summary lookup used by incident read/action responses

## server.incidents — 2026-12-30T08:33:06.041172Z

- Old: none
- New: `30e14b5eb6af4937b5197b47b953f0e79d49c7cdc0495a7ac8ad6cb97075ce7d`
- Files: 9
- Contracts: 1
- Reason: New incident state machine, timeline, responders, actions, idempotency, read APIs and Stage C integration tests

## server.ingestion — 2026-12-30T08:33:16.082015Z

- Old: none
- New: `150df9b780f5863c30a26531db63af0236d590c0233daba7b2c2035766a282f4`
- Files: 9
- Contracts: 1
- Reason: New partitioned raw event ingestion, receipts, outbox processing, dead letters and replay feature

## server.integrations — 2026-12-30T08:33:25.650347Z

- Old: none
- New: `11e4b2d3c23b0bfed5d770f7b118e50fc2d89a000e0dd3918554365318ae964e`
- Files: 6
- Contracts: 1
- Reason: New integrations endpoints, one-time secrets, adapters and default service mapping feature

## server.platform — 2026-12-30T08:33:35.285322Z

- Old: `e55052d955d2fcf10adfadf380fe539a9c27f948cac56764129d02ac58a7c179`
- New: `0d53e18d682bd95c8cfc0914d5ae19dff2ab2471bcf2179cc831650a2085cbc9`
- Files: 74
- Contracts: 1
- Reason: Added idempotency module, outbox handler registry, domain types, config, migration 0003 and updated infrastructure tests

## server.tenancy — 2026-12-30T08:33:44.976912Z

- Old: `2b44da0545a9d2e46a1410d9c2e00ef8691c51a4193b401e5b0d3d8a37923905`
- New: `5d7d4e47e6beb359d218f6cb9182e6be934d3a4d095541ae3488ace770094cb7`
- Files: 4
- Contracts: 0
- Reason: Added catalog/integration/ingestion permissions and requirePermission helper

## api.contracts — 2026-12-30T11:34:48.451224Z

- Old: `aed6c7a81da7f0c08ae9ced581fd1e9856922569ff36ac4ea3d213e0162771ee`
- New: `57d59b00ef897dfcfe8cbe536ca54cb3e748bd9441c7f84d667965f40abcb7b4`
- Files: 212
- Contracts: 1
- Reason: Regenerated OpenAPI and Dart client with optional NoteOnlyRequest body on resolve/reopen (Stage C mobile contract fix)

## mobile.auth — 2026-12-30T11:34:53.288507Z

- Old: `fb015287a3a443dcbdbeae82e20c79473cb589761b42efd5b17a82170ab7f205`
- New: `4beeff064296a31e1f90ac37ef24ad3d2b4b0cb05592a0378e6b9dde8792514b`
- Files: 33
- Contracts: 1
- Reason: Added pending acknowledgement guard/error mapping and sign-out error handling for Stage C offline acknowledgements

## mobile.bootstrap — 2026-12-30T11:34:58.485692Z

- Old: `9c6c24f32eff1d52dd12fcb00bf166be444540819f8241e89e4141650ed67fe2`
- New: `df733feaca5869328d3d6ce2808a10c36d3008e88826aaf26b867b0dd3fd8259`
- Files: 87
- Contracts: 1
- Reason: Wired Stage C catalog/incident routes, shell tabs, l10n, bootstrap providers, golden baselines and direct locked deps

## server.incidents — 2026-12-30T11:35:04.029762Z

- Old: `30e14b5eb6af4937b5197b47b953f0e79d49c7cdc0495a7ac8ad6cb97075ce7d`
- New: `0cdca14e7f8d00f06a85ecfb1c6586eca53d887114e974bbc4958328ae40c148`
- Files: 9
- Contracts: 1
- Reason: Exposed optional NoteOnlyRequest request bodies on resolve/reopen so M27/M28 notes are contract-visible

## repo.foundation — 2026-12-30T11:35:09.962841Z

- Old: `4f618260e5cd6c323d5b81286c398b553acefa2f9a64cc469ff4c40fbe7a64ea`
- New: `0ed15851d65cfcaeed2e54ac75008d9107f850f2256812c36ad9c36493bce7f1`
- Files: 14
- Contracts: 0
- Reason: Updated AGENTS/README status for Stage C completion and mobile Stage C behavior

## mobile.core — 2026-12-30T11:35:15.353849Z

- Old: none
- New: `537cfb2fad2fddace85258177a2e1245731c0ff17b97d5c3ffdc1b0acb7d4850`
- Files: 12
- Contracts: 0
- Reason: New shared mobile clock, API failure mapping, pluggable Drift cache and pending acknowledgement store

## mobile.catalog — 2026-12-30T11:35:20.449295Z

- Old: none
- New: `806377fe4236c2150f8af085d4ddf25541d2403cd7ee338557fef5138b82bc39`
- Files: 16
- Contracts: 1
- Reason: New Stage C mobile services, service detail and client targets feature with Drift cache and tests

## mobile.incidents — 2026-12-30T11:35:26.047932Z

- Old: none
- New: `0073076aa8f9ebd9356166b51f29bf86397258f91cfa5b8fae1210de46ba2158`
- Files: 21
- Contracts: 1
- Reason: New Stage C mobile incident list/detail/timeline/responders/alerts/actions feature with Drift cache, offline ack queue and tests

