# Example: skills board (project 4)

Owner `wendreof`, project number **4** ("skills board"), repo `wendreof/skills`. Private project.

**Status vocabulary differs from WealthTrack:** Todo / In Progress / Done — not Research / Plan / Ready.

| Token | Value |
|-------|--------|
| project id | `PVT_kwHOARECjM4Bxse_` |
| Status field | `PVTSSF_lAHOARECjM4Bxse_zhvjdhw` |
| Todo | `f75ad846` |
| In Progress | `47fc9ee4` |
| Done | `98236657` |

## Label → Status (this board)

| Issue state | Labels | Board Status |
|-------------|--------|--------------|
| closed | any | Done |
| open | `status:ready` (implemented / waiting merge) or work merged on develop without open PR | Done *or* Todo — prefer **Done** when the skill file is on `develop` |
| open | work actively being edited | In Progress |
| open | planned / not started | Todo |

When syncing with the generic script, map:

- `status:research` / `status:plan` → **Todo**
- `status:ready` + open PR or active edit → **In Progress**
- closed or skill already on `develop` and no open PR → **Done**

## Re-discover

```powershell
gh project field-list 4 --owner "@me" --format json
gh project item-list 4 --owner "@me" --limit 100 --format json
gh project list --owner "@me" --format json
```

Prefer `gh project field-list` over GraphQL `user(login: …)` — PowerShell strips quotes and GraphQL rejects bare `wendreof`.

## Set Status (manual)

```powershell
gh project item-edit 4 --owner "@me" --url "https://github.com/wendreof/skills/issues/1" --field "Status" --value "Done"

# Scripted
gh project item-edit --id "PVTI_..." --project-id "PVT_kwHOARECjM4Bxse_" --field-id "PVTSSF_lAHOARECjM4Bxse_zhvjdhw" --single-select-option-id "98236657"
```
