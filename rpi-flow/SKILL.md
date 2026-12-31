---
name: rpi-flow
description: Run an RPI issue workflow (Research → Plan → status:ready → implement → evidence → PR → owner merge → close → ff develop) aligned with the AI-native SDLC playbook. Use when starting a feature or bugfix under RPI, or when asked about issue status, tracers, intent, or the next gate.
allowed-tools: Read, Grep, Glob, Bash(git *), Bash(gh *), Bash(corepack pnpm *)
---

# RPI flow

**RPI** = Research → Plan → Implement, human at every gate. Maps to the [AI-native SDLC playbook](https://academy.claude.com/courses/ai-native-sdlc-playbook): intent/plan → design → build → test → deploy → maintain.

- Product intent: `intent.md` (or equivalent) in the **product** repo — this skill does not replace it.
- Code never starts without **`status:ready`**. **One** ready tracer at a time.
- Skills = institutional knowledge for *how* to run the cycle; CLAUDE.md = always-on rules; hooks = approval gates (not this skill).

## Cycle ↔ playbook

| RPI | Playbook | Exit gate |
|-----|----------|-----------|
| **Research** (`status:research`) | Plan + Design (intent, requirements) | Owner **GO / NO-GO** |
| **Plan** (`status:plan` → owner sets `status:ready`) | Design + plan mode | Acceptance, expected files, proving test (born red); no product code |
| **Implement** | Build | Each step green; PR `Closes #n`; evidence comment |
| **Evidence / gates** | Test (feedback loop) | typecheck, lint, test, build (+ MWG if UI) |
| **Merge** ("merge it") | Deploy | PR merge, issue closes, ff `develop` → push |
| **board-sync** | Maintain | Card matches labels/state |

If a finding changes the plan, return to Research or Plan — do not widen the diff.

## Rules

- Issues, PRs, commits: **EN-US** unless the repo says otherwise. Product UI language follows the product (WealthTrack: pt-BR).
- Prefer small tracers with one proving test story.
- Research umbrellas may parallel; only one is coded.
- After merge: no leftover `status:ready` unless the owner asked for the next one.
- Secrets never enter the repo.

## Commands

Full PowerShell-safe snippets: `references/powershell-gh.md`. Evidence template: `references/evidence.md`.

```powershell
gh issue create --title "..." --label "status:research" --body-file .\tmp-issue.md
gh issue edit <n> --remove-label status:research --add-label status:plan
gh pr create --title "..." --body-file .\tmp-pr.md
gh pr merge <n> --merge          # only after owner approval
git fetch origin; git checkout develop; git merge --ff-only origin/main; git push origin develop
```

## Gates before PR (example: pnpm monorepo)

```powershell
corepack pnpm install
corepack pnpm typecheck
corepack pnpm lint
corepack pnpm test
corepack pnpm build
```

UI work: before HTML/CSS/screen JS, `npx modern-web-guidance@latest search` and `retrieve` when the repo requires MWG.

## Load only if needed

- Evidence comment template → `references/evidence.md`
- gh/PowerShell quirks → `references/powershell-gh.md`
