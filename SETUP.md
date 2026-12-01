# Setup

Install by copying files from `kit/` into the target repo. Fetch the kit with `git clone --depth 1 https://github.com/VattraF4/global-agent-kit.git .agent-kit`, or let the agent read it from GitHub. Delete `.agent-kit` afterwards.

## 1. Audit first

Read the repo's manifests, lockfiles, test config, CI files, and any existing `AGENTS.md`, `CLAUDE.md`, or Copilot/Cursor rules. Existing rules win. Merge, do not replace.

## 2. Install the core

| From `kit/` | To repo |
|---|---|
| `AGENTS.md` | `AGENTS.md` |
| `.agents/map.md`, `.agents/contracts.md`, `.agents/handoff.md` | `.agents/` |
| `.agents/rules/*.md` | `.agents/rules/` |
| one profile from `.agents/profiles/` | `.agents/profiles/` |

Pick the profile: `laravel.md`, `react-node.md`, or `generic.md` (copy and rename it for any other stack). A polyglot repo gets several profiles plus one line in `AGENTS.md` saying which directory uses which.

## 3. Install the optional parts only if they apply

- `workflow/git.md`, `workflow/ci-cd.md`: only when the repo has a real branch policy or pipeline.
- `rules/database.md`, `contracts.md`: drop for stateless or database-free projects.
- `features/_template.md`: copy once per documented domain. Keep each note under 60 lines.

## 4. Fill placeholders

Replace every `$PLACEHOLDER` with a value verified in the repo. If it cannot be verified, ask the user. If it does not apply, delete the line. No `$` token may remain in an installed file.

## 5. Add adapters for the tools the team uses

| Adapter | Target |
|---|---|
| `adapters/CLAUDE.md` | `CLAUDE.md` |
| `adapters/copilot-instructions.md` | `.github/copilot-instructions.md` |
| `adapters/cursor.mdc` | `.cursor/rules/agents.mdc` |
| `adapters/cline-continue.md` | the tool's project-rules path |
| `adapters/skill.md` | `<skills-dir>/<name>/SKILL.md` |

Adapters only point to `AGENTS.md`. Never copy rules into them.

## 6. Trim

Delete rules that do not fit the project. Fewer lines cost fewer tokens on every task. Keep `AGENTS.md` under 70 lines.

## 7. Check the install

An agent should answer from `AGENTS.md` plus one linked doc: where a file lives, which source is the schema truth, which writes need locks, the narrowest test command, which operations need approval, and what a handoff contains.

Run `scripts/validate.ps1` in the kit repo before publishing changes.
