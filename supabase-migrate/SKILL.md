---
name: supabase-migrate
description: Apply Supabase schema migrations to the linked hosted project (supabase migration list --remote, supabase db push --remote --yes) and verify them. Use when the user says "apply the migrations", "push the schema", "db push", after adding a file under supabase/migrations/, or before a deploy needs new schema.
allowed-tools: Read, Grep, Glob, Bash(supabase *), Bash(git status *), Bash(git log *)
---

# Supabase migrate

Land `supabase/migrations/*.sql` on the linked hosted project, then prove every local migration is recorded remote. Forward-only: apply, verify, stop.

Production target prints on every command (`target.project_ref`). WealthTrack = `uubmlbtvsqjxmapaihju`. Never run `db reset` / `db pull`-driven overwrites against the linked project.

## Procedure

1. **Pending set** — `supabase migration list --remote`
   - Output contains one JSON line (`{"migrations":[…]}`). Entries with `"remote":""` are pending; `local` == `remote` everywhere else means clean.
   - Local stack down is fine: plain `migration list` (no `--remote`) fails with `ECONNREFUSED 127.0.0.1` — always pass `--remote`.
   - Expect exactly the files you added. Foreign pending file → stop, report, do not push.
2. **Author rules** (when writing the migration):
   - One logical change per file; name `YYYYMMDDHHMMSS_snake_case.sql`.
   - Expand-only by default: add columns nullable/defaulted, widen CHECK by drop+re-add, create indexes `concurrently` when the table is hot.
   - Destructive steps (drop column/table, delete rows, re-narrow a constraint) need explicit user authorization in the same turn, stated rollback path, and their own migration.
   - Never edit an already-applied migration — the remote history has it; write a new file.
3. **Apply** — `supabase db push --remote --yes`
   - `--yes` only after step 1 showed the expected pending set.
4. **Verify** — rerun `supabase migration list --remote`; every `local` must have a non-empty `remote`. Push exit 0 + all recorded = done (Postgres validates each statement on apply; a failing CHECK scan aborts the push).

Stop after verify. Do not author contract/rollback migrations unless asked.

## Pitfalls

- The npm wrapper (`supabase.ps1`) writes progress and update banners to stderr; PowerShell raises `NativeCommandError` and the tool may report exit 1 even on success. Judge by exit code **and** the JSON `"message"` (`"Finished supabase db push."`), not stderr text.
- PowerShell 5.1: no `&&`; run steps as separate calls or `;`.
- `migration list` without `--remote` targets the local Docker stack, not production.
- Local verification path (optional, needs `supabase start`): same push without `--remote`, then `supabase db reset` re-applies all migrations from scratch — local only, never linked.
