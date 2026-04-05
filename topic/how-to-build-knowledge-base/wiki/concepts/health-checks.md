---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - maintenance
  - concept
---

# Health Checks

## 定义

`Health Checks` 指的是：定期让 LLM 或工具检查 wiki 的结构质量、数据完整性和内部一致性。

它不是普通的问答，而是对知识库本身做维护。

## 原文明确说了什么

Andrej 原文明确提到会对 wiki 跑 LLM health checks，用来：

- 找 inconsistent data
- impute missing data
- 找 interesting connections
- 找 new article candidates
- 持续提升 data integrity

这说明知识库不是“建完就结束”，而是要持续清理和增强。

## 这类检查通常查什么

结合原文和当前系统需求，health checks 至少可以检查：

- 数据冲突
- 缺失字段
- 来源覆盖不足
- 孤儿概念页
- 已过时的 open questions
- 值得新增的概念页或文章候选

## 为什么它关键

没有 health checks，知识库很容易逐渐腐化成：

- 原料越堆越多
- wiki 越来越旧
- 链接越来越乱
- 提问质量越来越差

health checks 的价值在于让知识库保持“可继续学习”的状态。

## 它和普通搜索/问答的区别

普通问答是在问：

- 这个主题是什么？
- 这个问题怎么回答？

health check 在问：

- 这个知识库缺了什么？
- 哪些页过时了？
- 哪些结论彼此冲突？
- 下一个最该补的是什么？

## 相关概念

- [[wiki/concepts/llm-knowledge-bases]]
- [[wiki/concepts/agent-native-wiki-workflow]]
- [[wiki/concepts/q-and-a-over-wiki]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 原文没有给出 health check 的详细规则
- 当前页中的具体检查项，是基于原文意图做的系统化扩展

## 待补问题

- 发现冲突时应该怎么裁决、怎么记录分歧？
- 哪些检查适合让 LLM 做，哪些更适合写成确定性规则？
