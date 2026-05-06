# mac-safety-shield

Guardrails for running Claude Code in bypass-permissions mode on macOS.

## Files

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Hard stops + safe defaults loaded by Claude Code every session |
| `settings.json` | Permission blocklist — copy to `~/.claude/settings.json` or your project's `.claude/settings.json` |
| `backup.sh` | Run before sessions — snapshots key dirs to `~/.mac-backups/` |
| `snapshot.sh` | Git-commits any working directory so every change is reversible |

## Quick setup

```bash
# 1. Make scripts executable
chmod +x backup.sh snapshot.sh

# 2. Copy CLAUDE.md to your home directory so Claude always loads it
cp CLAUDE.md ~/CLAUDE.md

# 3. Merge settings.json deny rules into ~/.claude/settings.json
#    (or copy as-is if you don't have one yet)
cp settings.json ~/.claude/settings.json

# 4. Run a backup before your next Claude session
./backup.sh

# 5. Optional: snapshot a working project before editing
./snapshot.sh ~/web-design-clients
```

## Usage

```bash
# Before any high-risk Claude session:
~/mac-safety-shield/backup.sh

# Snapshot a project before letting Claude loose on it:
~/mac-safety-shield/snapshot.sh ~/web-design-clients/some-client

# Undo last snapshot commit if Claude made a mess:
cd ~/web-design-clients/some-client
git checkout HEAD~1 -- .
```

## What's blocked (settings.json deny list)

- `rm -rf` and `sudo rm`
- `git push --force`, `git reset --hard`, `git clean -f`
- `kill -9`, `pkill`, `killall`
- `curl | bash` and `wget | sh` (remote script execution)
- `DROP TABLE`, `DROP DATABASE`, `TRUNCATE`
- `chmod -R 777`, system `defaults write`
