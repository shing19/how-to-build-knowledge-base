---
type: concept
topic: how-to-build-knowledge-base
status: draft
tags:
  - knowledge-base
  - workflow
  - agent
  - concept
---

# Agent-Native Wiki Workflow

## 定义

`Agent-Native Wiki Workflow` 指的是：把知识库维护拆成稳定环节，并让 agent 在每个环节承担明确职责。

本仓库当前收敛成 5 个主环节：

1. `create-topic`
2. `ingest-topic-source`
3. `refresh-topic-wiki`
4. `answer-from-wiki`
5. `output-topic`

## 为什么叫 agent-native

因为这里不是“人写 wiki，agent 偶尔帮一下”，而是：

- 人定主题和判断方向
- agent 负责抓取、编译、更新、回答和输出
- 知识结构默认由 agent 长期维护

## 这条流程在做什么

### 1. 定专题

建立稳定目录和最小骨架，让主题成为一个长期对象，而不是一堆散文件。

### 2. 资料入库

把外部材料统一沉淀到 `raw/`，必要时配套 `raw/assets/`，作为后续一切知识编译的证据基础。

### 3. 刷新 Wiki

从 `raw/` 中更新：

- `sources.md`
- `index.md`
- `log.md`
- `concepts/*.md`
- 以及其他 page types

### 4. 互动问答

优先根据 `wiki/` 回答问题，并带上 citations；当当前 coverage 不足时，再暴露缺口，驱动下一轮补充。

### 5. 生成成品

把 `wiki/` 编译成面向读者的页面、报告、演示和图示，并在必要时回写。

## 原文和本页的关系

Andrej 原文没有给出这 5 个主 skill 的名字，也没有明确画出完整工作流。  
但旧推文和新版 gist 一起已经给出骨架：

- data ingest
- compiled wiki
- Q&A
- output
- linting
- extra tools

本页是把这条骨架压缩成可执行、可协作、适合当前仓库的主流程。

## 相关概念

- [[wiki/concepts/llm-knowledge-bases]]
- [[wiki/concepts/raw-vs-wiki-vs-output]]
- [[wiki/concepts/schema-layer]]
- [[wiki/concepts/health-checks]]
- [[wiki/concepts/citations-and-provenance]]

## 证据来源

- [2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_tweet-by-karpathy-thu-apr-02-204221-0000-2026.md)
- [2026-04-04_llm-wiki.md](<repo-root>/topics/how-to-build-knowledge-base/raw/2026-04-04_llm-wiki.md)

## 限制与争议

- 这条流程是当前仓库的工程化整理，不是原文逐字定义
- 未来仍可能继续把部分环节拆成更细的工具和规则
