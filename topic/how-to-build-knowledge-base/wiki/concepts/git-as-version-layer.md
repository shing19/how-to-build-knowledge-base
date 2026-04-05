---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - git
  - versioning
  - concept
---

# Git as Version Layer

## 定义

`Git as Version Layer` 指的是：当 wiki 本身就是 markdown repo 时，git 天然承担了版本历史、分支和协作层。

## 原文明确说了什么

新版 gist 直接说：

- the wiki is just a git repo of markdown files
- you get version history, branching, and collaboration for free

## 当前仓库里的意义

这也是为什么 `wiki/log.md` 和 git history 适合一起看：

- `log.md` 给出主题语义层时间线
- git 给出文件级变更时间线

## 相关概念

- [[wiki/concepts/index-and-log-files]]
- [[wiki/concepts/wiki-as-llm-maintained-domain]]

## 证据来源

- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
