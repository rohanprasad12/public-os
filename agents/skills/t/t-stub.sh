#!/usr/bin/env bash
# Stub for the /t reach test. Does nothing real.
set -euo pipefail
STATE="${T_STATE_DIR:-/home/user/agent-state}"
case "${1:-}" in
  list)
    echo "t-stub: script reached"
    if [ -d "$STATE/tasks" ]; then ls -1 "$STATE/tasks" || true; else echo "no tasks/ folder at $STATE"; fi ;;
  create)
    title="${2:-stub test}"
    [ -d "$STATE" ] || { echo "agent-state not found at $STATE" >&2; exit 2; }
    mkdir -p "$STATE/tasks"
    f="$STATE/tasks/stub-$(date -u +%Y%m%dT%H%M%SZ).md"
    printf -- '---\ntitle: %s\nstatus: draft\n---\nstub task, safe to delete\n' "$title" > "$f"
    echo "t-stub: wrote $f" ;;
  *) echo "usage: t-stub.sh list|create [title]" >&2; exit 1 ;;
esac
