# Referências — installs por projeto e por agente

Detalhe de instalação dos 9 projetos orquestrados pelo `SKILL.md`. Comandos conferidos nos READMEs oficiais na data de criação desta skill; em caso de divergência, vale o README do repo linkado.

## 1. UI/UX Pro Max — skill de design intelligence

- Repo: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill · MIT · Python (script de busca, stdlib only)
- Global (todas as ferramentas que leem `~/.agents/skills/`):

```bash
npm install -g ui-ux-pro-max-cli
uipro init --ai universal --global   # ~/.agents/skills/
uipro init --ai claude --global      # ~/.claude/skills/ (alternativa p/ Claude Code)
```

- Claude Code via plugin/slash: `/plugin install ui-ux-pro-max@ui-ux-pro-max-skill`
- GitHub CLI (onde `gh skill` existir): `gh skill install nextlevelbuilder/ui-ux-pro-max-skill .claude/skills/ui-ux-pro-max`
- Atualizar: `uipro update --global` · Remover: `uipro uninstall --global`

## 2. Awesome DESIGN.md — 134 arquivos de sistema de design

- Repo: https://github.com/VoltAgent/awesome-design-md · MIT
- Não se instala: baixa-se **um** arquivo por projeto, da pasta `design-md/<marca>/DESIGN.md`:

```bash
curl -fsSL https://raw.githubusercontent.com/VoltAgent/awesome-design-md/main/design-md/apple/DESIGN.md -o DESIGN.md
```

- O arquivo traz frontmatter com tokens (colors, typography) + análise de linguagem visual. Adapte à marca do seu projeto; não reutilize nome/logo/assets da marca analisada.

## 3. Impeccable — vocabulário + detector anti-slop

- Repo: https://github.com/pbakaus/impeccable · Apache-2.0 · site: https://impeccable.style
- Instalação (detecta seus agentes, pergunta escopo projeto/global, oferece o design hook — aceite o hook):

```bash
npx impeccable install                                # interativo
npx impeccable install --providers=claude,codex,cursor --scope=global   # p/ scripts
npx impeccable update                                 # atualizar
```

- Claude Code via plugin: `/plugin marketplace add pbakaus/impeccable`, depois instalar pela UI `/plugin`.
- Detector (uso na fase 5):

```bash
npx impeccable detect src/                # arquivos
npx impeccable detect http://localhost:5173   # página renderizada (regras completas)
npx impeccable detect --json .            # machine-readable · exit 2 = achados, 1 = erro de scan
```

- Privacidade: telemetria é opt-in na primeira execução; desligue com `npx impeccable telemetry off`, `DO_NOT_TRACK=1` ou `IMPECCABLE_OFFLINE=1`.
- Alternativa versionada em time: submodule em `vendor/impeccable` + `npx impeccable link --source=vendor/impeccable --providers=claude,cursor` (ver README do repo).

## 4. Hallmark — skill anti-AI-slop

- Repo: https://github.com/Nutlope/hallmark · MIT · Node 18+ · site: https://www.usehallmark.com
- Global (padrão `npx skills`, funciona em Claude Code, Codex, Cursor, OpenCode):

```bash
npx skills add nutlope/hallmark -g        # sem -g = só no projeto atual
npx skills add nutlope/hallmark -g --agent opencode   # um harness só (claude-code|codex|opencode|cursor|github-copilot)
```

- Claude Code via plugin: `/plugin marketplace add nutlope/hallmark` → `/plugin install hallmark@hallmark` (invoca `/hallmark:hallmark`).
- Uso: `/hallmark <prompt>` (novo), `/hallmark redesign <path>`, `/hallmark audit <path>` — redesign mantém conteúdo/fiação e falha se algo sumir (`sloplint --kept`).
- Lint manual (de um clone do repo): `node skills/hallmark/scripts/sloplint.mjs <arquivo-ou-pasta> --render`
- Checagens de browser do Hallmark pedem Chrome + `npm i -g puppeteer-core`; sem isso, só as checagens estáticas rodam.

## 5. Open Design — canvas local p/ comparar versões

- Repo: https://github.com/nexu-io/open-design · Apache-2.0 · site: https://open-design.ai
- É um app/workspace, não uma lib de projeto. Depois de instalado, conectar ao seu agente:

```bash
od mcp install claude      # Claude Code
od mcp install codex       # Codex CLI
od mcp install opencode    # OpenCode
od mcp install antigravity # Antigravity
# od mcp install <agent> --print  → dry-run · --uninstall → remove
```

- Sem CLI na máquina: `curl -fsSL https://open-design.ai/install.sh | sh -s <agent>` (invólucro do mesmo comando).
- Do código-fonte: `git clone https://github.com/nexu-io/open-design.git && cd open-design && corepack enable && pnpm install`.

## 6. React Bits — componentes animados (React/Next)

- Repo: https://github.com/DavidHDev/react-bits · **LICENSE própria (não é MIT)** — confira antes de redistribuir componente copiado · site: https://reactbits.dev
- Por componente, via shadcn registry ou jsrepo:

```bash
npx shadcn@latest add @react-bits/SplitText-TS-TW
npx jsrepo@latest add https://reactbits.dev/r/SplitText-TS-TW
# ou copie manualmente pela aba "Code" da página do componente
```

- MCP do React Bits (agente busca/preview/instala): `npx shadcn@latest mcp init --client claude` (troque o client pelo seu); guia completo em https://reactbits.dev/get-started/mcp.

## 7. Motion — animação com mola (ex-Framer Motion)

- Repo: https://github.com/motiondivision/motion · MIT · docs: https://motion.dev (índice p/ agentes: https://motion.dev/llms.txt)
- Lib por projeto:

```bash
npm install motion        # React: import { motion } from "motion/react"
npm install motion-v      # Vue
```

- Skill + MCP do Motion (uma vez, global): `npx motion-ai` — instala a skill `/motion` (MIT, repo motiondivision/ai-kit) e configura os MCPs para Claude Code, Cursor, Amp, OpenCode, Gemini CLI e Copilot.

## 8. React Three Fiber — 3D em React

- Repo: https://github.com/pmndrs/react-three-fiber · MIT · docs: https://docs.pmnd.rs/react-three-fiber

```bash
npm install three @types/three @react-three/fiber
```

- Compatibilidade obrigatória: `@react-three/fiber@9` ↔ React 19; `@react-three/fiber@8` ↔ React 18.

## 9. Chrome DevTools MCP — validação visual do Google

- Repo: https://github.com/ChromeDevTools/chrome-devtools-mcp · BSD-3-Clause · requer Node LTS + Chrome atual
- Config genérica de MCP client (Claude Code, Codex, Cursor, VS Code, OpenCode etc.) — a flag `--no-usage-statistics` desliga a telemetria de uso do servidor:

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest", "--no-usage-statistics"]
    }
  }
}
```

- Plugins (instalam MCP + skills do pacote):
  - Claude Code: `/plugin marketplace add ChromeDevTools/chrome-devtools-mcp` → `/plugin install chrome-devtools-mcp@chrome-devtools-plugins`
  - Codex: `codex plugin marketplace add ChromeDevTools/chrome-devtools-mcp` → `codex plugin add chrome-devtools-mcp@chrome-devtools-plugins`
- Sem MCP (terminal): `npm i -g chrome-devtools-mcp@latest` expõe a CLI `chrome-devtools` (`navigate_page`, `take_screenshot`, `stop`...).
- Skills do pacote (`chrome-devtools`, `a11y-debugging`, `debug-optimize-lcp` etc.): vêm junto no pacote npm — atualize o pacote e recopie as pastas de skills juntas; skill defasada ensina ferramenta/parâmetro que mudou.

## Onde cada agente lê skills (resumo)

| Agente | Pasta de skills |
|--------|-----------------|
| OpenCode, Codex, demais compatíveis | `~/.agents/skills/` |
| Claude Code | `~/.claude/skills/` |
| Cursor | lê as cópias de Claude/Codex acima |

No Windows, `~` é `C:\Users\<usuário>`. Projeto pode ter pasta local equivalente (`.agents/skills/`, `.claude/skills/`) — escopo de projeto vence o global.
