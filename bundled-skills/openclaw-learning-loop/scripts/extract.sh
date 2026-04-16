#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="${1:-my-new-skill}"
DRY_RUN="${2:-true}"

LIST_OUTPUT="$(clawhub list 2>/dev/null || true)"
if ! printf '%s\n' "$LIST_OUTPUT" | grep -q '^self-improving-agent[[:space:]]'; then
  echo "self-improving-agent not found in clawhub list"
  exit 1
fi

echo "Should I log this as a learning?"
echo "- skill: ${SKILL_NAME}"
echo "- dry_run: ${DRY_RUN}"
if [[ "$DRY_RUN" == "true" ]]; then
  echo "- mode: preview"
else
  echo "- mode: write"
  echo "- target: define a concrete learning sink before enabling writes"
fi
