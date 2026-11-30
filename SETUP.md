# Setup Guide

This template suite is published at
https://github.com/VattraF4/global-agent-kit. It is documentation, not a Composer
or npm package. For an existing project, the recommended process is to ask an
agent to read that repository, audit the target, then adapt and commit the
relevant docs locally.

Suggested prompt:

> Read https://github.com/VattraF4/global-agent-kit/README.md and SETUP.md.
> Audit this repository's current architecture and instructions. Install the
> relevant agent docs from the kit, replacing placeholders only with verified
> repository facts. Preserve existing rules and ask before choosing Git or
> deployment policy. Do not copy irrelevant stack profiles or domain notes.

If the agent cannot access GitHub, clone the kit:

```powershell
git clone --depth 1 https://github.com/VattraF4/global-agent-kit.git .agent-kit
```

Then copy only the relevant templates from `.agent-kit`.

For a new project created from this repository, use GitHub's **Use this
template** action, then complete this guide before applying the rules to code.
This keeps the source kit and the new project's tailored documentation separate.

## 1. Add the project entry point

Copy `AGENTS.md.template` to the new repository root and rename it `AGENTS.md`.
Replace every `$PLACEHOLDER` with a real project value.

Required placeholders:

- `$PROJECT_NAME`
- `$PRIMARY_STACK`
- `$RUNTIME_VERSION`
- `$DATABASE`
- `$FRONTEND_STACK`
- `$TEST_COMMAND`
- `$SCHEMA_DIRECTORY`
- `$MIGRATION_DIRECTORY`
- `$CI_DIRECTORY`
- `$DEPLOYMENT_TARGET`
- `$PRIMARY_BRANCH`
- `$DEVELOPMENT_BRANCH`
- `$RELEASE_BRANCH`
- `$SOURCE_DIRECTORY`
- `$VIEW_DIRECTORY`
- `$TEST_DIRECTORY`

## 2. Create repository-local agent files

Create `.agents/` in the target repository and copy:

- `agent-context-brief.md.template` -> `.agents/agent-context-brief.md`
- `repo-map.md.template` -> `.agents/repo-map.md`
- `contracts.md.template` -> `.agents/contracts.md`
- `handoff-protocol.md` -> `.agents/handoff-protocol.md`
- `git-workflow.md.template` -> `.agents/release-workflow.md`
- `ci-cd.md.template` -> `.agents/ci-cd.md`
- `database-safety.md` -> `.agents/rules/database-safety.md`
- `coding-standards.md` -> `.agents/rules/coding-standards.md`
- `testing.md` -> `.agents/rules/testing.md`
- `templates/feature-note.md.template` -> `.agents/features/$DOMAIN.md`

Do not copy domain-specific feature notes unless the target project has that domain.

## 3. Choose a stack profile

- Laravel/PHP project: copy `profiles/laravel.md.template` to
  `.agents/profiles/laravel.md`.
- React/Node project: copy `profiles/react-node.md.template` to
  `.agents/profiles/react-node.md`.
- Polyglot project: copy both and add project-specific precedence rules.

Remove profile-specific rules that do not apply.

## 4. Add tool adapters

Use only the adapters supported by the team:

- Copilot: copy `integrations/copilot-instructions.md.template` to
  `.github/copilot-instructions.md`.
- Cursor: copy `integrations/cursor-rules.md.template` to
  `.cursor/rules/agents.md`.
- Cline/Continue: copy `integrations/cline-continue.md.template` to the tool's
  project rule location.
- Claude: copy `integrations/claude.md.template` to `CLAUDE.md`.
- Skills/plugins: copy `integrations/skill.md.template` and adapt only the
  required entry metadata.

Adapters must link to or duplicate the repository's authoritative rules. Never
create conflicting local instructions.

## 5. Complete the repository map

The repository map is the agent's navigation index. List only real paths and
their purpose. Include:

- source roots
- framework entry points
- models/entities
- services/use cases
- controllers/handlers
- routes/API definitions
- migrations/schema sources
- views/components
- jobs/listeners/workers
- tests
- CI/CD files
- feature documentation
- intentionally forbidden paths

Do not use `**` as a substitute for exact paths.

## 6. Resolve workflow and deployment values

Before installing `git-workflow.md.template` or `ci-cd.md.template`, confirm:

- branch names and promotion order
- merge vs rebase policy
- approval requirements
- test gates
- staging/production hosts and secrets
- migration strategy
- rollback procedure
- artifact and cache handling

Do not invent infrastructure values. Mark unknown fields as `$PLACEHOLDER`.

## 7. Validate the installation

An agent should be able to answer these questions from the installed docs:

1. Where does the task-specific map live?
2. Which files are authoritative for schema and behavior?
3. Which writes require transactions or locks?
4. How is the narrowest test run?
5. Which commands are destructive or environment-protected?
6. How are branch promotions performed?
7. What is recorded at session handoff?
