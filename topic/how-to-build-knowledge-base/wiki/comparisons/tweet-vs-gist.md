---
type: comparison
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - comparison
  - karpathy
---

# Tweet vs Gist

## 对比对象

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)

## 共同点

- 都强调 `raw -> wiki -> output` 的累积型工作流
- 都强调 Obsidian 作为前端
- 都强调 Q&A、health checks、search / CLI tools
- 都强调 wiki 主要由 LLM 维护

## gist 新增的重点

新版 gist 相比推文更明确地新增了：

- `schema` 作为关键配置层
- `index.md` 与 `log.md` 的分工
- answers with citations
- page types 扩展到 entity / comparison / synthesis / overview
- `qmd` 作为更具体的搜索工具候选
- `raw/assets/` 的图片本地化工作流
- git repo 作为版本层
- 人和 LLM 的职责分工

## 当前判断

如果只想快速理解骨架，旧推文足够。  
如果要修正规则层、更新技能、重写本地实现，应该以新版 gist 为更高优先级来源。
