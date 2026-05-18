#!/bin/bash
# Installs the spec skill to ~/.claude/skills/spec
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/skills/spec"
mkdir -p "$DEST"
cp "$DIR/spec/SKILL.md" "$DEST/SKILL.md"
echo "Installed: $DEST/SKILL.md"
grep -m1 '^name:' "$DEST/SKILL.md"
echo "Restart Claude Code, then type / to see /spec in the menu."
