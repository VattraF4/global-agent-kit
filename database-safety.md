# Database Safety

## Authoritative schema

The source in `$SCHEMA_DIRECTORY` and `$MIGRATION_DIRECTORY` is authoritative.
Models, diagrams, docs, seeders, and generated types cannot override it.

Before writing schema-dependent code:

1. Read relevant migrations or schema definitions.
2. Verify names, nullability, defaults, enum values, indexes, constraints, and FKs.
3. Verify relationship cardinality and key columns.
4. Verify generated/computed columns and never write them.

## Migration immutability

- Never edit, rename, or delete a committed migration.
- A filename or migration version already applied can be skipped by migration
  tooling. Editing it will not change deployed schemas.
- Add a new forward migration for every schema change.
- Include a correct `down()`/rollback implementation when supported.
- Make destructive changes expand-migrate-contract across releases.

## Migration requirements

- Preserve existing data and avoid assumptions about an empty database.
- Add nullable or defaulted columns first if existing rows require values.
- Backfill bounded batches or queues instead of unbounded updates.
- Guard engine-specific SQL by database driver.
- Ensure migrations pass every supported test and production database.
- Never combine unrelated schema changes.

## Pre-migration checklist

Before a migration on a shared or disposable target:

1. Confirm environment and exact database.
2. Run `$MIGRATION_STATUS_COMMAND`.
3. Run `$MIGRATION_PRETEND_COMMAND`.
4. Review SQL for drop, truncate, delete, type narrowing, or data rewrite.
5. Verify a restorable backup or snapshot.
6. Rehearse against a copy or disposable database.
7. Obtain explicit approval for irreversible operations.

## Forbidden operations

Never execute or recommend these against shared, staging, or production:

- database wipe/reset/refresh/fresh operations
- rollback without a reviewed data plan
- `DROP`
- `TRUNCATE`
- unbounded `DELETE`
- destructive seeding
- secrets or credential display

`--force` belongs only in the reviewed CI/CD release command and only after the
deployment gate.
