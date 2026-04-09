#!/bin/bash
# Session-start hook — loads relevant context at session start
# Reads topics from log.md, searches each topic separately

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export NODE_LLAMA_CPP_GPU=false

KNOWLEDGE_DIR="${KNOWLEDGE_DIR:-$HOME/knowledge}"
LOG_FILE="$KNOWLEDGE_DIR/log.md"
RESULTS=""

# Search per topic from last 3 log.md entries
if [ -f "$LOG_FILE" ]; then
    while IFS= read -r topic; do
        [ -z "$topic" ] && continue
        SHORT=$(echo "$topic" | cut -d' ' -f1-4)
        R=$(qmd search "$SHORT" 2>/dev/null | grep "qmd://" | sed 's/qmd:\/\///' | cut -d: -f1 | sort -u | head -2)
        RESULTS=$(printf '%s\n%s' "$RESULTS" "$R")
    done < <(grep "^## \[" "$LOG_FILE" | tail -3 | sed 's/^## \[[^]]*\] [^|]* | //')
fi

# Fallback
R2=$(qmd search "notes knowledge" 2>/dev/null | grep "qmd://" | sed 's/qmd:\/\///' | cut -d: -f1 | sort -u | head -3)
RESULTS=$(printf '%s\n%s' "$RESULTS" "$R2")
RESULTS=$(echo "$RESULTS" | sort -u | grep -v "^$" | head -6)

if [ -z "$RESULTS" ]; then
    printf '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": "QMD available. Use: qmd query <topic>. Knowledge base: ~/knowledge/"}}'
    exit 0
fi

# Last 3 log entries
RECENT_LOG=""
if [ -f "$LOG_FILE" ]; then
    RECENT_LOG=$(grep "^## \[" "$LOG_FILE" | tail -3 | sed 's/^## //' | tr '\n' ' | ')
fi

CONTEXT="=== KNOWLEDGE BASE: read these files before starting ==="$'\n'
while IFS= read -r file; do
    COLLECTION=$(echo "$file" | cut -d/ -f1)
    FNAME=$(echo "$file" | cut -d/ -f2-)
    FPATH="$KNOWLEDGE_DIR/$COLLECTION/$FNAME"
    if [ -f "$FPATH" ]; then
        TITLE=$(head -3 "$FPATH" | grep "^#" | head -1 | sed 's/^# //')
    else
        TITLE=$(timeout 1 qmd get "$file" 2>/dev/null | grep "^#" | head -1 | sed 's/^# //')
    fi
    CONTEXT+="• $file — $TITLE"$'\n'
done <<< "$RESULTS"

[ -n "$RECENT_LOG" ] && CONTEXT+="Recent log.md: $RECENT_LOG"$'\n'
CONTEXT+="Command: qmd query <topic>"

printf '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": %s}}' \
    "$(printf '%s' "$CONTEXT" | python3 -c "import sys, json; print(json.dumps(sys.stdin.read()))")"
