#!/usr/bin/env bash

# Fail fast, fail early, fail loud.
set -euo pipefail

workspace_dir="$PWD"

echo "==> Upgrading OS packages"
sudo apt-get update
sudo apt-get upgrade --yes

echo "==> Installing required packages and useful development tools"
sudo apt-get install --yes file python3-full ripgrep starship

echo "==> Installing uv"
command -v uv >/dev/null 2>&1 || curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"

echo "==> Installing Python 3.11"
uv python install 3.11

echo "==> Installing shared Python dependencies"
uv sync --project "$workspace_dir/workspace" --locked --python 3.11

echo "==> Installing Torchmil's pre-commit hooks"
cd "$workspace_dir/torchmil"
"$workspace_dir/workspace/.venv/bin/pre-commit" install
