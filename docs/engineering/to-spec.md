## What it does

Synthesize the current conversation and codebase understanding into an `espalier` spec without reopening an interview. It preserves settled decisions and marks scope clearly.

## When to reach for it

You invoke it by typing `/to-spec`, and the agent will not reach for it on its own. Reach for it when the discussion is ready to become a durable specification.

## Common questions

**Does it ask another round of questions?**

No. It synthesizes what is already known and checks proposed test seams with the user.

## It's working if

- The spec records the problem, solution, user stories, implementation and testing decisions, and out-of-scope work.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A planning step after [grill-with-docs](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md) and before [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-tickets/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
