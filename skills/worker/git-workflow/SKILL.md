---
name: git-workflow
description: "Git branch lifecycle, shipping, and releases: branch, rebase, merge, conflicts, version bump, changelog, tag, publish."
---

## Determine the phase

Pick one before proceeding:

- **Mid-development** (branching, rebase, conflict, cherry-pick, stash, reflog) → see "Branching" through "Inspection helpers" below.
- **Finishing a branch** (verification gate, peer review, conventional commit, session cleanup) → jump to "Finishing a branch (end-of-branch shipping)".
- **Production fire** (live bug, broken deploy, hotfix) → stop here, route to [incident-response](../shared/incident-response/SKILL.md).

Run git commands directly in the shell. Read state before mutating. Push with ordinary fast-forward pushes only; preserve published branch history.

## Branching

Use `wt-ops` for worktree-backed branches — isolates each branch in its own directory, no checkout churn.

- Create + switch: `wt-ops switch --create <name>` (creates worktree + branch).
- Switch existing: `wt-ops switch <name>`.
- List all worktrees: `wt-ops list`.
- Remove + cleanup: `wt-ops remove` (deletes branch if merged).
- Merge back (unprotected): workers hand off and never merge. Coordinators follow the repository integration procedure; for an in-scope PR, use only a rebase strategy that binds the reviewed head and creates no squash or merge commit.
- Merge back (protected): workers push the task branch and open or update its PR, then hand off. When coding work is authorized on an in-scope PR, the coordinator pins and reviews its head, verifies required checks on that exact head and mergeability, then rebase-merges that reviewed head using the repository-approved command with head-SHA binding. Stop for failed checks, upstream/fork-of-upstream PRs, or repository restrictions; if the head moves, review the new head and reverify its checks before merging. Direct holds, do-not-merge instructions, and review-only scope do not authorize a merge. Clean up only after merge.
- Name pattern: `<kind>/<slug>` (e.g. `feat/auth-rotation`, `fix/csrf-token`).
- Track upstream on first push: `git push -u origin <name>`.
- Before first push, sync with main using `git fetch origin` followed by `git rebase origin/main`; use interactive rebase for cleanup.

Fallback to native `git switch -c` when worktrees are unavailable.

## Rebase

- Before first push, use `git rebase -i origin/main` to reorder, squash, fixup, or reword task commits.
- Abort on confusion with `git rebase --abort`; never proceed past unresolved conflicts.
- Once a branch is published, preserve it: do not force-push or rewrite it. If an updated base requires rewriting a published branch, keep the published branch intact and use a new task branch only when repository policy permits; cherry-pick or reapply the task commits there and push it normally. If policy does not permit a new branch, stop and report the blocker.

## Conflict Resolution

Copy and check off as you go:

- [ ] Step 1: List conflicted files with git status
- [ ] Step 2: Read each conflict and resolve by intent
- [ ] Step 3: Run nearest test for touched code
- [ ] Step 4: Add files and continue rebase or merge
- [ ] Step 5: Verify final tree compiles before pushing

1. `git status` to list conflicted files.
2. Read and inspect each conflict; resolve by intent, not by picking sides blindly.
3. Run nearest test for the touched code.
4. `git add <file>` then `git rebase --continue` (or `git merge --continue`).
5. Verify final tree compiles before pushing.

## Cherry-pick

- Single commit: `git cherry-pick <sha>`.
- Range: `git cherry-pick A^..B`.
- On conflict: resolve, `git cherry-pick --continue`. Abort with `--abort`.
- Use for hotfix backports — pair with [incident-response](../shared/incident-response/SKILL.md).

## Shared stash safety

Worktrees of the same repository share one stash. Do not run bare `git stash pop`, `drop`, or `clear`; identify your own entry and restore it with `git stash apply <sha>`. Prefer a WIP commit when work needs to be set aside.

## Recovery

- Lost commit: `git reflog` → `git cherry-pick <sha>` or `git reset --hard <sha>`.
- Wrong branch had the commits: `git branch <new> <sha>` then reset the wrong branch.
- Detached HEAD with work: `git switch -c rescue-<slug>` immediately.

## Safety

- Never force-push or rewrite published/shared branch history; preserve it and use a permitted new task branch or report the blocker.
- Inspect `git diff --stat` before any rebase or merge.
- For destructive ops, dry-run with `--dry-run` when supported.

## Inspection helpers

| Need | Command |
|------|---------|
| Recent activity | `git log --oneline -20` |
| File history | `git log -p --follow <path>` |
| Who/when per line | `git blame -w -C <path>` |
| What changed since main | `git diff --stat origin/main...HEAD` |
| Find commit by content | `git log -S '<string>'` |

## Finishing a branch (end-of-branch shipping)

When code changes are complete and the user asks to finalize, commit, ship, or prepare a branch for handoff:

### Workflow

Copy and check off as you go:

- [ ] Step 1: Check local git status
- [ ] Step 2: Run the verification gate
- [ ] Step 3: Inspect edge cases and generated files
- [ ] Step 4: Coordinate final peer review
- [ ] Step 5: Prepare conventional commit message
- [ ] Step 6: Commit when authorized
- [ ] Step 7: Summarize shipped behavior and residual risk
- [ ] Step 8: Save or clean session state

1. Check local status with `git status --short`.
2. **Run the verification gate** — see [verification-before-completion](../shared/verification-before-completion/SKILL.md). Passes steps 1–7 (requirement check, diff review, test run, lint/typecheck, smoke run, non-goals, docs alignment).
3. Inspect edge cases and generated files that tests may miss.
4. Coordinate a final peer review via the `peer-review` skill for non-trivial branches.
5. Prepare a descriptive conventional commit message from the verified diff.
6. After verification, commit only task-owned changes when requested or authorized by repository/workspace rules; follow local branch policy and push only by ordinary push where allowed.
7. Summarize shipped behavior, tests run, and residual risk.
8. Call `mem_session_summary` to close out the session memory.

### Completion gates

- Working tree status understood.
- Diff matches the requested scope.
- Verification commands completed or blockers are documented (see [verification-before-completion](../shared/verification-before-completion/SKILL.md)).
- Peer review completed for non-trivial changes.
- Commit message describes behavior, not implementation trivia.

After this skill: route to [release-engineering](../shared/release-engineering/SKILL.md) when changes are merged and ready to ship to users/registries.

## Folded skill: release-engineering


Releases are irreversible from the user's perspective once published. Verify before tag; tag before publish; publish before announce.

## Pre-flight

Copy and check off as you go:

- [ ] Step 1: Switch to default branch and sync
- [ ] Step 2: Run verification gate
- [ ] Step 3: Run dependency audit
- [ ] Step 4: Confirm CI is green

1. On default branch, clean tree, fully synced: `git switch main && git pull --ff-only`.
2. Run full verification gate: [verification-before-completion](../shared/verification-before-completion/SKILL.md).
3. Run dependency audit: [dependency-hygiene](../shared/dependency-hygiene/SKILL.md).
4. Confirm CI is green for the commit being released.

## Release Plan

Before executing any version bump, tag, or publish step, produce a `release-plan.md` with:

- **File path**: which files will be modified for the version bump
- **Commit list**: merged commits/PRs since last tag (source from `git log`)
- **Version-bump type**: MAJOR, MINOR, or PATCH — with justification
- **Changelog draft**: pre-populated entries grouped by Added/Changed/Fixed/Removed/Security

### Validate

- Version string follows SemVer format (no leading zeros, valid pre-release tags)
- Commit list has no merge commits (rebase before tagging)
- Dry-run publish succeeds (`--dry-run` or equivalent)

Only proceed to the next section after validation passes.

## Version Bump

Use the project's convention. Prefer SemVer: MAJOR.MINOR.PATCH.

| Ecosystem | File / command |
|-----------|----------------|
| Rust | `Cargo.toml` `version` + `cargo update -p <crate>` |
| JS/TS | `npm version <patch\|minor\|major> --no-git-tag-version` |
| Python | `pyproject.toml` `version` (or hatch/poetry equivalent) |
| Go | tag-only (no manifest) |

Commit: `chore(release): vX.Y.Z`.

## Changelog

- Append a new section dated today (resolve relative dates to absolute).
- Group by `Added / Changed / Fixed / Removed / Security` (Keep a Changelog style) or follow project convention.
- Source entries from merged commits/PRs since the last tag: `git log --oneline <last-tag>..HEAD`.
- Link issues/PRs where the project does so already.

## Tag

- Annotated tag, signed when the project signs: `git tag -s vX.Y.Z -m "vX.Y.Z"`.
- Push tag: `git push origin vX.Y.Z`.
- Never move a published tag. Cut a new one if a fix is needed.

## Publish

| Ecosystem | Command |
|-----------|---------|
| Rust (crates.io) | `cargo publish --dry-run` then `cargo publish` |
| JS/TS (npm) | `npm publish --dry-run` then `npm publish --access public` |
| Python (PyPI) | `uv build && uv publish` (or `python -m build && twine upload`) |
| Container | `docker buildx build --push -t <repo>:vX.Y.Z .` |
| GitHub Release | `gh release create vX.Y.Z --notes-file CHANGELOG-vX.Y.Z.md` |

Always run the dry-run / `--dry-run` variant first when available.

## Post-release

Copy and check off as you go:

- [ ] Step 1: Verify artifact is fetchable
- [ ] Step 2: Smoke-test published artifact
- [ ] Step 3: Announce per project convention
- [ ] Step 4: Open tracking issue for deferred work
- [ ] Step 5: Capture lessons via retrospective

1. Verify the artifact is fetchable: install/pull from a clean environment.
2. Smoke-test the published artifact (not the local source).
3. Announce per project convention (release notes link, Slack, mailing list).
4. Open a tracking issue if any follow-up work was deferred.
5. Capture lessons via [retrospective](../shared/retrospective/SKILL.md).

## Hotfix releases

Branch from the release tag, not main:
```bash
git switch -c hotfix/vX.Y.Z+1 vX.Y.Z
```
Apply the fix, bump PATCH, tag, publish. Then forward-port the fix to main via cherry-pick.

## Repository CLI conventions

Use `wt-ops` for worktree operations and `gh-ops` for pull request workflows. Use `scion` for worktree and session context, `humus` for durable knowledge, `mulch` for reusable memories, and `den` for the project environment. Use `linehash` for targeted file reads and edits, `truffle` for focused search, and `mycelium` for task handoffs where those tools apply.

Use `scion` for worktree and session context, `humus` for durable knowledge, `mulch` for reusable memories, `truffle` for focused searches, `mycelium` for task handoffs, `linehash` for targeted file edits, and `den` for project environments when those interfaces are relevant.
