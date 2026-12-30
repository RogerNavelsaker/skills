## What it does

Review a diff along two separate axes: documented repo standards and the originating spec. The reports stay separate so one cannot hide a failure in the other.

## When to reach for it

Type `/code-review`, or the agent reaches for it automatically when a task fits. Reach for it when reviewing work since a commit, branch, tag, or merge-base.

## Common questions

**What if there is no spec?**

Skip the Spec axis and report that no spec was available.

## It's working if

- The review names findings by axis, cites the relevant source, and reports the worst finding for each axis.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A final quality gate after implementation; pairs with [tdd](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/tdd/SKILL.md) and [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
