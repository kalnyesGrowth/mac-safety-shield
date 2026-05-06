#!/usr/bin/env bash
# Run before any Claude session where bypass-permissions is active.
# Creates a timestamped zip of your most important directories.

set -euo pipefail

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_ROOT="$HOME/.mac-backups"
DEST="$BACKUP_ROOT/backup_$TIMESTAMP"

mkdir -p "$DEST"

TARGETS=(
  "$HOME/web-design-clients"
  "$HOME/Desktop"
  "$HOME/Documents"
  "$HOME/.claude"
)

echo "=== Mac Safety Backup — $TIMESTAMP ==="

for target in "${TARGETS[@]}"; do
  if [ -d "$target" ]; then
    name=$(basename "$target")
    echo "  Backing up: $target"
    cp -r "$target" "$DEST/$name"
  else
    echo "  Skipping (not found): $target"
  fi
done

# Compress and remove uncompressed copy
echo "  Compressing..."
zip -rq "$DEST.zip" "$DEST"
rm -rf "$DEST"

echo "  Done → $DEST.zip"
echo ""

# Keep only the 5 most recent backups
cd "$BACKUP_ROOT"
ls -t *.zip 2>/dev/null | tail -n +6 | xargs -I{} rm -f {}
echo "  Retained backups:"
ls -lh "$BACKUP_ROOT"/*.zip 2>/dev/null | awk '{print "   ", $5, $9}'
