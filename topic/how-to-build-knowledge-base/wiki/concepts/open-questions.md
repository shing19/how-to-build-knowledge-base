---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - questions
  - concept
---

# Open Questions

## 定义

`Open Questions` 指的是当前知识库里尚未解决、存在冲突、缺乏证据或值得继续研究的问题集合。

当前通常对应 `wiki/open-questions.md`。

## 为什么它重要

如果知识库只有结论，没有显式问题，它会很快变成静态总结。  
而 `open questions` 的作用，是把知识库重新变成一个可继续推进的研究系统。

它让 agent 和人都知道：

- 还有什么没搞清楚
- 下一步最该补什么材料
- 哪些地方不能过早下结论

## 它在工作流中的作用

`open questions` 通常来自 3 个地方：

1. `raw/` 中信息不足
2. concept pages 之间出现缺口或冲突
3. 一次 Q&A 产生了新的值得追问的问题

因此它本质上是知识库的 backlog。

## 原文和本页的关系

Andrej 原文没有显式说 `open-questions.md` 这个文件名。  
但原文明确说：

- health checks 会发现新的 article candidates
- LLM 很擅长 suggesting further questions to ask and look into

这说明“开放问题清单”虽然不是原文里的正式对象，但完全符合原文的维护逻辑。

## 相关概念

- [[wiki/concepts/q-and-a-over-wiki]]
- [[wiki/concepts/health-checks]]
- [[wiki/concepts/conflict-resolution]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 如果问题写得太泛，会变成空泛愿望清单
- 如果问题写得太碎，会变成维护噪音

## 待补问题

- 一个问题需要满足什么条件，才值得进入 open questions？
- 已经被回答的问题，如何从 open questions 中清理掉？
