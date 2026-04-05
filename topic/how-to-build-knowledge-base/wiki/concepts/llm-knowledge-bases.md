---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - llm
  - concept
---

# LLM Knowledge Bases

## 定义

`LLM Knowledge Bases` 指的是：把某一主题的原始资料收集到本地，再让 LLM 持续把这些资料编译成可导航、可提问、可维护的 wiki。

这里的重点不是“让 LLM 回答问题”，而是“让 LLM 长期维护知识结构”。

## 原文明确说了什么

在 Andrej 的原文里，这套方法的核心是：

- 用 LLM 为研究主题建立个人知识库
- 把大量 token 用在 knowledge，而不是主要用在 code
- 知识以 markdown 和 images 的形式存在本地
- LLM 负责把原始资料逐步编译成 wiki

这些都可以直接在原始材料中找到依据：

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 为什么它重要

它的重要性在于把 AI 的角色从“临时答题器”变成了“长期维护知识结构的系统”。

这会带来几个变化：

- 知识不再只停留在聊天窗口
- 每次提问和探索都可能沉淀为长期资产
- LLM 可以持续补摘要、补链接、补概念、补问题
- 人和 agent 可以围绕同一套本地知识工作台协作

## 它不是什么

它不只是：

- 收藏网页
- 把文章保存成 markdown
- 临时做一轮总结
- 做一个只会聊天的 RAG 问答器

这些都可能是其中一环，但都不是完整定义。

## 相关概念

- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/agent-native-wiki-workflow]]
- [[wiki/concepts/q-and-a-over-wiki]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 原文更像方法原型，不是完整产品规范
- 原文没有详细定义冲突处理、证据分层、媒体组织等机制
- 因此这个概念页中的部分结构化表达，是基于原文做的系统化整理

## 待补问题

- 这种知识库和传统笔记、收藏夹、研究助手的边界如何划分？
- 什么规模开始需要更强的检索或工具层？
