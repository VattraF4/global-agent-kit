# Global Agent Kit

Token-lean instructions for AI coding agents, usable with any framework. Plain Markdown, no runtime, no package manager.

## Design

- One always-loaded file, `kit/AGENTS.md` (about 700 tokens). It holds the hard rules and a trigger table.
- Every other doc loads only when a task matches its trigger, so a typical task reads 1-3 small files.
- Each doc is short, imperative, and has no duplicated rules. Adapters are 2-4 line pointers to `AGENTS.md`.
- Built-in rate-limit rules: batch calls, read ranges, no repeated commands, stop after repeated failures, write a handoff near the context limit.

## Layout

```text
kit/
  AGENTS.md                 always loaded (rules + trigger table)
  .agents/
    map.md                  exact repo paths
    contracts.md            transactions, locks, idempotency, post-commit
    handoff.md              cross-session block
    rules/                  code.md, database.md, testing.md
    profiles/               generic.md, laravel.md, react-node.md
    workflow/               git.md, ci-cd.md
    features/_template.md   one note per documented domain
  adapters/                 CLAUDE.md, copilot-instructions.md, cursor.mdc,
                            cline-continue.md, skill.md
scripts/validate.ps1        placeholder and leak check
```

## Use

Give your agent this prompt:

> Use https://github.com/VattraF4/global-agent-kit as the source. Read README.md and SETUP.md, audit this repository, then install only the relevant files from `kit/`. Replace placeholders with verified facts. Ask before inventing Git, CI/CD, or deployment policy. Reconcile with existing instruction files; do not overwrite them.

Details are in [SETUP.md](SETUP.md).

## Precedence

1. The user's current request
2. `AGENTS.md`
3. Project docs in `.agents/`
4. These defaults

A lower level never weakens a higher one.

## License

MIT
