# 安装说明

## 前置条件

请先确认本机具备：

1. `openclaw`
2. `clawhub`
3. `git`
4. 如果要本地跑 Honcho，建议有：
   - `docker`
   - `docker compose`

## 一键安装

### 终端

```bash
cd /path/to/openclaw-hermes-upgrade-kit
bash install-openclaw-hermes-upgrade.sh
```

### macOS 双击

直接双击：

- `run.command`

## 可选参数

只安装 skill，不克隆 Honcho：

```bash
bash install-openclaw-hermes-upgrade.sh --skip-clone-honcho
```

指定 OpenClaw workspace：

```bash
bash install-openclaw-hermes-upgrade.sh --workspace /custom/openclaw/workspace
```

指定 Honcho 克隆目录：

```bash
bash install-openclaw-hermes-upgrade.sh --honcho-dir /custom/integrations/honcho
```

## 安装后验证

```bash
bash scripts/verify_install.sh
```

## 安装后下一步

1. 打开 Honcho 目录中的 `.env.example`
2. 复制为 `.env`
3. 填入你自己的 provider 配置
4. 按 `HONCHO_NEXT_STEPS.md` 启动并接入 OpenClaw
