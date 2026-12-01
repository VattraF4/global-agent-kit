# Contracts

Load for writes to shared state, jobs, events, and retried handlers. Skip for read-only or UI work.

## Protected writes

Applies to money, stock, status, quantity, uniqueness, ownership, reservations.

1. Open one transaction.
2. Lock every row that decides the outcome (`$LOCK_SYNTAX`) before reading its values. Lock parents before children, in a fixed order.
3. Re-check status, availability, remaining quantity, and authorization after locking.
4. Write the state change and its audit/side-effect rows in the same transaction.
5. Return after commit. Never hold a lock during HTTP calls, mail, PDF rendering, or uploads.

An unlocked read-modify-write on state that concurrent callers can change is a bug.

## Idempotency

- Persist a marker (`$MARKER_COLUMN`) or unique key in the same transaction as the effect.
- On entry, check the marker and return early if the transition already happened.
- Enforce identity with a database unique constraint, not an in-memory check.
- Emit one event per transition. Re-dispatching is not idempotency.

## Post-commit work

Use `$AFTER_COMMIT_MECHANISM` for slow or external effects so they run only after the data is committed.

## Schema truth

Column names, nullability, defaults, enums, and foreign keys come from `$SCHEMA_SOURCE`. Model fields, comments, and diagrams do not prove a column exists. Never write a generated column.

## Boundaries

- Handlers parse and validate, then call a service. Services never receive framework request objects.
- Business-rule violations throw domain exceptions, converted to responses at one boundary.
- Validate optional dates and nullable inputs explicitly before domain use.

## Project invariants

List the invariants specific to this project (one line each):

- $PROJECT_INVARIANT_1
- $PROJECT_INVARIANT_2
