---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - evidence
  - trust
  - concept
---

# Evidence Boundaries

## 定义

`Evidence Boundaries` 指的是：在回答问题时，明确区分三类内容的边界：

1. `raw/` 中明确写过的
2. `wiki/` 中总结出来的
3. agent 在其基础上进一步推断的

## 为什么它重要

如果不区分这三类内容，知识库系统很容易出现两个问题：

- 用户以为 agent 的推断就是原文事实
- wiki 的总结和 raw 的原始证据混在一起，无法回溯

## 一个推荐的回答顺序

更稳的做法是：

1. 先找 `wiki/` 中已有结论
2. 再回看 `raw/` 验证关键证据
3. 最后才写 agent 的推断

并且在表达时显式区分：

- `原文明确说`
- `wiki 总结为`
- `可以进一步推断`

## citations 是边界表达的一部分

新版 gist 明确把 answers with citations 写成了 query 的默认要求。  
因此在当前仓库里，更完整的做法是：

- 用 citations 指出这条话来自哪份 raw 或哪页 wiki
- 再用边界标签说明它属于 raw / wiki / inference 的哪一层

## 相关概念

- [[wiki/concepts/citations-and-provenance]]
- [[wiki/concepts/q-and-a-over-wiki]]
- [[wiki/concepts/conflict-resolution]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
