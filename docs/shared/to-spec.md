## What it does

Synthesize the current conversation and codebase understanding into an `espalier` draft without reopening an interview. Link it to its owning Seeds item, then use traceable critique rounds to resolve material gaps while preserving settled decisions and scope. Explicit cross-repository and multi-agent modes preserve the single-repository default while separating coordinator and implementation ownership.

## When to reach for it

Invoke `/to-spec` directly or allow agent routing when an approved engineering direction is ready to become a durable specification. General chat and raw ideas that still need direction-setting do not meet this trigger.

## Common questions

**Does it ask another round of questions?**

No interview. It synthesizes what is known, checks proposed test seams with the user, and keeps the user visibility gate before `to-tickets`.

## It's working if

- The spec records the problem, solution, user stories, implementation and testing decisions, and out-of-scope work.
- The draft is linked to its owning seed, and material critique findings have a contract target and closure check.
- The next action or artifact is clear to the person using the skill.

## Common questions

**Are design reviews another required phase?**

No. The [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) describe optional synthesis, external-design, agent-ergonomics, and UX lenses inside the existing critique when relevant.

## Where it fits

A planning step after [grill-with-docs](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/grill-with-docs/SKILL.md) and before [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-tickets/SKILL.md). In multi-agent mode it commissions independent research and draft competition within a bounded review budget. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
