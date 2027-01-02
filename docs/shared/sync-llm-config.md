# sync-llm-config

`sync-llm-config` streams global rules and prompts from the skills repository into `~/.agents`, then maintains a marked block in `~/.agents/AGENTS.md` with rule contents inline because Codex does not expand `@` imports. It can read from GitHub or a local checkout, safely link Claude, Codex, Gemini, and Pi, and warn when canonical configuration has drifted. The installed skill name and script path remain `sync-llm-config/scripts/sync.nu`.

## Run and review

Use `/sync-llm-config`, or run `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu`. Add `--source <local-path>` for a checkout and `--dry-run` to review writes. The rule and prompt files appear under `~/.agents`; the managed rule block is sorted by path and text outside it stays intact. Rules/prompts are managed copies and can be replaced by later syncs. Skills, `personas/`, locks, backups, disabled skills, and archived entries are not pruned.

`--check` writes nothing. It compares the managed block and `~/.agents/rules/` to a fresh sync. Stale configuration prints one warning and exits 1; a match exits 0. `--max-age <duration>` reuses cached rules; offline/rate-limited GitHub exits silently. `--source` avoids network access.

## Legacy ~/.llm migration

A normal sync does not inspect or modify `~/.llm`. Review the legacy tree, including `AGENTS.md`, `rules/`, `prompts/`, and `personas/`, and retain it untouched for rollback. Populate canonical managed files with `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --source <checkout> --dry-run`, review, then repeat without `--dry-run`.

For explicit preservation/copy, use `--repoint-agents --dry-run`, review, then repeat without dry-run. It copies a timestamped backup of the legacy tree, including nested and hidden files, once under `~/.llm/backups/`, copies legacy entries missing from `~/.agents`, and halts on different-content conflicts. A completion marker avoids duplicate backups on retry; existing backups remain untouched and are not copied recursively. Resolve conflicts manually and retry. No legacy file is removed or modified. Then separately review `--link-agents --dry-run` and run `--link-agents`; links cover `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.gemini/GEMINI.md`, and `~/.pi/agent/AGENTS.md`. A preexisting customized target, directory, or foreign symlink causes a refusal; existing links to the canonical file remain.

Rollback by removing only links verified to point at `~/.agents/AGENTS.md`, and restore previous harness targets from preserved legacy content or a reviewed backup. Keep `~/.llm`, migration backups, disabled skills, and archived entries; this workflow does not clean them.

For den, add the following hook to `den.toml` (the coordinator owns that file):

```toml
[hooks]
on_enter = "nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --check --max-age 1hr"
```

`on_enter` runs for `den env shell` and plain `den env activate`, not Nushell integrations using only `den --json env activate`; manifest edits require `den trust allow`.
