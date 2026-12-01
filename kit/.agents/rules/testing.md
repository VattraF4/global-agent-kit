# Testing

- Focused run: `$FOCUSED_TEST_CMD`. Full suite only for shared infrastructure, migrations, auth, or config changes, or when asked.
- Use a disposable test database (`$TEST_DB`). Never test against shared or production data.
- Fixtures include every required NOT NULL value.
- Assert persisted state and returned behavior, not flash messages or markup.
- Cover the happy path, invalid input, and the repeated or concurrent transition. For retried mutations, assert exactly one record or effect.
- Test authorization separately from business logic.
- Mock only at the network boundary.
- A bug fix needs one regression test that fails without the fix. Put it next to existing tests.
- Syntax, lint, or build success alone does not prove behavior.
- Failure handling: reproduce once, name the error class, fix the cause, rerun. After 3 failures of the same class, stop and report.
- Test commands can be slow (`$TEST_COST_NOTE`). Batch edits, then run once.
