---
name: board-sync
description: Sync GitHub Projects board columns with issue labels and state. Use when a project board looks stale, after closing or relabeling issues, before status reviews, or when asked to update or sync the project board.
---

# Board sync

Keep a GitHub Projects board honest: the Status column must match each issue's status labels and open/closed state. Works for any owner/repo/project once configured.

## Mapping (default)

| Issue state | Labels (first match wins) | Board Status |
|-------------|---------------------------|--------------|
| closed | any | Done |
| open | `status:ready` + in PR / `status:in_progress` | In progress |
| open | in open PR, label `status:review` or PR-linked | Review |
| open | `status:ready` | Ready |
| open | `status:plan` | Plan |
| open | `status:research` or no status label | Research |

Board **Status** is a field separate from labels — set both when they drift. Do not invent columns or rename Status options. Sync only moves cards; it never closes or opens issues.

## Discover config (run once per project)

```powershell
# Projects for owner (use "@me" quoted in PowerShell)
gh project list --owner "@me" --format json

# Items + current Status + labels
gh project item-list <number> --owner "@me" --limit 100 --format json

# Status field id + option ids
gh api graphql -f query='query { user(login: "<owner>") { projectV2(number: <n>) { id fields(first: 15) { nodes { ... on ProjectV2SingleSelectField { id name options { id name } } } } } } }'
```

Record: project id (`PVT_...`), Status field id (`PVTSSF_...`), option ids for Research / Plan / Ready / In progress / Review / Done.

## Commands

```powershell
# Add issue to project (prints item id PVTI_...)
gh project item-list <number> --owner "@me" --format json
gh api graphql -f query='mutation { addProjectV2ItemById(input: {projectId: "PVT_...", contentId: "<issue-node-id>"}) { item { id } } }'
# or: gh project item-add <number> --owner "@me" --url <issue-url>   # if supported by your gh version

# Set Status option (machine: node ids; --id is the item, not --item-id)
gh project item-edit --id "PVTI_..." --project-id "PVT_..." --field-id "PVTSSF_..." --single-select-option-id <option-id>

# Or by issue URL + field name (friendlier)
gh project item-edit 3 --owner "@me" --url "<issue-url>" --field "Status" --value "Done"
```

Always quote `"@me"`. Prefer `gh project` with `--url` / `--value` for humans; use `--id` + `--single-select-option-id` for scripts.

## Sync procedure

1. Snapshot project items: number, title, board Status, labels, item id.
2. Snapshot issues: `gh issue list --state all --json number,state,labels,title` (and open PRs if you use a Review column).
3. For each project item:
   - issue **closed** and Status ≠ Done → set **Done**
   - issue **open** and Status ≠ mapped label status → set mapped status
4. For each **open** issue with a status label **missing from the project** → add item, then set Status.
5. Report: moves, additions, ambiguous items (no status label / conflicting labels).

## When to run

- After any issue close, reopen, or status-label change you performed
- When the user says the board is stale or asks to sync it
- Before a planning session that treats the board as source of truth

## Example (WealthTrack)

Owner `wendreof`, repo `wendreof/WealthTrack`, project number **3** ("WealthTrack"):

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

Re-discover ids if the project fields change; do not assume they are permanent.