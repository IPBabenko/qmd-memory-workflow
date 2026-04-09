#!/bin/bash
# Stop hook — instructs LLM to save results after task completion

DATE=$(date '+%Y-%m-%d')
KNOWLEDGE_DIR="${KNOWLEDGE_DIR:-$HOME/knowledge}"

MSG="✅ Task complete. If something valuable happened:
• task/feature done → $KNOWLEDGE_DIR/projects/$DATE-topic.md
• non-trivial solution → $KNOWLEDGE_DIR/notes/$DATE-topic.md
• architecture decision → $KNOWLEDGE_DIR/decisions/$DATE-topic.md
• source ingested → $KNOWLEDGE_DIR/notes/ + entry in $KNOWLEDGE_DIR/log.md
After writing: qmd update && qmd embed"

printf '{"hookSpecificOutput": {"hookEventName": "Stop", "additionalContext": %s}}' \
    "$(printf '%s' "$MSG" | python3 -c "import sys, json; print(json.dumps(sys.stdin.read()))")"
