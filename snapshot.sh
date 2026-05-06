#!/usr/bin/env bash
# Auto-commit a git snapshot of any working directory so changes are always reversible.
# Usage: ./snapshot.sh [path]   (defaults to current directory)

set -euo pipefail

TARGET="${1:-$(pwd)}"
cd "$TARGET"

if [ ! -d ".git" ]; then
  echo "Initializing git repo in $TARGET"
  git init -q
fi

# Stage everything (respects .gitignore)
git add -A

# Only commit if there are staged changes
if git diff --cached --quiet; then
  echo "No changes to snapshot in $TARGET"
  exit 0
fi

TIMESTAMP=$(date +%Y-%m-%d\ %H:%M:%S)
git commit -m "safety snapshot — $TIMESTAMP" -q
echo "Snapshot committed in $TARGET @ $TIMESTAMP"
echo "  To undo: git checkout HEAD~1 -- ."
