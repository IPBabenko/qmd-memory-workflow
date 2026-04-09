# QMD Memory Workflow

A Claude Code plugin that gives AI agents persistent memory through a local markdown knowledge base powered by [QMD](https://github.com/tobi/qmd).

## What it does

- **SessionStart hook** — at session start, reads recent `log.md` entries and loads relevant knowledge base files as context
- **PreCompact hook** — before context compression, instructs the agent to save progress
- **Stop hook** — after each task, reminds agent to write findings to the knowledge base
- **PreToolUse hook** — once per session, reminds agent to search before starting
- **CLAUDE.md rules** — ingest workflow, lint workflow, log.md discipline, wikilinks
- **AGENTS.md rules** — same rules for Codex and OpenClaw
- **Templates** — `note.md`, `decision.md`, `project.md` for consistent pages

## Requirements

```bash
npm install -g @tobilu/qmd
```

## Installation

```bash
claude plugin install github:IPBabenko/qmd-memory-workflow
```

Then run the setup script once:

```bash
bash ~/.claude/plugins/cache/IPBabenko/qmd-memory-workflow/scripts/install.sh
```

## Knowledge base structure

```
~/knowledge/
├── notes/          # findings, solutions, guides
├── decisions/      # architecture decisions
├── projects/       # task and feature progress
├── templates/      # page templates
├── log.md          # append-only chronological log
└── index.md        # navigation index
```

## How it works

The agent automatically:
1. Searches QMD at session start based on recent log entries
2. Writes to the knowledge base after completing tasks
3. Saves progress before context compression
4. Keeps `log.md` as a running history

## Connecting other agents

**Codex** — add to `~/.codex/config.toml`:
```toml
[mcp_servers.qmd]
command = "qmd"
args = ["mcp"]
```

**OpenClaw**:
```bash
openclaw mcp set qmd '{"command":"qmd","args":["mcp"]}'
```

## Custom knowledge dir

Set `KNOWLEDGE_DIR` env var to use a different path (default: `~/knowledge`).

## License

MIT
