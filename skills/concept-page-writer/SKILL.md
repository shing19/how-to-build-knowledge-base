---
name: concept-page-writer
description: Write or update concept pages under `wiki/concepts/` for a topic. Use when asked to "写概念页", "更新概念页", "拆概念", "write concept page", or when a topic needs a focused page for a single concept backed by topic sources.
---

# Concept Page Writer

Write or update a single concept page for a topic.

## Use when

- A topic has enough source material to define a concept clearly
- `refresh-topic-wiki` needs help writing focused concept pages
- A concept page exists but is thin, unclear, or outdated

## Goal

Create a useful `wiki/concepts/<concept-slug>.md` page that is grounded in the topic's sources.

## Default structure

- Definition
- Key points
- Related concepts
- Evidence sources
- Limits or disputes
- Open questions

## Rules

- One page should cover one concept
- Keep evidence linked back to `raw/` or `sources.md`
- Do not over-split concepts into many tiny pages
- If evidence is weak, say so explicitly

## Workflow

1. Read the relevant source material
2. Decide whether the concept deserves its own page
3. Create or update the concept page
4. Link related concepts when useful
5. Keep the page concise and evidence-backed

## Output

A cleaner concept page under `wiki/concepts/` that fits into the topic's compiled wiki.
