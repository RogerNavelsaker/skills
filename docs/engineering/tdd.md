## What it does

Build behavior test-first with a red-green-refactor loop. Tests assert through public interfaces and use an independent source of truth for expected results.

## When to reach for it

Type `/tdd`, or the agent reaches for it automatically when a task fits. Reach for it when implementing behavior or fixing a bug test-first.

## Common questions

**Should tests mirror implementation details?**

No. A durable test states externally visible behavior and survives refactoring.

## It's working if

- A focused test fails before the code change and passes after the smallest fix.
- The next action or artifact is clear to the person using the skill.

## Where it fits

An implementation discipline that pairs with [diagnosing-bugs](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md) and [code-review](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/code-review/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
