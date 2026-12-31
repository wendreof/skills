# Example: skills board (project 4)

Owner `wendreof`, project number **4** ("skills board"), repo `wendreof/skills`. Private project.

**Status vocabulary matches WealthTrack:** Research / Plan / Ready / In progress / Review / Done.

| Token | Value |
|-------|--------|
| project id | `PVT_kwHOARECjM4Bxse_` |
| Status field | `PVTSSF_lAHOARECjM4Bxse_zhvjdhw` |
| Research | `f75ad846` |
| Plan | `c2cb936a` |
| Ready | `8465292d` |
| In progress | `47fc9ee4` |
| Review | `ef23dfee` |
| Done | `98236657` |

## Label → Status (same as default map)

See `SKILL.md` Mapping — Research / Plan / Ready / In progress / Review / Done.

Skills already on `develop` with `status:ready` and no open PR → **Done** (closed or merged work).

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
