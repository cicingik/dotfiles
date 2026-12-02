#!/usr/bin/env bash
# Convert a flat JSON object into .envrc format (`export KEY=value` lines).
#
# Usage: script/json2envrc.sh [env.json] > .envrc
#        cat env.json | script/json2envrc.sh > .envrc
#
# Simple values are written unquoted; anything with spaces, quotes, `$`, or other
# shell-special characters is single-quoted so it loads back byte-for-byte.
# Non-string values: numbers/booleans become their text, objects/arrays become
# compact JSON, null becomes an empty string. Key order is preserved.
set -euo pipefail

command -v jq >/dev/null || { echo "error: jq is required" >&2; exit 1; }

input="${1:--}"
[[ "$input" == "-" || -f "$input" ]] || { echo "error: file not found: $input" >&2; exit 1; }

jq -r '
  if type != "object" then error("top-level JSON must be an object") else . end
  | to_entries[]
  | if (.key | test("^[A-Za-z_][A-Za-z0-9_]*$")) | not
    then error("invalid env var name: \(.key)") else . end
  | .value |= (
      if type == "string" then .
      elif type == "null" then ""
      elif type == "object" or type == "array" then tojson
      else tostring end
    )
  | "export \(.key)=\(
      if (.value | test("^[A-Za-z0-9_@%+=:,./-]+$")) then .value
      else .value | @sh end
    )"
' "$input"
