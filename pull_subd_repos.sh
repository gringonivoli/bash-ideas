#!/usr/bin/env bash
set -euo pipefail

for entry in "$PWD"/*; do
  [[ -d "$entry" ]] || continue
  if git -C "$entry" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    current_branch=$(git -C "$entry" branch --show-current)
    echo "Pulling "$entry" branch $current_branch..."
    git -C "$entry" pull
  fi
done
