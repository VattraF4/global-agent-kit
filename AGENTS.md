# Maintaining the Kit

- Keep rules generic. Stack-specific content belongs in a profile.
- Use `$PLACEHOLDER` tokens for project values. Never add credentials, private paths, domain entities, or vendor-specific infrastructure.
- Keep `kit/AGENTS.md` under 70 lines and every other doc under 80.
- State a rule once. Link instead of repeating.
- Update the README layout and SETUP tables when a file is added or removed.
- Run `powershell -File scripts/validate.ps1` before committing.
