#!/bin/sh
set -eu

repo=$(CDPATH='' cd "$(dirname "$0")" && pwd -P)
mise=$HOME/.local/bin/mise

if [ ! -x "$mise" ]; then
  printf '%s\n' 'Mise is not installed. Install it from https://mise.jdx.dev/ first.' >&2
  exit 1
fi

"$mise" -C "$repo" trust
"$mise" --no-hooks -C "$repo" install
"$mise" -C "$repo" run setup
