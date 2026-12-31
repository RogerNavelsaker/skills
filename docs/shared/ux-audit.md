## What it does

`ux-audit` walks real user tasks through a user-facing interface and reports reproducible friction in the states that matter. It includes keyboard and accessibility checks and reviews desktop/mobile views where the product supports both.

## When to reach for it

Use it when a user requests UX evidence or when acceptance or release criteria require a task-based UX review. It uses a pinned build or disposable fixture, defaults to read-only, and marks unverified checks.

## Common questions

**Does every review need mobile checks?**

Only when the interface supports mobile or the task criteria require it.

**Can it fix what it finds?**

It proposes bounded corrections and acceptance checks. Implementation requires authorization and follows the owning workflow.

## It's working if

- Each finding has reproducible steps, interface state, evidence, and user impact.
- Keyboard, focus, labels, error recovery, and applicable responsive behavior are addressed.
- Blocking defects are separated from optional polish.

## Where it fits

It complements [code-review](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/code-review/SKILL.md) and [verification-before-completion](https://github.com/RogerNavelsaker/skills/blob/main/skills/worker/verification-before-completion/SKILL.md). [Review and harden](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/review-and-harden/SKILL.md) routes to it when UX evidence is requested or required.
