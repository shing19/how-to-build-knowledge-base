---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - ingest
  - media
  - concept
---

# Ingest for Nonstandard Media

## 定义

`Ingest for Nonstandard Media` 指的是：如何把视频、播客、长线程、论文附录、数据集、图片、表格等非标准文本材料稳定收进 `raw/`。

## 原文明确说了什么

原文至少明确提到：

- images
- articles
- papers
- repos
- datasets

并且说他会把 related images 下载到本地，方便 LLM reference them。

## 为什么它重要

很多有价值的知识并不只存在于纯文本里。

如果 ingest 只支持正文文本，知识库会天然漏掉：

- 图表中的关键信息
- 视频里的口语讲解
- 播客里的解释脉络
- 数据集和附录中的约束条件

## 这类材料应该怎么处理

建议原则是：

- 先保存可读版本
- 再保留原始来源指针
- 必要时补图片、本地附件或转录文本

## 原文和本页的关系

原文给了方向，但没有展开完整规则。  
本页是把这一类材料单独抽出来，避免它们被当成“普通网页 ingest”处理。

## 相关概念

- [[wiki/concepts/raw-data-ingest]]
- [[wiki/concepts/media-organization]]
- [[wiki/concepts/compiled-wiki]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)

## 限制与争议

- 不同媒体类型的最佳 ingest 方法不同
- 不是所有非标准媒体都值得完整转录或完整保存

## 待补问题

- 视频、播客、长线程、论文附录、数据集应该分别怎么 ingest？
- 哪些素材应该进入 raw，哪些只需要留下索引？
