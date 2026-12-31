# skills

Personal agent skills for wendreof. Source of truth for workflows reused across repos.

## Methodology: RPI

This repo follows the same **RPI** cycle as WealthTrack (`intent.md` / `rpi-flow`):

**Research → Plan → ready → Implement → evidence → PR → owner merge → close → ff develop**

- Work lands on **`develop`**; **`main`** only receives merges the owner approved ("merge it").
- One change in flight when practical; PRs cite the issue when there is one.
- `board-sync` keeps any GitHub Projects board aligned with `status:*` labels and closed state.

## Skills

| Skill | Use when |
|-------|----------|
| [`board-sync`](board-sync/SKILL.md) | GitHub Projects board is stale; after close/label changes |
| [`rpi-flow`](rpi-flow/SKILL.md) | Any WealthTrack feature/bugfix; Research→Plan→ready→merge cycle |
| [`b3-import`](b3-import/SKILL.md) | B3 Excel/PDF statement import and movement→ledger mapping |

## Install (this machine)

Repo path: `C:\Users\wendreof\Documents\GitHub\skills` (branch `develop` for edits).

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

Junctions keep edits in this repo live for the agent without copying.

## Conventions

- One directory per skill: `SKILL.md` with YAML frontmatter (`name`, `description`).
- Description: third person, includes WHAT + trigger terms.
- Keep `SKILL.md` concise; details in the body, not nested links unless needed.
- English for skill body; UI copy for WealthTrack stays pt-BR in app code only.
- Commit messages EN-US; no secrets in skill bodies.