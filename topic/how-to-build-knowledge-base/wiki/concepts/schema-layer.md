---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - schema
  - control-layer
  - concept
---

# Schema Layer

## 定义

`Schema Layer` 指的是告诉 LLM 如何维护这套知识库的配置层。

它回答的问题不是“资料里写了什么”，而是：

- wiki 该长成什么样
- ingest / refresh / answer / output 应怎么做
- 页面类型如何区分
- citations 和证据边界如何表达

## 原文明确说了什么

新版 gist 明确把 `schema` 列为三层之一：

- raw sources
- the wiki
- the schema

并直接举例：

- `CLAUDE.md`
- `AGENTS.md`

## 在当前仓库里的落点

在当前仓库中，`schema` 主要体现在：

- [AGENTS.md](<repo-root>/AGENTS.md)
- 各主 skill 与子 skill 的 `SKILL.md`
- topic 的固定页面类型和目录约定

## 相关概念

- [[wiki/concepts/agent-native-wiki-workflow]]
- [[wiki/concepts/citations-and-provenance]]
- [[wiki/concepts/wiki-page-types]]

## 证据来源

- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
