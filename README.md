# dedesign

Uma única skill que orquestra **9 projetos open source** para o seu agente de código (Claude Code, Codex, OpenCode, Cursor, Antigravity...) criar sites **sem a cara de IA**: sem gradiente roxo/azul padrão, sem pilha de cards iguais, sem tipografia chapada — com validação visual real no navegador.

> Montada a partir da lista viral de 9 repos ("estúdio completo e gratuito de design com IA"): em vez de caçar e instalar cada peça, você instala esta skill uma vez e chama o fluxo inteiro com um prompt.

## Os 9, numa ordem só

| Fase | Projeto | O que faz |
|------|---------|-----------|
| 1 | [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Define paleta, fontes e layout **antes** de codar |
| 2 | [Awesome DESIGN.md](https://github.com/VoltAgent/awesome-design-md) | Traz o sistema de design de uma marca (134 disponíveis) p/ a raiz do projeto |
| 3 | [Impeccable](https://github.com/pbakaus/impeccable) + [Hallmark](https://github.com/Nutlope/hallmark) | Vocabulário de design + corte do slop (cards empilhados, eyebrow caps, hero genérico...) |
| 4 | [React Bits](https://github.com/DavidHDev/react-bits) · [Motion](https://github.com/motiondivision/motion) · [React Three Fiber](https://github.com/pmndrs/react-three-fiber) | WebGL/microinteração, transições com mola e 3D — só onde fizer sentido |
| 5 | [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) | O agente abre a página, tira screenshot, vê o layout e corrige sozinho |
| 6 | [Open Design](https://github.com/nexu-io/open-design) | (opcional) Canvas local p/ comparar versões lado a lado |

## Instalação

Pré-requisito: [Node.js LTS](https://nodejs.org). Deixe o resto com o script desta skill:

```powershell
# Windows (PowerShell) — -WhatIf mostra os comandos sem executar nada
.\scripts\install.ps1
```
```bash
# Linux/macOS — --dry-run mostra sem executar
./scripts/install.sh
```

E instale esta skill no seu agente (Linux/macOS):

```bash
git clone https://github.com/marcusalcantara07-cloud/dedesign.git ~/.agents/skills/dedesign
# Claude Code puro (sem ~/.agents): troque o destino por ~/.claude/skills/dedesign
```

No Windows, o destino equivalente é `C:\Users\<voce>\.agents\skills\dedesign` (PowerShell: `git clone <url> "$HOME\.agents\skills\dedesign"`).

Detalhes de instalação de cada um dos 9 (por agente, licenças, alternativas via plugin): [`REFERENCIAS.md`](REFERENCIAS.md).

## Uso

Depois de instalada, é só pedir — e nomear a skill se o agente não a disparar sozinho:

> Use a skill **dedesign** para criar a landing page do meu SaaS de X: 1) define paleta, hierarquia de fontes e layout antes de codar (UI/UX Pro Max); 2) puxa o `DESIGN.md` da marca Y do Awesome DESIGN.md como referência; 3) roda Hallmark + Impeccable pra cortar gradiente roxo/azul, card empilhado e layout sem respiro; 4) usa React Bits/Motion/React Three Fiber só onde fizer sentido pro produto; 5) conecta o Chrome DevTools MCP, abre a página, tira screenshot desktop+mobile e corrige o layout sozinho. Nada de número inventado.

## Estrutura

```
dedesign/
├── SKILL.md                  # o fluxo (6 fases) + regras destiladas de fallback
├── REFERENCIAS.md            # install de cada repo, por agente, com licenças
├── README.md                 # este arquivo
├── scripts/
│   ├── install.ps1           # Windows: installs globais (com -WhatIf)
│   └── install.sh            # Linux/macOS (com --dry-run)
└── assets/
    ├── brief-design.md       # template de DECISÕES (preencher antes de codar)
    └── DESIGN.md.template    # template de tokens no formato do Awesome DESIGN.md
```

## Notas honestas

- Esta skill **não copia o código** dos 9 projetos: ela os invoca/instala e destila as regras anti-slop essenciais como fallback. Cada repo mantém seu install, licença e atualização próprios (tabela de licenças no `REFERENCIAS.md` — atenção: o React Bits tem licença própria, não é MIT).
- Os `DESIGN.md` de marcas no Awesome DESIGN.md são **análises de linguagem visual** para referência de tokens/layout — não copie nome, logo ou assets de nenhuma marca.
- Nem tudo entra em todo site: React Bits e React Three Fiber exigem React; 3D/WebGL sem justificativa de produto viram outro tipo de cara de IA. A skill manda pular o que não se aplica à sua stack.

## Licença

Texto desta skill: MIT (ver `LICENSE`). Os projetos orquestrados têm licenças próprias, listadas no `REFERENCIAS.md`.
