# Repository Map - $PROJECT_NAME

Exact paths only. Delete lines that do not apply. Never use this map as a reason to scan directories.

- Entry points: `$APP_ENTRY`
- Source root: `$SOURCE_DIR`
- Handlers/controllers: `$HANDLER_DIR`
- Services/use cases: `$SERVICE_DIR`
- Entities/models: `$ENTITY_DIR`
- Validation/DTOs: `$VALIDATION_DIR`
- Routes/API: `$ROUTE_FILES`
- Schema/migrations: `$SCHEMA_SOURCE`
- Jobs/events/workers: `$ASYNC_DIR`
- Views/components: `$UI_DIR`
- Tests: `$TEST_DIR`
- CI/CD: `$CI_DIR`
- Feature notes: `.agents/features/`

## Ownership shortcuts

Task -> owning file (add one line per frequent task):

- $TASK_KIND -> `$OWNING_FILE`

## Forbidden paths

`$FORBIDDEN_PATHS` (dependencies, build output, VCS internals, env files, logs).
