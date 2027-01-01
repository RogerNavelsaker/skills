---
name: product-interrogation
description: Refine feature requests into the smallest high-value scope before planning.
---

Lightweight feature scoping. Use `to-spec` for settled direction and `wayfinder` for broader unresolved decisions.

## Workflow

1. Restate the user's desired outcome in one sentence.
2. Identify the user, pain, frequency, and success signal.
3. Ask only the forcing questions needed to resolve material ambiguity.
4. Look for a smaller version that delivers the core value sooner.
5. Identify edge cases, failure states, and scope boundaries.
6. Propose a minimal high-impact version with explicit non-goals.
7. Hand off to `to-spec` after the user accepts the refined scope and the direction is settled. If the decisions stay broad or unresolved, use `wayfinder` instead.

## Forcing Question Patterns

- What user pain makes this worth building now?
- What existing component or workflow can carry part of the solution?
- What is the smallest version that proves value?
- What edge case would make this harmful or confusing?
- What decision should stay reversible?

## Output Shape

```text
Outcome:
Core user:
Smallest valuable version:
Non-goals:
Open decisions:
Recommended next step:
```