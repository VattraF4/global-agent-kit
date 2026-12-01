# Code Rules

- Follow the conventions already in the repo. Where it is silent, use the idiomatic style of the stack.
- Add no dependency for what the standard library or an existing package does.
- Keep functions small with one responsibility. Reuse existing helpers before writing new ones.
- Keep domain logic out of transport handlers. Put new code in the closest existing domain folder.
- Preserve public APIs unless a breaking change is approved.
- No speculative abstractions, flags, or compatibility shims.
- Validate every external boundary with framework-native validation. Bind query parameters; never interpolate input into SQL.
- Prefer ORM/query-builder APIs. Use raw SQL only when needed and note any portability limit.
- Show users generic errors. Log context for diagnosis, never tokens or secrets.
- External calls need a timeout and a retry policy.
- Change only what the task needs. Preserve unrelated formatting. Remove temp files and debug logging.
- Comment only code that needs clarification.
