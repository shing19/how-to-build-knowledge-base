---
type: entity
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - search
  - qmd
  - entity
---

# qmd

## 它是什么

`qmd` 是 Andrej 在新版 gist 里点名的一种本地 markdown 搜索工具候选。

## 为什么被提到

它被提到的背景是：

- 小规模时，`index.md` 足以支撑浏览和检索
- wiki 长大之后，就需要更正式的搜索能力

Andrej 提到它同时具备：

- CLI 入口
- MCP server 入口

这意味着它既适合人直接用，也适合 agent 当作工具调用。

## 当前专题里的意义

我们本地还没有真正接入 `qmd` 或替代搜索工具。  
它现在的价值主要是：帮助我们把“搜索工具层”从概念层推进到候选实现层。

## 证据来源

- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)

## 相关概念

- [[wiki/concepts/search-and-cli-tools]]
- [[wiki/concepts/skill-layering]]
