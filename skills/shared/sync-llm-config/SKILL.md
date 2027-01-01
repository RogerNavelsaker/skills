---
name: sync-llm-config
description: "Stream global rules and prompts from RogerNavelsaker/skills into ~/.llm and update the managed block in ~/.llm/AGENTS.md."
disable-model-invocation: true
---

# Sync global LLM configuration

Run `scripts/sync.nu` to sync repository rules and prompts into `~/.llm`. The script streams files directly; it does not clone the repository.

```nu
nu scripts/sync.nu
nu scripts/sync.nu --repo RogerNavelsaker/skills --branch main
nu scripts/sync.nu --source /path/to/skills
nu scripts/sync.nu --dry-run
nu scripts/sync.nu --link-agents
```

Use `--source` to sync from a local repository tree. `--dry-run` prints planned changes without writing files. `--link-agents` also links Claude, Codex, and Gemini agent files to `~/.llm/AGENTS.md`.

The managed block in `~/.llm/AGENTS.md` holds the contents of each `rules/*.md` file inline, sorted by path, because Codex does not expand `@` imports. Existing blocks, including ones with `@` imports or literal `\n`, are replaced; text outside the markers is kept. The script refuses to write if a rule file contains either marker.

## Drift check

`--check` writes nothing. It compares the managed block in `~/.llm/AGENTS.md` and the files in `~/.llm/rules/` against what a sync would produce. If they differ, it prints one warning line naming the sync command and exits 1; otherwise it prints nothing and exits 0. Add `--max-age <duration>` to reuse GitHub rule contents cached in `~/.cache/sync-llm-config/rules.json` within that age, with no network call. A 5-second network timeout, or an offline or rate-limited GitHub, exits 0 silently. `--source` compares against a local tree with no network.

Run it from a den `on_enter` hook so that entering a directory warns about a stale global configuration:

```toml
[hooks]
on_enter = "nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --check --max-age 1hr"
```

`--max-age` and `--check` must be used together; `--max-age` alone is an error.
