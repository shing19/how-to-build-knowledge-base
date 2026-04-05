---
name: wiki-healthcheck
description: Run a lightweight health check on a topic wiki. Use when asked to "检查 wiki", "healthcheck", "查缺补漏", "看看这个专题还缺什么", or when a topic's `wiki/` should be checked for gaps, stale pages, and structural issues.
---

# Wiki Healthcheck

Check the health of a topic wiki.

## Use when

- The topic wiki exists but may be incomplete or stale
- The user wants to know what is missing
- `refresh-topic-wiki` should surface structural gaps after an update

## Goal

Identify practical maintenance issues, such as:

- missing source coverage
- thin or missing concept pages
- outdated `sources.md`
- open questions that are no longer current
- orphaned pages or obvious structural drift
- contradictions between pages
- stale claims superseded by newer sources
- missing cross-links
- missing important page types such as entities, comparisons, or syntheses
- missing log coverage for major ingests or outputs

## Rules

- Prefer actionable findings over vague commentary
- Keep the check lightweight for the quick-start workflow
- Focus on what would improve the topic next

## Workflow

1. Read `plan.md`
2. Read `wiki/index.md`, `wiki/sources.md`, `wiki/open-questions.md`, and concept pages
3. Compare them against `raw/`
4. List the most important gaps or maintenance actions
5. Prefer concrete follow-up actions, not generic observations

## Output

A short health check result that can guide the next `ingest-topic-source` or `refresh-topic-wiki` pass.
