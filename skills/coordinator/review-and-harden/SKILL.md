---
name: review-and-harden
description: "Use to review pinned candidate changes with acceptance and verification evidence, or when explicitly requested; do not trigger for general code discussion or unpinned work."
---

# Review & Harden

Review a pinned candidate revision across all participating repositories, verify integration and rollout gates, and prepare a release-ready evidence record. Accept repository and commit/PR pins, Espalier acceptance, Seeds, rollout plan, worker/runtime budget, and required approvals.

## Review

1. Pin each candidate repository revision and capture the starting state. Read the linked spec, plan, seed acceptance, repository guidance, and branch/merge rules.
2. Independently review each repository and cross-repository contracts with `code-review`. Check changed behavior, authorization/data boundaries where relevant, compatibility, test coverage, dependency and integration assumptions, and rollout/rollback readiness. When the user requests UX evidence or acceptance/release criteria require it, route the relevant user tasks to `/ux-audit` against the pinned build or disposable fixture. Run `verification-before-completion` checks at the appropriate integration seams.
3. Record each finding with repository, pinned revision, impact, evidence, and a concrete check. Create a fix seed for every confirmed issue, link it to the relevant spec/plan, and return affected work to Code Space. After fixes, pin new revisions and recheck the affected behavior and cross-repo integration gates.
4. Confirm acceptance coverage, required suites, worker handoffs, worktree/PR visibility through `wt-ops` and `gh-ops`, and rollout signals. Use `scion` for live handoffs; record authorized durable lessons with `mulch`. Offer `/retro` when a retrospective would help; do not invoke it automatically.

## Exit and approvals

Report the pinned revisions, checks and results, confirmed findings and fixes, rollout/integration gate status, and any remaining risk. Mark release readiness only when all required gates pass. Keep review readiness separate from merge: review-only scope stops at the readiness report. When the coordinator is asked to complete an in-scope PR, follow the reviewed-head merge rule in canonical operating rules and stop at its listed boundaries. Keep release and other separately gated actions behind explicit approval. If a gate is blocked, record the owner, evidence needed, and next check in the coordinator artifacts.
