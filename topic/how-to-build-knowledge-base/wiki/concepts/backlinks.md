---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - links
  - concept
---

# Backlinks

## 定义

`Backlinks` 指的是：一个页面被哪些其他页面引用、提及或依赖。

在知识库里，backlinks 的价值不是“显示谁指向我”这么简单，而是帮助理解一个概念在系统中的位置。

## 原文明确说了什么

Andrej 原文明确说 compiled wiki 会包括 backlinks。

这说明 backlinks 在他的知识库里不是装饰项，而是编译结果的一部分。

## 为什么重要

Backlinks 能帮助：

- 追踪概念被哪些页面使用
- 看清概念之间的依赖关系
- 找到孤儿页和薄页
- 让 agent 更容易沿着关系链检索

## 它和普通引用的区别

普通引用只是“链接到某个来源”。  
Backlinks 关注的是“谁在用这个页面”。

两者合起来，才能形成双向可导航的知识结构。

## 设计原则

Backlinks 不能只做成噪音列表。

更有用的做法是：

- 只收录有意义的链接关系
- 区分来源引用和概念引用
- 让它服务于导航和维护，而不是堆关系

## 相关概念

- [[wiki/concepts/compiled-wiki]]
- [[wiki/concepts/concept-pages]]
- [[wiki/concepts/source-index]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 原文提到 backlinks，但没有规定实现方式
- 如果回链过多，可能会变成噪音

## 待补问题

- 什么关系值得进入 backlinks？
- backlinks 是否应该同时区分“引用”“依赖”“被总结于”？
