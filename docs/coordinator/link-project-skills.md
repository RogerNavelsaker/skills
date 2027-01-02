## What it does

`link-project-skills` manages one compatibility link: `.claude/skills -> ../.agents/skills`. It does not create instruction aliases or touch `.codex/skills` or `.gemini/skills`.

## When to reach for it

Invoke this user-only skill from the coordinator profile, passing an explicit repository path when targeting another checkout. `--init` creates only missing `.agents/skills/.gitkeep` and `.claude/skills`; existing files, directories, and links stay unchanged. `--dry-run` previews and `--check` verifies without writing.

## Common questions

**What gets replaced?** Default mode may replace a wrong symlink into `.agents/skills`, or a `.claude/skills` directory holding only links into that source. `--init` never replaces an existing path. Files, foreign links, and directories with other contents are reported and preserved.

**Does it create instruction files?** No. Repository instructions stay in root `AGENTS.md`; the initializer creates no `CLAUDE.md`, `CLAUDE.local.md`, `GEMINI.md`, or `AGENTS.override.md` links. Existing Codex and Gemini skill paths are not inspected or changed.

**Is it safe to run twice?** Yes. A correct Claude link and existing `.gitkeep` are no-ops.

## It's working if

`nu scripts/link.nu --check <repo-root>` exits 0 when `.claude/skills` is correct, regardless of Codex/Gemini paths. `nu scripts/test-init.nu` passes its disposable fixtures.

## Where it fits

This coordinator skill is part of the [coordinator (main-agent) profile](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/README.md). It pairs with [sync-llm-config](../shared/sync-llm-config.md), which handles global `~/.agents` configuration.
