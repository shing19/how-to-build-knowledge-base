---
type: concept_map
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - llm
  - concept-map
---

# Concept Map

这份文档先不回答所有问题，而是把当前专题需要的概念版图整理出来。

## 判断规则

一个 concept 值得建页，通常满足以下条件：

1. 它能回答一类会被反复问的问题
2. 回答它时，总会重复使用同一套解释结构
3. 它值得长期维护，而不是一次性回答
4. 它可以链接回 `raw/` 中的证据来源

## 完整概念表

| 概念 | 主要回答哪些问题 | 原文是否明确提到 | 当前判断 |
|---|---|---|---|
| `llm-knowledge-bases` | 1 2 9 27 28 | 是 | 总概念 |
| `raw-data-ingest` | 11 17 18 | 是 | 原文核心概念 |
| `compiled-wiki` | 4 14 18 | 是 | 原文核心概念 |
| `backlinks` | 19 | 是 | 原文核心概念 |
| `obsidian-as-frontend` | 6 10 31 | 是 | 原文核心概念 |
| `q-and-a-over-wiki` | 3 6 10 22 30 | 是 | 原文核心概念 |
| `output-artifacts` | 22 32 | 是 | 原文核心概念 |
| `health-checks` | 12 21 | 是 | 原文核心概念 |
| `search-and-cli-tools` | 7 23 24 | 是 | 原文核心概念 |
| `wiki-as-llm-maintained-domain` | 3 10 13 14 26 | 是 | 原文核心概念 |
| `schema-layer` | 5 7 24 25 | 是 | 新版 gist 已明确提出，应优先纳入 |
| `index-and-log-files` | 8 11 18 30 | 是 | 新版 gist 已明确提出，应优先纳入 |
| `wiki-page-types` | 4 18 22 28 | 是 | 新版 gist 已明确提出，应纳入结构设计 |
| `citations-and-provenance` | 13 14 26 | 是 | 新版 gist 已明确要求 answers with citations |
| `git-as-version-layer` | 6 22 31 | 是 | 新版 gist 已明确提到 |
| `human-vs-llm-roles` | 3 7 24 25 | 是 | 新版 gist 已明确提到 |
| `raw-vs-wiki-vs-output` | 4 9 27 28 | 部分 | 需要补充定义 |
| `concept-pages` | 14 18 | 部分 | 需要补充设计 |
| `source-index` | 11 14 18 | 部分 | 需要补充设计 |
| `open-questions` | 3 6 22 30 | 部分 | 需要补充设计 |
| `agent-native-wiki-workflow` | 5 7 8 23 24 | 否 | 你们新增的核心概念 |
| `skill-layering` | 7 23 24 25 | 否 | 你们新增的系统概念 |
| `evidence-boundaries` | 13 14 26 | 否 | 为避免幻觉必须补 |
| `conflict-resolution` | 12 | 否 | 为处理冲突必须补 |
| `ingest-for-nonstandard-media` | 17 20 | 否 | 为扩展 ingest 必须补 |
| `media-organization` | 20 | 否 | 为多媒体组织必须补 |
| `knowledge-decay` | 21 | 否 | 用于维护 |
| `migration-from-bookmarks-and-notes` | 9 27 29 | 否 | 用于迁移 |
| `fit-and-unfit-knowledge-types` | 15 16 | 否 | 用于边界控制 |
| `high-frequency-workflows` | 30 31 32 | 否 | 用于日常使用 |

## 原文已经明确给出的核心概念

- `llm-knowledge-bases`
- `raw-data-ingest`
- `compiled-wiki`
- `backlinks`
- `obsidian-as-frontend`
- `q-and-a-over-wiki`
- `output-artifacts`
- `health-checks`
- `search-and-cli-tools`
- `wiki-as-llm-maintained-domain`
- `schema-layer`
- `index-and-log-files`
- `wiki-page-types`
- `citations-and-provenance`
- `git-as-version-layer`
- `human-vs-llm-roles`

## 最小概念集

如果先只建一批最小可用的 concept，我建议是这 6 个：

| 最小 concept | 为什么先建 |
|---|---|
| `llm-knowledge-bases` | 定义总问题：这是什么方法 |
| `raw-vs-wiki-vs-output` | 定义三层内容结构 |
| `schema-layer` | 定义控制层：agent 为什么能稳定维护 |
| `agent-native-wiki-workflow` | 定义整条执行链路 |
| `q-and-a-over-wiki` | 定义知识库如何被使用和互动 |
| `health-checks` | 定义知识库如何被持续维护 |
