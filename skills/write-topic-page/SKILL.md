---
name: write-topic-page
description: Write a topic page for a knowledge topic under `topics/<slug>/`. Use when asked to "写一个专题页面", "生成专题页", "写这个专题的页面", "write a topic page", "make a topic page", or when a topic already has `raw/`, `plan.md`, and `wiki/` materials that should be turned into a reader-facing page. Produces a structured deliverable in `output/<format-or-platform>/`, usually `output/html/`.
---

# Write Topic Page

Write a reader-facing topic page from an existing topic folder.

This skill is for turning a topic's raw materials and compiled wiki into a clear final page, not for initial ingestion.

## Use when

- The user asks to write a topic page under `topics/<slug>/`
- The topic already has some combination of:
  - `plan.md`
  - `raw/`
  - `wiki/index.md`
  - `wiki/sources.md`
  - `wiki/open-questions.md`
  - `wiki/concepts/*.md`
- The output should be a deliverable, not just another wiki note

## Output location

Always write to `output/<format-or-platform>/`.

Examples:

- HTML page: `output/html/`
- Slides: `output/slides/`
- Report markdown: `output/report/`
- WeChat draft assets: `output/wechat/`

Do not dump files directly into `output/` root unless the user explicitly asks for that.

## Context gathering order

Read context in this order:

1. `plan.md`
2. `wiki/index.md`
3. `wiki/sources.md`
4. `wiki/open-questions.md`
5. relevant `wiki/concepts/*.md`
6. original files in `raw/`

Use `raw/` to verify claims.
Use `wiki/` to understand the current structure and conclusions.
Use `plan.md` to understand what is done vs not done.

## Default page structure

Unless the user asks for a different structure, the topic page should usually include:

1. What the original source is saying
2. Core ideas distilled from it
3. Why this approach is notable
4. How the current repo translates that idea into design
5. How to actually build or operate the system in practice
6. Current progress, completed work, and remaining gaps

For this repo, that usually maps well to:

- 原文解读
- 核心思想
- 特点分析
- 设计方式
- 实操搭建方式
- 当前进度

## Writing rules

- Prefer Chinese if the user is writing in Chinese
- Optimize for explanation, structure, and reusability
- Distinguish clearly between:
  - what the source says
  - your synthesis
  - the current repo state
- Do not present preliminary conclusions as if they were fully validated if the topic only has a small number of sources
- If a point is an inference from current materials, make that clear in the writing

## HTML page rules

If writing an HTML topic page:

- Put the page in `output/html/`
- Put generated visual assets under `output/html/<asset-dir>/`
- Keep the page lightweight and documentation-like
- A GitHub-like reading experience is a good default
- Make the page wide enough for diagrams and section visuals

## Page style

Unless the user asks for a different visual direction, use the same style principles as the current topic playbook:

- Overall tone: calm, documentation-first, not marketing-like
- Visual reference: GitHub-style docs page, but slightly wider and more presentation-friendly
- Layout: wide reading canvas with a left table of contents and a main content column
- Width: prefer a wide desktop layout so diagrams have enough horizontal space
- Color mode: light theme by default
- Surface treatment: subtle borders, light backgrounds, restrained shadows
- Typography: clean, readable, system-like documentation typography
- Section treatment: each major section should read like a self-contained chapter
- Diagrams: structural, simple, explanatory, not decorative

The page should feel like:

- a polished technical explainer
- a reusable playbook
- something comfortable to read in a browser for an extended time

The page should not feel like:

- a startup landing page
- a flashy dashboard
- a marketing site with hero-heavy visuals
- an over-designed poster

## HTML layout details

For this repository, the default HTML implementation should generally follow these patterns:

- A clear hero/header block at the top
- A sticky or semi-sticky table of contents on desktop
- Generous horizontal width for section diagrams
- Section cards or section blocks with subtle separation
- Diagrams embedded directly inside the relevant section
- Diagram captions below each image
- Inline code and code blocks styled like technical documentation

Prefer:

- wide desktop layout
- compact but readable spacing
- low-noise visual hierarchy
- diagrams that are visually secondary to the written explanation

Avoid:

- oversized hero art
- dark neon palettes
- glassmorphism
- strong gradients as the main visual language
- diagram styles that overpower the text

Suggested filename:

- `output/html/<topic-slug>-playbook.html`
- or another descriptive name matching the user's request

## Visual section diagrams

If the page benefits from diagrams, you should explicitly use the `excalidraw-diagram-generator` skill rather than improvising diagram output from scratch.

For this repository, a topic page should normally include diagram support unless the user explicitly asks for a text-only deliverable.

The purpose of the diagrams is to help reading:

- break down abstract ideas into visible structure
- make workflows easier to follow
- reduce cognitive load in long sections
- give the reader a quick visual summary before or after dense text

Use the `excalidraw-diagram-generator` skill as the default diagram workflow:

- Create one diagram per major section when it helps understanding
- Keep diagrams simple and structural
- Use Chinese labels
- Prefer readability over decorative complexity
- Prefer explanatory diagrams over decorative illustrations

Common diagram targets include:

- source interpretation and idea distillation
- concept relationships
- directory or architecture structure
- workflow or step-by-step process
- current progress, done vs next

Do not skip diagram generation just because the page can technically stand on text alone. If the page is long enough to benefit from visual scaffolding, generate the diagrams.

For each generated diagram:

1. Save the source `.excalidraw`
2. Save a rendered image such as `.svg`
3. Put them under the same output family directory, for example:
   - `output/html/section-images/`

## Mandatory visual QA

Do not trust generated diagrams without checking them.

When the output is important enough to deserve a dedicated review pass, use `topic-page-qa` after writing the page.

For every generated diagram:

1. Screenshot the diagram file by itself
2. Inspect whether:
   - text overlaps
   - multi-line text is readable
   - arrows cover labels
   - labels sit on top of lines
   - arrows are too visually heavy
   - spacing between boxes is sufficient
3. Fix the source diagram
4. Re-screenshot and verify again

After diagram-level QA:

1. Render the whole final page
2. Screenshot the full page
3. Check whether diagrams still read well in page context

When checking the whole page, also verify:

- the page is wide enough for the diagrams
- diagrams do not dominate the text column
- section spacing is consistent
- captions are readable but visually quiet
- borders and shadows stay subtle
- the page still feels like documentation rather than a promo site

This validation step is required, not optional.

## Typical workflow

1. Identify the topic slug and desired output format
2. Read `plan.md`, `wiki/`, and selected `raw/` files
3. Build the page outline from the topic's actual materials
4. Decide which sections need diagrams to improve comprehension
5. Use the `excalidraw-diagram-generator` skill to generate those diagrams
6. Write the final page into `output/<format-or-platform>/`
7. Screenshot every diagram individually and fix readability issues
8. Screenshot the final page and fix remaining layout issues

## Quality bar

A good topic page should:

- explain the topic to a new reader
- preserve the structure of the source ideas
- clearly separate source interpretation from repo implementation
- reflect the current actual progress of the topic
- leave reusable artifacts under `output/<format-or-platform>/`
- include diagram support when diagrams would materially improve readability

## For this repository

When the topic page is about a knowledge workflow in this repo, align with these conventions:

- `raw/` = raw material
- `wiki/` = compiled knowledge layer
- `output/` = final deliverables grouped by format or platform

If a topic already has a strong HTML playbook example, use it as a style and structure reference before inventing a new format.
