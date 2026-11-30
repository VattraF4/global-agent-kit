# Global Agent Kit - Repository Instructions

This repository contains portable AI-agent documentation templates.

## Before changing templates

1. Read `README.md` and `SETUP.md`.
2. Keep rules generic unless a file is explicitly in a stack profile.
3. Keep project-specific values as `$PLACEHOLDER` tokens.
4. Do not add credentials, private paths, or infrastructure-specific values.
5. Ensure the setup guide lists every template and gives explicit copy targets.
6. Preserve compatibility with ordinary Markdown readers and coding agents.

## Validation

- Check every README-listed file exists.
- Check that no project-specific names, private paths, or credentials leaked in.
- Review placeholder usage and confirm instructions do not require a particular
  CI provider, framework, or hosting vendor unless the profile says so.
