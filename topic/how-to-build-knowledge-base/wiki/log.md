---
type: topic_log
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - log
---

# Log

## [2026-04-04] ingest | Karpathy X Note Tweet

- 导入 Andrej 关于 `LLM Knowledge Bases` 的 X Note Tweet
- 在 `raw/` 中建立第一条核心来源

## [2026-04-04] refresh | Initial concept-first wiki skeleton

- 建立 `wiki/index.md`
- 建立 `wiki/sources.md`
- 建立 `wiki/open-questions.md`
- 建立第一批 concept 页

## [2026-04-04] output | First reader-facing outputs

- 生成 `knowledge-base-playbook.html`
- 生成 `agent-native-knowledge-base-guide.html`
- 生成 section diagrams 与相关资源

## [2026-04-04] package | Initial skill pack

- 整理并打包专题相关 skill
- 生成分享版 bundle

## [2026-04-05] ingest | Karpathy gist `llm-wiki`

- 导入 Andrej 最新 gist：[2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)
- 将其作为本专题的第二条核心来源

## [2026-04-05] review | Compare gist against local implementation

- 对照新版 gist 和当前本地实现
- 识别出主要差异：
  - `schema` 未被提升为一等层
  - `log.md` 缺失
  - page types 过于 concept-only
  - citations 规范不足
  - 搜索工具层未落地
  - `raw/assets/` 工作流未落地

## [2026-04-05] refresh | Align local workflow with latest gist

- 更新 [AGENTS.md](<repo-root>/AGENTS.md) 与相关主 skill
- 新增 `wiki/log.md`
- 重写 `wiki/index.md` 和 `wiki/sources.md`
- 新增 schema / citations / page types / git version layer / roles 等 concept 页
- 新增 `entities/`、`comparisons/`、`syntheses/` 目录和样板页

## [2026-04-05] review | Convert remaining alignment gaps into open questions

- 将“和 Andrej 最新 gist 是否真正贴合”的剩余差距改写为可验证的开放问题
- 重点收敛到：
  - `refresh-topic-wiki` 的真实多页联动是否稳定
  - `answer-from-wiki` 的 concept-first + citations 是否能长期成立
  - `raw/assets/` 工作流是否值得保留为默认路径
  - 最小 `wiki-search` 是否足够，还是应尽快升级
  - `output-topic` 的回写机制是否真的让知识库 compounding
