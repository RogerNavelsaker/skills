---
name: git-workflow
description: "Git branches, conflict recovery, verification, commits, and pull request handoff; use the bundled release guide only for explicitly authorized release work."
---

## Choose the path

- **Routine task work:** inspect state, use the repository-approved task branch/worktree flow, verify, commit task-owned changes, and push the task branch normally when policy allows.
- **Conflict or recovery:** preserve existing work and published history; use the reversible steps below.
- **Production incident:** use the `incident-response` skill when available. If unavailable, pause ordinary work, preserve evidence, contain impact only within explicit authorization, and report the incident with a proposed next action.
- **Release:** use [release-publishing.md](release-publishing.md) only after separate authorization for release, tag, publish, or announcement.

Read `git status --short`, staged changes, and relevant worktree state before edits. In managed repositories, use Orca's approved worktree flow; use `wt-ops status` for visibility. Check the actual CLI `--help` before using unfamiliar subcommands. Do not assume `wt-ops` provides branch switching, listing, or removal.

## Daily branch and PR delivery

1. Follow the repository's branch policy and create/use an isolated task branch when required. Keep changes scoped to the task.
2. Before the first push, fetch and rebase onto the target base only while the branch is unpublished. Resolve conflicts by intent; inspect each file, run the nearest relevant check, stage the resolution, then continue. Abort with `git rebase --abort` if the resolution is unclear.
3. Run the repository verification gate and inspect `git diff --stat`, `git diff`, and `git status --short`. Commit only task-owned changes.
4. Push an allowed task branch with an ordinary push, setting upstream on first push (`git push -u origin <branch>`). Never force-push or rewrite published/shared history. If an updated base requires rewritten commits, preserve the published branch and use a permitted new task branch with cherry-pick or reapplication; otherwise stop and report the blocker.
5. Open or update the PR and hand off. Use the `pr` skill when available; otherwise follow the repository's documented PR process. Workers never merge. When a coordinator is authorized to merge an in-scope PR, it reviews and records the diff at a head SHA, verifies required checks and mergeability on that exact head, then uses the repository-approved rebase merge bound to that SHA. Stop if checks fail, the head moves, policy blocks merge, or the PR is upstream/a fork of upstream. Re-review and reverify a moved head.

A task branch push does not authorize release, tag, publishing, or announcement. Use [release-publishing.md](release-publishing.md) only when that action has separate authorization.

## Conflict and recovery

- Inspect `git status` and the diff before resolving or aborting any operation. Resolve each conflict by intent; do not choose a side blindly.
- For a lost commit, inspect `git reflog` and preserve it with `git branch rescue/<slug> <sha>` or cherry-pick it onto a permitted task branch. Never use `git reset --hard` as routine recovery.
- For detached work, create a rescue branch with `git switch -c rescue/<slug>` before continuing.
- Worktrees share a stash. Prefer a WIP commit; never run bare `git stash pop`, `drop`, or `clear`. Restore a known stash entry with `git stash apply <sha>`.
- Clean up worktrees only after merge and only through the repository-approved flow. Cleanup is gated; inspect status first and retain anything with uncommitted work.

## Useful inspection commands

| Need | Command |
|---|---|
| Recent activity | `git log --oneline -20` |
| File history | `git log -p --follow <path>` |
| What changed from base | `git diff --stat origin/main...HEAD` |
| Find commit by content | `git log -S '<string>'` |

Use the `verification-before-completion` skill when available for the repository gate; if unavailable, run the checks named by repository instructions and report any missing or blocked checks. Use `scion` for a live handoff when available; otherwise write the handoff in the repository's established channel with branch, commit, checks, PR, and remaining work.
