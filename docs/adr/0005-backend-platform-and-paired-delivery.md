# ADR-0005: Backend platform and paired mobile delivery

- Status: Accepted
- Date: 2026-12-29
- Deciders: Project owner, implementation agent

## Context

The original plan built the backend before the mobile app. The owner wants both built side by side so each mobile feature can use real endpoints as soon as its screen needs them. The architecture document requires a modular NestJS monolith with separate runtime roles, PostgreSQL row-level security, Drizzle ORM, BullMQ/Redis queues and no microservices yet.

## Decision

- The backend lives in `apps/server` inside the same repository as the Flutter app.
- TypeScript packages use pnpm workspaces. Flutter continues to use its own pub workspace/packages.
- The backend is a modular monolith with runtime roles API, ingest, worker, scheduler and outbox relay using one image and separate entrypoints.
- Modules follow `domain`, `application`, `infrastructure` and `interface`. Modules communicate through public application services and domain events, never another module's tables or repositories.
- NestJS uses the Fastify adapter for lower HTTP overhead and raw-body support for future webhooks.
- PostgreSQL is the source of truth. Drizzle ORM and committed SQL migrations manage schema; the migration role owns tables and the runtime role cannot bypass RLS.
- Redis is used for queue transport, cache and rate limiting only. Deadlines and outbox/inbox records stay in PostgreSQL.
- Request DTOs use `class-validator`/`class-transformer`; environment configuration uses Zod and fails at startup.
- Backend tests use Vitest, Nest testing utilities and (from the database slice) Testcontainers with real PostgreSQL and Redis.
- Mobile work is grouped with backend work in vertical slices. A screen is not complete until its real endpoint, permissions, errors and generated client exist.

## Consequences

- Root `package.json`, pnpm lock and CI now cover both backend and Flutter checks.
- Runtime roles need distinct process entrypoints and health checks.
- Local development needs PostgreSQL and Redis. Docker Desktop with WSL2 is the supported local setup; the current Windows machine requires a reboot after WSL2 was enabled.
- Backend management/setup APIs are built even when their web screens are later, so mobile flows can be exercised end to end.

## Alternatives considered

- Separate backend repository: rejected because the contract, fixtures, CI and generated clients would drift.
- Microservices per module: rejected for the same reasons as the architecture document; one developer and transaction boundaries make a modular monolith simpler and safer.
- Express adapter: rejected in favour of Fastify for lower overhead and raw webhook support; revisit if a required Nest integration is incompatible.
