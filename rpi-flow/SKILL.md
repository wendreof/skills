---
name: rpi-flow
description: Run WealthTrack's RPI issue workflow (Research → Plan → status:ready → implement → evidence → PR → owner merge → close → ff develop). Use when starting any feature or bugfix in the WealthTrack repo, or when asked about issue status, tracers, or the next gate.
---

# RPI flow (WealthTrack)

Source of truth: `intent.md` (product) and this cycle. Humans keep every judgment gate. Code never starts without `status:ready`.

## Cycle

1. **Research** — issue with `status:research`. Problem, scope options, risks, open decisions. Exit: owner GO / NO-GO.
2. **Plan** — with GO: acceptance criteria, expected files, tests born red. No product code. Owner applies `status:ready`.
3. **Implement** — **one** `status:ready` issue at a time. Each step green in Vitest before the next. PR cites `Closes #n`. Evidence comment on the issue (what ran, what proved it).
4. **Merge** — only when the owner says **"merge it"** (or equivalent). Then: `gh pr merge N --merge`, close is automatic via `Closes #n`, **ff `develop` to main's merge commit and push**.
5. **Board** — run `board-sync` so the card moves (Done after close).

If a finding changes the plan, go back to Research or Plan — do not widen the diff.

## Rules

- Issues/PRs/commits: **EN-US**. UI: **pt-BR**.
- One tracer (ready issue) in flight; research umbrellas may exist in parallel but do not code them.
- Prefer small tracers with one proving test story over mega-issues.
- After merge: no leftover `status:ready` issues unless the owner asked for the next one.

## Commands (PowerShell quirks)

```powershell
# Body with spaces: always --body-file, never inline --body
gh issue create --title "..." --label "status:research" --body-file .\tmp-issue.md
gh issue comment 66 --body-file .\tmp-comment.md
gh pr create --title "..." --body-file .\tmp-pr.md
gh pr merge 65 --merge   # only after owner says "merge it"

# Labels
gh issue edit 66 --remove-label status:research --add-label status:plan

# ff develop after merge to main
git fetch origin
git checkout develop
git merge --ff-only origin/main
git push origin develop
```

PowerShell: no `||` / `&&` chaining (use `if ($?)`); quote `"@me"`; no inline `--jq` with spaces.

## Gates before PR

```powershell
corepack pnpm install
corepack pnpm typecheck
corepack pnpm lint
corepack pnpm test
corepack pnpm build
# secrets must not appear in apps/web
# CI runs the same + e2e when configured
```

MWG: before any HTML/CSS/screen JS, `npx modern-web-guidance@latest search` and `retrieve`.

## Evidence comment template

```markdown
## Evidence
- Commands: typecheck / lint / test / build (counts)
- Proving test: <name>
- Notes: <decisions or follow-ups>
```