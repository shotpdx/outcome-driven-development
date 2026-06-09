#!/usr/bin/env bash
set -euo pipefail

echo "Installing Pier..."
uv tool install datacurve-pier

echo "Initializing submodules..."
git submodule update --init --recursive

echo "Setup complete. Run ./eval/run.sh <agent> [n-tasks] to start evaluating."
