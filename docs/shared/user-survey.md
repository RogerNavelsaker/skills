## What it does

`user-survey` asks clarifying questions one at a time, each with mutually exclusive options, a labeled recommendation when the evidence supports one, and a closing summary of the resolved decisions.

## When to reach for it

Use it when a wrong assumption costs more than one extra round-trip: several dependent decisions, irreversible or expensive choices, conflicting project signals that only the user can resolve, or surveys whose deliverable is the user's preference. It is user-invoked only; the model does not start survey loops on its own.

## Common questions

**Why not just ask inline?** A single small clarification should be asked inline. The survey protocol is for decisions that shape later questions.

**What happens after the survey?** Hand off to `to-spec` for an approved engineering objective, or to `to-tickets` for an implementation breakdown.

## It's working if

Each question arrives alone with its options, the recommendation is labeled `(Recommended)` when one exists, and the closing block restates every decision.

## Where it fits

This shared skill is a deliberate exception to direct execution. See [product-interrogation](product-interrogation.md) for scoping a feature before a survey, and [to-spec](to-spec.md) or [to-tickets](to-tickets.md) for what follows.
