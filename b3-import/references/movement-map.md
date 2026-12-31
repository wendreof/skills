# Movement → ledger type map

| B3 label | Ledger type | Notes |
|----------|-------------|--------|
| Dividendo | `dividend` | |
| Juros Sobre Capital Próprio | `jcp` | |
| Rendimento | `fii_income` | Broad FII/ETF yield on B3 |
| Compra | `buy` | From negociação |
| Venda | `sell` | |
| Aplicação | `application` | Fixed income in — add type if missing |
| Resgate | `redemption` | Fixed income out — add type if missing |
| Transferência - Liquidação | `buy` | Position in at reference price (cost basis); cash may not have moved |
| Direito de Subscrição | **skip** | Product decision: do not import |
| Unknown | skip + count | Do not invent a mapping |

## New types (`application` / `redemption`)

- DB: widen `ledger_entries_type_check`
- Domain: `EntryType` union; UI `ENTRY_TYPES` / `ENTRY_TYPE_LABELS`
- Accrual: application ≈ buy principal tranche; redemption ≈ sell pro-rata reduction

## Dedup

- File: SHA-256 of bytes → refuse identical re-import
- Row natural key: date + ticker + type + quantity + value
