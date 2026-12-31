# skills

Personal agent skills for wendreof. Portable workflows for any repo; WealthTrack is one example, not a hardcode.

## Methodology: RPI

Default delivery cycle (see [`rpi-flow`](rpi-flow/SKILL.md)):

**Research → Plan → ready → Implement → evidence → PR → owner merge → close → ff working branch**

- Prefer a `develop` branch for work and `main` for owner-approved merges ("merge it").
- One ready tracer in flight; PRs cite `Closes #n` when an issue exists.
- [`board-sync`](board-sync/SKILL.md) keeps GitHub Projects aligned with status labels and closed state.

## Skills

| Skill | Portable? | Use when |
|-------|-----------|----------|
| [`board-sync`](board-sync/SKILL.md) | Yes — any project | Board stale; after close/label changes |
| [`rpi-flow`](rpi-flow/SKILL.md) | Yes — any RPI repo | Feature/bugfix under Research→Plan→ready→merge |
| [`b3-import`](b3-import/SKILL.md) | Domain (B3/BR investments) | B3 Excel/PDF import and movement→ledger map |

## Install (this machine)

Repo: `C:\Users\wendreof\Documents\GitHub\skills` (edit on `develop`).

```powershell
$repo = "$env:USERPROFILE\Documents\GitHub\skills"
$skills = "$env:USERPROFILE\.agents\skills"
foreach ($s in @('board-sync','rpi-flow','b3-import')) {
  $link = Join-Path $skills $s
  $target = Join-Path $repo $s
  if (Test-Path $link) { $i = Get-Item $link -Force; if ($i.LinkType) { [System.IO.Directory]::Delete($link) } else { Remove-Item -Recurse -Force $link } }
  New-Item -ItemType Junction -Path $link -Target $target | Out-Null
}
```

Junctions keep repo edits live for the agent without copying.

## Conventions

- One directory per skill: `SKILL.md` with YAML frontmatter (`name`, `description`).
- Description: third person, WHAT + trigger terms; portable skills must not assume one repo.
- Put repo-specific ids (projects, option ids) in an **Example** section at the bottom, not in the main procedure.
- Keep `SKILL.md` concise; English body; no secrets; EN-US commits.