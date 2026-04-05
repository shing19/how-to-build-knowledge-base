---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - concept-page
  - concept
---

# Concept Pages

## 定义

`Concept Pages` 是 `wiki/` 里的核心知识单元。  
它们不是原文摘录，也不是零散事实卡片，而是围绕一个稳定概念整理出来的长期页面。

一个 concept page 应该能回答：

- 这是什么
- 为什么重要
- 和其他概念有什么关系
- 证据来自哪里
- 目前还有哪些限制或争议

## 为什么需要 concept page

如果只有 `raw/`，知识还停留在材料层。  
如果只有 `sources.md`，知识还停留在来源层。  
只有当某个概念被单独拆成页，它才真正变成可以复用、比较、链接和持续维护的知识单元。

## 什么时候值得建页

通常满足以下条件时，应该建 concept page：

1. 这个概念会反复出现在多个问题里
2. 回答它时总会复用同一套解释
3. 它值得被别的页面引用
4. 它能链接回 `raw/` 中的证据

## 推荐结构

建议固定为：

- 定义
- 原文明确说了什么 / 原文依据
- 为什么重要
- 相关概念
- 证据来源
- 限制与争议
- 待补问题

## 原文和本页的关系

Andrej 原文明确说 LLM 会把数据 categorizes into concepts, writes articles for them, and links them all。  
但原文没有详细定义 concept page 的模板，因此本页里的结构属于工程化补充。

## 相关概念

- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/source-index]]
- [[wiki/concepts/open-questions]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 如果概念切得过细，会变成噪音页
- 如果概念切得过粗，又会失去可复用性
- 因此 concept page 的粒度需要持续调节

## 待补问题

- 什么是“最小可复用概念单元”？
- 哪些内容只应该留在 `sources.md`，不应拆成 concept page？
