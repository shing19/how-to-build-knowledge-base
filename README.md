# How To Build Knowledge Base

这是当前专题 `how-to-build-knowledge-base` 的干净发布版，适合：

- 发布到 GitHub 作为样例仓库内容
- 打包成附件上传到社交媒体
- 作为本地知识库方法的最小参考模板

## 这份 release 包含什么

- `topic/how-to-build-knowledge-base/`
  - 当前专题的 `raw/`、`wiki/`、`output/`
- `docs/AGENTS.md`
  - repo 级规则与工作流约束
- `skills/`
  - 维护这类专题用到的主 skill 和子 skill
- `tools/wiki-search.sh`
  - 最小本地搜索工具

## 推荐阅读顺序

1. 看专题总入口：
   - [wiki/index.md](./topic/how-to-build-knowledge-base/wiki/index.md)
2. 看来源索引和当前问题：
   - [wiki/sources.md](./topic/how-to-build-knowledge-base/wiki/sources.md)
   - [wiki/open-questions.md](./topic/how-to-build-knowledge-base/wiki/open-questions.md)
3. 看面向读者的说明页：
   - [knowledge-base-playbook.html](./topic/how-to-build-knowledge-base/output/html/knowledge-base-playbook.html)
   - [agent-native-knowledge-base-guide.html](./topic/how-to-build-knowledge-base/output/html/agent-native-knowledge-base-guide.html)
4. 看规则和技能：
   - [AGENTS.md](./docs/AGENTS.md)
   - [create-topic](./skills/create-topic/SKILL.md)
   - [ingest-topic-source](./skills/ingest-topic-source/SKILL.md)
   - [refresh-topic-wiki](./skills/refresh-topic-wiki/SKILL.md)
   - [answer-from-wiki](./skills/answer-from-wiki/SKILL.md)
   - [output-topic](./skills/output-topic/SKILL.md)

## 主流程

```text
create-topic
  -> ingest-topic-source
  -> refresh-topic-wiki
  -> answer-from-wiki
  -> output-topic
```

## 当前对 Andrej 最新 gist 的贴合度

这份 release 已经对齐了这些核心点：

- `raw / wiki / schema` 的分层
- `index.md` 与 `log.md` 的分工
- concept 之外的 `entities / comparisons / syntheses`
- `answer-from-wiki` 的 citation-aware 规则
- 最小 `wiki-search` 工具面
- `raw/assets/` 作为附件与图片的推荐落点

仍然保留为开放问题、等待真实使用继续验证的点在：

- `raw/assets/` 的真实抓图与引用重写是否低摩擦
- `answer-from-wiki` 是否能长期稳定做到 concept-first + citations
- `refresh-topic-wiki` 是否能在多来源下稳定联动多页更新
- `output-topic` 的回写是否真的会让知识库 compounding
- 最小 `wiki-search` 是否足够，还是很快会逼近 `qmd`

## 脱敏说明

这份 release 做了分享处理：

- 去掉了本机绝对路径
- 去掉了用户名与本地环境路径
- 将仓库根路径替换为 `<repo-root>`
- 将 agent 环境路径替换为 `<agent-home>`

说明：

- `topic/` 内部保留了 Obsidian 风格的 wikilink
- 一些原本依赖本地文件系统的绝对链接，已替换为占位路径
- 因此这份包最适合用作“结构化参考样例”和下载后的本地浏览包
