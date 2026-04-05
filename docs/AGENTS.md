## 目标

这个仓库是一个以 Obsidian 为主要前端的知识库。

- `raw/` 放原始资料
- `wiki/` 放由 agent 编译维护的知识页
- `output/` 放基于 `wiki/` 产出的总结、演示、图表、脚本结果等
- `output/` 下按形式或平台继续分层，例如 `html/`、`slides/`、`wechat/`、`xhs/`
- `schema` 是控制层，由 `AGENTS.md` 和相关 `SKILL.md` 共同承担；它定义目录规范、页面类型、问答方式和维护工作流


## Schema

这套知识库不只有 `raw/` 和 `wiki/`。

还需要一层明确的 `schema`，用来告诉 agent：

- 这个专题的页面类型是什么
- ingest、refresh、answer、output 分别怎么做
- 哪些内容应进入 `wiki/`
- 回答时如何引用和区分证据边界

在当前仓库中，`schema` 主要体现在：

- `AGENTS.md`
- 各主 skill 的 `SKILL.md`
- 与专题强相关的固定页面约定

`schema` 不是附属说明，而是 agent 能否稳定维护 wiki 的关键配置层。


## 主流程

这个仓库的专题工作流按固定环节推进。

高层只关心“当前在哪个环节、应调用哪个主 skill”：

1. 定专题
   - 主 skill：`create-topic`
2. 资料入库
   - 主 skill：`ingest-topic-source`
3. 刷新 Wiki
   - 主 skill：`refresh-topic-wiki`
4. 问答
   - 主 skill：`answer-from-wiki`
5. 生成成品
   - 主 skill：`output-topic`

不要在高层流程里继续展开子 skill。
每个主 skill 内部可以再根据需要调用更具体的能力，例如网页读取、PDF 转 markdown、图表生成、页面 QA 等。
这些细节应写在对应 skill 的 `SKILL.md` 中，而不是重复堆在 `AGENTS.md` 里。


## 新建专题

在 `knowledge/topics/` 下新建 `<slug>/`

- `<slug>` 必须使用英文 / ASCII slug，推荐只用小写字母、数字和连字符
- 不要使用中文目录名作为 topic slug

`topics/<slug>/`
- `image/`
- `raw/`
- `raw/assets/`
- `wiki/`
- `wiki/concepts/`
- `wiki/entities/`
- `wiki/comparisons/`
- `wiki/syntheses/`
- `output/`
- `output/<format-or-platform>/`


## 添加知识

“资料入库” 这一层的目标是：把外部材料稳定写进该专题的 `raw/`。

默认由 `ingest-topic-source` 负责。
它内部可以按材料类型再调用 DeepReader、PDF 转 markdown 或其他读取能力。

默认优先一条一条 ingest，并保持人在环。
如果源材料包含重要图片、图表或附件，应优先落到：

- `raw/`
- `raw/assets/`

优先使用以下方式之一指定目标位置：

- `topic_slug="<slug>"`
- `save_dir="/absolute/path/to/topics/<slug>/raw"`

不要把专题资料默认写入通用 inbox，除非用户明确要求。


## 编译 Wiki

“刷新 Wiki” 这一层的目标是：把 `raw/` 增量编译成 `wiki/`。

默认由 `refresh-topic-wiki` 负责。
它内部可以再做来源索引整理、摘要页更新、概念页生成、问题清单更新、时间日志维护、回链维护和必要的健康检查。

当一个专题已有原始资料后，agent 应逐步把 `raw/` 编译成 `wiki/`。

每个专题至少维护以下页面：

- `wiki/index.md`
- `wiki/log.md`
- `wiki/sources.md`
- `wiki/open-questions.md`
- `wiki/concepts/<concept-slug>.md`

如有需要，可额外维护：

- `wiki/backlinks.md`
- `wiki/timeline.md`
- `wiki/people.md`
- `wiki/methods.md`
- `wiki/entities/<entity-slug>.md`
- `wiki/comparisons/<comparison-slug>.md`
- `wiki/syntheses/<synthesis-slug>.md`

`index.md` 是内容导向的总目录。  
`log.md` 是时间导向的 append-only 记录。

不要把 `wiki/` 只做成 concept 页集合。
当专题变大后，应允许 agent 维护：

- entity pages
- comparison pages
- synthesis pages
- overview pages


## 问答

“问答” 这一层的目标是：优先基于 `wiki/` 的 concept 层回答问题，而不是直接对 `raw/` 做无结构回答。

默认由 `answer-from-wiki` 负责。

问答时默认阅读顺序：

1. `wiki/index.md`
2. 相关 `wiki/concepts/*.md`
3. `wiki/sources.md`
4. 必要时回看 `raw/`

### 问答引用规范

回答时必须尽量显式区分三类内容：

- `raw 中明确写过的`
- `wiki 总结出的`
- `Agent 自己推断的`

并且应尽量附上 citations。

最低要求：

- 关键结论至少引用相关 concept 页
- 关键事实、引用句、争议点应回指相关 `raw/` 文件
- 如果只是推断，不能伪装成 citation 已支撑的事实

如果当前 concept 覆盖不足，不能假装已经有答案。
应明确说明：

- 哪部分可以基于现有 concept 回答
- 哪部分仍缺 concept 或 raw 证据
- 下一步应补什么概念页或原始资料

默认原则：

- `wiki/` 是主交互层
- `raw/` 是证据回溯层
- 不要跳过 concept，直接把 raw 当成主要回答层
- 问答结果如果具有长期价值，应回写成 `wiki/` 页面或更新现有页面
- 当 `index.md` 已不足以快速定位时，可增加轻量搜索入口，例如 `wiki-search`


## 页面职责

`wiki/index.md`
- 专题入口页
- 内容导向的目录页
- 概述主题、核心概念、主要来源、页面分组、当前结论、开放问题、下一步

`wiki/log.md`
- 时间导向的 append-only 日志页
- 记录 ingest、refresh、Q&A、healthcheck、output 等重要动作
- 方便 agent 和人理解“最近发生了什么”

`wiki/sources.md`
- 来源索引
- 列出 `raw/` 中每份资料的标题、类型、摘要、用途

`wiki/open-questions.md`
- 记录未解问题、冲突点、缺失资料、建议后续抓取动作

`wiki/concepts/<concept-slug>.md`
- 单个概念页
- 解释定义、关键观点、相关概念、证据来源、限制与争议

`wiki/entities/<entity-slug>.md`
- 记录具体对象，例如工具、产品、人物、项目、协议

`wiki/comparisons/<comparison-slug>.md`
- 记录两个或多组对象之间的对比、差异、取舍

`wiki/syntheses/<synthesis-slug>.md`
- 记录跨多份来源或多类页面整理出的综合判断

`output/`
- 放面向任务的最终产物
- 优先按形式或平台建子目录，不要把所有产物直接平铺在 `output/` 根下
- 常见形式包括：`output/html/`、`output/slides/`、`output/report/`
- 常见平台包括：`output/wechat/`、`output/xhs/`
- 如果其中有长期有效的结论，应回填到 `wiki/`


## 生成成品

“生成成品” 这一层的目标是：基于 `wiki/` 产出面向读者或任务的交付物。

默认由 `output-topic` 负责。

它内部再根据输出形式调用具体 output skill。

当前常用承载包括：

- `write-topic-page`
- `slidev`

以后可以继续增加更多媒体形式，但共同原则不变：

- 输出应优先基于 `wiki/` 的 concept 层组织
- 输出不是直接改写 raw
- 如果输出里产生了长期有效结论，应考虑回填到 `wiki/`
- 如果输出本身就是高价值分析，也可以直接 filing 成 `wiki/syntheses/` 或相关页面

`write-topic-page` 适合 HTML / 长文档式页面。  
`slidev` 适合基于同一套 concept 做演示和 slides。


## Obsidian 适配

为了让 Obsidian 的 backlinks、graph 和搜索生效，`wiki/` 页面应优先遵守以下规则：

- 页面之间优先使用 wikilink，例如 `[[wiki/index]]`
- 概念页优先互相链接，例如 `[[wiki/concepts/llm-knowledge-bases]]`
- 引用来源时可直接链接到 `raw/` 文件
- 页面文件名使用稳定 slug，不要频繁改名
- 原始资料文件保留日期前缀
- 需要下载到本地的附件，优先进入 `raw/assets/`

推荐 frontmatter：

```yaml
---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - llm
---
```


## 命名约定

`topics/<slug>/`
- topic slug 使用稳定英文 slug
- 推荐格式：`self-media-breakthrough`

`raw/`
- 使用日期前缀
- 示例：`2026-04-03-karpathy-llm-knowledge-bases.md`

`wiki/concepts/`
- 使用稳定英文 slug
- 示例：`llm-knowledge-bases.md`

`wiki/`
- 固定页面名优先
- 示例：`index.md`、`sources.md`、`open-questions.md`


## 工作原则

- 原始资料尽量不手工改写，主要放在 `raw/`
- agent 应尽量把总结、归类、链接、问题整理写入 `wiki/`
- 长期知识写进 `wiki/`，一次性交付写进 `output/`
- 优先做增量更新，不要每次全量重写整个专题
- 人主要负责：选题、找资料、判断方向、提出问题
- agent 主要负责：总结、归档、交叉引用、更新页面、生成输出
- 这个仓库天然也是一个 markdown git repo，git 就是知识库的版本层
