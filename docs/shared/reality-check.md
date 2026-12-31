## What it does

`reality-check` compares pinned, verified behavior and open Seeds with documented objectives and acceptance. It identifies missing outcomes, orphan work, evidence gaps, and what would remain missing even if all current open Seeds landed; it recommends a next workflow without creating work.

## When to reach for it

Invoke `/reality-check` when the user explicitly asks whether an existing project or backlog meets its intended outcomes, including after a delivery or release. It is user- and agent-invokable for that assessment and read-only by default.

## Common questions

**Does it create Seeds for the gaps?**

No. It reports ranked evidence and a suggested next workflow. Creating a plan or Seeds requires the separate owning workflow and its approvals.

**What if the source plan or graph is missing?**

It reports the missing evidence and limits conclusions to the pinned material that is available.

**Does it require Canopy?**

No. A known local catalog checkout may add the `reality-check` and `high-level-reality-check` briefs; the skill includes its own complete checklist and has no network catalog dependency.

## It's working if

- Objectives, acceptance, verified behavior, and open Seed coverage are compared in both directions.
- Findings distinguish confirmed gaps, evidence gaps, assumptions, and optional improvements.
- The report says what remains absent after all current open Seeds hypothetically land and proposes a next workflow without starting it.

## Where it fits

It is independent of [project delivery](https://github.com/RogerNavelsaker/skills/blob/main/docs/coordinator/project-delivery.md) and can run before, between, or after delivery cycles. See the broader [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md).
