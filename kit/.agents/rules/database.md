# Database and Migrations

Load for any schema or migration change.

## Before writing schema-dependent code

Read the migration or schema source (`$SCHEMA_SOURCE`) for names, nullability, defaults, enums, indexes, and foreign keys. Models, ERDs, and seeders do not override it. When a diagram and a migration disagree, the migration wins; record the gap in `$SCHEMA_DRIFT_NOTE`.

## Migration rules

- Never edit, rename, or delete a committed migration. Applied versions are skipped by tooling, so edits never reach deployed databases.
- Add a new forward migration per change, with a working rollback when the tool supports it.
- Make destructive changes in expand, migrate, contract steps across releases.
- Add nullable or defaulted columns first. Backfill in bounded batches.
- Guard engine-specific SQL behind a driver check. Migrations must pass on every database the project supports (`$SUPPORTED_DATABASES`).
- One concern per migration.
- If an old migration is broken, report it and ask. Do not patch it.

## Before migrating a shared or non-disposable target

1. Confirm the exact environment and database.
2. Run `$MIGRATION_STATUS_CMD` and `$MIGRATION_PREVIEW_CMD`.
3. Review the SQL for drop, truncate, delete, type narrowing, or rewrites.
4. Confirm a restorable backup exists.
5. Get explicit approval for irreversible steps.

## Never against shared, staging, or production

Wipe/reset/fresh, `DROP`, `TRUNCATE`, unbounded `DELETE`, destructive seeding, rollback without a data plan. `--force` belongs only in the reviewed deploy step.
