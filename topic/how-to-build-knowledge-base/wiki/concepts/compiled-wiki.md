---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - wiki
  - concept
---

# Compiled Wiki

## 定义

`Compiled Wiki` 是 LLM 从 `raw/` 中增量编译出来的知识层。

它不是原文副本，而是带有摘要、链接、分类和页面类型组织的 `.md` 页面集合。

## 原文明确说了什么

旧推文明确说：

- LLM 会 incrementally "compile" a wiki
- wiki 是一组按目录结构组织的 `.md` 文件
- wiki 包括 raw/ 中所有数据的 summaries
- wiki 包括 backlinks
- wiki 会把数据分类成 concepts，并为 concepts 写文章

新版 gist 进一步明确了：

- entity pages
- comparisons
- overview
- synthesis
- `index.md`
- `log.md`

## 为什么重要

`Compiled Wiki` 是这套方法的核心。

它把原始资料变成：

- 可导航
- 可提问
- 可维护
- 可回写

的知识结构。

## 现在应包含哪些页面

在当前专题里，compiled wiki 至少应允许：

- `index.md`
- `log.md`
- `sources.md`
- `open-questions.md`
- `concepts/*.md`
- `entities/*.md`
- `comparisons/*.md`
- `syntheses/*.md`

## 相关概念

- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/source-index]]
- [[wiki/concepts/index-and-log-files]]
- [[wiki/concepts/wiki-page-types]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
