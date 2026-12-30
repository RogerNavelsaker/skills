# Agent Flywheel Skills

This repository contains exactly 18 skills under `skills/engineering/` and `skills/productivity/`. Keep the top-level and bucket README indexes aligned with those directories.

Before editing, inspect the nearest instructions and git status, including staged changes and worktrees. Preserve user changes. Do not reset, clean, overwrite, or stash them without authorization.

Use Nushell (`nu`, with `#!/usr/bin/env nu`) for shell scripts and examples. Prefer the repository's existing `den` environment and canonical CLI names: `seeds`, `espalier`, `mulch`, `scion`, `humus`, `truffle`, `mycelium`, `gh-ops`, `wt-ops`, `orca-ops`, `linehash`, `canopy`, and `den`.

Use `--format json` or `--robot` for machine output. Seed status is `in-progress`; label edits use one `seeds label add <id> <label>` or `seeds label rm <id> <label>` operation at a time. PR shipping uses rebase only through `gh-ops pr-ship --strategy rebase`.

Every promoted skill has a reference in the matching bucket README and this README, plus a page in `docs/<bucket>/<skill>.md`. Keep each docs page aligned with its skill and the structure in `.agents/writing-docs.md`. User-invoked skills have `disable-model-invocation: true` and `policy.allow_implicit_invocation: false` in `agents/openai.yaml`; model-invoked skills omit both.

Run `npm run check-frontmatter` and `git diff --check` after skill or docs changes. Keep `GLOSSARY.md` and `docs/adr/` absent until real terminology or decisions need recording.
