---
name: b3-import
description: Parse B3 investor statement exports (Excel movimentação + negociação, PDF extrato) into WealthTrack ledger entries. Use when implementing or debugging B3 import, discussing movimentacao/negociacao xlsx, or mapping B3 movement types to entry types.
---

# B3 import (WealthTrack)

Issue context: investments-first pivot (#66). Excel is the primary path; PDF is best-effort.

## Exports (investidor.b3.com.br)

| File | Sheet | Role |
|------|-------|------|
| `movimentacao-YYYY-MM-DD-*.xlsx` | `Movimentação` | Income, transfers, rights, applications |
| `negociacao-YYYY-MM-DD-*.xlsx` | `Negociação` | Trades (Compra/Venda) |
| `movimentacao-*.pdf` | — | Same as Excel movimentação, 42-page layout; accents break naive PDF text extract |

Never commit real exports (PII: name, CPF, institutions). Tests use synthetic fixtures only.

## Excel layouts (confirmed 2026-12-31)

**Movimentação** header row 0:

`Entrada/Saída | Data | Movimentação | Produto | Instituição | Quantidade | Preço unitário | Valor da Operação`

- Dates `DD/MM/YYYY`; amounts plain decimals (`1.21`, `0.203`); `Entrada/Saída` = Credito/Debito.
- `Produto` = `TICKER - full name`.
- Rights rows often have ` - ` for price/value.

**Negociação** header row 0:

`Data do Negócio | Tipo de Movimentação | Mercado | Prazo/Vencimento | Instituição | Código de Negociação | Quantidade | Preço | Valor`

- `Tipo de Movimentação`: Compra, Venda (and possibly others — count before assuming).
- `Mercado`: Mercado à Vista, Mercado Fracionário, Renda Fixa, …

Parser lives in `packages/imports` (pure TS, no React/Supabase/fetch). Browser loads XLSX/PDF and passes rows in.

## Movement → EntryType map (owner D2)

| B3 label | EntryType | Notes |
|----------|-----------|--------|
| Dividendo | `dividend` | |
| Juros Sobre Capital Próprio | `jcp` | |
| Rendimento | `fii_income` | B3's broad yield label for FII/ETF |
| Compra | `buy` | From negociação (and any compra rows) |
| Venda | `sell` | |
| Aplicação | `application` | **New** type — fixed income in |
| Resgate | `redemption` | **New** type — fixed income out |
| Transferência - Liquidação | `buy` | Position in at reference price (cost basis); cash may not have moved |
| Direito de Subscrição | **skip** | Owner D2: do not import |
| Unknown label | skip + count in report | Do not invent mapping |

New types: widen `ledger_entries_type_check`, `EntryType`, `ENTRY_TYPE_LABELS`, portfolio + accrual (application≡buy tranche, redemption≡sell pro-rata).

## Dedup

- File-level: SHA-256 of file bytes → refuse re-import of identical file.
- Overlapping date ranges across two exports: define one rule in the plan (prefer: skip rows whose natural key already exists: date+ticker+type+qty+value).

## PDF

`pdf-parse` garbles accents (B3 font cmap). Prefer validating `pdfjs-dist` or `pdftotext -layout` against the real file before committing. Excel first; PDF can be a follow-up if validation fails.

## PII

No holder name, CPF, or full account numbers in git, issues, PRs, or logs. Redact in research comments.