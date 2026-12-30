## What it does

Build shared domain language and record decisions in ADRs. It keeps domain concepts distinct from implementation details.

## When to reach for it

Type `/domain-modeling`, or the agent reaches for it automatically when a task fits. Reach for it when terms are ambiguous, boundaries need stress-testing, or a decision should be captured.

## Common questions

**Should every repo start with a glossary?**

No. Create `GLOSSARY.md` after terms are settled, and ADRs only for real trade-offs.

## It's working if

- Code, docs, and discussion use the same domain terms, and each recorded decision explains its alternatives.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A design partner to [grill-with-docs](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md) and [codebase-design](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/codebase-design/SKILL.md). The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
