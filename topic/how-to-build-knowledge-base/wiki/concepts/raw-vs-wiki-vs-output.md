---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - architecture
  - concept
---

# Raw vs Wiki vs Output

## 定义

这是本专题当前采用的三层内容结构：

- `raw/`：原始输入层
- `wiki/`：LLM 编译层
- `output/`：表达与交付层

除此之外，还有一个跨层的控制层：

- `schema`

## 这三层分别做什么

### `raw/`

只负责保存原始材料。

例如：

- 网页转 markdown
- X / Reddit / YouTube 抓取内容
- PDF 转 markdown
- 图片、图表、数据说明

这一层的原则是：**尽量保真，不做长期总结。**

### `wiki/`

负责保存 LLM 编译后的知识结构。

例如：

- `index.md`
- `log.md`
- `sources.md`
- `open-questions.md`
- `concepts/*.md`
- `entities/*.md`
- `comparisons/*.md`
- `syntheses/*.md`

这一层的原则是：**解释、归类、链接、组织。**

### `output/`

负责保存面向任务和读者的成品。

例如：

- HTML 页面
- slides
- report
- 图表

这一层的原则是：**交付、表达、复用。**

### `schema`

负责规定：

- 页面类型
- 工作流
- citations
- 证据边界
- 回写规则

## 为什么要分层

如果不分层，就会出现两个典型问题：

1. 原始资料和总结混在一起，后面无法回溯证据
2. 最终输出和知识层混在一起，知识库会逐渐变成杂乱产物堆

分层之后：

- `raw/` 保留证据
- `wiki/` 保留知识结构
- `output/` 保留任务结果
- `schema` 约束它们之间的关系

## 原文依据

旧推文明确有：

- `raw/`
- compiled wiki
- output

新版 gist 进一步明确了：

- `schema` 也是关键层

因此这不是脱离原文发明出来的架构，而是把原文里的层次显式化。

## 相关概念

- [[wiki/concepts/schema-layer]]
- [[wiki/concepts/compiled-wiki]]
- [[wiki/concepts/q-and-a-over-wiki]]
- [[wiki/concepts/output-artifacts]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
