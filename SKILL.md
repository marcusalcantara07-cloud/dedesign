---
name: dedesign
description: "Use when creating or redesigning websites, landing pages, dashboards, or product UIs with a coding agent where the result must avoid a generic AI-generated look (purple/blue gradients, stacked identical cards, flat typography), or when professional visual design, motion, 3D, or real-browser validation is requested."
---

# dedesign

## Overview

Orquestra 9 projetos open source (4 skills, 3 libs de UI/movimento/3D, 1 canvas e 1 MCP de navegador) numa única ordem de trabalho, para um agente de código produzir site com cara de estúdio profissional, não de template de IA. As skills originais são a fonte da verdade; este arquivo é a cola: pré-requisitos, ordem das fases, regras destiladas de fallback e contrato de entrega.

## When to Use

- Criar/redesenhar landing page, site institucional, dashboard, SaaS, portfólio ou UI de produto.
- Usuário reclamou de "cara de IA", "plástico", "genérico demais" no resultado.
- Pedido explícito de design profissional, referência de marca, microinteração, 3D ou validação visual real.

**When NOT to use:** backend puro, scripts, infra; correção pontual de bug sem mudar visual; projeto não-web sem camada visual.

## Mapa dos 9 (detalhes e installs por agente: `REFERENCIAS.md`)

| # | Projeto | Papel | Entra na fase |
|---|---------|-------|---------------|
| 1 | [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (MIT) | Paleta, tipografia, layout, diretrizes UX | 1 — antes de codar |
| 2 | [Awesome DESIGN.md](https://github.com/VoltAgent/awesome-design-md) (MIT) | Sistema de design de 134 marcas p/ referência | 2 |
| 3 | [Impeccable](https://github.com/pbakaus/impeccable) (Apache-2.0) | Vocabulário de design + detector de slop (`npx impeccable detect`) | 3 e 5 |
| 4 | [Hallmark](https://github.com/Nutlope/hallmark) (MIT) | Skill anti-slop: temas, `sloplint`, audit/redesign | 3 e 5 |
| 5 | [Open Design](https://github.com/nexu-io/open-design) (Apache-2.0) | Canvas local p/ comparar/iterar versões | 6 (opcional) |
| 6 | [React Bits](https://github.com/DavidHDev/react-bits) (ver LICENSE) | Componentes animados (WebGL, galerias 3D, microinterações) | 4, só React/Next |
| 7 | [Motion](https://github.com/motiondivision/motion) (MIT) | Animação com física de mola (ex-Framer Motion) | 4 |
| 8 | [React Three Fiber](https://github.com/pmndrs/react-three-fiber) (MIT) | 3D interativo em React (Three.js declarativo) | 4, só se 3D fizer sentido |
| 9 | [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) (BSD-3) | Agente abre a página, tira screenshot, inspeciona e corrige | 5 |

Pré-requisitos globais (uma vez por máquina): rode `scripts/install.ps1` (Windows) ou `scripts/install.sh` (Linux/macOS) desta skill — instala 1, 3, 4, 7(skill) e 9(cli). Itens 2, 5, 6, 7(lib), 8 são por projeto/referência, nunca globais.

## Fluxo

### 0. Preflight (ler antes de qualquer decisão)

1. Detecte a stack real do projeto (`package.json` etc.): React/Next, Vue, vanilla. Itens 6 e 8 exigem React; item 7 tem pacote Vue (`motion-v`). Stack incompatível → pule a fase, não force migração.
2. Confira o que já está instalado (`~/.agents/skills/`, `~/.claude/skills/`). Skill ausente → instale (ver mapa) **ou** aplique as regras destiladas da seção "Forma final" e avise o usuário qual caminho seguiu.
3. Identifique o job da página (vender, reservar, assinar, baixar) e o material real disponível: copy, fotos, números, logo. **Nada de fato, número, depoimento ou dado inventado** — sem material, pergunte uma vez ou use placeholder claramente marcado.

### 1. Fundação visual — ANTES de escrever código

Invoque a skill **ui-ux-pro-max** (se instalada) e produza o bloco `DECISÕES` (template em `assets/brief-design.md`): paleta com tokens semânticos em **OKLCH** (nada de hex solto no componente; brilho percebido uniforme), pareamento de fontes (máx. 2 famílias), escala tipográfica, ritmo de espaçamento, estilo, restrições de acessibilidade (contraste 4.5:1).

### 2. Referência de marca (opcional, se o usuário quiser um padrão específico)

Baixe **um** arquivo do Awesome DESIGN.md para a raiz do projeto como `DESIGN.md`:

```
https://raw.githubusercontent.com/VoltAgent/awesome-design-md/main/design-md/<marca>/DESIGN.md
```

Adapte tokens à marca do usuário. Referência de linguagem visual ≠ copiar logo, nome ou assets da marca citada.

### 3. Anti-slop — durante a construção

Use o vocabulário do **Impeccable** para dirigir ajustes ("mais respiro", "tensão visual", "hierarquia") e as regras do **Hallmark** como piso. Como complemento opcional, use [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) (MIT): `taste-skill` para direção de arte/referências e `taste-copywriting` para copy sem clichês de IA. Checklist destilado (vale mesmo sem as skills instaladas):

- Sem gradiente roxo/azul padrão de IA como identidade do hero.
- Sem eyebrow em caixa-alta espajada repetida acima de todo heading; sem "uma palavra colorida" em todo título.
- Sem pilha de cards idênticos (ícone+ título + texto) como layout inteiro; vary com assimetria, escala e respiro.
- Ícones SVG, nunca emoji como ícone. Texto de corpo ≥ 16px efetivos, foco visível, `prefers-reduced-motion` respeitado.
- Hero ocupa a primeira tela com a promessa + prova + ação principal visíveis; a página termina na ação do job (CTA real e funcional — form que promete envio precisa enviar).

### Revisão dos 22 padrões recorrentes

Use esta lista na fundação visual e na revisão do desktop e mobile. Evite adotar estes recursos por hábito. Quando houver uma razão ligada à marca, ao conteúdo ou à função, registre a escolha em DECISÕES. Nunca invente evidências ou estados do sistema.

| # | Padrão a observar | Orientação |
|---|-------------------|------------|
| 1 | Setas em todos os botões | Reserve setas para navegação ou continuidade quando ajudarem a entender a ação. |
| 2 | Pontos entre palavras | Evite sequências decorativas com `·`; use separadores apenas para organizar metadados. |
| 3 | Etiquetas acima dos títulos | Evite repetir eyebrows. Use quando identificarem uma categoria útil. |
| 4 | Fundo creme | Escolha o fundo pela identidade e legibilidade. Creme pode funcionar quando houver intenção editorial. |
| 5 | Palavra em itálico no título | Evite destacar uma palavra em serif itálica por padrão. Priorize a hierarquia do texto. |
| 6 | Brilhos para indicar IA | Evite usar ✦ como símbolo genérico de IA. Prefira rótulos claros para funções reais. |
| 7 | Tudo dentro de cards | Use contêineres para agrupar conteúdo relacionado. Evite cards aninhados sem função. |
| 8 | Roxo em toda a interface | Reserve cor para a identidade e a hierarquia. Evite roxo e gradientes como escolha automática. |
| 9 | Seções numeradas | Numere etapas quando houver sequência real. Para seções independentes, use títulos descritivos. |
| 10 | Pontos verdes piscando | Mostre status apenas quando houver informação verificável. Evite piscar como decoração. |
| 11 | Glow desfocado no hero | Evite luzes sem relação com a composição. Use iluminação quando houver fonte visual coerente. |
| 12 | Instrument Serif por padrão | Escolha fontes conforme a marca, o conteúdo e a leitura. Instrument Serif é uma opção entre várias. |
| 13 | Borda esquerda em dicas | Use bordas quando ajudarem a distinguir tipos de aviso. Varie a apresentação conforme a função. |
| 14 | Três cards com ícone | Evite trios repetidos de ícone, título e texto. Organize o conteúdo conforme sua importância. |
| 15 | Pills acima do título | Evite selos como “Novo” ou “v2.0” sem informação relevante e atual. |
| 16 | Repetição da palavra “real” | Troque afirmações vagas por descrições específicas e verificáveis. |
| 17 | Estatísticas inventadas | Nunca invente métricas, depoimentos ou clientes. Cite a fonte e o período dos dados ou omita a afirmação. |
| 18 | Frases de duas palavras | Evite slogans fragmentados em série. Escreva frases naturais e específicas para o público. |
| 19 | Fade ao rolar | Use animação quando comunicar algo. Mantenha o conteúdo acessível sem animação e respeite `prefers-reduced-motion`. |
| 20 | Dithering e grão | Use textura quando fizer parte da direção visual. Preserve contraste, nitidez e desempenho. |
| 21 | Travessões (`—`) em excesso | Evite usar travessão como cacoete em toda frase. Prefira pontuação direta (vírgula, ponto ou dois-pontos). |
| 22 | Botões pill por padrão | Evite `rounded-full` em todo botão por hábito. Siga o raio do sistema e reserve pill para badges/tags ou quando a marca pedir. |

Na revisão, procure repetições na página inteira e no texto. Corrija escolhas automáticas, preserve padrões justificados e confira o resultado nas capturas. Registre em VALIDAÇÃO os padrões encontrados e as correções relevantes. Dados inventados devem sempre ser removidos ou substituídos por dados comprovados.

### Regras adicionais de acabamento

- Evite gradientes roxos e sombras exageradas. Use sombras com intensidade coerente com a elevação dos elementos.
- Substitua emojis usados como ícones de interface por ícones Lucide de 16 px como referência. Ajuste o tamanho à função e dê nome acessível aos controles.
- Use no máximo duas famílias tipográficas por card, de preferência compartilhadas com o restante da interface.
- Priorize uma única ação primária com botão preenchido por tela. Apresente ações secundárias como links ou botões de contorno quando fizer sentido. Em fluxos com ações independentes, preserve a hierarquia de cada contexto.
- **Lei de Fitts:** mantenha a ação principal com área de clique generosa e fácil de alcançar (sobretudo no mobile), em vez de botões pequenos ou afastados do fluxo.
- **Lei de Hick:** reduza as opções visíveis ao essencial em menus e telas de decisão; menos escolhas simultâneas aceleram a ação.

### Acabamento técnico (CSS)

- **Raio concêntrico:** em contêineres arredondados aninhados, calcule o raio interno como `border-radius: max(0px, calc(var(--raio-externo) - var(--padding)))` para evitar cantos tortos ou valores negativos.
- **Bordas com transparência:** prefira `1px solid rgb(0 0 0 / 0.1)` no tema claro e `1px solid rgb(255 255 255 / 0.1)` no escuro em vez de cinza hex sólido, para misturar bem com qualquer superfície.
- **Paleta e gradientes em OKLCH:** prefira tokens `oklch(L C H)` para brilho percebido uniforme e `linear-gradient(in oklch ...)` quando usar gradiente, evitando o meio acinzentado.
- **Traço do ícone proporcional ao texto:** ajuste `stroke-width` dos ícones ao peso e tamanho da fonte ao lado (sem fixar um único valor para a página toda).
- **Máscara com fade em carrosséis/listas horizontais:** aplique `mask-image: linear-gradient(90deg, transparent, #000 12% 88%, transparent)` para não cortar seco nas bordas.
- **Profundidade no dark mode por elevação de superfície:** crie hierarquia com degraus de luminosidade (fundo < card < menu/popover) em vez de depender de `box-shadow`.
- **Altura de viewport no mobile:** use `100dvh` em vez de `100vh` em seções de tela cheia para não esconder botões sob a barra do navegador.
- **Blur na troca de ícone (opcional, sutil):** uma transição rápida com `filter: blur(...)` → `blur(0)` pode suavizar trocas de estado, mas não é obrigatória — é mais pesada para renderizar que `transform`/`opacity` e exige respeito a `prefers-reduced-motion`.
- **`mix-blend-mode: multiply` (uso restrito):** só em fundo claro com foto de produto em fundo branco puro; quebra no dark mode e pode deixar áreas brancas do produto transparentes.
- **Imagens leves e carregamento correto:** prefira WebP ou AVIF em vez de PNG pesado e use `loading="lazy"` nas imagens fora da primeira tela. **Nunca** aplique lazy load na imagem principal do hero (LCP).

### 4. Construção — movimento e 3D sob demanda

Escolha o mínimo que serve à página; acumular libs é outro jeito de parecer template.

- **Motion** (transições/mola): `npm install motion` → `import { motion } from "motion/react"` (Vue: `motion-v`). Duração 150–300ms, animar transform/opacity, nunca width/height.
- **React Bits** (só React/Next): 1–2 componentes no hero no máximo. `npx shadcn@latest add @react-bits/<Componente>-TS-TW` ou copie pela aba Code de reactbits.dev. Confira a LICENSE do repo antes de redistribuir componente copiado.
- **Cue (opcional, complemento ao React Bits):** [madewithcue/cuedesign](https://github.com/madewithcue/cuedesign) (MIT, 75+ componentes de arquivo único em React 18/19 + TS; alguns em HTML/CSS/JS). Útil para UI de produto polida — cada pasta traz um `PROMPT.md` para adaptar à stack. Mantenha o limite de 1–2 componentes, passe `backdrop={false}` ao embutir no app e substitua as fotos de demo (imagens de terceiros não entram no MIT).
- **React Three Fiber** (só com justificativa de produto — ex.: produto 3D é o assunto): `npm install three @types/three @react-three/fiber` (v9 = React 19, v8 = React 18). Lazy-load o `<Canvas>`, respeite mobile/reduced-motion e tenha fallback estático.

#### Interação e resposta

- **Resposta imediata (< 400 ms):** todo clique deve gerar retorno visual rápido (estado ativo, atualização otimista ou loading imediato); atrasos acima disso quebram a sensação de fluidez.
- **Skeleton loading screens:** em carregamentos visíveis, prefira esqueletos com a forma real do conteúdo em vez de spinner genérico de "carregando...", reduzindo *layout shift* e mantendo a página com cara de produto acabado.
- **Confirmação visual de estado:** ao concluir uma ação (ex.: Salvar → Salvo), confirme com ícone, cor ou micro-pulso sutil além de trocar o texto.
- **Continuidade espacial:** quando um card abrir em tela ou modal, prefira transição contínua (ex.: `layout` no Motion) para o olho acompanhar a origem.
- **Modal com foco isolado:** ao abrir um modal, escureça (e, se couber, recue levemente) o fundo para concentrar a atenção.
- **Uso frequente sem animação:** menus, abas e atalhos repetidos o tempo todo devem abrir instantaneamente, sem transições que atrasam o usuário.
- **Revelar com máscara (`clip-path`):** para imagens ou seções de destaque, considere uma abertura leve via `clip-path` em vez de repetir *fade* genérico ao rolar.
- **Skills complementares de motion e acabamento (opcional):** [emilkowalski/skills](https://github.com/emilkowalski/skills) (MIT). Use sob demanda — sem instalar todas — em especial `emil-design-eng`, `review-animations`, `improve-animations`, `remove-animations`, `animation-performance`, `fix-layout-shift` e `break-ui`.

### 5. Validação visual real — nunca entregue sem ver renderizar

1. Suba o dev server. Conecte o **Chrome DevTools MCP** (config em `REFERENCIAS.md`; alternativa sem MCP: CLI `chrome-devtools` do mesmo pacote).
2. Screenshot desktop + mobile, inspecione layout/console/performance, corrija desalinhamento e repita até passar.
3. Rode os detectores: `npx impeccable detect http://localhost:<porta>` (exit code 2 = achados) e, com Hallmark instalado, `sloplint --render` na página. Corrija os achados do piso (contraste, layout mobile, foco) — achados de acabamento, só se houver motivo registrado.
4. **Checklist mínimo de publicação:** favicon configurado; marca d'água da plataforma removida (quando aplicável); páginas de **Política de Privacidade** e **Termos e Condições** presentes quando houver coleta de dados, conta ou venda; domínio personalizado conectado no deploy final.

### 6. Comparar versões (opcional)

Com o **Open Design** instalado (`od mcp install <agent-do-seu-harness>`), abra as variantes no canvas local lado a lado e itere a escolhida. Sem ele, compare screenshots antes/depois manualmente.

## Forma Final da Página (contrato positivo)

Uma página deste estúdio **é**: ideia visual única ligada ao produto · hierarquia clara em 3 segundos · tokens de cor/fonte consistentes · movimento que comunica estado · 3D/WebGL só onde é o assunto · screenshot aprovado em desktop e mobile.
Uma página deste estúdio **não é**: gradiente roxo-azul padrão · cards empilhados iguais · copy inventada ("milhares de clientes felizes" sem fonte) · hero vazio com formulário decorativo.

## Contrato de Entrega

Ao terminar, reporte nestas 4 seções: **DECISÕES** (paleta/fontes/layout/referência) · **BUILD** (libs/componentes escolhidos e porquê) · **VALIDAÇÃO** (screenshots desktop/mobile + resultado dos detectores) · **FALTA** (o que não deu pra instalar/validar e o fallback usado). Nunca declare "pronto" sem a seção VALIDAÇÃO preenchida com evidência real.

## Erros Comuns

| Erro | Correção |
|------|----------|
| Instalar os 9 de uma vez e empilhar tudo na página | Instale o global uma vez; por projeto, só o que a fase pede |
| Forçar R3F/WebGL em página que não é sobre 3D | 3D só com justificativa de produto (fase 4) |
| Copiar o `DESIGN.md` de uma marca e usar nome/logo dela | Adaptar tokens; referência é linguagem, não identidade |
| Codar direto e "embelezar" no fim | Fase 1 (DECISÕES) é pré-requisito do código |
| Entregar sem screenshot | Fase 5 é obrigatória; sem MCP, use a CLI ou screenshot manual |
| Stack Vue/vanilla receber instrução de React Bits/R3F | Preflight da fase 0 manda pular |
