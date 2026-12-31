## What it does

`execute-seeds` dispatches reviewed, ready Seeds through isolated Orca worktrees, verifies acceptance evidence, and advances the dependency frontier within an approved worker and runtime budget.

## When to reach for it

Invoke `/execute-seeds` directly or allow agent routing after the spec, plan, and graph have passed review and the user has approved the breakdown and dispatch constraints. Readiness, worker count, seed scope, placement, and budget must be verified before dispatch.

## Common questions

**When can work start?**

Only when its blockers are done, required suite binaries are validated in the worker environment, and ownership and worktree placement are clear. Parallel work also needs evidence about actual file/interface ownership; a Canopy concurrency brief may help review overlap but never edits dependencies or approves dispatch.

## It's working if

- Every dispatched worker owns a ready seed in an isolated worktree.
- Completed seeds have verified acceptance and command evidence.
- Newly unblocked work advances while worker and worktree state stays visible.

## Where it fits

It follows [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-tickets/SKILL.md) and prepares pinned changes for [review-and-harden](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/review-and-harden/SKILL.md).
