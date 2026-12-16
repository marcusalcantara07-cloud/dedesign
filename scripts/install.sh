#!/usr/bin/env bash
# Instala (global, uma vez por maquina) os pre-requisitos da skill dedesign.
# Itens GLOBAIS apenas: UI/UX Pro Max, Hallmark, Impeccable, skill do Motion e CLI do Chrome DevTools MCP.
# Awesome DESIGN.md, React Bits, Motion(lib) e React Three Fiber sao por projeto; Open Design e um app a parte.
# Uso: ./install.sh [--dry-run] [--skip-chrome]
set -u

DRY_RUN=0
SKIP_CHROME=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --skip-chrome) SKIP_CHROME=1 ;;
    *) echo "arg nao reconhecido: $arg" >&2; exit 2 ;;
  esac
done

run() {
  echo ""
  echo "==> $*"
  if [ "$DRY_RUN" = "1" ]; then echo "[dry-run] nao executado"; return 0; fi
  "$@"
}

command -v node >/dev/null 2>&1 || { echo "node nao encontrado. Instale o Node.js LTS (https://nodejs.org) e rode de novo." >&2; exit 1; }
command -v npm  >/dev/null 2>&1 || { echo "npm nao encontrado. Instale o Node.js LTS (https://nodejs.org) e rode de novo." >&2; exit 1; }

# 1. UI/UX Pro Max -> ~/.agents/skills/ui-ux-pro-max (universal)
run npm install -g ui-ux-pro-max-cli
run uipro init --ai universal --global

# 4. Hallmark (npx skills, global)
run npx -y skills add nutlope/hallmark -g

# 3. Impeccable (instalador interativo: detecta agentes, pergunta escopo - aceite o design hook)
run npx -y impeccable install

# 7. Skill + MCP do Motion
run npx -y motion-ai

# 9. Chrome DevTools MCP (CLI global; o servidor MCP roda via npx, ver REFERENCIAS.md)
if [ "$SKIP_CHROME" = "0" ]; then
  run npm install -g chrome-devtools-mcp@latest
fi

echo ""
echo "Pronto. Recarregue/abra uma nova sessao do seu agente para ele enxergar as skills novas."
echo "Por projeto (quando for criar um site): DESIGN.md do Awesome DESIGN.md, libs React Bits/Motion/React Three Fiber - ver REFERENCIAS.md."
