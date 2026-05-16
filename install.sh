#!/usr/bin/env bash
# vercel-agent installer
# Copies the vercel-deploy-optimizer agent into ~/.claude/agents/
# Usage: curl -fsSL https://raw.githubusercontent.com/madho/vercel-agent/main/install.sh | bash

set -euo pipefail

AGENT_NAME="vercel-deploy-optimizer.md"
SOURCE_URL="https://raw.githubusercontent.com/madho/vercel-agent/main/agents/${AGENT_NAME}"
DEST_DIR="${HOME}/.claude/agents"
DEST_FILE="${DEST_DIR}/${AGENT_NAME}"

echo "→ Installing vercel-deploy-optimizer agent..."

mkdir -p "${DEST_DIR}"

if [[ -f "${DEST_FILE}" ]]; then
  echo "⚠  ${DEST_FILE} already exists."
  read -r -p "   Overwrite? [y/N] " response < /dev/tty
  case "${response}" in
    [yY][eE][sS]|[yY]) ;;
    *) echo "   Aborted."; exit 1 ;;
  esac
fi

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "${SOURCE_URL}" -o "${DEST_FILE}"
elif command -v wget >/dev/null 2>&1; then
  wget -q "${SOURCE_URL}" -O "${DEST_FILE}"
else
  echo "✗ Neither curl nor wget found. Aborting." >&2
  exit 1
fi

echo "✓ Installed to ${DEST_FILE}"
echo ""
echo "Restart Claude Code (or start a new session) to pick up the new agent."
echo "Then try: \"deploy this app to vercel\" or \"debug my function timeout\""
