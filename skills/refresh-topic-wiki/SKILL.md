---
name: refresh-topic-wiki
description: Refresh a topic wiki from `topics/<slug>/raw/`. Use when asked to "更新 wiki", "编译专题 wiki", "refresh topic wiki", "整理这个专题", or when raw materials already exist and should be turned into `wiki/index.md`, `log.md`, `sources.md`, `open-questions.md`, concept pages, and other compiled wiki pages.
---

# Refresh Topic Wiki

Refresh a topic's compiled wiki from its raw source material.

## Use when

- A topic already has files under `raw/`
- The user wants to update or compile the topic wiki
- The wiki exists but is outdated, thin, or missing structure

## Goal

Incrementally maintain the topic's compiled knowledge layer:

- `wiki/index.md`
- `wiki/log.md`
- `wiki/sources.md`
- `wiki/open-questions.md`
- `wiki/concepts/*.md`

Optional pages such as `wiki/backlinks.md`, `wiki/entities/*.md`, `wiki/comparisons/*.md`, and `wiki/syntheses/*.md` can be maintained when useful.

This skill can call narrower helpers when needed:

- `sources-updater`
- `concept-page-writer`
- `wiki-healthcheck`

## Rules

- Use `raw/` as the evidence base
- Update incrementally instead of rewriting everything from scratch
- Prefer a small number of clear concept pages over too many thin pages
- Keep open questions explicit when evidence is still weak
- Treat `index.md` as content-oriented navigation and `log.md` as chronological navigation
- When a new source materially changes multiple pages, record that in `wiki/log.md`

## Default workflow

1. Read `plan.md`
2. Read the current `wiki/` pages if they already exist
3. Read new or relevant files in `raw/`
4. Update `wiki/sources.md` first
5. Update or append `wiki/log.md`
6. Extract or refine the core concepts and update `wiki/concepts/*.md`
7. Update non-concept page types if needed, such as `wiki/entities/`, `wiki/comparisons/`, or `wiki/syntheses/`
8. Update `wiki/index.md`
9. Update `wiki/open-questions.md`

## What each page should do

- `index.md`: content-oriented catalog, core concepts, page groups, current conclusions, next steps
- `log.md`: append-only timeline of ingests, refreshes, Q&A, outputs, and lint passes
- `sources.md`: source-by-source index with short summary and role
- `open-questions.md`: unknowns, conflicts, missing sources, next research moves
- `concepts/*.md`: definitions, key points, related concepts, evidence, limits
- `entities/*.md`: stable pages for tools, products, people, projects, protocols
- `comparisons/*.md`: explicit comparisons and tradeoff pages
- `syntheses/*.md`: higher-level integrated judgments that combine multiple sources or questions

## Output

The result should be a cleaner and more complete `wiki/` folder that is ready for:

- more ingestion
- reader-facing output generation
- ongoing topic maintenance
