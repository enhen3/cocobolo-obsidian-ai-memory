#!/usr/bin/env bash
# 打包两个发布文件到 dist/：
#   Obsidian-AI-Shared-Memory-Starter.zip   普通用户下载的记忆库
#   Cocobolo-Obsidian-AI-Memory-RedSkill.zip  带 SKILL.md 的技能包
# 用法：packaging/build.sh 1.0.1   （内容取自当前已提交的 HEAD）
set -euo pipefail
VERSION="${1:?用法: packaging/build.sh <版本号，如 1.0.1>}"
VERSION="${VERSION#v}"
ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
DIST="$ROOT/dist"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
rm -rf "$DIST" && mkdir -p "$DIST"

# 1) Starter：git archive 会跳过 .gitattributes 里标了 export-ignore 的文件
STARTER=Obsidian-AI-Shared-Memory-Starter
mkdir -p "$WORK/$STARTER"
git archive HEAD | tar -x -C "$WORK/$STARTER"
(cd "$WORK" && zip -qr -X "$DIST/$STARTER.zip" "$STARTER")

# 2) RedSkill：同一份记忆库内容 + 技能说明
SKILL=Cocobolo-Obsidian-AI-Memory-RedSkill
TPL="$WORK/$SKILL/template/Obsidian-AI-Shared-Memory"
mkdir -p "$TPL"
git archive HEAD | tar -x -C "$TPL"
rm -f "$TPL/INSTALL_FOR_AI.md"          # 技能包自己负责安装引导
cp packaging/redskill/template-README.md "$TPL/README.md"
cp packaging/redskill/README.md "$WORK/$SKILL/README.md"
sed "s/__VERSION__/$VERSION/g" packaging/redskill/SKILL.md > "$WORK/$SKILL/SKILL.md"
cp LICENSE "$WORK/$SKILL/LICENSE"
(cd "$WORK" && zip -qr -X "$DIST/$SKILL.zip" "$SKILL")

ls -l "$DIST"
