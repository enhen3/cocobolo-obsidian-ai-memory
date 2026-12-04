# Cocobolo · Obsidian Shared Memory for Multiple AI Agents

[中文说明](README.md)

A zero-dependency, Chinese-language Obsidian starter vault that lets several AI agents (Claude Code, Codex, Antigravity, Cursor, and others) work from **one shared local memory**. It is designed to pair with the official [Obsidian Connectors](https://obsidian.md/help/connectors) ([`obsidianmd/obsidian-skills`](https://github.com/obsidianmd/obsidian-skills)).

## How it works

- **Shared memory = the same Markdown files.** Every agent reads `AGENTS.md` (the house rules), a short profile `ME.md`, and the last 1–3 days of `20_每日日志/` (daily handoff logs) before working.
- **Append-only handoff logs.** When an agent finishes, it appends four lines: what it did, what it learned, key decisions, and what's next. The next agent picks up from there.
- **Link-safe file operations.** Renames, moves, and deletes go through the official `obsidian` CLI so `[[wikilinks]]` stay intact and deletions go to the trash.
- **Two Bases dashboards** for projects and agent activity, and a private folder `90_私密隔离区/` that agents must not read by default.

## Quick start

1. [Download the starter ZIP](https://github.com/enhen3/cocobolo-obsidian-ai-memory/releases/latest/download/Obsidian-AI-Shared-Memory-Starter.zip), unzip it, and in Obsidian choose **Open folder as vault**.
2. In Obsidian, go to **Settings → General** and turn on **Command line interface** (installer 1.12.7+). Then install the official skills: `npx skills add https://github.com/obsidianmd/obsidian-skills`.
3. Point your agent at the vault and ask it to read `AGENTS.md` and follow `00_从这里开始/00_从这里开始.md`.

Or just send your agent: *"Follow https://raw.githubusercontent.com/enhen3/cocobolo-obsidian-ai-memory/main/INSTALL_FOR_AI.md to set up the Obsidian shared memory vault for me."*

Folder and file names are in Chinese; the structure is language-agnostic, so feel free to rename after setup (use the Obsidian CLI so links update).

MIT License · by Cocobolo (Soren)
