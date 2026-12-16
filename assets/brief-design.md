# Brief de design — DECISÕES (preencher ANTES de codar)

Produto/página:
Job da página (vender / reservar / assinar / baixar / outro):
Público:
Ação principal (o CTA que a página termina fazendo):
Material real disponível (copy, fotos, screenshots, números — com fonte):

## Direção visual

Ideia visual única ligada ao produto (material, textura, objeto, foto real):
Referência de marca usada, se houver (Awesome DESIGN.md / nenhuma):
Estilo (ex.: editorial, brutalista refinado, minimal quente — 1 direto, sem misturar):

## Tokens

- Canvas/fundo:
- Superfície (cards/painéis):
- Tinta principal / secundária:
- Cor de ação (CTA) — contraste vs. canvas ≥ 4.5:1 confirmado:
- Acento (uso pontual):

Fontes: display/body = ______ / ______ (máx. 2 famílias)
Escala tipográfica (display → corpo 16px, razão usada):
Espaçamento base (múltiplo de __px) / container máximo:

## Proibido nesta página

- [ ] Gradiente roxo/azul padrão de IA
- [ ] Eyebrow em caixa-alta espajada em todo heading
- [ ] Grid de cards idênticos como layout inteiro
- [ ] Emoji como ícone
- [ ] Número/depoimento/fato inventado
- [ ] Outro: ______

## Movimento / 3D

Motion (Moção) entra onde comunica estado: ______ (ou "nenhum")
React Bits (componente + porquê): ______ (ou "não usado")
React Three Fiber 3D (justificativa de produto): ______ (ou "não usado")

## Checklist do piso (nunca shippa sem)

- [ ] Contraste de texto ≥ 4.5:1 · foco visível · `prefers-reduced-motion`
- [ ] Layout mobile sem quebra nem scroll horizontal
- [ ] Alvos de toque ≥ 44px
- [ ] Formulários prometidos realmente funcionam
- [ ] Screenshot desktop + mobile aprovado (fase 5)
