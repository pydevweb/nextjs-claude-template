#!/usr/bin/env bash
set -euo pipefail

payload="$(cat)"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
log_dir="${CLAUDE_LOG_DIR:-$root/.claude/logs}"
mkdir -p "$log_dir"

command_text="$(printf '%s' "$payload" | python3 -c 'import json,sys
try:
    data=json.load(sys.stdin)
    print(data.get("tool_input",{}).get("command",""))
except Exception:
    print("")
')"

printf '%s PreToolUse Bash %s\n' "$(date -Is)" "$command_text" >> "$log_dir/tool-use.log"

block() {
  printf 'Blocked shell command: %s\n' "$1" >&2
  exit 2
}

case "$command_text" in
  *"rm -rf"*|*"rm -fr"*|*"sudo rm"*|*"mkfs"*|*"dd if="*|*":(){:|:&};:"*|*"chmod -R 777 /"*|*"chown -R "*" /"*|*"git reset --hard"*|*"git clean -fd"*)
    block "dangerous/destructive command"
    ;;
esac

case "$command_text" in
  *".env"*|*"id_rsa"*|*"id_dsa"*|*"id_ed25519"*|*.pem*|*.key*|*"secrets."*|*"secret."*)
    block "sensitive path or secret material"
    ;;
esac

exit 0
