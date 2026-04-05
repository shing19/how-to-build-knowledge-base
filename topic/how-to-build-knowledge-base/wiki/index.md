---
type: topic_index
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - llm
  - index
---

# How to Build Knowledge Base

## 这个专题在研究什么

这个专题围绕 Andrej Karpathy 关于 `LLM Knowledge Bases` 的两份核心原始材料，研究一种由 LLM 持续维护的本地知识库方法：

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)

当前专题的目标不是“保存资料”，而是把这套方法整理成：

- 可导航的 `wiki/`
- 可执行的 `schema`
- 可复用的输出和技能

## 当前结构

这个专题当前有四层：

- `raw/`：原始材料层
- `wiki/`：LLM 编译层
- `output/`：表达与交付层
- `schema`：控制层，由 [AGENTS.md](<repo-root>/AGENTS.md) 和相关 `SKILL.md` 承担

## 导航页

- [[wiki/sources]]
  - 当前 raw 来源索引
- [[wiki/log]]
  - 时间导向的专题日志
- [[wiki/open-questions]]
  - 仍待收敛的问题
- [[wiki/concept-map]]
  - 这个专题的概念版图

## 页面分组

### 原文核心概念

- [[wiki/concepts/llm-knowledge-bases]]
  - 总概念页：这套方法是什么
- [[wiki/concepts/raw-data-ingest]]
  - 原始资料如何进入 `raw/`
- [[wiki/concepts/compiled-wiki]]
  - 为什么 `wiki/` 是编译层
- [[wiki/concepts/q-and-a-over-wiki]]
  - 为什么问答应先 against wiki
- [[wiki/concepts/health-checks]]
  - 如何持续清理和增强 wiki
- [[wiki/concepts/search-and-cli-tools]]
  - 搜索和工具层何时出现
- [[wiki/concepts/wiki-as-llm-maintained-domain]]
  - 为什么 wiki 的维护主体是 LLM

### 结构与规则概念

- [[wiki/concepts/raw-vs-wiki-vs-output]]
  - 三层知识结构
- [[wiki/concepts/schema-layer]]
  - `schema` 为什么是一等层
- [[wiki/concepts/index-and-log-files]]
  - `index.md` 和 `log.md` 的分工
- [[wiki/concepts/source-index]]
  - `sources.md` 的职责
- [[wiki/concepts/wiki-page-types]]
  - concept / entity / comparison / synthesis 页面类型
- [[wiki/concepts/citations-and-provenance]]
  - 回答与页面更新如何附 citations
- [[wiki/concepts/evidence-boundaries]]
  - 如何区分 raw / wiki / inference
- [[wiki/concepts/media-organization]]
  - 图片、图表、代码、表格如何组织
- [[wiki/concepts/git-as-version-layer]]
  - 为什么 markdown wiki 天然适合 git

### 系统落地概念

- [[wiki/concepts/agent-native-wiki-workflow]]
  - 高层工作流与主 skill
- [[wiki/concepts/skill-layering]]
  - 主 skill / 子 skill / 工具 / 规则如何分层
- [[wiki/concepts/conflict-resolution]]
  - raw source 冲突时如何处理
- [[wiki/concepts/ingest-for-nonstandard-media]]
  - 非标准媒体如何进入 `raw/`
- [[wiki/concepts/knowledge-decay]]
  - wiki 会如何腐化
- [[wiki/concepts/human-vs-llm-roles]]
  - 人和 LLM 的职责分工
- [[wiki/concepts/output-artifacts]]
  - output 如何成为长期资产
- [[wiki/concepts/high-frequency-workflows]]
  - 最值得反复运行的工作流

## 非 concept 页面

### Entities

- [obsidian.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/entities/obsidian.md)
  - 当前知识库的主要前端
- [qmd.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/entities/qmd.md)
  - Andrej 在新版 gist 中点名的搜索工具候选

### Comparisons

- [tweet-vs-gist.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/comparisons/tweet-vs-gist.md)
  - 对比旧推文和新版 gist 的差异

### Syntheses

- [karpathy-latest-pattern.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/syntheses/karpathy-latest-pattern.md)
  - 基于两份 raw 整理出的最新方法总览

## 当前结论

1. 新版 gist 明确把 `schema` 提升成了关键控制层，不再只是辅助说明。
2. 我们本地之前已经对齐了 `raw / wiki / output`，但欠缺 `schema`、`log.md`、非 concept 页面类型和 citation 规范。
3. 这个专题现在已经补上了这些结构缺页，但仍有若干能力停留在规则层，还没完全工具化。

## 下一步

1. 让 `refresh-topic-wiki` 真正按新版规则增量更新 `index.md`、`log.md`、page types 和 citations
2. 为 `raw/assets/` 补实际图片下载与引用重写能力
3. 提供一个最小 `wiki-search` 入口，后续再考虑升级到 `qmd`
4. 基于更新后的 wiki 重新生成一版 reader-facing output
