# OpenClaw Hermes Upgrade Kit

一个面向 OpenClaw 用户的公开分发包，用两类能力把 OpenClaw 补到更接近 Hermes 的体验：

1. 学习循环：把问题解决过程沉淀成可复用 skill
2. 用户建模：通过 Honcho 增强跨会话理解、用户画像与多 agent 共享上下文

## 这不是在做什么

这个工具包不是 Hermes 的完整替代品，也不会自动让多个 agent 自发协作。

它做的是两件更实际的事：

- 给 OpenClaw 补上更强的学习与复盘链路
- 给 OpenClaw 补上更强的共享记忆与用户建模能力

## 工具包内容

- 顶层 Skill：
  - `openclaw-hermes-upgrade-kit`
- 内置子 Skill：
  - `openclaw-learning-loop`
  - `honcho-memory-starter`
- 安装脚本：
  - `install-openclaw-hermes-upgrade.sh`
  - `run.command`
- 验证脚本：
  - `scripts/verify_install.sh`
- Honcho 配置模板：
  - `templates/honcho.env.example`
  - `templates/HONCHO_NEXT_STEPS.md`

## 安装后会得到什么

### 1. OpenClaw Learning Loop

帮助你把一次问题解决，变成可复用学习记录：

- 预检查 OpenClaw / clawhub
- 检查 `self-improving-agent`
- 生成学习闭环的 dry-run 或写入提示

### 2. Honcho Memory Starter

帮助你把 Honcho 作为共享记忆层接入：

- 理解 `workspace / peer / session / message`
- 给多 agent 设计共享记忆拓扑
- 提供健康检查、配置模板、公开教程结构

## 推荐适用人群

- 已经在用 OpenClaw，希望补上“自我进化”体验的人
- 想让 agent 逐步形成用户画像的人
- 想给自己的读者或团队交付一套可复制部署包的人

## 快速开始

```bash
bash install-openclaw-hermes-upgrade.sh
```

如果你在 macOS Finder 里操作，也可以双击：

- `run.command`

## 安装后的典型路径

默认会把子 skill 安装到：

- `~/.openclaw/workspace/skills/openclaw-learning-loop`
- `~/.openclaw/workspace/skills/honcho-memory-starter`

如果允许克隆 Honcho，还会把官方仓库拉到：

- `~/.openclaw/integrations/honcho`

## 重要提醒

安装脚本会帮你把骨架搭好，但不会替你写入真实 API Key。

你仍需要自己：

1. 填好 Honcho 的 `.env`
2. 启动 Honcho 容器
3. 按你的运行时把 OpenClaw / 其他 agent 接到同一 workspace
