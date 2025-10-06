#!/usr/bin/env bash
set -euo pipefail
if [[ -d "vendor/core" ]]; then
  export PYTHONPATH="${PYTHONPATH:-}:$(pwd)/vendor/core"
  PY="python vendor/core/main.py"
else
  PY="uws-run"
fi
$PY "$@"
