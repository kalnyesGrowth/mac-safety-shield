# Mac Safety Shield — Claude Code Guardrails

These rules apply in ALL sessions, including bypass-permissions mode.

## HARD STOPS — Never run without explicit user confirmation

### Filesystem destruction
- `rm -rf` anywhere on the system
- `rm` on any path outside the current working project directory
- `find ... -delete` or `find ... -exec rm`
- Overwriting files in `~`, `~/Documents`, `~/Desktop`, `~/Downloads`, `~/Pictures`, or system paths
- `shred`, `wipe`, `srm`

### Git destruction
- `git push --force` or `git push -f` to `main` or `master`
- `git reset --hard` (discard uncommitted work)
- `git clean -f` or `git clean -fd`
- `git branch -D` (force-delete branch)
- Amending already-pushed commits

### System / process
- `sudo rm`, `sudo mv`, `sudo chmod -R 777`
- Killing system processes: `kill -9`, `pkill`, `killall`
- Modifying `/etc/hosts`, `/etc/sudoers`, launchd plists, or cron without confirmation
- `defaults write` on system-level domains
- Installing or uninstalling packages globally without confirmation (`npm install -g`, `pip install` without venv, `brew install` system tools)

### Database
- `DROP TABLE`, `DROP DATABASE`, `TRUNCATE` without a backup confirmed
- `DELETE FROM` without a `WHERE` clause

### Network / credentials
- `curl ... | bash` or `wget ... | sh` (piping remote scripts to shell)
- Writing, committing, or printing secrets, `.env` values, or API keys

## SAFE defaults

- Always prefer `trash` / `mv to ~/.Trash/` over permanent deletion
- Always create a new commit instead of amending
- Always read a file before editing it
- Always run `git status` before any destructive git operation
- When in doubt, confirm with the user

## Project layout

```
~/web-design-clients/   ← client work
~/.claude/              ← Claude Code settings
~/mac-safety-shield/    ← this repo
```
