#!/bin/bash
# QMD Memory Workflow — setup script
# Creates ~/knowledge/ structure and initializes QMD collections

set -e

KNOWLEDGE_DIR="${KNOWLEDGE_DIR:-$HOME/knowledge}"
PLUGIN_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "🦞 QMD Memory Workflow — setup"
echo ""

# Check qmd is installed
if ! command -v qmd &>/dev/null; then
    echo "❌ QMD not found. Install it first:"
    echo "   npm install -g @tobilu/qmd"
    exit 1
fi

echo "✓ QMD found: $(qmd --version 2>/dev/null || echo 'installed')"
echo ""

# Create knowledge base structure
echo "Creating knowledge base at $KNOWLEDGE_DIR..."
mkdir -p "$KNOWLEDGE_DIR"/{notes,decisions,projects,templates}

# Copy templates
cp "$PLUGIN_DIR/templates/"*.md "$KNOWLEDGE_DIR/templates/" 2>/dev/null && echo "✓ Templates copied" || true

# Create log.md if missing
if [ ! -f "$KNOWLEDGE_DIR/log.md" ]; then
    DATE=$(date '+%Y-%m-%d')
    cat > "$KNOWLEDGE_DIR/log.md" << EOF
# Knowledge Base Log

Append-only chronology: what was studied, done, decided.
Entry format: \`## [YYYY-MM-DD] <type> | <description>\`
Types: research, task, decision, ingest, lint

---

## [$DATE] task | Knowledge base initialized with qmd-memory-workflow plugin
EOF
    echo "✓ log.md created"
fi

# Create index.md if missing
if [ ! -f "$KNOWLEDGE_DIR/index.md" ]; then
    cat > "$KNOWLEDGE_DIR/index.md" << EOF
# Knowledge Base Index

## Notes
<!-- Add: - [Title](notes/YYYY-MM-DD-topic.md) — one-line description -->

## Decisions
<!-- Add: - [Title](decisions/YYYY-MM-DD-topic.md) — one-line description -->

## Projects
<!-- Add: - [Title](projects/YYYY-MM-DD-topic.md) — one-line description -->
EOF
    echo "✓ index.md created"
fi

# Initialize QMD collections
echo ""
echo "Initializing QMD collections..."
cd "$KNOWLEDGE_DIR"

for collection in notes decisions projects templates; do
    if ! qmd collection list 2>/dev/null | grep -q "^$collection"; then
        qmd collection add "$collection" "$KNOWLEDGE_DIR/$collection" 2>/dev/null && echo "✓ Collection: $collection" || echo "  $collection already exists"
    else
        echo "  $collection already indexed"
    fi
done

# Index and embed
echo ""
echo "Indexing and embedding..."
NODE_LLAMA_CPP_GPU=false qmd update 2>/dev/null | tail -1
NODE_LLAMA_CPP_GPU=false qmd embed 2>/dev/null | tail -1

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code to activate hooks"
echo "  2. Add QMD MCP to Codex: add to ~/.codex/config.toml:"
echo "     [mcp_servers.qmd]"
echo "     command = \"qmd\""
echo "     args = [\"mcp\"]"
echo "  3. Add QMD MCP to OpenClaw:"
echo "     openclaw mcp set qmd '{\"command\":\"qmd\",\"args\":[\"mcp\"]}'"
