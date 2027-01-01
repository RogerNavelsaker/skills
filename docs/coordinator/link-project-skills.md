## What it does

`link-project-skills` makes a repository's `.agents/skills/` visible to Claude Code, Codex, and Gemini by creating `.claude/skills`, `.codex/skills`, and `.gemini/skills` as relative symlinks to `../.agents/skills`.

## When to reach for it

Invoke this user-only skill from the coordinator profile, passing an explicit repository path when targeting another checkout. `--init` creates only missing setup paths and preserves every existing path; use `--no-instruction-links` when repository policy prohibits `CLAUDE.md` and `GEMINI.md`. `--dry-run` previews and `--check` verifies without writing.

## Common questions

**What gets replaced?** Default mode may replace a link already pointing into `.agents/skills`, or a directory holding nothing but such links. `--init` never replaces any existing destination, including broken symlinks. Real files, foreign links, and links elsewhere are reported and left unchanged.

**Is it safe to run twice?** Yes. A correct link is reported as `ok` and left alone.

With `--init`, a missing `AGENTS.md` causes both instruction links to be reported as skipped. An existing `AGENTS.md` must resolve to a file; a directory, special path, or broken link is reported as invalid. The regression fixture is `nu scripts/test-init-mixed-conflict.nu`; it checks that a blocked Claude destination remains intact while Codex and Gemini links are created and the command exits nonzero.

## It's working if

`nu scripts/link.nu --check` exits 0 and prints only `ok:` lines, or prints nothing when `.agents/skills` is absent. For a new repository, pass its absolute path to `nu scripts/link.nu --init <repo-root>`.

## Where it fits

This coordinator skill is part of the [coordinator (main-agent) profile](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/README.md). It pairs with [sync-llm-config](../shared/sync-llm-config.md), which handles global `~/.llm` configuration.
