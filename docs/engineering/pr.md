## What it does

Write a concise PR body that shows the change, evidence, and merge danger. Prefer a diagram or structured sketch when it makes the change easier to understand.

## When to reach for it

You invoke it by typing `/pr`, and the agent will not reach for it on its own. Reach for it when preparing a PR body.

## Common questions

**Which merge strategy should ship use?**

Use `gh-ops pr-ship --strategy rebase`; PR shipping is rebase-only.

## It's working if

- The summary makes the change legible, evidence is concrete, and the risk describes the actual blast radius.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A handoff artifact for a code change; pair it with [code-review](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/code-review/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
