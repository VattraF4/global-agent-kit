# Git Workflow

Fill every value from the real repo or ask the user. Do not invent policy.

- Branches: primary `$PRIMARY_BRANCH`, development `$DEVELOPMENT_BRANCH`, release `$RELEASE_BRANCH`, feature `$FEATURE_PREFIX/<task>`
- Merge strategy: `$MERGE_STRATEGY`. Approvals: `$REQUIRED_APPROVALS`
- Commit format: `$COMMIT_FORMAT`

## Before work

Check branch and dirty state, then branch from `$BASE_BRANCH`.

## Before promotion

Review the exact diff, commit only task files, push, run required CI, promote after approval.

## Needs explicit approval

Force push, history rewrite, discarding reset, branch or stash deletion, pushing to `$PRIMARY_BRANCH` or `$RELEASE_BRANCH`.
