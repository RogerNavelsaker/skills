## What it does

`project-delivery` coordinates the existing five phases while preserving the coordinator record, artifact pins, approval state, and resume position. It calls the existing phase skills for their procedures and keeps ordinary single-repository placement intact.

## When to reach for it

Invoke `/project-delivery` when the user explicitly chooses phased delivery or provides a delivery checkpoint to resume. Agent routing is limited to those same explicit choices. An unspecified objective does not select this workflow automatically.

## Common questions

**Must older checkpoints be migrated?**

No. Existing Flywheel records without a workflow identity remain valid in place; resume from their current phase and pass artifact pointers, pending approvals, and pause preference unchanged.

**Does reaching a phase boundary authorize the next step?**

No. `/to-spec` keeps its user-visible spec gate, `/to-tickets` keeps breakdown approval before publishing plans/Seeds/edges, dispatch keeps worker/scope/placement/budget authorization. An in-scope PR follows the coordinator reviewed-head merge rule after exact-head checks pass; release remains a separate approval.

## It's working if

- The coordinator record identifies the current phase, pins, exit evidence, approvals, blocker, and exact next action.
- A resumed run reconciles live artifact and worker state without replaying completed work.
- No phase advances across a pending approval or requested pause.

## Where it fits

It is one workflow in the broader Flywheel collection, not a selector. `/wayfinder` can route a clear delivery request here while preserving scope and checkpoint context; `/reality-check` can independently assess a completed or active project. See the [workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md).
