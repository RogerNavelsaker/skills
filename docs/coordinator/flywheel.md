## What it does

`flywheel` is user-invoked and records a durable coordinator index while routing an objective through discovery, planning, implementation, and release review. It invokes each phase's existing skill with linked, pinned artifacts and uses that skill's exit criteria to advance. Its state lets a fresh coordinator resume from explicit artifacts, phase, exit criteria, and next action.

## When to reach for it

Invoke `/flywheel` when an engineering objective needs coordination across workflow phases or repositories. Supply repositories, known artifacts, worker/model preferences, budget, approvals, and preferred placement. It honors requested phase pauses and stops when a phase is blocked or approval is missing.

## Common questions

**Does it repeat each phase's procedure?**

No. It delegates to the focused transition skills and records phase state.

**Can a new coordinator resume?**

Yes. The coordinator seed and Espalier plan record artifact pins, current phase, checks, decisions, risks, and the next action.

## It's working if

- Coordinator artifacts identify the current phase and its exit evidence.
- Worker count, placement, budget, and approvals are explicit.
- A fresh coordinator can validate the recorded pins and resume safely.

## Where it fits

See the [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) for conditional recipes, Canopy-optional fallback, and checkpoint/resume details.


The router delegates planning to [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-spec/SKILL.md) and [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-tickets/SKILL.md), implementation to [execute-seeds](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/execute-seeds/SKILL.md), and final review to [review-and-harden](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/review-and-harden/SKILL.md).
