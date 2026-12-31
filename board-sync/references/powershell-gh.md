# gh + PowerShell pitfalls (board and RPI)

- Quote `"@me"` — unquoted `@me` breaks `--owner`.
- No `||` / `&&` in Windows PowerShell 5.1 — use `if ($?) { … }`.
- Prefer `--body-file` over inline `--body` when the text has spaces or newlines.
- Avoid inline `--jq` with spaces; parse with `ConvertFrom-Json` in PowerShell.
- `gh project item-edit`: use `--id` (item), `--project-id`, `--field-id`, `--single-select-option-id`. There is no `--item-id` / `--project-field-option-id`.
- `gh issue list --json` then `ConvertFrom-Json`; do not interpolate complex `--jq` in PowerShell strings without careful quoting.
- Each shell tool invocation is a new process — env vars and `Add-Type` do not persist across calls.
- Prefer `gh project field-list` / `gh project item-list` over GraphQL `user(login: "…")` — PowerShell strips quotes and GraphQL errors with `invalid value`.
- Skills board and WealthTrack both use **Research / Plan / Ready / In progress / Review / Done**. Always check `field-list` before mapping.
- `updateProjectV2Field` takes **`fieldId` only** (no `projectId`). `singleSelectOptions` **replaces the whole list**; each option needs `name`, `color`, `description` (required). Keep existing option `id`s to preserve card assignments; omit `id` only for new options.
