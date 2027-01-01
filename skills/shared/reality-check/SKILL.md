---
name: reality-check
description: "Use when the user explicitly requests an outcome or backlog assessment for an existing project, including after delivery; compare pinned verified behavior, documented objectives and acceptance, and the open Seeds graph without creating or dispatching work."
---

# Reality Check

Assess whether an existing project's verified behavior and current open work are sufficient for its documented outcomes. This is a read-only workflow: report gaps and a proposed next workflow, but never create/update Seeds, start implementation, dispatch workers, or publish a plan.

## Inputs and evidence

1. Identify the target repository and commit/revision, documented objective and acceptance source, linked Espalier spec/plan if present, and owning Seed graph snapshot. Pin or record exact revisions before comparing them. If a source or snapshot is absent, mark it unknown and continue only with evidence available.
2. Inspect current behavior using focused source, tests, and runtime evidence appropriate to the repository. State which observations were verified and which are inferred. Do not treat a README claim, stale plan, or Seed title as proof of implemented behavior.
3. Map each documented outcome and acceptance condition to verified current behavior and relevant open Seeds in both directions. Identify missing outcomes, orphan Seeds, unsupported acceptance claims, and dependencies or referenced rollout gates that block outcomes.
4. For each outcome not verified as complete, ask what remains missing if every currently open Seed were delivered as written. Include gaps absent from the graph; do not silently assume that open work covers the objective.
5. Rank findings by user impact and evidence strength. Separate confirmed gaps, evidence gaps, assumptions, and optional improvements.

## Output and next workflow

Return the pinned scope, evidence sources, outcome-to-behavior-to-Seed map, ranked findings, remaining-missing-even-if-open-work-lands list, unknowns, and a suggested next workflow such as `to-spec`, `to-tickets`, `/execute-seeds`, `/review-and-harden`, or `/retro` when the coordinator profile is installed. If a suggested coordinator skill is absent, give its exact slash command and say it requires the coordinator (main-agent) profile; do not silently substitute another workflow. Explain why the workflow fits; the suggestion is not an approval or a handoff. If user intent or a prerequisite is missing, name it as the next decision and stop at that boundary.

If a known local Canopy checkout or supplied brief is available, `canopy render reality-check` and `canopy render high-level-reality-check` can provide additional review lenses. Without Canopy, use this complete checklist directly; never fetch the catalog from the network. A reality check does not create Seeds, change their status, dispatch work, or resume a delivery cycle.
