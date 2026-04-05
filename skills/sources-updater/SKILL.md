---
name: sources-updater
description: Update `wiki/sources.md` for a topic from files in `raw/`. Use when asked to "更新 sources", "整理来源页", "update source index", or when new raw files should be reflected in the topic's source index.
---

# Sources Updater

Update a topic's source index.

## Use when

- New files were added to `raw/`
- `wiki/sources.md` is missing entries or outdated
- The topic needs a cleaner overview of what each source contributes

## Goal

Keep `wiki/sources.md` current and useful.

Each source entry should make it easy to answer:

- what this source is
- what it contributes
- why it matters to the topic
- what changed relative to the existing wiki, when that is useful

## Rules

- Use `raw/` as the source of truth
- Keep summaries short and functional
- Prefer one clear entry per source file
- Do not turn `sources.md` into a concept essay

## Workflow

1. Read `raw/`
2. Read existing `wiki/sources.md`
3. Add missing entries and update stale ones
4. Note major overlap or differences between closely related sources when useful
5. Keep formatting consistent across the page

## Output

An updated `wiki/sources.md` that can support `refresh-topic-wiki` and downstream page generation.
