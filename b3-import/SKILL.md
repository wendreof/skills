---
name: b3-import
description: Parse B3 investor statement exports (Excel movimentação and negociação, PDF extrato) into investment ledger entries. Use when implementing or debugging B3 import, discussing movimentacao or negociacao xlsx, or mapping B3 movement types to entry types.
---

# B3 import

B3 (Brasil, Bolsa, Balção) investor portal exports. Primary path: **Excel**. PDF is best-effort. Domain mapping targets a ledger with types like buy/sell/dividend/jcp/fii_income (WealthTrack `packages/imports` + `packages/domain`).

## Exports (investidor.b3.com.br)

| File | Sheet | Role |
|------|-------|------|
| `movimentacao-YYYY-MM-DD-*.xlsx` | `Movimentação` | Income, transfers, rights, applications |
| `negociacao-YYYY-MM-DD-*.xlsx` | `Negociação` | Trades (Compra / Venda) |
| `movimentacao-*.pdf` | — | Same as Excel movimentação; naive PDF text extract mangles accents |

Never commit real exports (PII: name, CPF, account). Tests use synthetic fixtures only. Redact PII in issues and PRs.

## Excel layouts (confirmed 2026-12-31)

**Movimentação** — header row 0:

`Entrada/Saída | Data | Movimentação | Produto | Instituição | Quantidade | Preço unitário | Valor da Operação`

- Dates `DD/MM/YYYY`; amounts as plain decimals (`1.21`); `Entrada/Saída` = Credito/Debito
- `Produto` = `TICKER - full name`
- Rights rows often have ` - ` for price and value

**Negociação** — header row 0:

`Data do Negócio | Tipo de Movimentação | Mercado | Prazo/Vencimento | Instituição | Código de Negociação | Quantidade | Preço | Valor`

- `Tipo de Movimentação`: Compra, Venda (count others before assuming a closed set)
- `Mercado`: Mercado à Vista, Mercado Fracionário, Renda Fixa, …

Parser should be pure (no React/network/DB). Browser (or CLI) loads the file and passes rows in.

## Movement → ledger type map

| B3 label | Ledger type | Notes |
|----------|-------------|--------|
| Dividendo | `dividend` | |
| Juros Sobre Capital Próprio | `jcp` | |
| Rendimento | `fii_income` | Broad FII/ETF yield label on B3 |
| Compra | `buy` | From negociação |
| Venda | `sell` | |
| Aplicação | `application` | Fixed income in — add type if missing |
| Resgate | `redemption` | Fixed income out — add type if missing |
| Transferência - Liquidação | `buy` | Position in at reference price (cost basis); cash may not have moved |
| Direito de Subscrição | **skip** | Do not import (product decision) |
| Unknown | skip + count in report | Do not invent a mapping |

If adding `application` / `redemption`: widen DB check constraint, domain union, UI labels; accrual treats application like a buy tranche and redemption like a sell pro-rata reduction.

## Dedup

- File-level: SHA-256 of bytes → refuse identical re-import
- Row natural key for overlaps: date + ticker + type + quantity + value

## PDF

`pdf-parse` garbles B3 font accents. Validate `pdfjs-dist` or `pdftotext -layout` against a real file before committing to a library. Ship Excel first; PDF can be a follow-up.

## PII

No holder name, CPF, or full account numbers in git, issues, PRs, CI logs, or screenshots.