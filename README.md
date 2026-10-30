# claude-config

Configuração pessoal do Claude Code: `CLAUDE.md` global, `settings.json`, agentes, comandos, hooks e skills (arquivos reais, sem links simbólicos).

## Instalar em outra máquina

```bash
git clone https://github.com/eduardofrois/claude-config.git ~/claude-config
~/claude-config/install.sh
```

O script faz backup do que já existir em `~/.claude/backups/`, copia tudo e ajusta os caminhos de `settings.json` para o seu `$HOME`.

## Atualizar o repositório a partir desta máquina

```bash
~/claude-config/sync.sh && cd ~/claude-config && git add -A && git commit -m "chore: atualiza configuração" && git push
```

## Não está aqui (de propósito)
Credenciais, `history.jsonl`, `projects/`, sessões, caches e `.claude.json`. Faça login de novo na máquina nova.

## Dependências externas
- Plugins `savvy-progress` e `session-band`: vêm de `johnnyvizz/claude-kit`, clonado pelo `install.sh` em `~/claude-kit`.
- Hook do GitNexus (`hooks/gitnexus`) exige Node e o CLI `gitnexus`.
- Skills copiadas de: addyosmani/agent-skills, emilkowalski/skills, pbakaus/impeccable, leonxlnx/taste-skill. Cópias em ~30/10/2026; para atualizar, reimporte do upstream.
