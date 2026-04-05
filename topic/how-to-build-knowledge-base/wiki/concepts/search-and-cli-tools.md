---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - tools
  - search
  - concept
---

# Search and CLI Tools

## 定义

`Search and CLI Tools` 指的是围绕 wiki 额外开发的检索和操作工具。

它们的作用不是替代 wiki，而是让 agent 更高效地操作 wiki。

## 原文明确说了什么

旧推文明确提到：

- 一个小而朴素的 search engine over the wiki
- 可直接在 web UI 里用
- 更常通过 CLI hand off 给 LLM

新版 gist 进一步点名了：

- `qmd`

并明确给出一个分界：

- 小规模时，`index.md` 已经很好用
- 继续长大后，再引入正式搜索

## 为什么重要

这说明当知识库变大后，只靠直接浏览文件不够。

你会开始需要：

- 搜索
- 检索
- 抽取
- 交给 agent 调用的工具接口

## 当前本地实现

当前仓库已经先补了一个最小的本地搜索入口：

- `wiki-search`
- `tools/wiki-search.sh`

它不是 `qmd` 的替代品，但已经让 agent 有了明确的“搜 wiki”工具面。

## 相关概念

- [[wiki/concepts/compiled-wiki]]
- [[wiki/concepts/index-and-log-files]]
- [[wiki/concepts/skill-layering]]
- [[wiki/concepts/health-checks]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
