---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - skills
  - agent
  - concept
---

# Skill Layering

## 定义

`Skill Layering` 指的是把专题工作流拆成主 skill、子 skill、工具和规则几层：

- 主 skill 负责高层环节
- 子 skill 负责更具体的执行能力
- 工具负责被调用的具体操作
- 规则负责限制回答和页面更新方式

## 当前专题里的分层

### 主 skill

- `create-topic`
- `ingest-topic-source`
- `refresh-topic-wiki`
- `answer-from-wiki`
- `output-topic`

### 子 skill

- `DeepReader`
- `pdf-to-markdown`
- `sources-updater`
- `concept-page-writer`
- `wiki-healthcheck`
- `write-topic-page`
- `slidev`
- `topic-page-qa`
- `excalidraw-diagram-generator`

### 工具 / 候选工具

- `wiki-search`
- 本地 wiki 搜索入口
- `qmd`
- CLI healthcheck / search helpers

### 规则层

- [AGENTS.md](<repo-root>/AGENTS.md)
- citations 规范
- evidence boundaries
- page type 约定

## 相关概念

- [[wiki/concepts/agent-native-wiki-workflow]]
- [[wiki/concepts/search-and-cli-tools]]
- [[wiki/concepts/schema-layer]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
