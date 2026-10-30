#!/usr/bin/env bash
# Instala a configuração do Claude Code em ~/.claude. Idempotente; guarda backup do que existir.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude"
BACKUP="$DEST/backups/claude-config-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DEST" "$BACKUP"

for item in CLAUDE.md settings.json agents commands hooks skills; do
  if [ -e "$DEST/$item" ] || [ -L "$DEST/$item" ]; then mv "$DEST/$item" "$BACKUP/$item"; fi
done
cp "$HERE/CLAUDE.md" "$DEST/CLAUDE.md"
for dir in agents commands hooks skills; do cp -R "$HERE/$dir" "$DEST/$dir"; done
# settings.json guarda caminhos absolutos do usuário original.
sed "s#/Users/level33#$HOME#g" "$HERE/settings.json" > "$DEST/settings.json"

# Plugins locais referenciados em settings.json (CLAUDE_CODE_PLUGIN_DIRS).
if [ ! -d "$HOME/claude-kit" ]; then
  git clone https://github.com/johnnyvizz/claude-kit.git "$HOME/claude-kit" \
    || echo "Aviso: não foi possível clonar claude-kit; remova CLAUDE_CODE_PLUGIN_DIRS de ~/.claude/settings.json ou clone manualmente."
fi
echo "Instalado em $DEST. Backup do anterior em $BACKUP. Reinicie o Claude Code."
