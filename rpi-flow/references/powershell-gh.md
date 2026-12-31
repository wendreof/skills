# gh + PowerShell (RPI)

- Quote `"@me"`.
- No `||` / `&&` — use `if ($?) { … }`.
- `--body-file` for any multi-line or spaced body.
- Labels: `gh issue edit <n> --remove-label status:research --add-label status:plan`
- Merge only after owner says "merge it": `gh pr merge <n> --merge`
- After merge to main, ff develop:

```powershell
git fetch origin
git checkout develop
git merge --ff-only origin/main
git push origin develop
```

See also `../board-sync/references/powershell-gh.md` for project field edits.
