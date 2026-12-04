# INSTALL_FOR_AI.md — 给 AI 助手的自动部署说明

> 你好，AI 助手！用户希望你帮忙把 **Cocobolo · Obsidian 多 AI 共享记忆库** 部署到本地电脑，并装好 Obsidian 官方 Connector（`obsidianmd/obsidian-skills`）。请用温和、通俗的中文一步步带用户完成，**不要让用户自己去查技术术语或敲复杂命令**。

## 第 1 步：只问用户 1 个问题（确定存放位置）

先用一两句大白话打个招呼，告诉用户你会帮他下载好共享记忆库模板、装好官方连接器，然后**只问这 1 个问题**并等待回复：

> “你想把这个【多 AI 共享记忆库】文件夹放在电脑的哪个位置？（比如：`桌面`、`文稿 Documents`，或者你的 `iCloud / Dropbox / 坚果云` 同步目录里；直接告诉我就行，我帮你放好）”

---

## 第 2 步：下载并解压干净的记忆库范本

拿到用户指定的父目录 `<PARENT_DIR>` 后，最终记忆库路径将位于 `<VAULT_PATH>`（即 `<PARENT_DIR>/Obsidian-AI-Shared-Memory-Starter`）：

1. 先检查 `<VAULT_PATH>` 是否已存在；若已存在非空文件夹，先询问用户是否换个名字，切勿覆盖用户已有笔记。
2. 优先下载最新发布包并解压（压缩包顶层自带 `Obsidian-AI-Shared-Memory-Starter/` 文件夹，不含 Git 历史与多余缓存）：
   **macOS / Linux：**
   ```bash
   curl -fL --connect-timeout 15 https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip -o /tmp/obsidian-ai-memory.zip
   unzip -q /tmp/obsidian-ai-memory.zip -d "<PARENT_DIR>"
   rm -f /tmp/obsidian-ai-memory.zip
   ```
   **Windows（PowerShell）：**
   ```powershell
   $zip = Join-Path $env:TEMP "obsidian-ai-memory.zip"
   Invoke-WebRequest -Uri "https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip" -OutFile $zip
   Expand-Archive -Path $zip -DestinationPath "<PARENT_DIR>"
   Remove-Item $zip
   ```
   - **备用方案 A**：若 Release 包暂未就绪，改用 `git clone --depth 1 https://github.com/enhen3/cocobolo-obsidian-ai-memory.git "<VAULT_PATH>"` 并删除 `<VAULT_PATH>/.git`，确保 `<VAULT_PATH>` 第一层直接看到 `00_从这里开始`、`10_项目`、`AGENTS.md`。
   - **备用方案 B（中国大陆网络超时兜底）**：若连接 GitHub 超时失败，请温和提示用户开启网络代理后重试，或者请用户在浏览器下载 ZIP 解压到 `<PARENT_DIR>` 后告诉你路径即可继续。

---

## 第 3 步：全局安装 Obsidian 官方 Connector（`obsidianmd/obsidian-skills`）

官方通用命令是 `npx skills add https://github.com/obsidianmd/obsidian-skills`，它会交互式询问要装进哪些 AI 工具。由你代为执行时，请用下面加了 `-g`（全局安装，不在笔记库里留文件）和 `-y`（跳过确认）的非交互版本，并在装完后把命令输出里实际装进了哪些工具告诉用户：

```bash
npx -y skills add https://github.com/obsidianmd/obsidian-skills -g -y
```

- 如果用户电脑未安装 Node.js（`npx` 不存在）：不要报错吓到用户，告诉对方“暂不装技能包也没关系，我照样可以直接按库里的 `AGENTS.md` 规范帮你读写记忆库；以后想让其他 AI 也学会 Obsidian 格式时再装 Node.js 即可”。（注意：Obsidian CLI 本身不依赖 Node.js，下一步打开开关即可使用。）
- 你所在的工具也可以用自己的官方安装方式（见 [Obsidian Help · Connectors](https://obsidian.md/help/connectors)），例如 Claude Code：`claude plugin marketplace add obsidianmd/obsidian-skills` 后 `claude plugin install obsidian@obsidian-skills`。
- 如果是 **macOS** 电脑，后续调用 CLI 时若非登录子 Shell 找不到 `obsidian` 命令，直接调用 `/Applications/Obsidian.app/Contents/MacOS/obsidian` 即可（首次触发沙箱拦截时请提示用户放行本地 IPC）。

---

## 第 4 步：引导用户在 Obsidian 软件里点 2 下（极其关键防踩坑！）

用清晰的数字列表请用户在 Obsidian 桌面端（请确保已更新至最新版）做完这 2 件小事，并等他回复“打开了”：

1. 打开 Obsidian，点击左下角 **管理仓库（Manage vaults）** → 选择**第 2 项「打开本地仓库（Open folder as vault）」** → 选中刚才解压好的文件夹 `<VAULT_PATH>`。
   - ⚠️ **一定要提醒用户**：千万别点第 1 项「创建新仓库（Create new vault）」，否则会在里面套娃建出一个空文件夹！
2. 打开 `设置 → 通用`，把 **「命令行界面（Command line interface）」** 开关打开，并按弹出的提示完成 CLI 注册。
   - 需要 Obsidian 安装包 **1.12.7 或更高**；版本太旧时请提醒用户去官网下载最新安装包重新安装（应用内更新不会升级安装包）。
   - *(省心提示：本模板已在 `.obsidian/` 中默认开启了 `Bases` 动态看板和 `自动更新内部链接`，无需再去翻找这两个开关)*

---

## 第 5 步：带用户完成「5 问建档」与「30 秒防断链体验」

等用户回复已经在 Obsidian 打开仓库后：
1. 先完整阅读 `<VAULT_PATH>/AGENTS.md`（**严禁读取或触碰 `90_私密隔离区/`**）。
2. 调用一次 `obsidian version`（macOS 可用 `/Applications/Obsidian.app/Contents/MacOS/obsidian version`）验证官方连接器是否已连通，并把好消息告诉用户。
3. **先做 5 问建档**：每次只问用户 1 个简短问题（共 5 个：职业/身份、当前最重要的 1–2 个目标、常用 AI 工具、喜欢的沟通风格、绝对不要踩的雷区），生成不超过 200 字的个人名片写入 `<VAULT_PATH>/00_从这里开始/ME.md`。
4. **顺手跑一次 30 秒防断链体验**：名片写好后，主动询问用户：“要不要现在花 30 秒看我演示一次【改文件名自动同步双链 + 写入今日交班日志】？做完你随便换另一个 AI 就能看到无缝接力的效果！”用户同意后，即按 `00_从这里开始/00_从这里开始.md` 第 3 步完成体验。
