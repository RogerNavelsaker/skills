## What it does

Review a coding session for changes that would improve future agent runs. Findings focus on navigation, automated guardrails, standards, tool economy, and information access.

## When to reach for it

You invoke it by typing `/retro`, and the agent will not reach for it on its own. Reach for it when you invoke it after a coding session when you want to improve the environment.

## Common questions

**Does every mistake need a new instruction?**

No. Mechanical failures should get deterministic checks; reserve prose for judgment calls.

## It's working if

- Each suggestion names a session observation and a concrete environment change that addresses it.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A periodic improvement loop informed by [writing-for-agents](https://github.com/RogerNavelsaker/skills/blob/main/skills/productivity/writing-for-agents/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
