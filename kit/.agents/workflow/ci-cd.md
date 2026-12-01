# CI/CD

Unresolved until confirmed. Do not infer hosts, branches, secrets, or commands. Delete this file if the project has no pipeline.

- Provider: `$CI_PROVIDER`. Environments: `$ENVIRONMENTS`. Deploy method: `$DEPLOY_METHOD`
- Artifacts: `$ARTIFACT_STRATEGY`. Migrate: `$MIGRATION_CMD`. Smoke check: `$SMOKE_CHECK`. Rollback: `$ROLLBACK_METHOD`

## Gates

Lint/types, tests, build, migration preview, deploy an exact reviewed commit or tag, smoke check, rollback path documented.

## Production migration

Preview the SQL, confirm additive or reviewed changes, confirm a backup, require approval for rewrites or destructive steps.

## Secrets

Keep them in the provider secret store. Never print them in logs or put them in code, docs, or artifacts. Use least-privilege deploy credentials.
