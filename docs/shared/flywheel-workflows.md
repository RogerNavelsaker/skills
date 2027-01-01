# Flywheel workflow recipes

Flywheel is the umbrella for a collection of workflows. The Complete Guide includes a five-phase project-delivery path and independent work used before, during, after, or outside that path: for example [ad hoc execution](https://agent-flywheel.com/complete-guide#prompt-ad-hoc-execution), [an existing-project reality check](https://agent-flywheel.com/complete-guide#prompt-session-opener-reality-check), and [a next-session handoff](https://agent-flywheel.com/complete-guide#prompt-next-session-handoff). `/wayfinder` is the user-only entry point when a workflow needs selection and is also the decision-map skill; `/project-delivery` coordinates the five phases; `/reality-check` is an independent read-only assessment. A small, bounded request can go straight to its owning skill, such as `editing-deterministically`, `tdd`, or an authorized ad hoc change. These recipes compose existing phase skills rather than adding a second pipeline.

## Use Canopy as an optional review brief

When the catalog is available in a known checkout, use `canopy render <name>` for context or `canopy emit <name> --output <workspace-path>` for a portable review brief. Attach that brief to the relevant phase task; the phase skill still owns the operating procedure, user visibility, and approvals. If Canopy or the catalog is absent, use the self-contained steps and inputs below. Do not fetch a catalog from the network at runtime or block an installed phase skill on Canopy access. A rendered prompt grants no permission.

## Independent workflows around delivery

- **Before a delivery cycle:** use `/idea-wizard`, `/wayfinder`, or `/grilling` for open direction; `research` and `/research-and-reimagine` for evidence or a scoped external design; `/to-spec` once the objective is ready for a durable spec. `/agent-ergonomics` and `/ux-audit` are optional lenses when the interface and requested evidence make them relevant.
- **During a cycle:** `/project-delivery` routes the five phase skills. `/to-spec` and `/to-tickets` can also be invoked directly under their current conditions; `plan-audit`, `operator-plan-seed-transfer`, and `seed-concurrency-review` are optional Canopy briefs, not extra approval stages. `/execute-seeds` requires the existing dispatch authorization.
- **After or outside delivery:** `/reality-check` assesses verified outcomes and open Seeds without acting on gaps; `/review-and-harden` reviews pinned candidate changes; `/retro` is an explicit user choice for durable lessons. `post-compaction-reset` and `next-session-handoff` remain small recovery briefs under their existing triggers, not new lifecycle phases.
- A bare `/wayfinder` selector invocation shows these named choices and when to use them; it creates no artifacts. A clear request routes directly, with no second choice gate. Loose ideas and explicit map references retain Wayfinder's existing map behavior.

## Durable checkpoint and resume record

For `/project-delivery`, keep the coordinator Seed and Espalier plan in the target repository for ordinary single-repository work; for cross-repository delivery, keep coordination and rollout artifacts in agent-home and link repository-owned plans and Seeds. At each phase boundary, pause, or block, record the objective, repositories, artifact IDs and pinned revisions, current phase, exit evidence, worker/runtime budget, placement, approvals actually given, decisions, open findings, blocker owner, and exact next action. On resume, read the record, verify pins, inspect current Seeds/Espalier and Orca worker/worktree state (including `wt-ops status`), reconcile drift, and continue the authoritative current phase instead of replaying completed work. If an approval is pending, record the request and wait at that checkpoint.

## 1. New project: alternatives to reviewed spec

**Use when:** the user has an approved engineering direction and wants a durable design; raw ideas still need direction-setting through `idea-wizard`, `wayfinder`, or `grilling` first.

**Inputs:** objective, users and workflows, constraints, relevant completed local projects and their plans/instructions, known evidence, repository placement, and decisions already settled.

**Recipe:** orient in the relevant local projects; use [`new-project-kickoff`](https://agent-flywheel.com/complete-guide#prompt-new-project-kickoff) for the initial brief when available. `/to-spec` owns the draft and review. For independent proposals, pass the same objective and constraints separately; if external research or reviewers need dispatch, preserve their explicit worker/budget/placement approvals. Use [`plan-synthesis`](https://agent-flywheel.com/complete-guide#prompt-best-of-all-worlds-synthesis) to compare proposals and verify claims, then [`plan-audit`](https://agent-flywheel.com/complete-guide#prompt-plan-audit) against source evidence. Consider [`operator-plan-first-expansion`](https://agent-flywheel.com/complete-guide#prompt-operator-1-plan-first-expansion) only as a distinct whole-system completeness lens; [`operator-plan-triangulation`](https://agent-flywheel.com/complete-guide#prompt-operator-2-competing-plan-triangulation) overlaps synthesis and does not replace the phase review.

**Outputs:** user-visible Espalier draft with decisions, evidence, alternatives, unresolved questions, acceptance and test seams; traceable critique findings and closure checks. `/to-spec` retains its existing visibility gate before `/to-tickets`.

**Resume:** checkpoint the draft ID/revision, proposals and source revisions, findings and their closure status, remaining decisions, and next review action.

## 2. Existing project: reality check and external design adaptation

**Use when:** the goal touches an existing system, or the user explicitly names an external project/design to learn from.

**Inputs:** intended outcomes, local repo and pinned revision, current runtime/test evidence where available, open Seeds, external project scope and allowed primary sources, constraints, and questions.

**Recipe:** use `exploring` to orient in the local repository and `research` to follow claims to primary sources. [`reality-check`](https://agent-flywheel.com/complete-guide#prompt-session-opener-reality-check) compares intended outcomes with verified current behavior and open Seeds, and asks what remains missing even if all open work were delivered. For external design work, `/research-and-reimagine` separates the external design's principles from local evidence and maps only verified local primitives to keep/adapt/reject options; `codebase-design` supplies the local module/interface/seam vocabulary. [`inversion-analysis`](https://agent-flywheel.com/complete-guide#prompt-step-3-inversion-analysis) can add a read-only lens for local capabilities an external system cannot support. Use `/agent-ergonomics` when the design exposes a CLI, API, or agent workflow, and `/ux-audit` when the user-facing interface itself needs a task review; the catalog's [`ui-ux-scrutiny`](https://agent-flywheel.com/complete-guide#prompt-ui-ux-scrutiny) is an optional brief. Route a self-contained proposal to `/to-spec`.

**Outputs:** cited fact/inference/unknown ledger, current-vs-intended gap list, options and tradeoffs, local primitive evidence, recommendation, open decisions, and acceptance checks. Do not copy external skills or code as a substitute for analysis.

**Resume:** preserve local and external revision/source pins, evidence collected, options rejected or open, and the next question. If a source is unavailable, state the gap rather than silently fetching an alternative.

## 3. Reviewed spec to approved and persisted Seeds

**Use when:** the reviewed spec is user-visible and ready for an implementation breakdown.

**Inputs:** reviewed spec ID/revision, repository ownership, acceptance outcomes, current plans/Seeds to check for duplication, and known constraints.

**Recipe:** `/to-tickets` proposes vertical slices with context, acceptance evidence, and genuine dependencies. Present the numbered breakdown and wait for the existing granularity/dependency/split-merge approval before publishing the plan, Seeds, or dependency edges. After approval, persist and review the graph as `/to-tickets` specifies. Use [`operator-plan-seed-transfer`](https://agent-flywheel.com/complete-guide#prompt-operator-4-plan-to-beads-transfer-audit) as an optional read-only two-way coverage audit against the plan and proposed or persisted graph; reconcile every spec/plan outcome to Seeds and every Seed back to an outcome. Keep cross-repository prerequisites as referenced coordinator rollout gates, never cross-graph dependency edges. Use [`seed-concurrency-review`](https://agent-flywheel.com/complete-guide#prompt-rewire-for-concurrency) only when materially independent work may overlap; inspect actual ownership and pinned graph state, and propose edges without changing them. The phase skill, not Canopy, decides readiness.

**Outputs:** approved and persisted plan/Seeds graph, acceptance and dependency evidence, two-way traceability results, plus referenced rollout gates for cross-repo work. The separate audit does not replace vertical slice design or approval.

**Resume:** record which breakdown version was approved, persisted IDs, graph revision, review findings, referenced rollout gates, and next check. A resumed run waiting for breakdown approval remains in this step; do not materialize or dispatch while that approval is pending.

## 4. Isolated execution and fresh-eyes verification

**Use when:** graph review is complete and the user has approved dispatch constraints; small bounded authorized work may instead use its focused implementation workflow without requiring the whole pipeline.

**Inputs:** approved ready Seeds, linked acceptance/spec, target repos, worker count and runtime budget, placement, branch constraints, required checks, and existing worktree/worker state.

**Recipe:** `/execute-seeds` validates the frontier and required tools. Before parallel dispatch, inspect the actual files and interfaces each proposed Seed owns or touches and compare that evidence with active worker ownership; use [`seed-concurrency-review`](https://agent-flywheel.com/complete-guide#prompt-rewire-for-concurrency) for material overlap on a pinned graph. Make ownership and isolation explicit in worker briefs, and keep dispatch behind the user's explicit approval of worker count, per-worker Seed scope, repo/worktree placement, branch constraints, and runtime budget. Workers implement only owned scope, then `/verification-before-completion` records behavior and check evidence. Use [`fresh-eyes-review`](https://agent-flywheel.com/complete-guide#prompt-fresh-eyes-review) or `/peer-review` for independent findings and `/review-and-harden` for pinned candidate review. Route to `/ux-audit` when the user asks for UX evidence or acceptance/release criteria require it.

**Outputs:** owned changes, acceptance and verification evidence, independent findings, fix Seeds for confirmed issues, updated pins, and a clear blocked or completed handoff. Reviews do not approve dispatch, merge, or release.

**Resume:** persist each Seed owner/state, worktree/branch, commit/pin, commands/results, remaining risks, and the next ready frontier. On recovery verify live state before redispatch.

## 5. Resume, harden, and feed back durable lessons

**Use when:** context was compacted, a prior run paused/blocked, implementation is ready for hardening, or a later handoff/reality assessment is requested. Use `/project-delivery` to resume a phased checkpoint and `/reality-check` for an independent after-cycle outcome/backlog assessment.

**Inputs:** coordinator record, pinned candidate revisions, specs/plans/Seeds, worker and worktree state, acceptance criteria, test results, and rollout conditions.

**Recipe:** reload instructions and verify artifact pins before continuing. Use `post-compaction-reset` for a concise recovery brief; then resume the current phase's skill. For an explicitly requested outcome/backlog assessment, route to `/reality-check` and keep its output read-only. `/review-and-harden` reviews pinned changes, verifies integration and rollout gates, and records confirmed issues as fix Seeds. Offer `next-session-handoff` when work will continue later. Use `operator-feedback-closure` or `lessons-to-agent-guidance` to propose durable plan, tests, or instruction changes backed by evidence; route approved edits through the owning skill. Offer `/retro` when useful, not automatically.

**Outputs:** reconciled checkpoint, pinned review evidence, fix ownership, remaining risk and next action, plus narrowly scoped proposed lessons. Keep approvals explicit for plan/Seed publication, dispatch, release, external messages, and remote configuration. For an in-scope PR, the coordinator uses the reviewed-head rebase-merge rule; review-only scope stops at readiness.

**Resume:** the coordinator record remains authoritative for phase, approvals and next action; refresh live status and pins before carrying out that action.
