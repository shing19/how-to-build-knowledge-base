---
name: ingest-topic-source
description: Ingest external materials into `topics/<slug>/raw/`. Use when asked to "添加资料", "抓资料", "存这篇文章", "ingest source", "save this into the topic", or when URLs, PDFs, videos, or posts need to be written into a topic's raw source folder.
---

# Ingest Topic Source

Ingest source material into a topic's `raw/` folder.

## Use when

- The user provides URLs, PDFs, videos, posts, or articles for a topic
- A topic needs new raw material before the wiki can be refreshed
- The goal is archival, not full synthesis

## Goal

Write clean raw material into:

- `topics/<slug>/raw/`
- `topics/<slug>/raw/assets/` when local attachments or article images matter

Do not write topic sources into a generic inbox unless the user explicitly asks for that.

## Default routing

This skill is the high-level entry point.

Inside this skill, choose the reader that best fits the material:

- Web pages / X / Reddit / YouTube: use `DeepReader`
- PDFs or special formats: use `pdf-to-markdown`

## Rules

- Prefer `topic_slug="<slug>"` when supported
- Otherwise pass an explicit absolute `save_dir`
- Preserve the source as raw material rather than rewriting it into a summary
- Keep the material traceable back to the original source
- Default to one-source-at-a-time ingest unless the user clearly wants batching
- If the source has important local images or attachments, prefer a colocated `raw/assets/` workflow

## Workflow

1. Identify the target topic slug
2. Identify the source type
3. Use the appropriate ingestion path
4. Save the result into `topics/<slug>/raw/`
5. If useful, note whether attachments should live in `raw/assets/`
6. Verify the file landed in the topic folder

## Output

The result should be one or more new files under `raw/`, ready for `refresh-topic-wiki`.
