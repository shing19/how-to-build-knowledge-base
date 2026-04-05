---
name: wiki-search
description: Search a topic's `wiki/` and `raw/` locally with a lightweight CLI wrapper. Use when asked to "搜 wiki", "search this topic", "在专题里查", "find mentions in wiki", or when a topic has grown large enough that direct browsing is no longer efficient.
---

# Wiki Search

Search a topic locally without relying on embeddings or external infrastructure.

## Use when

- The user wants to search a topic quickly
- A topic has enough pages that browsing `index.md` alone is slow
- The agent needs a lightweight local search tool before adopting something heavier like `qmd`

## Goal

Provide a minimal, explicit search interface over:

- `topics/<slug>/wiki/`
- `topics/<slug>/raw/`

## Tool

Use:

```bash
./tools/wiki-search.sh <topic-slug> "<query>" [scope]
```

Where `scope` is one of:

- `wiki`
- `raw`
- `all`

## Rules

- Prefer searching `wiki` first
- Search `raw` when verifying evidence or coverage gaps
- Treat this as a lightweight local search entry point, not a replacement for future richer search infrastructure

## Output

A grouped local search result that makes it easier to jump to the right wiki pages or raw sources.
