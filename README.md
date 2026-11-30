# Global AI Agent Documentation Suite

Public template repository: https://github.com/VattraF4/global-agent-kit

The kit is plain Markdown and templates, not a runtime library. Composer/npm
installation is intentionally not required.

This kit provides reusable rules for coding agents in any repository.
Project-specific values use `$PROJECT_NAME`, `$PLACEHOLDER`, `$STACK`, and
`$DOMAIN`-style placeholders.

## Contents

- `SETUP.md` - initialize the kit in a repository
- `AGENTS.md.template` - universal repository entry point
- `agent-context-brief.md.template` - stack, scope, and hard limits
- `repo-map.md.template` - authoritative repository map
- `contracts.md.template` - invariants and database concurrency rules
- `coding-standards.md` - vendor-neutral implementation rules
- `testing.md` - verification and test design
- `git-workflow.md.template` - branching and commit workflow
- `ci-cd.md.template` - deployment prompts and CI gates
- `database-safety.md` - migrations and destructive-operation guardrails
- `handoff-protocol.md` - compact cross-session handoff
- `profiles/laravel.md.template` - Laravel-specific profile
- `profiles/react-node.md.template` - React/Node profile
- `integrations/` - tool-specific entry-point templates
- `templates/feature-note.md.template` - domain feature documentation

## Rules precedence

1. Explicit user requirements for the current task
2. `AGENTS.md`
3. Project-specific rules under `.agents/`
4. These global defaults

Never weaken a higher-precedence rule to satisfy a lower-precedence rule.

## Use with an AI agent

For an existing repository, give your coding agent this prompt:

> Use https://github.com/VattraF4/global-agent-kit as the documentation source.
> Read its README.md and SETUP.md, audit this repository, then install and adapt
> only the relevant templates. Preserve existing project rules, replace
> placeholders with verified facts, and ask before inventing Git, CI/CD, or
> deployment policy. Do not overwrite existing instruction files without
> reconciling their content.

If the agent cannot browse GitHub, clone the kit locally and point it at that
directory:

```powershell
git clone --depth 1 https://github.com/VattraF4/global-agent-kit.git .agent-kit
```

For repeatable project use, copy and adapt the selected files into the project
and commit them there. Avoid using Composer or npm: the kit has no executable
runtime dependencies. A submodule is optional when a team intentionally wants
to pin the source kit, but project-local instruction files should still point
agents at the checked-out rules.
