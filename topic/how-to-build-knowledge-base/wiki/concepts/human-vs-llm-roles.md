---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - roles
  - human
  - llm
  - concept
---

# Human vs LLM Roles

## 定义

`Human vs LLM Roles` 指的是：在这套知识库里，人和 LLM 分别负责什么。

## 原文明确说了什么

新版 gist 明确说：

- human 负责 curate sources、direct the analysis、ask good questions
- LLM 负责 summarizing、cross-referencing、filing、bookkeeping

## 当前仓库里的分工

- 人：
  - 选题
  - 找资料
  - 提问题
  - 做方向判断
- LLM：
  - ingest 后的整理
  - 页面更新
  - 交叉引用
  - healthcheck
  - output 生成

## 相关概念

- [[wiki/concepts/wiki-as-llm-maintained-domain]]
- [[wiki/concepts/agent-native-wiki-workflow]]
- [[wiki/concepts/schema-layer]]

## 证据来源

- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
