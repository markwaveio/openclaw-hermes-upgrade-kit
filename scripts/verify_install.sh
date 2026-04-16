#!/usr/bin/env bash
set -euo pipefail

WORKSPACE_DIR="${OPENCLAW_WORKSPACE:-${HOME}/.openclaw/workspace}"
HONCHO_DIR="${HOME}/.openclaw/integrations/honcho"

echo "[1/4] Check bundled skills..."
test -d "${WORKSPACE_DIR}/skills/openclaw-learning-loop" && echo "ok: openclaw-learning-loop"
test -d "${WORKSPACE_DIR}/skills/honcho-memory-starter" && echo "ok: honcho-memory-starter"

echo "[2/4] OpenClaw version..."
openclaw --version || true

echo "[3/4] Honcho scaffold..."
if [[ -d "$HONCHO_DIR" ]]; then
  echo "ok: ${HONCHO_DIR}"
  test -f "${HONCHO_DIR}/.env.example" && echo "ok: ${HONCHO_DIR}/.env.example"
else
  echo "warn: Honcho repo not found at ${HONCHO_DIR}"
fi

echo "[4/4] Suggested next checks..."
echo "- openclaw status --all"
echo "- docker compose -C \"${HONCHO_DIR}\" ps"
echo "- curl http://127.0.0.1:8787/health"
