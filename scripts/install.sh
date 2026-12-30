#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="${HOME}/.gemini/config/plugins/claude-rhythm"

mkdir -p "$(dirname "${TARGET_DIR}")"

if [ -L "${TARGET_DIR}" ] || [ -e "${TARGET_DIR}" ]; then
  echo "Removing existing installation at ${TARGET_DIR}"
  rm -rf "${TARGET_DIR}"
fi

if [ "${1:-}" = "--copy" ]; then
  cp -R "${REPO_DIR}" "${TARGET_DIR}"
  rm -rf "${TARGET_DIR}/.git"
  echo "Copied plugin to ${TARGET_DIR}"
else
  ln -s "${REPO_DIR}" "${TARGET_DIR}"
  echo "Symlinked plugin: ${TARGET_DIR} -> ${REPO_DIR}"
fi

echo "Done! Open Antigravity -> Plugins -> Claude 节奏 to confirm it is enabled."
