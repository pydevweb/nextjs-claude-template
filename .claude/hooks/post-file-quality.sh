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

cd "$root"

printf '%s PostToolUse file %s\n' "$(date -Is)" "$file_path" >> "$log_dir/tool-use.log"
[ -n "$file_path" ] || exit 0
[ -f "$file_path" ] || exit 0

printf '%s Changed %s\n' "$(date -Is)" "$file_path" >> "$log_dir/change-report.log"

if grep -En '(AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|sk-[A-Za-z0-9_-]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN (RSA |OPENSSH |DSA |EC |)PRIVATE KEY-----|password\s*=\s*["'\''][^"'\'']+["'\'']|api[_-]?key\s*=\s*["'\''][^"'\'']+["'\''])' "$file_path" >/dev/null 2>&1; then
  printf 'Potential secret detected in generated file: %s\n' "$file_path" >&2
  exit 2
fi

has_script() {
  [ -f package.json ] || return 1
  python3 - "$1" <<'PY'
import json, sys
try:
    scripts=json.load(open("package.json")).get("scripts",{})
    sys.exit(0 if sys.argv[1] in scripts else 1)
except Exception:
    sys.exit(1)
PY
}

pm_run() {
  if [ -f pnpm-lock.yaml ]; then
    printf 'pnpm run %s\n' "$1"
  elif [ -f yarn.lock ]; then
    printf 'yarn %s\n' "$1"
  elif [ -f bun.lockb ] || [ -f bun.lock ]; then
    printf 'bun run %s\n' "$1"
  else
    printf 'npm run %s\n' "$1"
  fi
}

run_first_script() {
  for script in "$@"; do
    if has_script "$script"; then
      cmd="$(pm_run "$script")"
      printf '%s %s\n' "$(date -Is)" "$cmd" >> "$log_dir/change-report.log"
      $cmd
      return 0
    fi
  done
  return 0
}

case "$file_path" in
  *.md) run_first_script spellcheck spell ;;
esac

run_first_script format prettier

case "$file_path" in
  *.ts|*.tsx|*.js|*.jsx)
    run_first_script lint
    run_first_script typecheck check-types type-check
    ;;
esac

case "$file_path" in
  *.test.*|*.spec.*|src/*|app/*|components/*)
    run_first_script test test:unit
    ;;
esac

case "$file_path" in
  package.json|*.ts|*.tsx|*.js|*.jsx|src/*|app/*|components/*)
    run_first_script build
    ;;
esac

exit 0
