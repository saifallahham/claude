#!/usr/bin/env bash
# Symlink this repo's CLAUDE.md, skills and commands into ~/.claude.
# Safe to re-run: existing links into this repo are refreshed; real files are never touched.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="${CLAUDE_HOME:-$HOME/.claude}"
mkdir -p "$DEST/skills" "$DEST/commands"

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    ln -sfn "$src" "$dst"
  elif [ -e "$dst" ]; then
    echo "skip: $dst exists and is not a link (move it first)"
    return
  else
    ln -s "$src" "$dst"
  fi
  echo "linked: $dst"
}

link "$REPO/CLAUDE.md" "$DEST/CLAUDE.md"

for d in "$REPO"/skills/*/; do
  name="$(basename "$d")"
  [ "$name" = "_template" ] && continue
  [ -f "$d/SKILL.md" ] || continue
  link "${d%/}" "$DEST/skills/$name"
done

for f in "$REPO"/commands/*.md; do
  [ -e "$f" ] || continue
  [ "$(basename "$f")" = "README.md" ] && continue
  link "$f" "$DEST/commands/$(basename "$f")"
done
