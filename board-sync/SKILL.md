---
name: board-sync
description: Sync GitHub Projects board columns with issue labels and state. Use when the board looks stale, after closing or relabeling issues, before status reviews, or when asked to update/sync the project board.
---

# Board sync

Keep the GitHub Projects board honest: column Status must match each issue's `status:*` label and open/closed state.

## Mapping

| Issue state | Labels | Board Status |
|-------------|--------|--------------|
| open | `status:research` | Research |
| open | `status:plan` | Plan |
| open | `status:ready` | Ready |
| open | `status:ready` + work started (or `status:in_progress` if used) | In progress |
| open | in PR review | Review |
| closed | any | Done |
| open | no status label | Research (or leave and report) |

Board Status is a separate field from labels — always set both when they drift.

## Commands (PowerShell-safe)

Always quote `"@me"`. Prefer `gh project` over raw GraphQL for edits.

```powershell
# List items with board Status
gh project item-list 3 --owner "@me" --limit 50 --format json

# Add an issue to the project (returns item id)
gh project item-add 3 --owner "@me" --url https://github.com/wendreof/WealthTrack/issues/66

# Set Status option (option ids for WealthTrack project 3)
# Research=5977e164  Plan=dcbf42ff  Ready=b829fd87
# In progress=830f55d9  Review=8696a701  Done=65fdb4d1
gh project item-edit --project-id PVT_kwHOARECjM4AP1wt --item-id <PVTI_...> --field-id PVTSSF_lAHOARECjM4AP1wtzgKHM6s --project-field-option-id 65fdb4d1
```

Field IDs (owner `wendreof`, project number **3**, title WealthTrack):

- Project id: `PVT_kwHOARECjM4AP1wt`
- Status field id: `PVTSSF_lAHOARECjM4AP1wtzgKHM6s`

If ids change, re-fetch:

```powershell
gh api graphql -f query='query { viewer { projectV2(number: 3) { id fields(first: 10) { nodes { ... on ProjectV2SingleSelectField { id name options { id name } } } } } } }'
```

## Sync procedure

1. List project items (number, title, state, board Status, labels).
2. List open + closed issues in the target repo (`gh issue list --state all --limit 100`).
3. For each project item:
   - If issue **closed** and Status ≠ Done → set Done.
   - If issue **open** and Status ≠ label map → set Status from `status:*` label.
4. For each **open** issue with a `status:*` label **missing from the project** → `gh project item-add`, then set Status.
5. Report a short table: what moved, what was added, anything ambiguous (no status label).

## When to run

- After any issue close, reopen, or `status:*` label change you performed.
- When the user says the board is stale or asks to sync/update it.
- Before a planning session that reads the board as source of truth.

Do not invent columns or rename Status options. Do not close issues as part of sync — only move cards.