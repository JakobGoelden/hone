#!/usr/bin/env bash
# Installs the Claude Code skill "hone" by linking skill/hone into the skills folder.
# Target can be changed: SKILLZIEL=/path ./install.sh   (an existing target is backed up first)
set -euo pipefail
HIER=$(cd "$(dirname "$0")" && pwd)
SKILLZIEL=${SKILLZIEL:-$HOME/.claude/skills/hone}
if [ -e "$SKILLZIEL" ] && [ ! -L "$SKILLZIEL" ]; then mv "$SKILLZIEL" "$SKILLZIEL.bak.$(date +%Y%m%d%H%M%S)"; fi
mkdir -p "$(dirname "$SKILLZIEL")"
ln -sfn "$HIER/skill/hone" "$SKILLZIEL"
echo "Skill: $SKILLZIEL -> $HIER/skill/hone"
