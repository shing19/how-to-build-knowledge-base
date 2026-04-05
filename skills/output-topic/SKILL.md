---
name: output-topic
description: Produce topic deliverables from `topics/<slug>/wiki/`. Use when asked to "输出专题", "生成输出", "做成页面", "做成 slides", "output this topic", or when a topic's compiled wiki should be turned into HTML, Slidev, reports, or other media formats.
---

# Output Topic

Produce a reader-facing or task-facing output from a topic's compiled wiki.

## Use when

- The topic already has `wiki/index.md` and concept pages
- The user wants an output artifact rather than another wiki page
- The result may be HTML, slides, report markdown, or another media form

## Goal

Use `wiki/` as the source layer for outputs.

Outputs should:

- be organized from the compiled concept layer
- not directly rewrite raw material as if no wiki existed
- become reusable deliverables under `output/<format-or-platform>/`
- be considered for filing back into the wiki when they create durable comparisons, syntheses, or explanations

## Output routing

This is the high-level output entry point.

Inside this skill, choose the concrete output skill that best matches the requested artifact:

- HTML / long-form document page: use `write-topic-page`
- Slide deck / presentation: use `slidev`

More output skills can be added later without changing the top-level workflow.

## Rules

- Start from `wiki/index.md`, relevant concept pages, and `wiki/sources.md`
- Use `raw/` only when evidence verification is needed
- Keep output separated by format or platform under `output/`
- If the output produces durable conclusions, consider writing them back into `wiki/`

## Workflow

1. Identify the topic slug
2. Identify the target output format
3. Read the relevant wiki context
4. Route to the appropriate output skill
5. Write the result under `output/<format-or-platform>/`
6. Decide whether any stable conclusion should be reflected back into `wiki/`
7. If the output itself is durable, consider filing it back as a wiki page or updating an existing synthesis/comparison page

## Output

A topic deliverable built from the compiled wiki, using the most appropriate output format for the task.
