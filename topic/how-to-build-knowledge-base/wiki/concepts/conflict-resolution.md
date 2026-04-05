---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - conflict
  - concept
---

# Conflict Resolution

## 定义

`Conflict Resolution` 指的是：当两份或多份 `raw/` 来源在概念、事实、判断上互相冲突时，知识库应该如何记录、比较和处理这些冲突。

## 为什么它重要

只要知识库持续增长，冲突几乎一定会出现。

例如：

- 两篇文章对同一概念定义不同
- 两组数据结论相反
- 一个来源已经过时，另一个是更新版本

如果没有冲突处理，wiki 就会逐渐积累互相不兼容的结论。

## 原文和本页的关系

Andrej 原文明确提到 health checks 会发现 inconsistent data。  
这说明“冲突检测”是原文的一部分。

但原文没有给出具体裁决机制，因此本页补的是工程化处理逻辑。

## 更稳的处理方式

我建议先不要急着“消灭冲突”，而是分三步：

1. 先识别冲突
2. 再记录冲突
3. 最后才裁决冲突

也就是说，wiki 应先能表达：

- 哪些来源冲突
- 冲突发生在哪
- 当前更倾向哪个解释
- 还需要补什么证据

## 冲突不一定要立即裁决

有些冲突适合进入：

- `open-questions.md`
- concept 页里的“限制与争议”
- 后续的 health checks

这样可以避免 agent 过早把一个尚未解决的问题写成确定结论。

## 相关概念

- [[wiki/concepts/health-checks]]
- [[wiki/concepts/open-questions]]
- [[wiki/concepts/evidence-boundaries]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 原文只给了“发现 inconsistent data”这一方向，没有给出完整机制
- 因此这里的处理流程属于系统设计补充

## 待补问题

- 是否需要专门的冲突页或冲突标签？
- 什么冲突由 LLM 判定，什么冲突必须由人裁决？
