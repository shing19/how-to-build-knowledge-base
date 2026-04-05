---
name: create-topic
description: Create a new knowledge topic under `topics/<slug>/`. Use when asked to "新建专题", "create topic", "初始化专题", "搭一个专题骨架", or when a new research topic needs the standard folder structure and starter wiki files.
---

# Create Topic

Create a new topic skeleton for this repository.

## Use when

- The user wants to start a new topic under `topics/<slug>/`
- A topic needs the standard folder structure before ingesting sources
- The repo should follow the quick-start template instead of ad hoc folders

## Goal

Set up the minimum structure needed to start working:

- `topics/<slug>/image/`
- `topics/<slug>/raw/`
- `topics/<slug>/raw/assets/`
- `topics/<slug>/wiki/`
- `topics/<slug>/wiki/concepts/`
- `topics/<slug>/wiki/entities/`
- `topics/<slug>/wiki/comparisons/`
- `topics/<slug>/wiki/syntheses/`
- `topics/<slug>/output/`
- `topics/<slug>/plan.md`
- `topics/<slug>/wiki/index.md`
- `topics/<slug>/wiki/log.md`
- `topics/<slug>/wiki/sources.md`
- `topics/<slug>/wiki/open-questions.md`

## Rules

- Topic slug should use stable ASCII lowercase, numbers, and hyphens
- Do not use Chinese directory names as the topic slug
- Keep the initial files lightweight
- Prefer templates and placeholders over long speculative content

## Workflow

1. Confirm or infer the topic slug
2. Create the standard directory structure under `topics/<slug>/`
3. Initialize `plan.md` with today's date and a short starting status
4. Initialize `wiki/index.md`, `wiki/log.md`, `wiki/sources.md`, and `wiki/open-questions.md`
5. Leave `raw/` empty until real sources are ingested

## File intent

- `plan.md`: what this topic is, current state, next steps
- `wiki/index.md`: topic entry page
- `wiki/log.md`: chronological record of ingests, refreshes, Q&A, and outputs
- `wiki/sources.md`: source index, initially empty or minimal
- `wiki/open-questions.md`: research backlog, initially minimal

## Output

The result should be a ready-to-use topic folder that can immediately enter the next step:

`资料入库 -> refresh-topic-wiki -> answer-from-wiki -> output-topic`
