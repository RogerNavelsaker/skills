# Agent Flywheel Skills

This repository organizes skills into four profiles: `skills/shared/`, `skills/coordinator/`, `skills/worker/`, and `skills/prompts/`. Keep each profile README aligned with its skill directories and the top-level README aligned with all profiles. Profile installation guidance is in `docs/profiles.md`.

Before editing, inspect the nearest instructions and git status, including staged changes and worktrees. Preserve user changes. Do not reset, clean, overwrite, or stash them without authorization.

Use Nushell (`nu`, with `#!/usr/bin/env nu`) for shell scripts and examples. Prefer the repository's existing `den` environment and canonical CLI names: `seeds`, `espalier`, `mulch`, `scion`, `humus`, `truffle`, `mycelium`, `gh-ops`, `wt-ops`, `orca-ops`, `linehash`, `canopy`, and `den`.

Use `--format json` or `--robot` for machine output. Seed status is `in-progress`; label edits use one `seeds label add <id> <label>` or `seeds label rm <id> <label>` operation at a time. PR shipping uses rebase only through `gh-ops pr-ship --strategy rebase`.

Every promoted skill has a reference in its profile README and a page under `docs/<profile>/<skill>.md` when dedicated documentation exists. Keep docs aligned with the skill and the structure in `.agents/writing-docs.md`. User-invoked skills have `disable-model-invocation: true` and `policy.allow_implicit_invocation: false` in `agents/openai.yaml`; model-invoked skills omit both.

Run `npm run check-frontmatter` and `git diff --check` after skill or docs changes.

Root `rules/` contains global guidance and `prompts/` contains global prompt sources. Keep these directories documented in the top-level README and sync them with the shared `sync-llm-config` skill; see `docs/shared/sync-llm-config.md`.
