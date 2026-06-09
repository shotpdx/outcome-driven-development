#!/usr/bin/env bash
set -euo pipefail

AGENT="${1:-claude-code}"
N_TASKS="${2:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TASKS_PATH="$SCRIPT_DIR/deep-swe/tasks"

if [ ! -d "$TASKS_PATH" ]; then
  echo "Error: deep-swe submodule not found. Run ./eval/setup.sh first."
  exit 1
fi

CMD="pier run -p $TASKS_PATH --agent $AGENT"

if [ -n "$N_TASKS" ]; then
  CMD="$CMD --n-tasks $N_TASKS --sample-seed 0"
fi

echo "Running DeepSWE eval: agent=$AGENT tasks=${N_TASKS:-all}"
exec $CMD
