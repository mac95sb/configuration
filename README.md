# Configuration

Personal macOS configuration, command-line tools, and agent skills.

## Setup

Keep this repository at `~/Developer/configuration`. Install Mise and run:

```sh
mise trust
mise install
mise run setup
```

Mise manages the tools, macOS preferences, and personal configuration symlinks
listed in `mise.toml`. Setup is safe to rerun. It does not install or configure
server software.

The configuration includes Git, Neovim, OpenCode, Rex, and Zsh settings, plus
personal application preferences. Skills in `.agents/skills/sources.toml` are
installed from pinned upstream repositories into `~/.agents/skills` with:

```sh
mise run skills:update
```

Review changes before updating pinned skill revisions in
`.agents/skills/sources.toml`. Personal skills without an upstream source remain
in this repository and are linked into the same global directory by Mise.

Mise can also link version-matched skills published by installed Packslip tools.
`mise skills sync --global --prune` manages those links; `mise.toml` enables
automatic syncing. Skills without maintained upstream sources remain local
custom skills.

## Checks

```sh
hk check --all
```
