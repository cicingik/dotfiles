#!/usr/bin/env bash
# Convert an .envrc (lines of `export KEY=value`) into a flat JSON object.
#
# Usage: script/envrc2json.sh [path/to/.envrc] > env.json
#
# The file is sourced in a clean bash subshell, so quoting works exactly like
# direnv does: single quotes, double quotes, and unquoted values all resolve
# the same way your shell sees them. Keys keep their order from the file.
set -euo pipefail

file="${1:-.envrc}"
[[ -f "$file" ]] || { echo "error: file not found: $file" >&2; exit 1; }
command -v jq >/dev/null || { echo "error: jq is required" >&2; exit 1; }

# Collect variable names in file order, de-duplicated.
mapfile -t names < <(
  sed -nE 's/^[[:space:]]*(export[[:space:]]+)?([A-Za-z_][A-Za-z0-9_]*)=.*/\2/p' "$file" |
    awk '!seen[$0]++'
)

env -i PATH="$PATH" bash -c '
  set -a
  # shellcheck disable=SC1090
  source "$1" >/dev/null
  shift
  args=()
  for n in "$@"; do args+=(--arg "$n" "${!n-}"); done
  jq -n "\$ARGS.named" "${args[@]}"
' _ "$file" "${names[@]}"
