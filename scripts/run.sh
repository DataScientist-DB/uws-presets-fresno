#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
export PYTHONPATH="${PYTHONPATH:-}:$ROOT/vendor/core"
CMD="${1:-}"; shift || true
case "$CMD" in
  yelp)
    python vendor/core/main.py --adapter yelp_nextdata --config config/presets/yelp.fresno.dentists.20km.yaml "$@"
    ;;
  indeed)
    python vendor/core/main.py --adapter indeed --config config/presets/indeed.fresno.edu.20km.yaml "$@"
    ;;
  all)
    python vendor/core/main.py --adapter yelp_nextdata --config config/presets/yelp.fresno.dentists.20km.yaml "$@"
    python vendor/core/main.py --adapter indeed --config config/presets/indeed.fresno.edu.20km.yaml "$@"
    ;;
  *)
    echo "Usage: ./scripts/run.sh {yelp|indeed|all} [extra args]"
    exit 1
    ;;
esac
