#!/bin/bash
# PreToolUse hook — reminds LLM to check knowledge base once per session

PARENT_FLAG="/tmp/qmd-reminded-$PPID"

if [[ ! -f "$PARENT_FLAG" ]]; then
    touch "$PARENT_FLAG"
    MSG="=== QMD ===
Before starting — check the knowledge base:
  qmd query \"<topic>\"
Collections: notes (findings), decisions (architecture), projects (tasks)"
    printf '{"hookSpecificOutput": {"hookEventName": "PreToolUse", "additionalContext": %s}}' \
        "$(printf '%s' "$MSG" | python3 -c "import sys, json; print(json.dumps(sys.stdin.read()))")"
fi

exit 0
