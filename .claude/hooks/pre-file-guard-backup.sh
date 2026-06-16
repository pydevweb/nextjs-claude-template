#!/usr/bin/env bash
set -euo pipefail

payload="$(cat)"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
log_dir="${CLAUDE_LOG_DIR:-$root/.claude/logs}"
backup_dir="${CLAUDE_BACKUP_DIR:-$root/.claude/backups}/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$log_dir"

file_path="$(printf '%s' "$payload" | python3 -c 'import json,sys
try:
    data=json.load(sys.stdin)
    ti=data.get("tool_input",{})
    print(ti.get("file_path") or ti.get("path") or "")
except Exception:
    print("")
')"

printf '%s PreToolUse file %s\n' "$(date -Is)" "$file_path" >> "$log_dir/tool-use.log"

[ -n "$file_path" ] || exit 0

case "$file_path" in
  .env|.env.*|*/.env|*/.env.*|*/.ssh/*|*id_rsa*|*id_dsa*|*id_ed25519*|*secrets.*|*secret.*|*.pem|*.key)
    printf 'Blocked edit to sensitive path: %s\n' "$file_path" >&2
    exit 2
    ;;
esac

if [ -f "$file_path" ]; then
  rel="${file_path#$root/}"
  mkdir -p "$backup_dir/$(dirname "$rel")"
  cp "$file_path" "$backup_dir/$rel"
  printf '%s Backup %s -> %s\n' "$(date -Is)" "$file_path" "$backup_dir/$rel" >> "$log_dir/change-report.log"
fi

exit 0
