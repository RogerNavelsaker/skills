---
name: repo-ops
description: Standardized single-repo, multi-repo, and cross-repo operations combining gh-ops, worktrunk (wt), and orca-ide.
---

# Repo Ops (`gh-ops` + `wt` + `orca-ide`)

Use the three CLIs together with clear boundaries:

- **`gh-ops`**: GitHub & multi-repo fleet operations (`assess`, `pr-assess`, `git-audit`, `sync`, `pr-triage`, `pr-ship`).
- **`wt` / `wt-ops`**: Local git worktree lifecycle (`wt`) and parallel worktree hygiene/cleanup (`wt-ops status`, `wt-ops prune`).
- **`orca-ide` / `orca-ops`**: Worktree registration/dispatch (`orca-ide`) and batch fan-out/cleanup (`orca-ops fan-out`, `orca-ops cleanup`).

## 1. Single-Repo Workflow

1. **Create / register worktree**:
   - With Orca worker: `orca-ide orchestration worker-start --worktree new-top-level --repo path:<repo> --name <slug> --base-branch origin/main --spec-file <path> --agent <agent>` (creates sibling worktree and auto-closes after `worker_done`).
   - Local-only worktree: `wt switch -c <branch>`
2. **Triage PR**:
   - `gh-ops pr-triage <owner/repo> <pr> --json` (metadata, checks, review comments in one call).
3. **Ship PR**:
   - Rebase-merge only after reviewing and pinning the PR head, confirming required checks passed on that exact SHA and the PR is mergeable. Use the repository-approved command only when it binds the reviewed SHA. Under this repository's `AGENTS.md`, use `gh-ops pr-ship <owner/repo> <pr> --strategy rebase` only if it binds that SHA; otherwise stop and ask. Never merge an upstream or fork-of-upstream PR, bypass checks, or override repo policy.

## 2. Multi-Repo Workflow (Fleet)

- **CI failures**: `gh-ops assess --failed-only --logs` (or `-o <owner> --remote`)
- **Open PRs**: `gh-ops pr-assess --open-only`
- **Local git & remote hygiene**: `gh-ops git-audit --issues-only`
- **Fast-forward sync**: `gh-ops sync --dry-run` then `gh-ops sync` (add `--clone` to fetch missing repos).

## 3. Cross-Repo Workflow

1. Discover/assess impacted repos with `gh-ops assess` / `gh-ops pr-assess`.
2. Fan out one worker per target repo (`orca-ops fan-out --repo <path>... --name <slug> --spec-file <path> [--agent <agent>]`).
3. Verify all resulting PRs in one pass with `gh-ops pr-assess --open-only`.
4. For each in-scope PR, the coordinator reviews and pins the head, verifies exact-head checks and mergeability, then rebase-merges with head-SHA binding. Treat a review-only request as readiness work and stop there.

## 4. Hard-Fork Remote Hygiene

If `origin` is `RogerNavelsaker/<repo>` and `upstream` points to another owner:
- Rename `upstream` to `<original-author>` (`git remote rename upstream <author>`).
- Run `gh repo set-default RogerNavelsaker/<repo>` so `gh` targets `RogerNavelsaker` by default.
