#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"
WORKSPACE_DIR="${HOME}/.openclaw/workspace"
INTEGRATIONS_DIR="${HOME}/.openclaw/integrations"
HONCHO_DIR="${INTEGRATIONS_DIR}/honcho"
SKIP_CLONE_HONCHO="false"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace)
      WORKSPACE_DIR="$2"
      shift 2
      ;;
    --honcho-dir)
      HONCHO_DIR="$2"
      shift 2
      ;;
    --skip-clone-honcho)
      SKIP_CLONE_HONCHO="true"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

SKILLS_DIR="${WORKSPACE_DIR}/skills"

echo "[1/6] Precheck..."
command -v openclaw >/dev/null || { echo "openclaw not found"; exit 1; }
command -v git >/dev/null || { echo "git not found"; exit 1; }

mkdir -p "$SKILLS_DIR"
mkdir -p "$(dirname "$HONCHO_DIR")"

echo "[2/6] Install bundled skills..."
rm -rf "${SKILLS_DIR}/openclaw-learning-loop"
rm -rf "${SKILLS_DIR}/honcho-memory-starter"
cp -R "${ROOT_DIR}/bundled-skills/openclaw-learning-loop" "${SKILLS_DIR}/openclaw-learning-loop"
cp -R "${ROOT_DIR}/bundled-skills/honcho-memory-starter" "${SKILLS_DIR}/honcho-memory-starter"

echo "[3/6] Clone or verify Honcho..."
if [[ "$SKIP_CLONE_HONCHO" == "true" ]]; then
  echo "Skip cloning Honcho as requested."
else
  if [[ -d "${HONCHO_DIR}/.git" ]]; then
    echo "Honcho repo already exists at ${HONCHO_DIR}"
  else
    git clone https://github.com/plastic-labs/honcho.git "$HONCHO_DIR"
  fi
fi

echo "[4/6] Write Honcho template files..."
if [[ -d "$HONCHO_DIR" ]]; then
  mkdir -p "${HONCHO_DIR}/codex-kit"
  cp "${ROOT_DIR}/templates/honcho.env.example" "${HONCHO_DIR}/.env.example"
  cp "${ROOT_DIR}/templates/HONCHO_NEXT_STEPS.md" "${HONCHO_DIR}/codex-kit/HONCHO_NEXT_STEPS.md"
fi

echo "[5/6] Set executable bits..."
chmod +x "${ROOT_DIR}/run.command" || true
chmod +x "${ROOT_DIR}/install-openclaw-hermes-upgrade.sh" || true
chmod +x "${ROOT_DIR}/scripts/verify_install.sh" || true
find "${SKILLS_DIR}/openclaw-learning-loop/scripts" -type f -name "*.sh" -exec chmod +x {} \; || true

echo "[6/6] Done."
echo
echo "Installed skills:"
echo "- ${SKILLS_DIR}/openclaw-learning-loop"
echo "- ${SKILLS_DIR}/honcho-memory-starter"
if [[ -d "$HONCHO_DIR" ]]; then
  echo
  echo "Honcho scaffold:"
  echo "- ${HONCHO_DIR}"
  echo "- ${HONCHO_DIR}/.env.example"
  echo "- ${HONCHO_DIR}/codex-kit/HONCHO_NEXT_STEPS.md"
fi
echo
echo "Next:"
echo "1. Run: bash \"${ROOT_DIR}/scripts/verify_install.sh\""
echo "2. Fill your own Honcho .env from the example file"
echo "3. Start Honcho and connect OpenClaw to the shared workspace"
