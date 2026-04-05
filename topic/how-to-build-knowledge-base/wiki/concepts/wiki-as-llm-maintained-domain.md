---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - maintenance
  - concept
---

# Wiki as an LLM-Maintained Domain

## 定义

`Wiki as an LLM-Maintained Domain` 指的是：wiki 不是人手工维护的页面集合，而是由 LLM 长期负责写、改、补和维护的知识域。

## 原文明确说了什么

旧推文明确说：

- LLM writes and maintains all of the data of the wiki
- 他自己很少直接碰 wiki

新版 gist 进一步说：

- human 负责 sourcing、direction、questions
- LLM 负责 summarizing、cross-referencing、filing、bookkeeping

## 这意味着什么

- 页面不是人一次性写完的
- 页面会随着 raw 增量而更新
- schema 会约束维护行为
- log 会记录演化过程
- health checks 会驱动清理

## 相关概念

- [[wiki/concepts/human-vs-llm-roles]]
- [[wiki/concepts/schema-layer]]
- [[wiki/concepts/compiled-wiki]]
- [[wiki/concepts/health-checks]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
