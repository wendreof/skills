---
name: b3-import
description: Parse B3 investor statement exports (Excel movimentação and negociação, PDF extrato) into investment ledger entries. Use when implementing or debugging B3 import, discussing movimentacao or negociacao xlsx, or mapping B3 movement types to entry types.
allowed-tools: Read, Grep, Glob
---

# B3 import

B3 (Brasil, Bolsa, Balção) investor portal exports. Primary path: **Excel**; PDF is best-effort. Pure parser (no React/network/DB); the host app loads files and passes rows in.

## Exports

| File | Sheet | Role |
|------|-------|------|
| `movimentacao-*.xlsx` | `Movimentação` | Income, transfers, rights, applications |
| `negociacao-*.xlsx` | `Negociação` | Trades (Compra / Venda) |
| `movimentacao-*.pdf` | — | Same as Excel movimentação; naive extract mangles accents |

**Never commit real exports** (PII: name, CPF, account). Synthetic fixtures only in git. Redact PII in issues/PRs/logs.

## Workflow

1. Identify which export(s) the user has (movimentação and/or negociação).
2. Parse to a neutral row model (see `references/excel-layouts.md` for columns).
3. Map movement labels → ledger types (see `references/movement-map.md`). Unknown labels: skip + count; do not invent.
4. Dedup: file SHA-256 refuse re-import; row key date+ticker+type+qty+value for overlaps.
5. If adding `application` / `redemption`: widen DB check, domain union, UI labels; accrual ≈ buy tranche / sell pro-rata.

## PDF (optional)

Validate `pdfjs-dist` or `pdftotext -layout` against a real file before committing. Ship Excel first; PDF can be a follow-up issue.

## Load only if needed

- Excel column layouts → `references/excel-layouts.md`
- Movement → ledger map (includes D2 skip rules) → `references/movement-map.md`
