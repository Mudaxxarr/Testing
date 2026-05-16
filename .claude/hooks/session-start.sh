#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

pip install "notebooklm-py[browser]" --quiet

PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers python -m playwright install chromium
