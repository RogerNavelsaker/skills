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
