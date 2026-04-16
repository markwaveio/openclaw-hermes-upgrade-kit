#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"
SKILL_NAME="${1:-my-new-skill}"
DRY_RUN="${2:-true}"

echo "[1/4] Precheck..."
command -v openclaw >/dev/null || { echo "openclaw not found"; exit 1; }
command -v clawhub >/dev/null || { echo "clawhub not found"; exit 1; }

echo "[2/4] OpenClaw status..."
openclaw --version || true
openclaw status --all | sed -n '1,60p' || true

echo "[3/4] Check self-improving-agent..."
LIST_OUTPUT="$(clawhub list 2>/dev/null || true)"
if printf '%s\n' "$LIST_OUTPUT" | grep -q '^self-improving-agent[[:space:]]'; then
  echo "self-improving-agent found"
else
  echo "self-improving-agent not installed; run: clawhub install self-improving-agent"
  exit 1
fi

echo "[4/4] Run extract..."
bash "${SCRIPT_DIR}/extract.sh" "$SKILL_NAME" "$DRY_RUN"
