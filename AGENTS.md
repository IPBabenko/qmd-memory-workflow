# QMD Memory Workflow — Rules for Agents (Codex, OpenClaw, etc.)

## REQUIRED: Before any task

1. `qmd query "topic"` — search knowledge base before starting
2. Read relevant files from results

Do not begin a task without this step.

---

## QMD — Knowledge Base

QMD is available as an MCP server and CLI.

**CLI commands:**
```bash
qmd query "query"       # hybrid search (use by default)
qmd search "query"      # fast BM25 keyword search
qmd vsearch "query"     # semantic search (if query returns nothing)
qmd get notes/file.md   # get a specific file
qmd update && qmd embed # after writing new files
```

**MCP tools:** `query`, `get`, `multi_get`, `status`

**Collections:**
- `notes/` — findings, solutions, guides
- `decisions/` — architecture decisions
- `projects/` — task and feature progress
- `templates/` — templates for new pages

**When to read:** before every task.

**When to write:**
- task or feature complete → `~/knowledge/projects/`
- non-trivial solution found → `~/knowledge/notes/`
- architecture decision made → `~/knowledge/decisions/`
- synthesis or analysis worth reusing → right collection

File format: `YYYY-MM-DD-topic.md`. After writing: `qmd update && qmd embed`.

---

## log.md — Chronological Log

After every significant piece of work, append to `~/knowledge/log.md`:
```
## [YYYY-MM-DD] <type> | <description>
```
Types: `research`, `task`, `decision`, `ingest`, `lint`

---

## Ingest Workflow

When receiving an external source (link, article, document):
1. Read and discuss key findings
2. Write summary to `~/knowledge/notes/YYYY-MM-DD-topic.md`
3. Update relevant existing wiki pages (find via `qmd query`)
4. Add line to `~/knowledge/index.md`
5. Add entry to `~/knowledge/log.md`: `## [YYYY-MM-DD] ingest | Source name`
6. `qmd update && qmd embed`
