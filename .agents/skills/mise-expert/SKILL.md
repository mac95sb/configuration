---
name: mise-expert
description: Use when managing mise tools, project environments, configuration, and tasks. Check current mise docs and the installed CLI before relying on version-sensitive syntax.
---

# mise

Use the installed `mise` CLI and current documentation as the source of truth.
Mise changes frequently; treat remembered command flags, settings, and backend
behavior as unverified until checked.

## Start with the project

1. Confirm the intended working directory and inspect its `mise.toml` and
   included configuration before running tasks.
2. Check the active configuration and tool versions:

   ```sh
   mise config ls
   mise ls --current
   mise tasks ls
   ```

3. Check installed CLI help or the live docs when syntax or behavior might have
   changed:

   ```sh
   mise --version
   mise help
   mise <command> --help
   ```

   Current docs: <https://mise.jdx.dev/>

## Safe command use

- Prefer `mise run <task>` for declared project workflows and `mise exec --
  <command>` for one-off commands. Shell activation is for interactive human
  shells, not automation.
- Read task definitions, hooks, environment variables, and included config
  before running unfamiliar project commands. They can have side effects or
  expose secrets.
- Do not run `mise trust` on unfamiliar configuration without reviewing it and
  getting approval.
- Do not change global tool versions when a project-local change is intended.
- Never put credentials in `mise.toml` or committed `.env` files.
- Report when a command will download or install tools.

## Configuration changes

- Use the current schema and installed CLI help for field names and syntax.
- Preserve unrelated settings and existing user changes.
- Pin versions when reproducibility matters; use a lockfile only after checking
  the current lockfile docs and project policy.
- After changes, validate task definitions and inspect the config diff:

  ```sh
  mise tasks validate
  git diff -- mise.toml
  ```

## Mise agent skills

Mise can fetch skills declared by tool releases that use the Packslip backend.
Check what is available and sync links using:

```sh
mise skills ls
mise skills sync --global --prune
```

These links follow the active tool version. Do not replace them with copied
files or remove them as if they were ordinary directories.

Read the current Packslip skills documentation for settings such as
`skills.dir`, `skills.auto_sync`, and `skills.prune`:
<https://mise.jdx.dev/dev-tools/packslip-resources.html#skills>
