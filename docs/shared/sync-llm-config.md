# sync-llm-config

`sync-llm-config` streams global rules and prompts from the skills repository into `~/.agents`, then maintains a marked block in `~/.agents/AGENTS.md` with rule contents inline because Codex does not expand `@` imports. It can read from GitHub or a local checkout, safely link Claude, Codex, Gemini, and Pi, and warn when canonical configuration has drifted. The installed skill name and script path remain `sync-llm-config/scripts/sync.nu`.

## Run and review

Use `/sync-llm-config`, or run `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu`. Add `--source <local-path>` for a checkout and `--dry-run` to review writes. The rule and prompt files appear under `~/.agents`; the managed rule block is sorted by path and text outside it stays intact. Rules/prompts are managed copies and can be replaced by later syncs. Skills, `personas/`, locks, backups, disabled skills, and archived entries are not pruned.

`--check` writes nothing. It compares the managed block and `~/.agents/rules/` to a fresh sync. Stale configuration prints one warning and exits 1; a match exits 0. `--max-age <duration>` reuses cached rules; offline/rate-limited GitHub exits silently. `--source` avoids network access.

## Legacy ~/.llm migration

A normal sync does not inspect or modify `~/.llm`. Review the legacy tree, including `AGENTS.md`, `rules/`, `prompts/`, and `personas/`, and retain it untouched for rollback. Populate canonical managed files with `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --source <checkout> --dry-run`, review, then repeat without `--dry-run`.

For explicit preservation/copy, use `--repoint-agents --link-agents --dry-run`, review, then repeat without dry-run. Migration copies only `AGENTS.md`, `rules/`, `prompts/`, and `personas/`; other legacy entries such as `backups/`, archive directories, the `skills` symlink, skill backups, and `skills-disabled/` stay in `~/.llm` and are never copied. A timestamped backup of those four allowed roots, including nested and hidden files, is made once under `~/.llm/backups/`. A completion marker avoids duplicate backups on retry; preexisting backup trees remain untouched and are not copied recursively. During the copy, existing `~/.agents/rules/` and `~/.agents/prompts/` paths win conflicts with legacy copies without blocking. The normal source sync then refreshes repository-managed files; local-only destination rules and prompts remain. Existing skills and `.skill-lock.json` are untouched bytewise. With `--repoint-agents --link-agents`, links that resolve exactly to `~/.llm/AGENTS.md` are repointed after the full collision preflight and backup. Without `--repoint-agents`, those same links cause a refusal. A preexisting customized target, directory, dangling link, or foreign symlink causes a refusal; existing links to the canonical file remain. No legacy source entry is removed or overwritten; migration adds only its backup and completion marker under legacy `backups/`.

Rollback by removing only links verified to point at `~/.agents/AGENTS.md`, then relink each harness target to the preserved `~/.llm/AGENTS.md`. For example, in Nushell run `rm ~/.claude/CLAUDE.md; ln -s ~/.llm/AGENTS.md ~/.claude/CLAUDE.md` and repeat for Codex, Gemini, and Pi paths. The original managed-file copy is also available under `~/.llm/backups/migration-<timestamp>/AGENTS.md`. Keep `~/.llm`, migration backups, disabled skills, and archived entries; this workflow does not clean them.

Run the isolated migration regression checks from the repository root with `nu skills/shared/sync-llm-config/scripts/test-repoint.nu`. The test uses a disposable HOME and XDG directories under `.cache/` and removes its scratch directory after a passing run.

For den, add the following hook to `den.toml` (the coordinator owns that file):

```toml
[hooks]
on_enter = "nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --check --max-age 1hr"
```

`on_enter` runs for `den env shell` and plain `den env activate`, not Nushell integrations using only `den --json env activate`; manifest edits require `den trust allow`.
