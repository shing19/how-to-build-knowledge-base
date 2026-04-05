---
name: pdf-to-markdown
description: Convert PDF materials into clean Markdown for a topic's `raw/` folder. Use when asked to "导入 PDF", "把 PDF 存进专题", "pdf to markdown", "convert this PDF", or when topic sources are PDFs that should be archived as readable markdown.
---

# PDF To Markdown

Convert a PDF into topic-ready Markdown.

## Use when

- The source material is a PDF
- The PDF should be archived under `topics/<slug>/raw/`
- The goal is readable source preservation, not final synthesis

## Goal

Produce a Markdown file that preserves:

- title or document identity when available
- readable section text
- source traceability back to the PDF

## Rules

- Save into `topics/<slug>/raw/`
- Prefer clean text extraction over perfect visual fidelity
- Keep the result as raw source material rather than a rewritten summary
- If extraction quality is weak, note that the source came from a PDF conversion

## Workflow

1. Identify the topic slug
2. Extract text from the PDF with the best available path
3. Clean obvious extraction noise
4. Save as Markdown into `raw/`
5. Verify the output is readable enough for later wiki refresh

## Output

One or more Markdown files in the topic's `raw/` folder, ready for `refresh-topic-wiki`.
