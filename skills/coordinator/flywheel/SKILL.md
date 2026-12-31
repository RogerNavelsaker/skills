---
name: flywheel
description: "Coordinate an engineering objective through discovery, planning, implementation, review, and rollout."
disable-model-invocation: true
---

# Flywheel

Run the engineering workflow across one or more repositories and preserve enough durable state for a fresh coordinator to resume. Accept the objective, repository list, existing artifacts, worker/model preferences, budget, approvals, and preferred placement (this machine, set up on this machine, or another explicit location). Ask only for missing choices that block safe dispatch or irreversible actions.

## Record and route

Create an agent-home coordinator seed and Espalier plan as the durable index. Record the objective, repositories, artifact IDs and pinned revisions, current phase, exit criteria, worker/runtime budget, approvals, placement, decisions, open findings, and next action. Update these artifacts at every phase boundary so a fresh coordinator can resume without reconstructing chat context.

Use each independently invocable phase skill as its authoritative procedure and pass it the existing spec/plan/seed IDs, pinned repository revisions, worker/model preferences, budget, approvals, and placement. Do not copy its runbook into the coordinator. When the next procedure is user-invoked or a decision is needed, show its exact slash command or the decision question; continue automatically only into model-invoked procedures and only within recorded constraints.

1. **Discovery:** use model-invoked `idea-wizard` for evidence-based improvements to existing software when the objective is open. For decision mapping, present `/wayfinder`; for human-only manual procedures, present `/wizard`. Add `research`, `truffle`, `mycelium`, and `mulch` where they add evidence or context. Use `canopy` for stable reviewer or worker context when useful.
2. **Plan Space:** use `/to-spec` for the reviewed spec. In multi-agent mode commission independent research and competing drafts, keep a draft before critique, and expose traceable checks. Preserve the soft three-to-five-round checkpoint, bounded probes, and user visibility gate.
3. **Seeds Space:** use `/to-tickets` after the spec is user-visible and the breakdown is approved. Keep agent-home coordination/rollout separate from linked per-repo implementation specs and seed graphs. Require independent multi-round review at both levels.
4. **Code Space:** use `/execute-seeds` only after graph review and readiness checks.
5. **Review & Harden:** use `/review-and-harden` on a pinned candidate across all participating repositories.

## Gates

Request only phase-specific approvals that are required, such as breakdown approval before publishing seeds or explicit authorization before merge/release; do not add an all-phases approval gate. State worker count, repository placement, and runtime budget before dispatch. Record what the user approved. A phase exits only when its authoritative skill's criteria are satisfied and durable artifacts contain evidence, next phase, and remaining risks. Never infer approval for an irreversible action. Keep workers scoped to owned seeds and isolated worktrees; expose status and handoffs.

At every checkpoint report the current phase, completed exit criteria, evidence links, unresolved findings, and next action. If interrupted, the next coordinator reads the coordinator seed and plan, verifies every referenced repo and artifact pin, then checks live Seeds/Espalier state and Orca worker/worktree state (including `wt-ops status`). Reconcile any drift in the coordinator record, preserve valid completed work, and resume the recorded phase's authoritative procedure; never replay a completed phase solely because the conversation is missing. If its next action needs user invocation or a decision, show the exact slash command or ask the narrow question with the artifact context attached.
