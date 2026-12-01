# Profile: Generic

Use for stacks without a dedicated profile (Django, Rails, Spring, Go, .NET, and others). Copy this file, rename it for the stack, and fill it from the repo.

- Commands: syntax/lint `$LINT_CMD`, focused test `$FOCUSED_TEST_CMD`, build `$BUILD_CMD`, migration status `$MIGRATION_STATUS_CMD`, migration preview `$MIGRATION_PREVIEW_CMD`
- Row lock syntax: `$LOCK_SYNTAX`. After-commit mechanism: `$AFTER_COMMIT_MECHANISM`
- Auto-discovery or registration rules (events, plugins, routes): $REGISTRATION_RULES
- Known slow checks: $SLOW_CHECKS
- Stack traps: $STACK_TRAPS
