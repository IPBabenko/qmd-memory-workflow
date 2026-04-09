# QMD Memory Workflow — Rules

## REQUIRED: Before any task

1. `qmd query "topic"` — search knowledge base before starting
2. Read relevant files from results

Do not begin a task without this step.

---

## QMD — Knowledge Base

```bash
qmd query "query"       # hybrid search (use by default)
qmd search "query"      # fast BM25 keyword search
qmd vsearch "query"     # semantic search (if query returns nothing)
qmd update && qmd embed # after writing new files
```

**When to read:** before every task.

**When to write:**
- task or feature complete → `~/knowledge/projects/`
- non-trivial solution found → `~/knowledge/notes/`
- architecture decision made → `~/knowledge/decisions/`
- synthesis or analysis worth reusing → right collection
- context at ~50% (before `/compact`) → save progress
- comparison, insight, architectural conclusion → `~/knowledge/notes/` or `~/knowledge/decisions/`
- when creating a page — add `[[wikilinks]]` to related pages; use template from `~/knowledge/templates/`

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
2. Write summary to `~/knowledge/notes/YYYY-MM-DD-topic.md` (use template from `~/knowledge/templates/note.md`)
3. Update relevant existing wiki pages (find via `qmd query`)
4. Add line to `~/knowledge/index.md`
5. Add entry to `~/knowledge/log.md`: `## [YYYY-MM-DD] ingest | Source name`
6. `qmd update && qmd embed`

If the source contains an architecture decision or comparison → `~/knowledge/decisions/` instead of `notes/`.

---

## Lint Workflow

Run on request or monthly:

1. Walk through `~/knowledge/` — check for:
   - Outdated facts (software versions, URLs that changed)
   - Orphan pages: files nobody links to
   - Contradictions: two pages saying different things about the same topic
   - Missing pages: topics mentioned but no page exists
2. Fix in place or create a task
3. Update `~/knowledge/index.md` if changed
4. Add entry to `~/knowledge/log.md`: `## [YYYY-MM-DD] lint | Found N issues, fixed M`
5. `qmd update && qmd embed`
