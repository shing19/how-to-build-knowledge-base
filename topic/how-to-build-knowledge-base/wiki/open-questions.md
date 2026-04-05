---
type: open_questions
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - open-questions
---

# Open Questions

## 已经收敛的事项

基于新版 gist，这个专题已经把下面几件事从“缺口”升级成了“明确规则”：

- `schema` 是一等层
- `index.md` 和 `log.md` 应同时存在
- 问答需要 citations
- wiki 页面类型不应只停留在 concept
- `raw/assets/` 应作为图片与附件的推荐落点

下面保留的是仍未完全实现或仍需继续验证的问题。

## 当前最重要的开放问题

### 1. `schema` 是否还需要 topic-local 文件

- 问题：除了仓库级 `AGENTS.md` 和 `SKILL.md`，是否还需要每个 topic 自己的 schema 文件
- 为什么重要：topic 差异变大后，全局 schema 可能不够细
- 当前已有证据：新版 gist 明确把 schema 当作关键配置层
- 缺什么：topic-local schema 的边界和模板
- 相关概念：
  - [[wiki/concepts/schema-layer]]

### 2. 什么时候接入实际搜索工具

- 问题：当前只靠 `index.md` 和人工浏览还能工作，但什么时候该接入最小搜索工具，什么时候升级到 `qmd`
- 为什么重要：这决定工具链复杂度
- 当前已有证据：新版 gist 明确区分了小规模 `index.md` 与增长后的搜索需求
- 缺什么：规模阈值、工具选型、使用路径
- 相关概念：
  - [[wiki/concepts/search-and-cli-tools]]
  - [qmd.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/entities/qmd.md)

### 3. 图片与附件如何真正进入 `raw/assets/`

- 问题：规则已经补上，但实际 ingest 还没有下载图片到本地、重写引用
- 为什么重要：这决定多媒体信息能否真正进入 agent 可读上下文
- 当前已有证据：新版 gist 给出了 Obsidian Web Clipper + 下载附件的工作流
- 缺什么：可执行的下载与重写流程
- 相关概念：
  - [[wiki/concepts/media-organization]]
  - [[wiki/concepts/ingest-for-nonstandard-media]]

### 4. 非 concept 页面应该何时自动生成

- 问题：entity / comparison / synthesis 页现在已经有结构，但何时自动新增、何时只靠人工触发
- 为什么重要：自动过度会制造噪音，自动不足又会丢失高价值结构
- 当前已有证据：新版 gist 明确这些 page types 存在
- 缺什么：触发条件和阈值
- 相关概念：
  - [[wiki/concepts/wiki-page-types]]

### 5. citations 应如何被真正强制执行

- 问题：现在规则和 skill 已经要求 citations，但还没有 healthcheck 或模板保证每次回答都稳定遵守
- 为什么重要：这是防幻觉和可回溯性的核心
- 当前已有证据：新版 gist 明确说 query answers with citations
- 缺什么：回答模板、lint 规则、检查脚本
- 相关概念：
  - [[wiki/concepts/citations-and-provenance]]
  - [[wiki/concepts/evidence-boundaries]]

### 6. 哪些 output 应该回写成 wiki 页面

- 问题：不是所有 output 都适合回写；但高价值 output 如果不回写，就会丢失
- 为什么重要：这决定知识库是否真的“compounding”
- 当前已有证据：新版 gist 明确说好答案应该 filed back into the wiki
- 缺什么：回写门槛与默认落点
- 相关概念：
  - [[wiki/concepts/output-artifacts]]
  - [[wiki/concepts/wiki-page-types]]

## 与 Andrej 最新 gist 的贴合度，哪些还需要实践验证

### 7. `refresh-topic-wiki` 是否真的能稳定扮演新版 gist 里的 ingest/refresh 中枢

- 问题：虽然规则已经要求它联动更新 `sources.md`、`index.md`、`log.md`、concepts 和其他 page types，但真实多来源使用时是否仍然稳定
- 为什么重要：如果这一步在真实使用里做不到，多页联动就还只是文档规范，不是可依赖工作流
- 当前已有证据：新版 gist 明确说一条 source 可能触达 10-15 个 wiki 页面；本地 skill 也已经按这个方向改写
- 缺什么：连续多轮 ingest / refresh 的真实样本与验收标准
- 相关概念：
  - [[wiki/concepts/agent-native-wiki-workflow]]
  - [[wiki/concepts/compiled-wiki]]

### 8. `answer-from-wiki` 是否真的能长期保持 concept-first 且 citation-aware

- 问题：现在规则要求先读 `wiki/` 再回看 `raw/`，并且回答要附 citations，但真实高频问答下是否还能稳定做到
- 为什么重要：这是“against wiki 回答”是否成立的核心验证点
- 当前已有证据：新版 gist 明确说 query should go against wiki and return answers with citations；本地规则和 skill 已经补齐
- 缺什么：连续问答样本、失败案例、lint 或 QA 约束
- 相关概念：
  - [[wiki/concepts/q-and-a-over-wiki]]
  - [[wiki/concepts/citations-and-provenance]]
  - [[wiki/concepts/evidence-boundaries]]

### 9. `raw/assets/` 的图片与附件工作流是否真的值得保留为默认路径

- 问题：目录和规则已经有了，但实际抓图、重写引用、再让 agent 读取图片的摩擦是否足够低
- 为什么重要：如果真实操作成本太高，这层可能只会停留在纸面设计
- 当前已有证据：新版 gist 推荐 `raw/assets/`；我们也已经把它纳入结构
- 缺什么：几篇真实图文 source 的完整 ingest 实验
- 相关概念：
  - [[wiki/concepts/media-organization]]
  - [[wiki/concepts/ingest-for-nonstandard-media]]

### 10. 最小 `wiki-search` 是否足够，还是会很快逼近 `qmd`

- 问题：当前本地已经有最小搜索入口，但它是否能支撑真实专题增长，还是很快就需要更强的搜索
- 为什么重要：这决定工具层要不要提前升级
- 当前已有证据：新版 gist 明确说小规模靠 `index.md`，增长后再上更强搜索
- 缺什么：更大体量 topic 的检索体验样本
- 相关概念：
  - [[wiki/concepts/search-and-cli-tools]]
  - [qmd.md](<repo-root>/topics/how-to-build-knowledge-base/wiki/entities/qmd.md)

### 11. `output-topic` 的回写机制是否真的会让知识库 compounding

- 问题：我们已经有 output 层和回写原则，但真实使用中，哪些输出会回写、回写后是否真的提升 wiki 质量，还没有验证
- 为什么重要：这是新版 gist 里 “good answers can be filed back into the wiki” 的落地检验
- 当前已有证据：规则和页面结构已经支持 `output -> wiki`
- 缺什么：几轮真实 output 与回写后的对照样本
- 相关概念：
  - [[wiki/concepts/output-artifacts]]
  - [[wiki/concepts/wiki-page-types]]

## 当前判断

现在剩下的未解问题，大多已经不是“概念缺失”，而是“实现深度不够”：

- 还缺工具层实现
- 还缺图片 ingest 实现
- 还缺 citations enforcement
- 还缺 output writeback 规则
- 还缺一轮真实持续使用，来验证当前实现是否真的贴合新版 gist

## 下一步建议

1. 给 `answer-from-wiki` 增加更固定的 citation 模板
2. 做一个最小 `wiki-search` 工具入口
3. 再决定是否直接实现 `raw/assets/` 下载和引用重写
4. 选 1 到 2 类 output，试一次真正的“回写到 wiki”
5. 用 2 到 3 条新来源实际跑一轮 ingest -> refresh -> answer -> output，检验当前规则是否真的成立
