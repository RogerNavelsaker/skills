## What it does

Scan a codebase for deepening opportunities and present candidates in a visual HTML report. The user picks a candidate before the design discussion proceeds.

## When to reach for it

You invoke it by typing `/improve-codebase-architecture`, and the agent will not reach for it on its own. Reach for it when use for periodic architecture maintenance or when the codebase has recurring areas of friction.

## Common questions

**Does it automatically refactor the code?**

No. It identifies and evaluates candidates, then follows the user’s selected direction.

## It's working if

- The report points to concrete seams, explains the leverage and locality gain, and makes trade-offs visible.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A maintenance review that uses [codebase-design](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/codebase-design/SKILL.md) vocabulary and may lead to [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
