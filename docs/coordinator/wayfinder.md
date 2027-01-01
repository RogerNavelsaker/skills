## What it does

`/wayfinder` is the user-only entry point for the Flywheel workflow collection and the decision-map workflow for a large, uncertain effort. A bare invocation offers named choices without reading or creating project artifacts; a clear request routes directly to its owner. Resolve map decisions one at a time until the path to the destination is clear.

## When to reach for it

You invoke it by typing `/wayfinder`, and the agent will not reach for it on its own. Reach for map-making when the work spans more than one session and important decisions remain unresolved, or use it as a selector when you ask which workflow fits. A clear delivery start or resume goes to [`/project-delivery`](https://github.com/RogerNavelsaker/skills/blob/main/docs/coordinator/project-delivery.md); an explicit existing-project outcome/backlog assessment goes to [`/reality-check`](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/reality-check.md). Other clearly named workflows go directly to their owning skill.

## Common questions

**How much work should one session resolve?**

At most one decision seed, except that research seeds can run in parallel. This limit applies to a Wayfinder map session, not to an independently selected workflow.

## It's working if

- The frontier is visible, decisions have durable outcomes, and newly clarified work leaves the fog as linked seeds.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A decision-planning flow using [research](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/research/SKILL.md) and [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-spec/SKILL.md). Map records and linked decision Seeds identify map resumption; a coordinator phase record identifies delivery resumption. Neither an arbitrary map nor plan grants execution authorization. See the [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) for independent workflows before, during, and after delivery, and the [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) for profile installation.
