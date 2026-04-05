---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - media
  - organization
  - concept
---

# Media Organization

## 定义

`Media Organization` 指的是：图片、图表、代码片段、表格等非正文内容，在知识库里应该如何组织、引用和复用。

## 为什么它重要

旧推文明确强调知识存储不只是 markdown，也包括 images。  
新版 gist 进一步明确建议把附件下载到本地，例如 `raw/assets/`。

如果这些媒体组织不好，wiki 就会丢掉很多关键信息。

## 推荐原则

- 原始附件优先保留在 `raw/assets/`
- 派生展示图优先保留在 `output/` 或 `image/`
- 在 concept page 里只保留必要引用
- 图表和表格要和相关概念绑定
- 代码片段只保留对概念有解释价值的部分
- 文本和图片可以分步读取，不要求一次在同一 markdown 里全部解决

## 当前仓库里的含义

这意味着我们本地不应该只讨论图片重要，而应把：

- `raw/assets/`
- 下载附件
- 引用重写
- 跨层使用

都纳入 ingest 设计。

## 相关概念

- [[wiki/concepts/raw-data-ingest]]
- [[wiki/concepts/ingest-for-nonstandard-media]]
- [[wiki/concepts/output-artifacts]]
- [[wiki/concepts/schema-layer]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
