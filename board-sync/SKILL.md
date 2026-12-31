---
name: board-sync
description: Sync GitHub Projects board Status columns with issue labels and open/closed state. Use when a project board looks stale, after closing or relabeling issues, before status reviews, or when asked to update or sync the project board.
allowed-tools: Read, Grep, Glob, Bash(gh *), Bash(git status *), Bash(git fetch *)
---

# Board sync

Keep a GitHub Projects board honest: **Status** must match status labels and whether the issue is open or closed. Works for any owner/repo/project once configured.

Board Status is a **field**, separate from labels — set both when they drift. Sync **only moves cards**; it never opens or closes issues. Do not invent columns or rename Status options.

## Mapping (default)

| Issue state | Labels (first match wins) | Board Status |
|-------------|---------------------------|--------------|
| closed | any | Done |
| open | `status:ready` + in PR / `status:in_progress` | In progress |
| open | open PR / `status:review` | Review |
| open | `status:ready` | Ready |
| open | `status:plan` | Plan |
| open | `status:research` or no status label | Research |

If this repo uses different label names, map them the same way and record the map in `references/`.

## Procedure

1. **Configure once** — discover project id, Status field id, option ids (see `references/wealthtrack.md` for a known example; re-discover with the GraphQL snippet there if fields changed).
2. **Snapshot** — run the sync script (preferred) or the commands in `references/powershell-gh.md`:
   - project items: number, Status, labels, item id
   - issues: `gh issue list --state all --json number,state,labels`
3. **Diff and apply**
   - closed + Status ≠ Done → **Done**
   - open + Status ≠ label map → mapped status
   - open issue with `status:*` **missing from project** → add item, then set Status
4. **Report** — short table: moved, added, ambiguous (no/conflicting status labels).

## Script

Run (do not read unless debugging):

```powershell
# From skill directory or repo root; pass project number and owner
./scripts/sync.ps1 -ProjectNumber 3 -Owner "@me" -Repo "wendreof/WealthTrack" -Apply
```

Omit `-Apply` for a dry-run report only.

## When to run

- After any issue close, reopen, or status-label change you performed
- When the user says the board is stale or asks to sync it
- Before a planning session that treats the board as source of truth (SDLC: Maintain / close the loop)

## Load only if needed

- Skills board (project 4, Research/Plan/Ready/In progress/Review/Done): `references/skills-board.md`
- WealthTrack board (project 3, same vocabulary): `references/wealthtrack.md`
- Raw `gh` / PowerShell pitfalls: `references/powershell-gh.md`

Re-discover field ids with `gh project field-list <n> --owner "@me" --format json` (avoid GraphQL `user(login:)` in PowerShell — quotes get stripped).
