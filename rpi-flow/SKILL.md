---
name: rpi-flow
description: Run an RPI issue workflow (Research → Plan → status:ready → implement → evidence → PR → owner merge → close → ff develop) in any repo that uses it. Use when starting a feature or bugfix under RPI, or when asked about issue status, tracers, or the next gate.
---

# RPI flow

**RPI** = Research → Plan → Implement (with a human at every gate). Source of truth for *product* intent is usually `intent.md` or the issue itself. Code never starts without `status:ready`. One ready tracer at a time.

Adapt names (branch `develop`/`main`, label vocabulary) to the repo; the cycle does not change.

## Cycle

1. **Research** — issue labeled `status:research`. Problem, options, risks, open decisions. Exit: owner **GO / NO-GO**.
2. **Plan** — with GO: acceptance criteria, expected files, tests that prove the work (born red first). No product code. Owner applies **`status:ready`**.
3. **Implement** — only the current `status:ready` issue. Each step green in the test suite before the next. PR cites `Closes #n`. Evidence comment on the issue (commands run, proving test, notes).
4. **Merge** — only when the owner says **"merge it"** (or clearly asks to merge). Then merge the PR, ensure the issue closes, **fast-forward the working branch** (usually `develop` → `main` merge commit) and push.
5. **Board** — run **board-sync** so the card moves (Done after close).

If a finding changes the plan, return to Research or Plan — do not widen the diff mid-implementation.

## Rules

- Issues, PRs, commit messages: **EN-US** (unless the repo says otherwise). App UI language follows the product (WealthTrack: pt-BR).
- Prefer small tracers with one proving test story over mega-issues.
- Research umbrellas may exist in parallel; only one is coded at a time.
- After merge: no leftover `status:ready` unless the owner asked for the next one.
- Secrets never enter the repo; CI may scan for them.

## Typical commands (PowerShell-safe)

```powershell
# Multi-line / spaced bodies: always --body-file
gh issue create --title "..." --label "status:research" --body-file .\tmp-issue.md
gh issue comment <n> --body-file .\tmp-comment.md
gh pr create --title "..." --body-file .\tmp-pr.md
gh pr merge <n> --merge          # only after owner approval

gh issue edit <n> --remove-label status:research --add-label status:plan

# After merge: ff working branch to main
git fetch origin
git checkout develop
git merge --ff-only origin/main
git push origin develop
```

PowerShell notes: no `||` / `&&` (use `if ($?)`); quote `"@me"`; avoid inline `--jq` with spaces.

## Gates before PR

Run the repo's own gates (WealthTrack example):

```powershell
corepack pnpm install
corepack pnpm typecheck
corepack pnpm lint
corepack pnpm test
corepack pnpm build
```

Web UI work: before HTML/CSS/screen JS, `npx modern-web-guidance@latest search` and `retrieve` when the repo requires MWG (see AGENTS.md).

## Evidence comment template

```markdown
## Evidence
- Commands: <gates run> (pass counts)
- Proving test: <test name>
- Notes: <decisions / follow-ups>
```