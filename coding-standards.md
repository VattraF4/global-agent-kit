# Coding Standards

## General

- Use the framework and language conventions already present in `$PROJECT_NAME`.
- Add no dependency for work achievable with standard library or existing packages.
- Prefer small functions/classes with one responsibility.
- Preserve public APIs unless the task explicitly approves a breaking change.
- Avoid speculative abstractions, compatibility shims, or flags with no current use.
- Make invalid states impossible through types, constraints, validation, or domain guards.

## Files and structure

- Follow `$SOURCE_DIRECTORY` and the repository map.
- Keep domain logic out of transport handlers.
- Add an implementation to the closest existing domain folder.
- Reuse existing services/components/helpers before creating new ones.
- Do not create directories or parallel architecture without a concrete need.

## Validation and errors

- Validate every external boundary.
- Use framework-native validation and typed values.
- Never build SQL through string interpolation.
- Parameterize or safely bind every dynamic query value.
- Hide sensitive details from user-facing errors.
- Log enough context to diagnose failures, but never tokens or secrets.

## SQL and persistence

- Prefer ORM/query builder APIs for normal reads and writes.
- Use raw SQL only when necessary and document the portability requirement.
- Validate generated columns, indexes, constraints, and enum values.
- Keep multi-row reads and writes atomic when shared state may change.

## External effects

- Implement timeout and retry policy.
- Do not hold database locks while performing network or document work.
- Use queue/jobs or post-commit event interfaces when available.
- Make retries and duplicate events harmless.

## Diff quality

- Change only what the task requires.
- Preserve unrelated formatting and working-tree changes.
- Do not delete or overwrite user changes.
- Include tests for introduced behavior or fixed bugs.
- Remove temporary files and diagnostic logging.
