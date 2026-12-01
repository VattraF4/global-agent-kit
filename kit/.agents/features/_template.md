# $FEATURE_NAME

Keep under 60 lines. Record only facts verified in code or schema.

- Scope: $RECORDS_ROUTES_JOBS_UI
- Owning files: `$HANDLER`, `$SERVICE`, `$ENTITY`, `$TEST`
- Schema: table `$TABLE`; required columns; enums; unique keys; nullability
- Flow: entry -> validation/auth -> transaction and locked rows -> state change -> persisted marker -> post-commit effects
- Retry behavior: $IDEMPOTENCY_KEY
- Traps: $NON_OBVIOUS_RULE_OR_SCHEMA_DRIFT
- Verify: `$FOCUSED_TEST_CMD`
