## What it does

Break an `espalier` spec or plan into tracer-bullet seeds with explicit blocking dependencies. Each slice delivers independently verifiable user behavior. Multi-agent and cross-repository modes keep agent-home coordination separate from linked implementation plans and seed graphs.

## When to reach for it

Invoke `/to-tickets` directly or allow agent routing from an existing plan or conversation. In the project-delivery path, the user must have seen the reviewed spec; the proposed breakdown needs explicit approval before the plan, seeds, or dependency edges are published.

## Common questions

**How are dependencies stored?**

Use `seeds dep add <id> <blocker-id>` after all seed IDs exist. The existing persisted review checks traceability both from plan outcomes to Seeds and back; the optional Canopy `operator-plan-seed-transfer` brief can make that audit explicit. Keep cross-repository prerequisites as referenced rollout gates.

## It's working if

- Every slice is a complete vertical path, has acceptance criteria, and the dependency graph exposes the ready frontier.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A planning step after [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-spec/SKILL.md); use [wayfinder](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/wayfinder/SKILL.md) when decisions are still foggy. Its approved graph is ready for [execute-seeds](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/execute-seeds/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
