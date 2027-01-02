---
name: sync-llm-config
description: "Stream global rules and prompts from RogerNavelsaker/skills into ~/.agents and update its managed rule block."
disable-model-invocation: true
---

Run `scripts/sync.nu` to sync repository rules and prompts into `~/.agents`. The script streams files directly; it does not clone the repository.

## Commands

Use `--source <local-path>` to sync from a local repository tree. `--dry-run` prints planned changes without writing files. `--link-agents` creates safe links for Claude, Codex, Gemini, and Pi (`~/.pi/agent/AGENTS.md`) to `~/.agents/AGENTS.md`; existing customized files, directories, or links to another target cause a preflight error and remain untouched. Existing links already pointing to the canonical file are preserved.

The managed block in `~/.agents/AGENTS.md` holds the contents of each `rules/*.md` file inline, sorted by path, because Codex does not expand `@` imports. Text outside the markers remains intact. The script refuses to write if a rule file contains either marker. Synced rules and prompts are managed copies and may be replaced by a later sync. Skills, `personas/`, lock files, backups, disabled skills, and archived entries already in `~/.agents` are preserved; the sync does not install or prune them.

## Moving from ~/.llm

Normal sync never reads, changes, or removes `~/.llm`. First review the legacy tree yourself, including `AGENTS.md`, `rules/`, `prompts/`, and any `personas/`. Preserve it as the rollback copy. Run `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --source <checkout> --dry-run` and review output, then run without `--dry-run` to populate managed rules/prompts. This is safe even if `~/.agents` already exists.

To explicitly preserve and copy legacy content before repointing compatible harness targets, run `nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --source <checkout> --repoint-agents --link-agents --dry-run`, inspect every planned path, then repeat without `--dry-run`. Migration copies only `AGENTS.md`, `rules/`, `prompts/`, and `personas/`; old backups, archives, the `skills` symlink, skill backups, and disabled skills stay in `~/.llm` and are never copied. It backs up those four allowed roots, including nested and hidden files, once under `~/.llm/backups/migration-<timestamp>/`. A completion marker prevents duplicate backups on retry; preexisting backup trees remain untouched and are not copied recursively. Existing `~/.agents/rules/` and `~/.agents/prompts/` files win conflicts during legacy copy without blocking. The following normal source sync refreshes repository-managed paths while preserving destination-only rules and prompts. Existing skills and `.skill-lock.json` remain bytewise unchanged. No legacy source entry is removed or overwritten; migration adds only its backup and completion marker under legacy `backups/`. When legacy harness symlinks point at `~/.llm/AGENTS.md`, include both `--repoint-agents --link-agents` in the dry-run and real command; the script repoints those exact legacy links only after preflight and backup. Without `--repoint-agents`, legacy links, foreign symlinks (including dangling ones), customized files, and directories cause a preflight refusal. Links already pointing at the canonical file remain unchanged. Keep the original `~/.llm` tree and migration backups until the new setup has been used and verified. Do not remove them as part of this migration.

Rollback: remove only harness links you verified point to `~/.agents/AGENTS.md`, then restore the prior harness targets from the preserved `~/.llm` tree or your separately reviewed backup. The migration does not delete old backups, disabled skills, or archived entries. Resolve any target collision by moving or merging it manually after making your own backup; the script never overwrites a customized target.

## Drift warning

`--check` writes nothing. It compares `~/.agents/AGENTS.md`'s managed block and the files in `~/.agents/rules/` against a fresh sync. Stale configuration prints one warning line naming the sync command and exits 1; a match prints nothing and exits 0. `--max-age <duration>` reuses GitHub rule contents cached in `~/.cache/sync-llm-config/rules.json`; offline or rate-limited GitHub exits 0 silently. `--source` compares against a local tree with no network.

To warn from den, add this line to `den.toml`; the coordinator owns that file:

```toml
[hooks]
on_enter = "nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --check --max-age 1hr"
```

`on_enter` runs for `den env shell` and plain `den env activate`, not for Nushell integrations that load environment only through `den --json env activate`. Editing a den manifest requires `den trust allow` again.

For Nushell sessions without the den hook, put this in the Nushell config instead:

```nu
if $nu.is-interactive and ("~/.agents/skills/sync-llm-config/scripts/sync.nu" | path expand | path exists) {
  do -i { ^nu ("~/.agents/skills/sync-llm-config/scripts/sync.nu" | path expand) --check --max-age 1day }
}
```
