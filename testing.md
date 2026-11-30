# Testing Standards

## Environment

- Use `$TEST_COMMAND` for focused verification.
- Prefer disposable/in-memory test databases from `$TEST_DATABASE_CONFIG`.
- Never use shared, staging, or production databases for tests.
- Create every fixture with all required NOT NULL values.
- Use the framework's database reset/transaction mechanism consistently.

## Test scope

Run the narrowest test that proves behavior:

```text
$FOCUSED_TEST_COMMAND
```

Broaden to the suite only when the change affects shared infrastructure, migrations,
authentication, or framework configuration, or when the user requests it.

## Test design

- Assert persisted state and returned behavior, not cosmetic flash messages.
- Cover happy path, invalid input, and the concurrent/repeated transition.
- Cover idempotency and exactly-one-record behavior where mutations may retry.
- Cover partial quantities and boundary values for protected writes.
- Test authorization separately from business logic.
- Mock external services at the network boundary; do not test mock behavior.

## Bug fixes

A bug fix is incomplete unless a test fails without the fix and passes with it.
Add the smallest focused regression test near existing tests.

## Failure handling

- Reproduce once.
- Diagnose the exact error class.
- Do not repeat unchanged commands.
- After three attempts of the same underlying error class, stop and report:
  exact command, concise error, attempts, and facts already verified.
