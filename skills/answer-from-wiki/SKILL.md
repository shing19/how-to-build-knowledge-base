---
name: answer-from-wiki
description: Answer topic questions from the compiled wiki under `topics/<slug>/wiki/`. Use when asked to "根据 wiki 回答", "基于 concept 回答", "answer from wiki", "回答这个专题的问题", or when a topic already has concept pages and the answer should be grounded in `wiki/` first, then `raw/` as evidence fallback.
---

# Answer From Wiki

Answer questions against a topic's compiled wiki.

## Use when

- The user asks a question about an existing topic
- The topic already has `wiki/index.md` and `wiki/concepts/*.md`
- The answer should be grounded in the topic's compiled knowledge layer

## Goal

Use `wiki/` as the main interaction layer and `raw/` as the evidence layer.

## Reading order

Read context in this order:

1. `wiki/index.md`
2. relevant `wiki/concepts/*.md`
3. `wiki/sources.md`
4. relevant `raw/` files when the answer needs evidence verification

Do not start from `raw/` unless the wiki is missing, clearly insufficient, or the user explicitly asks for a raw-only answer.

## Required answer boundaries

When answering, distinguish three kinds of content:

- `raw 中明确写过的`
- `wiki 总结出的`
- `Agent 自己推断的`

If the answer mixes these without distinction, it is not acceptable for this workflow.

## Citation requirement

Answers should be citation-aware by default.

Minimum expectation:

- cite relevant concept pages for the main explanation
- cite relevant `raw/` files for key factual claims, quotes, disagreements, or new source-backed changes
- if a statement is only an inference, say so instead of presenting it as citation-backed

## When concept coverage is missing

If the question cannot be answered well from existing concept pages:

1. Say that current concept coverage is insufficient
2. Answer only the part that is supported
3. Point to the missing concept or missing raw evidence
4. Suggest what should be added to the wiki next

## Output

A grounded topic answer that is:

- concept-first
- evidence-aware
- citation-aware
- explicit about inference vs source-backed content
