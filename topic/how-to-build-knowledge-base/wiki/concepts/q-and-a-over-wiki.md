---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - qa
  - concept
---

# Q&A Over Wiki

## 定义

`Q&A Over Wiki` 的意思是：提问时优先针对已经编译好的 `wiki/` 层，而不是直接对 `raw/` 层做无结构问答。

## 原文明确说了什么

Andrej 原文明确说：

- 当 wiki 足够大时，可以对 wiki 提复杂问题
- LLM 会自己去研究答案
- 小规模下不一定需要 fancy RAG
- index files 和 brief summaries 已经足以支撑很多问题

这说明他互动的核心对象是 **compiled wiki**，而不是原始资料堆。

## 为什么不直接对 raw 提问

因为 `raw/` 更适合做证据库，不适合直接做主要交互层。

直接对 `raw/` 提问的问题是：

- 原文太长，结构不稳定
- 相同概念可能分散在多个来源里
- 很难快速知道哪些来源最相关
- 每次提问都像从头再研究一遍

而 `wiki/` 的作用就是把这些前置整理先做掉。

## 一个更合理的顺序

更推荐的问答顺序是：

1. 先读 `wiki/index.md`
2. 再看 `wiki/concepts/*.md`
3. 必要时回看 `sources.md`
4. 再回到 `raw/` 校验证据

也就是说：

`wiki/` 是主交互层  
`raw/` 是证据回溯层

## 为什么它能支持持续学习

因为每次问答都不应该只得到一次性回答。  
更理想的状态是：

- 问答发现缺口
- 缺口进入 `open-questions.md`
- 新结论回写 wiki
- 后续问题在更好的知识基础上继续进行

这会形成一个累积式学习回路。

## 相关概念

- [[wiki/concepts/llm-knowledge-bases]]
- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/health-checks]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 如果 wiki 编译质量差，问答也会跟着变差
- 如果 wiki 漏掉关键 raw 证据，回答就会失真
- 因此这套方法依赖持续维护，而不是一次编译完成

## 待补问题

- 如何强制区分 raw 明确写过的、wiki 总结出的、agent 推断的？
- 如何确保 agent 默认先基于 wiki 回答，再回溯 raw？
