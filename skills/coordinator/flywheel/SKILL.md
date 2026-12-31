---
name: flywheel
description: "Coordinate an engineering objective through discovery, planning, implementation, review, and rollout."
disable-model-invocation: true
---

# Flywheel

Run the engineering workflow across one or more repositories and preserve enough durable state for a fresh coordinator to resume. Accept the objective, repository list, existing artifacts, worker/model preferences, budget, approvals, and preferred placement (this machine, set up on this machine, or another explicit location). Ask only for missing choices that block safe dispatch or irreversible actions.

## Record and route

Create an agent-home coordinator seed and Espalier plan as the durable index. Record the objective, repositories, artifact IDs and pinned revisions, current phase, exit criteria, worker/runtime budget, approvals, placement, decisions, open findings, and next action. Update these artifacts at every phase boundary so a fresh coordinator can resume without reconstructing chat context.

Keep phase procedures in the focused skills; do not restate their runbooks. Because these entry points are user-invoked, present the next slash command with its required artifact links at each phase boundary:

1. **Discovery:** use `idea-wizard` for evidence-based improvements to existing software when the objective is open; use `wayfinder` for decision mapping. Use `wizard` for human-only manual procedures. Add `research`, `truffle`, `mycelium`, and `mulch` where they add evidence or context. Use `canopy` for stable reviewer or worker context when useful.
2. **Plan Space:** hand off with `/to-spec` to produce a reviewed spec. In multi-agent mode commission independent research and competing drafts, keep a draft before critique, and expose traceable checks. Preserve the soft three-to-five-round checkpoint, bounded probes, and user visibility gate.
3. **Seeds Space:** hand off with `/to-tickets` after the spec is user-visible and the breakdown is approved. Keep agent-home coordination/rollout separate from linked per-repo implementation specs and seed graphs. Require independent multi-round review at both levels.
4. **Code Space:** hand off with `/execute-seeds` only after graph review and readiness checks.
5. **Review & Harden:** hand off with `/review-and-harden` on a pinned candidate across all participating repositories.

## Gates

State worker count, repository placement, runtime budget, and each required approval before dispatch. Record explicitly what the user approved. A phase exits only when its focused skill's criteria are satisfied and durable artifacts contain the evidence, next phase, and remaining risks. Never infer approval for merge, release, or another irreversible action. Keep workers scoped to owned seeds and isolated worktrees; expose status and handoffs.

At every checkpoint report the current phase, completed exit criteria, evidence links, unresolved findings, and next action. If interrupted, the next coordinator reads the coordinator seed and plan, verifies artifact revisions and live worktree/worker state, then resumes from the recorded phase.
