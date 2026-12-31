---
name: execute-seeds
description: "Use to dispatch an approved, reviewed Seeds graph when readiness, worker count, seed scope, repository/worktree placement, and runtime budget are verified; do not trigger for unapproved graphs or general implementation discussion."
---

# Execute Seeds

Advance an approved, reviewed Seeds graph from ready work to verified changes. Accept the owning Espalier spec/plan, repository placements, worker count and preferences, suite requirements, and approvals.

## Prepare and dispatch

1. Read the spec, plan, acceptance criteria, seed graph, repository guidance, workspace branch/merge rules, and current worker/worktree state. Confirm the graph has no cycles and each candidate seed is on the frontier (`seeds ready` / `espalier ready`).
2. In every target worker environment, validate that required suite binaries are available and report versions/help as evidence. Run `den` setup as configured; do not dispatch work with missing required binaries. Check concrete command flags against local help.
3. Before parallel dispatch, inspect the current repository evidence for the files and interfaces each ready seed is expected to touch, and compare it with active worker ownership and worktree state. When overlap is material, use the read-only `seed-concurrency-review` Canopy brief on the pinned graph and record the ready frontier, critical path, ownership evidence, and any proposed serial edge; the review never edits dependencies. If a changed edge or scope is needed, return to `/to-tickets`, preserve its existing approval before updating the graph, and keep dispatch stopped until the updated graph passes review. State the worker count, per-worker seed ownership, repository/worktree placement, branch constraints, and user-visible runtime budget. Dispatch only ready seeds through Orca in isolated worktrees with scoped ownership. Provide each worker its seed, linked spec acceptance, required verification commands, and reporting path.
4. Track state using `seeds` and `espalier`. Use `wt-ops status` and `gh-ops` to keep worktree and review visibility current. Require each worker to show changed behavior, commands and results, commit/branch, and remaining risk under `verification-before-completion` before marking the seed done.

## Advance the frontier

After a worker completes, independently confirm its reported checks and acceptance evidence. Update the seed only when the evidence satisfies acceptance. Recompute the frontier, dispatch newly unblocked work within the approved concurrency and budget, then release the completed worker. Keep all active ownership and worktree states visible. Stop dispatch when no work is ready, required binaries are absent, or the approved budget is exhausted; record the blocker and exact next action in the coordinator artifacts.

## Exit result

- **Completed phase:** every implementation seed is verified against its acceptance criteria, the plan's integration checks pass, and Espalier verification is updated. Record the pinned candidate and hand off to `/review-and-harden`.
- **Blocked handoff:** a required binary, ready seed, worker result, budget, or integration gate prevents completion. Record the blocker, owner, evidence/pass condition, remaining work, and next action in coordinator artifacts; release completed workers and preserve active ownership visibility. Keep the current phase as Code Space and report that the phase is blocked, not complete. Resume `/execute-seeds` after the blocker is cleared.

Respect workspace branch and merge rules; this skill does not approve merge or release.
