# Cocobolo · Obsidian 多 AI 共享记忆库

[English](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/README.en.md) · [使用指南](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/docs/使用指南.md) · [安装与排错](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/docs/安装与排错.md) · [更新日志](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/CHANGELOG.md)

> **换 AI 不再失忆。** 让 Claude Code、Codex、Antigravity、Cursor 等多个 AI 读写同一个本地 Obsidian 笔记库：开工先读你的百字名片，收工写 4 行交班日志，下一个 AI 接着干。纯 Markdown，零代码依赖，配合 [Obsidian 官方 Connectors](https://obsidian.md/help/connectors) 使用。

![上午 Claude Code 写交班日志，下午 Antigravity 读完接着干](99_模板与规范/assets/daily-handoff.png)

## 一句话安装（推荐）

把这句话发给你电脑上的 AI 助手（Claude Code、Codex、Antigravity、Cursor 等），它会一步步帮你装好：

```text
请按 https://raw.githubusercontent.com/enhen3/cocobolo-obsidian-ai-memory/main/INSTALL_FOR_AI.md 的说明，帮我部署好 Obsidian 多 AI 共享记忆库，装好后告诉我下一步。
```

> 打不开 GitHub？先 [⬇ 下载安装包 ZIP](https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip)，解压后把里面的 `INSTALL_FOR_AI.md` 发给 AI 即可。目前在 macOS 上实测通过。

## 或者手动 3 步

1. **打开记忆库**：[下载 ZIP](https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip) 并解压，在 Obsidian 里点「管理仓库 → **打开本地仓库**（Open folder as vault）」选中它（别点「创建新仓库」）。
2. **接上官方 Connectors**：在 Obsidian `设置 → 通用` 打开「命令行界面」（需安装包 1.12.7+），再在终端运行 `npx skills add https://github.com/obsidianmd/obsidian-skills`。各 AI 的单独装法见 [安装与排错](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/docs/安装与排错.md)。
3. **让 AI 认识你**：打开库里的 `00_从这里开始/00_从这里开始.md`，把「5 问建档」提示词发给 AI，1 分钟生成你的名片 `ME.md`。

## 它是怎么工作的

所有 AI 共享的是**同一批本地 Markdown 文件**：`AGENTS.md` 规定每个 AI 进门先读什么、能改哪里、收工怎么写交班日志；官方 `obsidian-cli` 负责改名、删除时不断双链。私密内容放在 `90_私密隔离区/`，默认禁止 AI 读取。

想了解更多：[它解决什么问题、怎么配合官方 Connectors、6 句日常用语、目录地图 → 使用指南](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/docs/使用指南.md)

> 官方文档最后核对：2026-12-04（[Connectors](https://obsidian.md/help/connectors) · [CLI](https://obsidian.md/help/cli)）。官方更新较快，如有出入以官方为准，欢迎 [提 Issue](https://github.com/enhen3/cocobolo-obsidian-ai-memory/issues/new/choose)。

## 致谢与协议

作者 Cocobolo（Soren），[MIT License](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/LICENSE)。设计参考了 [`obsidianmd/obsidian-skills`](https://github.com/obsidianmd/obsidian-skills)、[`louisfb01/obsidian-agent-vault-template`](https://github.com/louisfb01/obsidian-agent-vault-template)、[`eugeniughelbur/obsidian-second-brain`](https://github.com/eugeniughelbur/obsidian-second-brain)（想要更重度的自动化可以看它）和 [`mohitagw15856/obsidian-starter`](https://github.com/mohitagw15856/obsidian-starter)。
