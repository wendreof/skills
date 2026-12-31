# Example: WealthTrack project field ids

Owner `wendreof`, project number **3** ("WealthTrack"), repo `wendreof/WealthTrack`. Public.

**Status vocabulary:** Research / Plan / Ready / In progress / Review / Done.

| Token | Value |
|-------|--------|
| project id | `PVT_kwHOARECjM4AP1wt` |
| Status field | `PVTSSF_lAHOARECjM4AP1wtzgKHM6s` |
| Research | `5977e164` |
| Plan | `dcbf42ff` |
| Ready | `b829fd87` |
| In progress | `830f55d9` |
| Review | `8696a701` |
| Done | `65fdb4d1` |

Export before `-Apply`:

```powershell
$env:BOARD_OPT_DONE = "65fdb4d1"
# ... remaining options ...
```

For the **skills** board (project 4, same Status vocabulary), see `skills-board.md`.

## Re-discover

```powershell
gh project list --owner "@me" --format json
gh project field-list 3 --owner "@me" --format json
gh project item-list 3 --owner "@me" --limit 100 --format json
```

PowerShell: always quote `"@me"`. Prefer `gh project field-list` over GraphQL `user(login: …)` (quote stripping).

## Set Status (manual one-off)

```powershell
# Friendly
gh project item-edit 3 --owner "@me" --url "https://github.com/wendreof/WealthTrack/issues/66" --field "Status" --value "Plan"

# Scripted (node ids) — flag is --id, option flag is --single-select-option-id
gh project item-edit --id "PVTI_..." --project-id "PVT_kwHOARECjM4AP1wt" --field-id "PVTSSF_lAHOARECjM4AP1wtzgKHM6s" --single-select-option-id "dcbf42ff"
```
