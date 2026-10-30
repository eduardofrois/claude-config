#!/usr/bin/env bash
# Traz a configuração atual de ~/.claude para este repositório (segue links simbólicos).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; SRC="$HOME/.claude"
cp "$SRC/CLAUDE.md" "$HERE/CLAUDE.md"
sed "s#$HOME#/Users/level33#g" "$SRC/settings.json" > "$HERE/settings.json"
for dir in agents commands hooks skills; do rm -rf "$HERE/$dir"; cp -RL "$SRC/$dir" "$HERE/$dir"; done
echo "Sincronizado. Revise com git status antes de commitar."
