---
name: database-migration
description: Create or modify Flyway SQL migrations, JPA mappings, indexes and schema evolution.
---
# Database Migration

1. Inspect existing migrations, database dialect, JPA mapping and naming conventions.
2. Add a new uniquely versioned migration; never edit an already applied migration. Do not use Hibernate schema auto-update in production.
3. Prefer backward-compatible changes. For destructive changes, data backfill or large locks, document rollout/rollback strategy and require explicit approval before executing against shared environments.
4. Update adapter/out/persistence entities/repositories and port/domain only as needed. Consider constraints, indexes, concurrency and data preservation.
5. Validate on an isolated database, including upgrade from prior schema when feasible; run verification. Report any untested migration risk.
