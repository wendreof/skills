# WealthTrack brief

Pinned design direction for every WealthTrack screen. Research source: issue wendreof/WealthTrack#67 (15 screenshots, B3 Área do Investidor + grana). When this brief pins an axis, it overrides the skill's free-axis guidance.

## Identity

- Investments-only product. No bank, net-worth, or liabilities surfaces (routes hidden per D1).
- pt-BR copy, BRL values (`formatBRL` from `@/lib/asset-schema`). Money never through raw `number` — Decimal in domain logic, strings at the edges.
- Dark by default: black/gray/green. Left sidebar, 6 routes: Início, Carteira, Operações, Importar, Assistente, Ajustes.
- Tone: plain verbs, sentence case, active voice. CTA names the outcome ("Importar 12 lançamento(s)"). Errors state what happened and the fix, never apologize.

## Stack constraints

- React 19 + Tailwind + shadcn-style components (`@/components/ui/*`: button, card, input, label) + recharts. Reuse house components before inventing variants.
- Run `npx modern-web-guidance@latest search` before any HTML/CSS/screen JS (repo AGENTS.md). Baseline, no polyfill.
- Charts: recharts, values labeled directly on marks (no legend-only encoding), current period highlighted in green, others muted gray.
- Quality floor: responsive to mobile, visible keyboard focus, `prefers-reduced-motion` respected, WCAG contrast on dark.

## Adopted layout patterns (issue #67, adopt now)

1. **Sentence hero** (Início): full-width banner — "Seu patrimônio subiu/reduziu R$ X (Y%) nos últimos 30 dias" + "recebeu R$ Z em proventos nos últimos 90 dias", big total + as-of date + hide toggle. Inline red/green in the sentence, not KPI tiles.
2. **Highlight cards with allocation bar**: 2–3 cards (by institution / by class) — big %, label, thin progress bar.
3. **Allocation tabs** (Carteira): Produto / Classe / Instituição over donut (total in hole) + legend rows "% — value".
4. **Expandable class rows** (Carteira): class name + asset-count chip + % da carteira + value + chevron → holdings.
5. **Proventos monthly bars** (Início): value labels on bars, current month highlighted, totals as chips below, right-side CTA link.
6. **Card header pattern**: title + as-of date + right text-link CTA ("Ver operações →") on every dashboard card. Consistency, zero logic.
7. **Últimas movimentações feed** (Início): compact list — ticker + name, date, type badge, value.

Later tracer (do not build now): filter chips + search, dual donuts, benchmark vs Ibovespa/CDI, percentile views, sunburst, proventos calendar, sidebar flyout.

## Composition

- Spend boldness in one place per screen — the hero is the memorable element; everything else stays quiet.
- 2-col asymmetric grid on Início: wide chart card left, narrow list card right.
- Tabs sit directly above content, pill/underline. Period chips under the metric, above the chart.
- Line lengths < 80 chars. No ALL-CAPS labels, no eyebrow labels above headings, no single-word accent colors in headlines (upstream tells — and they collide with the green accent).
