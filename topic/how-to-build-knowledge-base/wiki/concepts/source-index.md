---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - sources
  - concept
---

# Source Index

## 定义

`Source Index` 指的是对 `raw/` 中所有原始材料的结构化索引页，当前对应 `wiki/sources.md`。

它回答的问题不是“这个主题是什么”，而是：

- 目前有哪些原始来源
- 每个来源贡献了什么
- 哪些来源互相重叠或互补

## 为什么它重要

如果没有 source index，agent 每次都需要重新扫描 `raw/` 才知道材料池里有什么。  
有了 source index，材料层就被编译成了“可查找的来源地图”。

它是从 `raw/` 走向 `wiki/` 的第一步。

## 它和 `index.md` 的区别

- `sources.md` 按来源组织
- `index.md` 按整个 wiki 的内容结构组织

两者都很重要，但职责不同。

## 原文依据

旧推文明确提到：

- wiki includes summaries of all the data in raw/
- auto-maintaining index files and brief summaries

新版 gist 进一步明确：

- `index.md` 是 content-oriented catalog

这意味着 `sources.md` 更适合专注来源地图，而不是承担总目录职责。

## 相关概念

- [[wiki/concepts/index-and-log-files]]
- [[wiki/concepts/concept-pages]]
- [[wiki/concepts/open-questions]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
