# Handoff

Write this block when work spans sessions, context is nearly full, or a blocker needs the user. Nothing else.

```yaml
task: "$TASK"
status: "ready | blocked | review"
goal: "$OUTCOME"
files: ["$EXACT_PATH"]
verified: "$CHECKS_RUN_AND_RESULT"
traps: ["$NON_OBVIOUS_FACT"]
next: "$EXACT_PATH_AND_ACTION"
blocker: null
```

- Exact paths only. Under 150 words. No source dumps or secrets.
- Record only facts that would cost more than two tool calls to rediscover.
- Set `blocker` only when user input is required.
- The next session reads this block and the files listed, then continues. It does not re-audit.
