---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - ingest
  - concept
---

# Raw Data Ingest

## 定义

`Raw Data Ingest` 指的是把外部来源的原始材料收进本地 `raw/`，作为后续编译 wiki 的输入层。

这层的目标不是总结，而是把证据先放稳。

## 原文明确说了什么

Andrej 原文明确提到他会把 source documents 收进 `raw/`，包括：

- articles
- papers
- repos
- datasets
- images

他还提到两种具体做法：

- 用 Obsidian Web Clipper 把网页转成 `.md`
- 用快捷键把相关图片下载到本地，方便 LLM 引用

## 为什么重要

如果没有稳定的 ingest 层，后面的 wiki 编译就没有可靠输入。

这个环节的重要性在于：

- 原始材料统一落盘
- 来源可追溯
- 后续可以增量编译
- 图片、表格、附录等非纯文本材料不会丢失

## 相关概念

- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/source-index]]
- [[wiki/concepts/ingest-for-nonstandard-media]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 原文说到了 ingest，但没有给出完整目录规范
- 原文提到图片下载，但没展开命名和去重规则

## 待补问题

- 非标准文本应如何统一 ingest？
- 图片和原文的引用关系如何保留？
