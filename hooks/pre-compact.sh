#!/bin/bash
# PreCompact hook — fires before context compression
# Instructs the LLM to save progress to knowledge base before context is lost

DATE=$(date '+%Y-%m-%d')
KNOWLEDGE_DIR="${KNOWLEDGE_DIR:-$HOME/knowledge}"

MSG="⚠️ CONTEXT ABOUT TO BE COMPRESSED. DO THIS NOW BEFORE COMPACT:
1. Save progress to $KNOWLEDGE_DIR/ (what's done, decisions made, where you stopped, what's left)
2. Add entry to $KNOWLEDGE_DIR/log.md: ## [$DATE] <type> | <description>
3. qmd update && qmd embed
File format: YYYY-MM-DD-topic.md in the right collection (notes/, decisions/, projects/)"

printf '{"hookSpecificOutput": {"hookEventName": "PreCompact", "additionalContext": %s}}' \
    "$(printf '%s' "$MSG" | python3 -c "import sys, json; print(json.dumps(sys.stdin.read()))")"
