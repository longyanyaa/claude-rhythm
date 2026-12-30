#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/.gemini/config/plugins/claude-rhythm"

if [ -L "${TARGET_DIR}" ] || [ -e "${TARGET_DIR}" ]; then
  rm -rf "${TARGET_DIR}"
  echo "Removed ${TARGET_DIR}"
else
  echo "Plugin not found at ${TARGET_DIR}"
fi
