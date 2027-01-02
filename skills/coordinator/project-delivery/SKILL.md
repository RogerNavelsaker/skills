---
name: project-delivery
description: "Use only when the user explicitly chooses phased project delivery or supplies an existing Flywheel delivery checkpoint to resume; coordinate the five phases without routing from an unspecified objective."
---

# Project Delivery

Coordinate an approved engineering objective through discovery, planning, Seeds, execution, and hardening. Accept the objective, repository list, existing artifacts, worker preferences, budget, approvals, placement, and pause preference. Use the existing phase skills as the operating procedures; this skill preserves cross-phase state.
See the [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) for independent workflows before, during, and after delivery.

## Record and route

Choose the durable coordinator record location once: use the target repository for ordinary single-repository work, and agent-home for cross-repository coordination. Create or resume the coordinator Seed and Espalier plan there. Record objective, repositories, artifact IDs and pinned revisions, current phase, exit criteria, worker/runtime budget, approvals given, placement, decisions, open findings, and exact next action. When useful, identify new records as `project-delivery`; old Flywheel records without that identity remain valid in place and need no migration.

Invoke each phase through its existing skill, passing approved objective, constraints, linked IDs and pinned revisions, preferences, budget, approvals, placement, and pause preference. A phase skill's agent invocation permission does not supply user approval. At a requested pause or missing approval, record the blocker and exact resume evidence and wait; do not perform the gated action.

1. **Discovery:** invoke `/idea-wizard` when coordinator is installed; otherwise ask the user to install coordinator before invoking it for evidence-based improvements when direction is open. Preserve its ranked-shortlist approval before it creates or modifies work items. For decision mapping, present `/wayfinder` (available in coordinator); for manual human procedures, present `/wizard`. Add `research`, `truffle`, `mycelium`, and `mulch` where they add evidence or context. Use Canopy only as an optional review brief when a known checkout or supplied render is available.
2. **Plan Space:** invoke `/to-spec` to draft and critique the spec. Preserve the user-visible reviewed-spec gate and applicable critique/test-seam checks. For independent proposals, expose evidence-backed synthesis and audit inside the existing critique. In multi-agent mode commission independent research and competing drafts only with the required worker, placement, and runtime approvals; retain a draft before critique and traceable findings. Keep the soft three-to-five-round checkpoint and bounded probes tunable.
3. **Seeds Space:** invoke `/to-tickets` after the spec is user-visible. Require explicit breakdown approval before publishing the plan, Seeds, or dependency edges. For multiple repositories, keep agent-home coordination/rollout separate from linked per-repo implementation specs and graphs. Review persisted graph coverage and readiness at both levels; represent cross-repo prerequisites as referenced rollout gates.
4. **Code Space:** invoke `/execute-seeds` only after graph review and verified readiness. Before dispatch, require the user's explicit approval of worker count, per-worker Seed scope, repository/worktree placement, branch constraints, and runtime budget. Use isolated worktrees and scoped ownership; inspect actual file/interface ownership before parallel dispatch.
5. **Review and harden:** invoke `/review-and-harden` on pinned candidates across participating repositories. Offer `/retro` only when the user asks or agrees that durable lessons are useful. For an in-scope PR, follow the coordinator reviewed-head merge rule after checks pass on the pinned head; review-only scope does not merge. Keep release and other separately gated actions behind their existing approvals.

## Checkpoints and resume

At every phase boundary report current phase, completed exit criteria, evidence links, unresolved findings, and next action, then update coordinator artifacts. If interrupted, read the existing coordinator Seed and plan, verify each repository/artifact pin, inspect live Seeds/Espalier and Orca worker/worktree state (including `wt-ops status`), and reconcile drift. Resume the recorded phase's authoritative procedure without replaying completed phases or resetting a checkpoint. Preserve pending approvals and user-requested pauses exactly. If the next action needs a user decision or explicit invocation, ask only the narrow question or show the exact slash command with artifact context.

A project-delivery checkpoint is complete only when its current phase's own exit criteria and evidence are recorded. Delivery completion does not imply the project remains aligned with its objective; use `/reality-check` separately when the user requests that assessment.
