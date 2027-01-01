## What it does

`sync-llm-config` streams global rules and prompts from the skills repository into `~/.llm`, then maintains a marked block in `~/.llm/AGENTS.md` that holds the rule contents inline, because Codex does not expand `@` imports. It can read from GitHub or a local checkout and can link Claude, Codex, and Gemini agent files to the same guidance file.

## When to reach for it

Invoke this user-only skill when updating the global LLM configuration from this repository. Use `--dry-run` to review planned writes and `--source <local-path>` to sync an unpushed tree.

## Common questions

**Does it clone the repository?** No. It lists GitHub directory contents and fetches each file directly.

**What does `--link-agents` change?** It creates the three supported agent-file symlinks under `~/.claude`, `~/.codex`, and `~/.gemini`.

## It's working if

The rule and prompt files appear under `~/.llm`, and the managed block in `~/.llm/AGENTS.md` contains each synced rule file's contents in path order while surrounding content remains intact.

## Where it fits

This shared skill owns synchronization of the repository's root `rules/` and `prompts/` directories into a user's global configuration. See the [profile guide](https://github.com/RogerNavelsaker/skills/blob/main/docs/profiles.md).
