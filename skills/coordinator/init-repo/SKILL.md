---
name: init-repo
description: Bootstrap a new repository under /workspace/<owner>/<repo>/main with the Agent Flywheel toolchain, git-native stores, and durable agent guidance. Use when a repo is new or missing this foundation.
disable-model-invocation: true
---

# Initialize a repository

Bring a new repository into the Agent Flywheel workspace with shared tools, local git-native state, and concise project instructions. Preserve anything already initialized and keep domain knowledge lazy: create `GLOSSARY.md` and `docs/adr/` only when real terminology or decisions need recording.

## 1. Inspect before writing

Confirm the repository is at `/workspace/<owner>/<repo>/main`. Read the existing tree, git status, `.den/`, `.envrc`, `AGENTS.md`, `docs/agents/`, and each tool's local store before changing anything. Treat existing work as authoritative and do not overwrite or reset it.

## 2. Add the shared environment

If `.den/den.toml` is absent, run `den env init`. Ensure its manifest includes the shared environment:

```toml
include = ["/workspace/common/main"]

[env]
```

If a manifest already exists, preserve its packages, environment values, scripts, and other includes, then add `/workspace/common/main` only if missing. Allow the repo environment with `direnv allow`. Use `den env doctor` to check the environment and resolve reported setup issues before relying on its tools.

## 3. Initialize the git-native stores

For each store, inspect its existing directory and run the tool's `init` command only when it has not already been initialized. Preserve all existing state. If you need a helper script, write it in Nushell with a `#!/usr/bin/env nu` shebang.

The commands are `seeds init`, `espalier init`, `mulch init`, `scion init`, and `mycelium init`. Use `--format json` or `--robot` for machine-readable operation. Use `--status in-progress` for active seeds. For issue labels, call `seeds label add <id> <label>` or `seeds label rm <id> <label>` one label at a time.

## 4. Scaffold project guidance

Create `AGENTS.md` only if one does not already exist. Keep it short and point to durable references instead of copying their contents. Then run the co-installed helper from the Home coordinator profile with the target repository pinned explicitly: `nu /workspace/home/main/.agents/skills/link-project-skills/scripts/link.nu --init /workspace/<owner>/<repo>/main`. Resolve `link-project-skills/scripts/link.nu` alongside the loaded `init-repo` skill if the Home path differs; never rely on the current working directory for the target repo. The initializer preserves all existing paths. Respect any project-specific restriction on creating `CLAUDE.md` or `GEMINI.md`: if instruction links are prohibited, pass `--no-instruction-links`. It should tell agents to inspect local instructions and git status before editing, preserve user changes, use Nushell (`nu`) for shell scripts, prefer the existing `den` environment, and verify work with project checks.

Create `docs/agents/` if absent, then add these files only when missing:

- `issue-tracker.md`: explain that `seeds` owns work items and dependency edges, `espalier` owns specs and plans, and that seeds support `--format json` or `--robot`, status `in-progress`, single-label `seeds label add`/`rm`, claims with `seeds update --claim --as <agent> <id>`, dependency edges with `seeds dep add`, and triage with `seeds triage`. Note that `espalier spec create <id> --title ... --seed ...`, `espalier plan create <id> --title ... --seed ... --spec ... --step ...`, `espalier ready`, and `espalier verify <id>` manage plans and specs.
- `triage-labels.md`: list the project's canonical triage labels and their meanings. Use `in-progress` for seed status, with a hyphen.
- `domain.md`: point to `GLOSSARY.md` and `docs/adr/` as lazy references. Do not create either until terminology is settled or an actual decision is made.

Name the canonical tools directly: `seeds`, `espalier`, `mulch`, `scion`, `humus`, `truffle`, `mycelium`, `gh-ops`, `wt-ops`, `orca-ops`, `linehash`, `canopy`, and `den`. Use `mulch prime --render markdown` for expertise context where that installed CLI supports it; verify with `mulch prime --help`. Use `mulch search`, `mulch record`, `mulch outcome`, and `mulch validate` for structured expertise. Use `scion new`, `scion resume`, `scion intent`, `scion outcome`, `scion done`, and `scion todo` for live session continuity; `humus scratch`, `humus promote`, and `humus search` for global memory. Use `truffle` for hybrid doc/note search and `mycelium` for concept-graph orientation. Use `gh-ops pr-assess`, `gh-ops pr-triage`, and rebase-only `gh-ops pr-ship --strategy rebase` for PRs. Use `orca-ops fan-out` and `wt-ops status` for disjoint worktree tracks, `linehash` for hash-anchored shell edits, and `canopy` for prompt composition.

## 5. Register the repository in Orca

Run `orca-ops register -o <owner>` and confirm the `/workspace/<owner>/<repo>/main` checkout appears. Do not register another path or owner.

## 6. Verify

Check that existing local stores and user-authored files remain intact. Run the checks declared by the repository, inspect `git diff --check`, and report files created, commands run, and any environment blockers. Do not create `GLOSSARY.md` or `docs/adr/` speculatively.
