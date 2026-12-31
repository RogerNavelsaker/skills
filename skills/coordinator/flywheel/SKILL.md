---
name: flywheel
description: "Coordinate an approved engineering objective through Flywheel phases, or resume a Flywheel record on request; do not trigger for general chat, raw drafts, or an unapproved work graph."
disable-model-invocation: true
---

# Flywheel

Run the engineering workflow across one or more repositories and preserve enough durable state for a fresh coordinator to resume. Accept the objective, repository list, existing artifacts, worker/model preferences, budget, approvals, and preferred placement (this machine, set up on this machine, or another explicit location). Ask only for missing choices that block safe dispatch or irreversible actions.

## Record and route

Use the [Flywheel workflow recipes](../../../docs/shared/flywheel-workflows.md) for conditional workflow combinations, small-work shortcuts, checkpoint fields, and Canopy-optional fallbacks. The phase skills below remain the authoritative procedures; the recipes do not add a second pipeline.


Choose the durable coordinator record location once: use the target repository for ordinary single-repository work, and agent-home for cross-repository coordination. Create the coordinator seed and Espalier plan there. Record the objective, repositories, artifact IDs and pinned revisions, current phase, exit criteria, worker/runtime budget, approvals, placement, decisions, open findings, and next action. Update these artifacts at every phase boundary so a fresh coordinator can resume without reconstructing chat context.

Invoke each phase through its existing skill as the authoritative procedure. Pass the approved objective, constraints, linked artifact IDs and pinned revisions, worker/model preferences, budget, approvals, and placement from the coordinator record. Do not copy its runbook into the coordinator. Check the invoked skill's exit criteria before advancing and update coordinator artifacts with evidence and the next phase. Honor a user-requested pause between any phases. Stop at an explicitly blocked phase or missing approval, record the blocker and exact resume evidence, and show the next slash command with artifact context when the harness requires explicit invocation. A skill's agent invocation permission never supplies user approval.

1. **Discovery:** invoke `idea-wizard` for evidence-based improvements to existing software when the objective is open. Preserve its ranked-shortlist approval before it creates or modifies work items. For decision mapping, present `/wayfinder`; for human-only manual procedures, present `/wizard`. Add `research`, `truffle`, `mycelium`, and `mulch` where they add evidence or context. Use `canopy` for stable reviewer or worker context when useful.
2. **Plan Space:** invoke `/to-spec` to draft and critique the spec. When independent drafts, external designs, an agent-facing interface, or required UX evidence make it useful, route through the optional evidence/design lenses described in `/to-spec`; do not make those lenses a default stage. Preserve its reviewed, user-visible spec gate and applicable critique/test-seam checks. In multi-agent mode commission independent research and competing drafts, keep a draft before critique, and expose traceable checks. Preserve the soft three-to-five-round checkpoint and bounded probes.
3. **Seeds Space:** invoke `/to-tickets` after the spec is user-visible. Require explicit breakdown approval before publishing the plan, seeds, or dependency edges. Keep agent-home coordination/rollout separate from linked per-repo implementation specs and seed graphs. Require independent multi-round review at both levels.
4. **Code Space:** invoke `/execute-seeds` only after graph review and verified seed readiness; require approved worker count, seed scope, repository/worktree placement, and runtime budget before dispatch.
5. **Review & Harden:** invoke `/review-and-harden` on a pinned candidate across all participating repositories. Offer `/retro` when appropriate; preserve explicit approvals for merges, releases, and irreversible actions.

## Gates

Request only phase-specific approvals that are required, such as breakdown approval before publishing seeds or explicit authorization before merge/release; do not add an all-phases approval gate. State worker count, repository placement, and runtime budget before dispatch. Record what the user approved. A phase exits only when its authoritative skill's criteria are satisfied and durable artifacts contain evidence, next phase, and remaining risks. Never infer approval for an irreversible action. Keep workers scoped to owned seeds and isolated worktrees; expose status and handoffs.

At every checkpoint report the current phase, completed exit criteria, evidence links, unresolved findings, and next action. If interrupted, the next coordinator reads the coordinator seed and plan, verifies every referenced repo and artifact pin, then checks live Seeds/Espalier state and Orca worker/worktree state (including `wt-ops status`). Reconcile any drift in the coordinator record, preserve valid completed work, and resume the recorded phase's authoritative procedure; never replay a completed phase solely because the conversation is missing. If its next action needs user invocation or a decision, show the exact slash command or ask the narrow question with the artifact context attached.
