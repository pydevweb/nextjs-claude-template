#!/usr/bin/env bash
set -euo pipefail

payload="$(cat)"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
log_dir="${CLAUDE_LOG_DIR:-$root/.claude/logs}"
mkdir -p "$log_dir"

file_path="$(printf '%s' "$payload" | python3 -c 'import json,sys
try:
    data=json.load(sys.stdin)
    ti=data.get("tool_input",{})
    print(ti.get("file_path") or ti.get("path") or "")
except Exception:
    print("")
')"

[ "$(basename "$file_path")" = "package.json" ] || exit 0

if [ -f package.json ]; then
  cd "$root"
  if [ -f pnpm-lock.yaml ]; then
    cmd="pnpm install"
  elif [ -f yarn.lock ]; then
    cmd="yarn install"
  elif [ -f bun.lockb ] || [ -f bun.lock ]; then
    cmd="bun install"
  else
    cmd="npm install"
  fi
  printf '%s package.json changed; running %s\n' "$(date -Is)" "$cmd" >> "$log_dir/change-report.log"
  $cmd
fi

exit 0
