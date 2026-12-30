## What it does

Design deep modules: a small interface puts substantial behavior behind a clear seam. It supplies shared terms for evaluating depth, leverage, locality, and adapters.

## When to reach for it

Type `/codebase-design`, or the agent reaches for it automatically when a task fits. Reach for it when shaping an interface, choosing a seam, or deciding whether a module should be deepened.

## Common questions

**Does deep mean lots of implementation lines?**

No. Depth is the capability callers get per unit of interface they must learn.

## It's working if

- Callers can describe the module with a small interface, and tests exercise behavior through that interface.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A design reference used by `improve-codebase-architecture` and `tdd` when interface shape is the question. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
