#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
N_TASKS=15

if [[ "${1:-}" == "--full" ]]; then
  N_TASKS=""
  echo "Running FULL baseline (113 tasks). This will take significant time and API credits."
  read -p "Continue? [y/N] " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
  fi
fi

echo "Running baseline: agent=claude-code tasks=${N_TASKS:-all} seed=0"
exec "$SCRIPT_DIR/run.sh" claude-code ${N_TASKS:-}
