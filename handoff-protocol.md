# Session Handoff Protocol

After work spans sessions or leaves a blocker, use only this block:

```yaml
task: "$TICKET_OR_TASK"
status: "ready | blocked | review"
goal: "$EXPECTED_OUTCOME"
files: ["$EXACT_RELATED_FILE"]
verified: "$EXACT_CHECKS_COMPLETED"
traps: ["$NON_OBVIOUS_GOTCHA"]
next: "$EXACT_FILE_AND_NEXT_ACTION"
blocker: null
```

Rules:

- Use exact paths.
- Keep it under 250 words.
- Omit source dumps and secrets.
- Record facts that would take more than two targeted tool calls to rediscover.
- Set `blocker` only to an exact blocker that needs user input.
