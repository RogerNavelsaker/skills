## What it does

Break an `espalier` spec or plan into tracer-bullet seeds with explicit blocking dependencies. Each slice delivers independently verifiable user behavior.

## When to reach for it

You invoke it by typing `/to-tickets`, and the agent will not reach for it on its own. Reach for it when a spec is too large for one focused implementation session.

## Common questions

**How are dependencies stored?**

Use `seeds dep add <id> <blocker-id>` after all seed IDs exist.

## It's working if

- Every slice is a complete vertical path, has acceptance criteria, and the dependency graph exposes the ready frontier.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A planning step after [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md); use [wayfinder](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/wayfinder/SKILL.md) when decisions are still foggy. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
