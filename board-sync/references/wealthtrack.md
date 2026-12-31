# Example: WealthTrack project field ids

Owner `wendreof`, project number **3** ("WealthTrack"), repo `wendreof/WealthTrack`.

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

## Re-discover

```powershell
gh project list --owner "@me" --format json
gh api graphql -f query='query { user(login: "wendreof") { projectV2(number: 3) { id fields(first: 15) { nodes { ... on ProjectV2SingleSelectField { id name options { id name } } } } } } }'
gh project item-list 3 --owner "@me" --limit 100 --format json
```

PowerShell: always quote `"@me"`.

## Set Status (manual one-off)

```powershell
# Friendly
gh project item-edit 3 --owner "@me" --url "https://github.com/wendreof/WealthTrack/issues/66" --field "Status" --value "Plan"

# Scripted (node ids) — flag is --id, option flag is --single-select-option-id
gh project item-edit --id "PVTI_..." --project-id "PVT_kwHOARECjM4AP1wt" --field-id "PVTSSF_lAHOARECjM4AP1wtzgKHM6s" --single-select-option-id "dcbf42ff"
```
