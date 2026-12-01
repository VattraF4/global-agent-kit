# Profile: React / Node

- Follow the existing component, state, API, and styling patterns. Reuse design-system primitives.
- Separate server state, local UI state, and persisted state. Never mutate state or cached objects.
- Validate types at API and form boundaries. Add no state library or dependency without a measured need.
- Handle loading, empty, and error states. Refetch only data that may have changed.
- Keep accessibility: labels, keyboard flow, focus, semantic elements.
- Server logic stays in its owning package; the client never holds secrets.

```text
$TYPECHECK_CMD
$FOCUSED_TEST_CMD
$LINT_CMD
$BUILD_CMD
```
