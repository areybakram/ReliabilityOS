# Glossary

Plain-language definitions for terms used in session records and code.

| Term | Meaning in this project |
| --- | --- |
| Acknowledgement (ack) | A responder confirms they are taking responsibility for an incident. It counts only after the server records it. |
| Aggregate | A number calculated by the server from many records, such as median time to acknowledge. The app should not rebuild it from raw incident lists. |
| Alert | A signal from a monitoring tool that something is wrong. Several alerts can belong to one incident. |
| Application layer | Use cases and controllers. It coordinates work using domain rules and repository ports. |
| Cache-first | Show saved local data immediately with its age, then refresh from the server. |
| Contract | The OpenAPI document that defines requests, responses, errors and required headers for the API. |
| Data layer | Code that talks to the API and local database and converts network/database shapes into domain objects. |
| Domain layer | Pure Dart business types and repository interfaces, with no Flutter, network or database imports. |
| Drift | The local SQL database library used on the phone. |
| Feature manifest | A YAML file that records which files and contract operations belong to one feature and what it depends on. |
| Feature seal | SHA-256 hashes of a feature's tracked files and contract operations, used to detect unexpected changes. |
| Idempotency key | A unique value repeated on retries so the server performs one logical action even if a request arrives more than once. |
| Incident | The organised response to one problem affecting a service. |
| Migration | A planned database or schema change that allows old and new code to coexist during rollout. |
| Organisation (org) | One tenant/company using the product. Data from different organisations must never mix. |
| Override | A temporary change to who is on call for a period. |
| Postmortem / review | A structured review after an incident, with lessons and owned action items. |
| Presentation layer | Flutter screens and widgets. It renders state and sends user intent; it does not call APIs or databases directly. |
| Riverpod | State-management and dependency-injection library for Flutter. |
| RLS | PostgreSQL row-level security. The database itself restricts rows to the current organisation. |
| Server time offset | The difference between server time and device time, used so countdowns stay correct even when the phone clock is wrong. |
| Session seal | SHA-256 of a completed session record, stored in `SESSIONS.sha256`, so edits after closing are detectable. |
| Severity (SEV1–SEV4) | The impact level of an incident, from most to least urgent. It is always shown with text and bars, not colour alone. |
| Tenant | Same as organisation in this project. |
| Worker | A backend process that performs background jobs such as sending pages or processing events. |
