## What it does

`link-project-skills` makes a repository's `.agents/skills/` visible to Claude Code, Codex, and Gemini by creating `.claude/skills`, `.codex/skills`, and `.gemini/skills` as relative symlinks to `../.agents/skills`.

## When to reach for it

Invoke this user-only skill in a repository that keeps project skills under `.agents/skills/`. Use `--dry-run` to preview and `--check` to verify without writing.

## Common questions

**What gets replaced?** Only a link already pointing into `.agents/skills`, or a directory holding nothing but such links. Real files, foreign links, and links elsewhere are never changed; the script reports them and exits 1.

**Is it safe to run twice?** Yes. A correct link is reported as `ok` and left alone.

## It's working if

`nu scripts/link.nu --check` exits 0 and prints only `ok:` lines, or prints nothing when `.agents/skills` is absent.

## Where it fits

This coordinator skill is part of the [coordinator (main-agent) profile](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/README.md). It pairs with [sync-llm-config](../shared/sync-llm-config.md), which handles global `~/.llm` configuration.
