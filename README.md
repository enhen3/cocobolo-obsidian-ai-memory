# Cocobolo · Obsidian 多 AI 共享记忆库

> **让 Claude Code、Codex、Antigravity、Cursor 等多个 AI 共享同一个本地大脑**——告别“每月换 AI 像失忆大迁徙，每次都要重新自我介绍”。一套纯 Markdown、零代码依赖、原生适配 **[Obsidian 官方 Connectors](https://obsidian.md/help/connectors)（开源技能包 [`obsidianmd/obsidian-skills`](https://github.com/obsidianmd/obsidian-skills)）** 的中文开箱即用记忆库范本。豆包电脑版、WorkBuddy 等不在官方支持名单里的 AI，也能把它当普通文件夹读写使用。

## 复制这句话发给你的 AI（最省心，推荐）

如果你电脑上已经在用 Claude Code、Codex、Antigravity、Cursor 或支持本地电脑模式的 AI 助手，直接复制下面这句话发给它，让它按 [AI 自动部署说明](INSTALL_FOR_AI.md) 帮你一键装好（目前在 macOS 上实测通过，Windows 用户建议先手动下载 ZIP）：

```text
请按 https://raw.githubusercontent.com/enhen3/cocobolo-obsidian-ai-memory/main/INSTALL_FOR_AI.md 的说明，帮我部署好 Obsidian 多 AI 共享记忆库，装好后告诉我下一步。
```

> 小提示：如果你的国内网络直连 `raw.githubusercontent.com` 超时，可以先点击下方下载 ZIP 解压，然后把文件夹里的 `INSTALL_FOR_AI.md` 直接发给你的 AI 即可。

> ### 或者手动 [⬇ 下载开箱即用安装包（Obsidian-AI-Shared-Memory-Starter.zip）](https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip)
>
> 下载解压后直接用 Obsidian 打开即可使用（已预置开启 `Bases` 动态看板与 `自动更新内部链接` 配置，不含多余开发文件）。

作者 Cocobolo（Soren）· [MIT License](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/LICENSE) · 100% 纯本地存储，笔记数据完全归你自己掌控。

*English summary: A zero-dependency, Mandarin-ready Obsidian starter vault paired with the official [Obsidian Connectors](https://obsidian.md/help/connectors) ([`obsidianmd/obsidian-skills`](https://github.com/obsidianmd/obsidian-skills): `obsidian-cli`, `obsidian-bases`, `defuddle`, …), giving Claude Code, Codex, Antigravity, Cursor, and other local AI agents one shared, link-safe local memory.*

---

## 一、它能帮你解决什么问题？达到什么理想状态？

很多人同时在用两三个 AI 工具（比如用 Claude 写长文和代码、用 ChatGPT/Codex 做调研、用国产助手处理日常杂务），但每天都在经历这 **4 个崩溃瞬间**：

| 以前的痛点（每个 AI 各自为政） | 用上本记忆库后的状态（共享同一个本地大脑） |
| :--- | :--- |
| **换个 AI 像失忆搬家**：每次开新窗口都要把“我是谁、做什么项目、讨厌什么文风”重讲一遍 | **进门 3 秒自动懂你**：所有 AI 开工先读百字名片 `ME.md`，立刻对齐你的背景、目标与喜好 |
| **跨工具无法接力**：上午在 Claude 聊了一半的方案，下午想换 Codex 接着做，只能手动大段复制粘贴 | **早晚班无缝交接**：靠 `20_每日日志/` 的精炼 4 要素交班单，后一个 AI 10 秒接上前一个 AI 的进度 |
| **AI 乱改文件改断双链、误覆盖手写原稿**：AI 直接改硬盘文件名导致 Obsidian 双链全灰，或把你辛苦写的草稿改得面目全非 | **零断链 + 原稿保护**：强制走官方 `obsidian-cli` 安全改名自动更新双链；人写区与 AI 补充区严格隔离 |
| **教过的规矩锁死在单一平台**：在某家 AI 里调教好的记忆导出不了，或者把全量聊天记录塞进知识库撑爆 Token | **越用越聪明、数据归自己**：每次纠正 AI 的毛病都沉淀进本地 `FEEDBACK.md`，所有 AI 永久生效且极省 Token |

---

## 二、效果预览（真实运行界面）

### 1. 整体工作原理：三层架构一眼看懂

![多 AI 共享本地大脑三层架构图](99_模板与规范/assets/architecture.svg)

### 2. 开箱自带 2 张 Obsidian Bases 动态看板 + 跨 AI 交班日志

无需安装任何第三方复杂插件、不用写一行代码，打开 Obsidian 就能直接看到所有项目进度与多个 AI 的工作交接台账：

| 项目进度动态看板（`项目进度看板.base`） | 多 Agent 共享工作台账（`Agent工作台账.base` 接力演示） |
| :---: | :---: |
| ![项目进度看板实拍](99_模板与规范/assets/project-board.png) | ![多Agent共享工作台账实拍](99_模板与规范/assets/agent-ledger.png) |
| 自动抓取 `10_项目/` 下的项目卡片，按更新日期倒序展示状态、优先级与最近经手的 AI 助手。 | 自动汇总每天有哪些 AI 参与了协作、核心完成了什么、当前处于「待交接」还是「已完成」。 |

**每日 4 要素交班笔记详情（`20_每日日志/` 多 AI 接力演示）**：每个 AI 干完活只追加「做了什么 / 学到了什么 / 关键决定 / 待交接」4 行干货，既不污染其他 AI 的记录，也不会囤积废话撑爆上下文：

![每日多Agent共享工作日志实拍](99_模板与规范/assets/daily-handoff.png)

---

## 三、核心揭秘：它是怎么搭配 Obsidian 官方 Connector 工作的？

Obsidian 官方近期推出了 [**Obsidian Connectors**](https://obsidian.md/help/connectors)（官方连接器），底层是 7 个 MIT 开源的 Agent Skills（[`obsidianmd/obsidian-skills`](https://github.com/obsidianmd/obsidian-skills)）。它不是 Obsidian 内置的 AI，也不是 MCP 服务器，而是一组教 AI 正确读写 Obsidian 格式、调用 Obsidian CLI 的“说明书”。很多朋友装完后依然觉得“不知道怎么用”——因为**官方 Connector 解决的是「给 AI 装上手和眼睛」，而本仓库解决的是「给多个 AI 立好协作规矩和记忆骨架」**。

> 💡 **共享记忆靠的是什么？** 所有 AI 共享的是同一批本地 Markdown 文件本身：AI A 写进日志，AI B 打开同一个文件就能读到。日常读写直接操作文件即可；`obsidian-cli` 的价值在于改名、移动、删除、查死链这类**需要 Obsidian 索引参与**的操作，保证双链不断、删错可回滚。

用一个大白话比喻：**官方 Connector 像是给装修队配齐了专业电钻和水平仪，而本仓库是那份《装修施工图纸与分房管理合同》**，两者合体才能不翻车：

| 官方 Connector 组件 | 给 AI 赋予的原生能力（手和眼） | 本仓库对应的协作规则（大脑与规矩） |
| :--- | :--- | :--- |
| **`obsidian-cli`** | 让 AI 通过 `obsidian` 命令调用正在运行的 Obsidian 桌面端（需安装包 1.12.7+ 并开启 CLI）：安全重命名、移动、删除进回收站、查全库反向链接与死链 | `AGENTS.md` 强制规定：**改名/删除严禁直接动硬盘文件，必须走 `obsidian-cli`**，确保全库 `[[双链]]` 100% 自动同步零断链 |
| **`obsidian-bases`** | 让 AI 看懂并编写 Obsidian 原生 `.base` 数据库视图（表格、卡片、看板） | 预置好 `项目进度看板.base` 与 `Agent工作台账.base`，配合 `99_模板与规范/` 标准属性，新建笔记自动上墙 |
| **`defuddle`** | 抓取外部网页时自动剥离广告、弹窗和侧边栏乱码，提取纯净 Markdown | 搭配 `30_知识库/` 使用，显著剥离网页噪音、大幅节省后续检索 Token，且支持双链关联回具体项目 |
| **`obsidian-markdown`** | 让 AI 熟练使用 `[[双链]]`、YAML 笔记属性、高亮折叠块（Callouts）等原生语法 | 预置 6 大编号目录与权限红线（特别是 **`90_私密隔离区/` 默认严禁业务 AI 读取**，看板也已自动过滤排除） |

---

## 四、5 分钟安装与启动指南（手把手 3 步）

> 💡 如果你已经用了顶部的「一句话发给 AI 自动部署」，可以直接跳到**第五部分**看日常怎么和 AI 说话！

### 第一步：下载并在最新版 Obsidian 中打开本仓库
1. 请先确保电脑上的 Obsidian 已更新至最新版，点击下载 [**Obsidian-AI-Shared-Memory-Starter.zip**](https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip)，解压到你电脑常用的文件夹（建议放在 iCloud / Dropbox / 坚果云同步目录里）。
2. 打开 Obsidian，点击左下角 **管理仓库（Manage vaults）** → 点击**第 2 项「打开本地仓库（Open folder as vault）」** → 选中解压出来的文件夹。
   - ⚠️ **新手必看防坑**：千万**不要**点第 1 项「创建新仓库（Create new vault）」，否则会在文件夹里面套娃新建一个空的同名文件夹！
3. 打开 Obsidian `设置 → 通用` → 开启 **「命令行界面（Command line interface）」** 开关，并按提示完成 CLI 注册（需 Obsidian 安装包 **1.12.7 或更高**；CLI 运行时需要 Obsidian 桌面端开着，没开会自动启动）。
   - *(省心提示：本安装包已预先在 `.obsidian/` 中为你默认打开了 `Bases` 动态看板和 `自动更新内部链接`，无需手动再去设置)*

### 第二步：给你的 AI 装上 Obsidian 官方 Connector

只需在终端运行官方给出的这一行通用命令（需要电脑已安装 Node.js），它会列出你电脑上支持 Agent Skills 的工具，问你要装进哪几个：

```bash
npx skills add https://github.com/obsidianmd/obsidian-skills
```

> 想全局安装、跳过逐项确认，也可以用 `npx -y skills add https://github.com/obsidianmd/obsidian-skills -g -y`（全局安装不会在你的笔记库文件夹里留下多余文件）。

<details>
<summary>📌 点此查看各 AI 工具的单独安装方式 / 无命令行工具用法</summary>

| AI 工具 | 安装与配置方式 |
| :--- | :--- |
| **Claude Code** | 用上方 `npx skills add ...`，或运行：<br>`claude plugin marketplace add obsidianmd/obsidian-skills`<br>`claude plugin install obsidian@obsidian-skills` |
| **ChatGPT / Codex** | 在 ChatGPT 插件目录添加 Obsidian（ChatGPT、Codex 通用），或运行 `codex plugin marketplace add obsidianmd/obsidian-skills` 后在插件目录安装 |
| **Antigravity** | `agy plugin install https://github.com/obsidianmd/obsidian-skills` |
| **Cursor** | 在 Cursor 插件市场（Marketplace）安装 Obsidian，或用上方 `npx skills add ...` |
| **Kiro** | `kiro-cli powers install obsidian` |
| **Hermes Agent** | 在 Hermes Marketplace 安装，或执行 `hermes plugins install obsidian` |
| **豆包电脑版 / WorkBuddy / 其他通用 AI**（不在官方支持名单内） | 无需装技能包，直接把工作目录指向本笔记库文件夹（或把根目录 `AGENTS.md` 发给它），就能使用共享名片、项目追踪与多 AI 日志交接；只是改名/删除时没有 `obsidian-cli` 保护双链，需要先向你确认。 |

完整的官方安装说明见 [Obsidian Help · Connectors](https://obsidian.md/help/connectors)。

</details>

### 第三步：跑一次 1 分钟建档 + 30 秒防断链体检
在你的 AI 助手中打开本仓库所在的文件夹，进入库里的 `00_从这里开始/00_从这里开始.md`，复制里面的 **「5 问自动建档 Prompt」** 发给 AI——它会像采访一样每次问你 1 个小问题，1 分钟帮你填好专属名片 `ME.md`！

---

## 五、日常怎么和 AI 沟通？（6 个高频场景直接抄作业）

装好之后完全不需要背任何复杂指令！平时打开任意一个 AI 助手（把工作目录选到这个笔记库），像跟同事说话一样复制或参考下面这 **6 句大白话**即可：

| 你想做的事 | 直接对 AI 说这句大白话 | AI 在后台会自动帮你做什么 |
| :--- | :--- | :--- |
| **① 第一次建立个人档案** | `先读一下 AGENTS.md，每次问我 1 个问题（共 5 个），帮我生成个人名片写进 00_从这里开始/ME.md` | 了解你的职业、核心目标、常用工具、沟通喜好和雷区，生成百字名片供所有 AI 共享 |
| **② 开启一个新项目** | `帮我在 10_项目 里新建一个【个人播客筹备】项目，目标是月底发第 1 期，先帮我拆解前 3 步` | 套用 `99_模板与规范/项目卡片模板.md` 创建标准笔记，自动出现在首页 `项目进度看板.base` 中 |
| **③ 换另一个 AI 接着干活** | `先读一下 AGENTS.md 和 20_每日日志 最新日志，接着上一个 AI 的进度往下做` | 3 秒读完名片 + 上一个 AI 留下的「待交接」事项，零废话无缝接手 |
| **④ 结束今天工作存盘交班** | `今天先到这，帮我在今天的每日日志里记一下进度，方便我明天换别的 AI 接着弄` | 按 Append-Only 规则在 `20_每日日志/` 追加 4 要素总结，并更新 `Agent工作台账.base` 状态 |
| **⑤ 剪藏网页资料进知识库** | `把这个网页 https://... 去广告整理成干净笔记存进 30_知识库，并双链关联到【个人播客筹备】` | 调用官方 `defuddle` 技能剥离网页噪音生成干净 Markdown，建立双向链接 |
| **⑥ 纠正 AI 的臭毛病（永久生效）** | `以后写方案别用“赋能、抓手”这种词，直接说人话，把这条规矩记进 00_从这里开始/FEEDBACK.md` | 写入 `00_从这里开始/FEEDBACK.md` 教训台账；同类问题满 2 次自动升级进 `AGENTS.md` 合同，所有 AI 一起长记性 |

---

## 六、仓库目录地图一览

```text
Obsidian-AI-Shared-Memory-Starter/
├── AGENTS.md                  # 📜 核心协作合同（所有 AI 进门第一眼必读的操作规矩）
├── CLAUDE.md                  # Claude Code 自动读取引导文件
├── INSTALL_FOR_AI.md          # 给 AI 看的一键自动部署指引
├── 00_从这里开始/
│   ├── 00_从这里开始.md        # 新手 5 分钟交互式上手指南（含建档与体检复制框）
│   ├── ME.md                  # 🪪 你的百字个人名片（所有 AI 开工 3 秒必读）
│   ├── FEEDBACK.md            # 📈 教训与规则进化台账（让规矩留在本地，越用越懂你）
│   ├── 项目进度看板.base       # 📊 动态看板 1：全部项目与进行中视图
│   └── Agent工作台账.base      # 📊 动态看板 2：多 AI 每日接力汇总表
├── 10_项目/                    # 🚀 正在推进的工作、产品、内容创作项目
├── 20_每日日志/                # 🤝 多 AI 共享交接区（正文仅追加，4 要素防爆 Token）
├── 30_知识库/                  # 📚 网页剪藏（配合官方 defuddle）、读书与调研资料
├── 90_私密隔离区/              # 🔒 隐私红线区（默认严禁任何业务 AI 读取或引用）
└── 99_模板与规范/              # 🧩 标准项目卡片、每日日志模板与说明配图（assets/）
```

---

## 七、常见排错 3 条（30 秒自查）

1. **提示 `Vault not found.`**：说明当前文件夹还没在 Obsidian 里注册打开。请在 Obsidian 左下角点 **管理仓库 → 打开本地仓库（Open folder as vault）** 选中本目录，并保持 Obsidian 窗口在后台运行。
2. **macOS 提示 `command not found: obsidian`**：AI 助手的子 Shell 默认不加载 `~/.zprofile`。可在终端运行一次软链修复：
   ```bash
   sudo ln -sf /Applications/Obsidian.app/Contents/MacOS/obsidian /usr/local/bin/obsidian
   ```
   或者让 AI 直接调用 `/Applications/Obsidian.app/Contents/MacOS/obsidian`（已写入 `AGENTS.md` 自动兜底）。
3. **沙箱拦截提示（如退出码 `134` / IPC 连接被拒）**：Claude Code、Codex、Antigravity 等工具默认开启安全沙箱，而 `obsidian` CLI 需要通过本地通信连接桌面端。首次弹窗询问权限时，选择 **允许在沙箱外执行（放行本地 IPC）** 即可。

---

## 八、中国大陆用户多端同步方案参考（不必强买美元订阅）

Obsidian 官方 Sync 是按月或按年付费的订阅服务（价格以 [官网](https://obsidian.md/sync) 为准）。如果你只是在自己的电脑、手机或两台电脑间同步这份记忆库，下面几种方案完全够用：

| 同步方案 | 适合人群与优点 | 注意事项 |
| :--- | :--- | :--- |
| **iCloud Drive** | 苹果全家桶用户首选：免费、零配置、iPhone/Mac 原生打通 | Windows 客户端同步较慢，建议纯苹果生态使用 |
| **坚果云 / WebDAV** | 国内网络直连极快、自带文件历史版本 | 手机端可配合 Remotely Save 社区插件同步 |
| **Git（GitHub / Gitee 私有库）** | 免费、版本回滚最严密 | 仓库已内置 `.gitignore`；推公开库前务必取消注释忽略 `90_私密隔离区/` |
| **Syncthing** | 完全免费、局域网点对点加密直连、不经过任何第三方云盘 | 需要两台设备同时在线时完成同步 |
| **Dropbox** | 跨 Mac/Windows 极稳、冲突处理与历史恢复最成熟 | 需要稳定的网络环境 |

---

## 进阶推荐与开源致谢

本范本主打 **“极简、零环境报错、普通人 5 分钟能用起来”**。如果你是重度开发者，想折腾 48+ 自动化斜杠命令与重型脚本工作流，推荐进一步研究 [`eugeniughelbur/obsidian-second-brain`](https://github.com/eugeniughelbur/obsidian-second-brain)。

本项目基于 **[MIT License](https://github.com/enhen3/cocobolo-obsidian-ai-memory/blob/main/LICENSE)** 开源，设计理念与规范致敬以下优秀项目：
- [Obsidian Official Skills (`obsidianmd/obsidian-skills`)](https://github.com/obsidianmd/obsidian-skills)（MIT）
- [`louisfb01/obsidian-agent-vault-template`](https://github.com/louisfb01/obsidian-agent-vault-template)（MIT）
- [`eugeniughelbur/obsidian-second-brain`](https://github.com/eugeniughelbur/obsidian-second-brain)（MIT）
- [`mohitagw15856/obsidian-starter`](https://github.com/mohitagw15856/obsidian-starter)
