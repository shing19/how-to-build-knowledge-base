---
type: synthesis
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - synthesis
  - karpathy
---

# Karpathy Latest Pattern

## 综合结论

结合旧推文和新版 gist，Andrej 当前表达的模式可以压成一句话：

> 用 LLM 持续维护一个本地 markdown wiki，让它站在 `raw` 原始资料和 `output` 成品之间，成为长期累积的知识层；再通过 `schema`、工具和问答把这套系统不断增强。

## 当前最值得吸收的设计点

1. `schema` 是一等层，不只是注释
2. `index.md` 和 `log.md` 都要有
3. 问答要 against wiki，并尽量带 citations
4. page types 不应只停留在 concept
5. 输出应尽量回写 wiki
6. 搜索工具层迟早会出现

## 对本地仓库的影响

这意味着我们本地不该再只围绕：

- `raw/`
- `wiki/concepts/`
- `output/html/`

而应同时补：

- `schema`
- `wiki/log.md`
- `wiki/entities/`
- `wiki/comparisons/`
- `wiki/syntheses/`
- citation-aware answer protocol

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
