# skills

Portable agent skills for wendreof. Follows:

- [The AI-native SDLC playbook](https://academy.claude.com/courses/ai-native-sdlc-playbook) — intent → design → build → test → deploy → maintain
- [Configuration and multi-file skills](https://academy.claude.com/courses/introduction-to-agent-skills/configuration-and-multi-file-skills) — frontmatter, descriptions, `allowed-tools`, progressive disclosure

## SDLC map

| Playbook stage | This repo |
|----------------|-----------|
| Plan | Product `intent.md` lives in each product repo; issues start as Research |
| Design | Plan section on the issue (acceptance, files, proving test) before code |
| Build | [`rpi-flow`](rpi-flow/SKILL.md) — one `status:ready` tracer; skills = institutional knowledge (not CLAUDE.md dump) |
| Test | Evidence comment: gates + proving test; feedback loop back to Research/Plan if the plan breaks |
| Deploy | Owner "merge it" → PR merge → ff `develop`; [`board-sync`](board-sync/SKILL.md) moves the card |
| Maintain | Board + issue state stay honest; metrics/retro can become a new research issue |

CLAUDE.md / AGENTS.md hold always-on rules for a repo. **Skills** hold *how to run a workflow* when triggered. Hooks (where used) hold approval gates — not documented here as skills.

## Skills

| Skill | Portable | Progressive disclosure |
|-------|----------|------------------------|
| [`board-sync`](board-sync/SKILL.md) | Any GitHub Project | `scripts/sync.ps1`, `references/skills-board.md`, `references/wealthtrack.md` |
| [`rpi-flow`](rpi-flow/SKILL.md) | Any RPI repo | `references/powershell-gh.md`, `references/evidence.md` |
| [`b3-import`](b3-import/SKILL.md) | B3 / BR investments | `references/excel-layouts.md`, `references/movement-map.md` |
| [`supabase-migrate`](supabase-migrate/SKILL.md) | Any Supabase repo | commands only (pending set → push → verify) |
| [`frontend-design`](frontend-design/SKILL.md) | UI design + WealthTrack screens | `references/wealthtrack.md` (brief); forked from anthropics/skills, Apache-2.0 in `LICENSE.txt` |

### Boards

| Project | Number | Status options |
|---------|--------|----------------|
| [skills board](https://github.com/users/wendreof/projects/4) | 4 | Research, Plan, Ready, In progress, Review, Done |
| WealthTrack | 3 | Research, Plan, Ready, In progress, Review, Done |

Both boards share the same Status vocabulary. `board-sync` uses the default label map (see `SKILL.md`).

### Authoring rules (from the skills course)

- Frontmatter: `name`, `description` (WHAT + WHEN, third person, trigger keywords), optional `allowed-tools` (pre-approve only what the skill always needs; prefer narrow `Bash(git …)` patterns over bare `Bash`).
- **SKILL.md under ~500 lines.** Details in `references/`; runnable logic in `scripts/` — *run* scripts, do not paste their source into context.
- One skill directory; link supporting files one level deep with *when to load* instructions.
- No secrets in skill bodies. Repo-specific IDs live in an Example / reference file.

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

Junctions keep repo edits live for the agent.

## Conventions

- English skill bodies; EN-US commits; pt-BR only in product UI code.
- Delivery default: `develop` work, `main` only after owner approval (RPI / playbook Deploy stage).
- One ready tracer at a time; PR cites `Closes #n` when an issue exists.
