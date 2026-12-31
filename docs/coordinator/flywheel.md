## What it does

`flywheel` is a user-only selector for the Flywheel workflow collection. It shows named choices for a bare `/flywheel` request without creating artifacts, and routes a clearly stated goal directly to its matching workflow. The collection includes `/project-delivery`, `/reality-check`, and independent discovery, research, planning, review, handoff, and retrospective work.

## When to reach for it

Invoke `/flywheel` when the user asks which Flywheel workflow fits or uses the selector without naming a task. When the request clearly asks to start or resume phased delivery, route to `/project-delivery` with the original scope and checkpoint context. When the goal explicitly asks for one independent workflow, route directly without an extra choice prompt.

## Common questions

**Does `/flywheel` start the five-phase path?**

No. It selects or routes; `/project-delivery` owns the lifecycle and checkpoint reconciliation. If the user clearly asks to start phased delivery, route directly there with the same scope instead of adding a choice question.

**What if a delivery checkpoint has a pending approval?**

Pass it to `/project-delivery` unchanged. The current phase waits at that gate and does not publish or dispatch.

**What if the project was already released?**

Route a requested outcome/backlog assessment directly to `/reality-check`; it does not restart delivery or create Seeds.

**What happens to an older Flywheel checkpoint?**

It remains valid in place. Pass its current phase, artifact IDs, pins, approvals, and pause preference unchanged to `/project-delivery`; no record migration is required.

## It's working if

- A bare selector shows appropriate named choices and creates no plan, Seed, or other artifact.
- Clear intent routes directly without a second workflow-selection gate.
- Existing delivery checkpoints retain their phase and any pending approval.

## Where it fits

See [project delivery](https://github.com/RogerNavelsaker/skills/blob/main/docs/coordinator/project-delivery.md) for the five-phase lifecycle, [reality check](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/reality-check.md) for independent backlog assessment, and [workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) for work before, during, and after delivery.
