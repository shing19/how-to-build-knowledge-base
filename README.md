# How To Build Knowledge Base

一个关于 `Agent Native` 本地知识库的样例仓库。

这个仓库展示了一种工作方式：

- 把原始资料沉淀到 `raw/`
- 让 Agent 持续把资料编译成 `wiki/`
- 基于 `wiki/` 做问答、总结和输出
- 再把高价值结果回写，形成持续生长的知识系统

## 仓库结构

```text
docs/
  AGENTS.md
skills/
  ...
tools/
  wiki-search.sh
topic/
  how-to-build-knowledge-base/
    raw/
    wiki/
    output/
```

## 推荐阅读顺序

1. 从专题入口开始：
   - [topic/how-to-build-knowledge-base/wiki/index.md](./topic/how-to-build-knowledge-base/wiki/index.md)
2. 再看来源与问题：
   - [topic/how-to-build-knowledge-base/wiki/sources.md](./topic/how-to-build-knowledge-base/wiki/sources.md)
   - [topic/how-to-build-knowledge-base/wiki/open-questions.md](./topic/how-to-build-knowledge-base/wiki/open-questions.md)
3. 再看面向读者的输出页：
   - [topic/how-to-build-knowledge-base/output/html/knowledge-base-playbook.html](./topic/how-to-build-knowledge-base/output/html/knowledge-base-playbook.html)
   - [topic/how-to-build-knowledge-base/output/html/agent-native-knowledge-base-guide.html](./topic/how-to-build-knowledge-base/output/html/agent-native-knowledge-base-guide.html)
4. 最后看规则和技能：
   - [docs/AGENTS.md](./docs/AGENTS.md)
   - [skills/create-topic/SKILL.md](./skills/create-topic/SKILL.md)
   - [skills/ingest-topic-source/SKILL.md](./skills/ingest-topic-source/SKILL.md)
   - [skills/refresh-topic-wiki/SKILL.md](./skills/refresh-topic-wiki/SKILL.md)
   - [skills/answer-from-wiki/SKILL.md](./skills/answer-from-wiki/SKILL.md)
   - [skills/output-topic/SKILL.md](./skills/output-topic/SKILL.md)

## 主流程

```text
create-topic
  -> ingest-topic-source
  -> refresh-topic-wiki
  -> answer-from-wiki
  -> output-topic
```

## 这个仓库适合拿来做什么

- 作为本地知识库方法的结构化样例
- 参考 `raw / wiki / output` 的分层方式
- 参考 Agent 工作流和 skill 设计
- 作为你自己主题型知识库的起点
