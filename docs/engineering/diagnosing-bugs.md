## What it does

Diagnose a hard bug by building a tight, deterministic reproduction loop that can go red on the reported symptom. Hypotheses come after reproduction and minimization.

## When to reach for it

Type `/diagnosing-bugs`, or the agent reaches for it automatically when a task fits. Reach for it when a bug is difficult to reproduce, intermittent, or a performance regression.

## Common questions

**Can diagnosis start from a theory?**

No. Establish a red-capable loop first, then test ranked falsifiable hypotheses.

## It's working if

- One fast command reproduces the exact symptom, and the minimized case stays red before the fix.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A standalone debugging flow. Use [tdd](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/tdd/SKILL.md) to turn the minimized case into a regression test. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
