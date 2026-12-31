# Excel layouts (confirmed 2026-12-31 exports)

## Movimentação — sheet `Movimentação`, header row 0

`Entrada/Saída | Data | Movimentação | Produto | Instituição | Quantidade | Preço unitário | Valor da Operação`

- Dates `DD/MM/YYYY`; amounts plain decimals (`1.21`, `0.203`)
- `Entrada/Saída` = Credito / Debito
- `Produto` = `TICKER - full name`
- Rights rows often ` - ` for price and value

## Negociação — sheet `Negociação`, header row 0

`Data do Negócio | Tipo de Movimentação | Mercado | Prazo/Vencimento | Instituição | Código de Negociação | Quantidade | Preço | Valor`

- `Tipo de Movimentação`: Compra, Venda (count others before assuming a closed set)
- `Mercado`: Mercado à Vista, Mercado Fracionário, Renda Fixa, …

## Sample sizes (owner file, not in git)

- movimentação: ~344 data rows
- negociação: ~157 data rows (Compra ~133, Venda ~23 in one export)
