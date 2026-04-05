---
type: sources_index
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - sources
---

# Sources

## 当前来源概览

这个专题目前有 2 条彼此紧密相关的核心原始来源：

- 一条 X Note Tweet
- 一条新版 gist 说明文档

两者的关系不是简单重复。

- X Note Tweet 负责给出方法的第一版轮廓
- gist 把很多原本隐含的部分写成了明确规则，例如 `schema`、`log.md`、page types、citations、`qmd`、`raw/assets/`、git 版本层和人机分工

因此现在这个专题已经不再是“基于单一原文的系统化整理”，而是“基于一组高度相关来源的结构收敛”。

## 来源列表

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
  - 类型：X Note Tweet
  - 作者：Andrej Karpathy
  - 核心贡献：
    - 提出 `LLM Knowledge Bases` 的总体方法
    - 明确 `raw/`、compiled wiki、Q&A、output、health checks、search / CLI tools、Obsidian frontend
  - 当前角色：
    - 作为第一版公开表达
    - 适合快速理解这套方法的骨架
  - 当前局限：
    - 对 `schema`、`log.md`、page types、citations 和工具落地写得不够具体

- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
  - 类型：GitHub Gist / 方法说明文档
  - 作者：Andrej Karpathy
  - 核心贡献：
    - 把这套模式明确写成一个可复制给 agent 的 idea file
    - 明确提出三层：`raw sources / wiki / schema`
    - 明确提出 `index.md` 和 `log.md` 的不同职责
    - 明确提出 answers with citations
    - 明确把 page types 扩展到 summaries、entity pages、concept pages、comparisons、overview、synthesis
    - 点名 `qmd` 作为搜索工具候选
    - 明确 `raw/assets/` 的图片本地化做法
    - 明确人和 LLM 的职责分工，以及 git repo 作为版本层
  - 当前角色：
    - 作为当前专题的更高优先级规范来源
    - 是修正本地实现差异时的主要依据
  - 当前局限：
    - 仍然是抽象模式说明，不是现成可执行实现
    - 仍保留很多“由你和 agent 一起实例化”的空间

## 关键差异总结

如果只问“新版 gist 相比旧推文新增了什么”，最关键的是：

1. `schema` 成了一等层
2. `index.md` 和 `log.md` 被明确分工
3. page types 不再只围绕 concept
4. query 明确要求 citations
5. 工具层点名了 `qmd`
6. 图片本地化被写成具体工作流
7. git 和人机分工被显式化

## 当前判断

从来源覆盖上看，这个专题现在已经足够支撑：

- 修正本地规则层
- 收敛 wiki 页面类型
- 重写专题索引和来源页

但仍不足以支撑：

- 多实践案例交叉验证
- 搜索工具选型定论
- 图片 ingest 细节定论

## 下一步建议

优先补充的来源类型：

1. Andrej 之外的类似知识库实践案例
2. Obsidian / personal wiki 工作流的补充来源
3. provenance / citations / evidence protocol 的补充来源
4. 图片与多媒体 ingest 的实践样本
5. `qmd` 或其他本地 markdown 搜索工具的实践来源
