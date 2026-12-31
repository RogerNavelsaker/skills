# Flywheel guide prompt catalog review

The [Canopy store](../../.canopy/prompts.jsonl) has one active, concise adaptation per guide anchor. Each record links directly to the anchor. Judgments describe current coverage in this repository; “gap” means the adaptation adds a useful repeatable operation not yet explicit in one existing local skill.

## Inventory and coverage

| Canopy name | Guide anchor | Current local coverage | Judgment |
|---|---|---|---|
| new-project-kickoff | `new-project-kickoff` | idea-wizard, grilling, to-spec | already covered |
| plan-synthesis | `best-of-all-worlds-synthesis` | to-spec, research | complementary lens |
| synthesis-integration | `integrate-synthesis-revisions` | to-spec | complementary lens |
| plan-refinement | `plan-refinement-prompt` | to-spec, grilling | already covered |
| plan-audit | `plan-audit` | code-review, to-spec | complementary lens |
| plan-audit-revision | `revise-after-the-audit` | to-spec | already covered |
| disagreement-check | `do-you-disagree` | grilling, code-review | complementary lens |
| agent-ergonomics | `agent-ergonomics-pass` | writing-for-agents, multi-agent | complementary lens |
| scope-mismatch-hunt | `overshoot-mismatch-hunt` | to-spec, grilling | complementary lens |
| plan-to-seed-coverage-audit | `plan-to-beads-conversion` | to-tickets, execute-seeds | substantive gap |
| seed-polish | `bead-polishing-prompt` | to-tickets, execute-seeds | complementary lens |
| seed-fresh-eyes | `fresh-eyes-on-beads` | code-review, execute-seeds | complementary lens |
| seed-second-review | `fresh-review-of-beads` | execute-seeds, review-and-harden | complementary lens |
| seed-deduplication | `bead-deduplication` | to-tickets | already covered |
| seed-concurrency-review | `rewire-for-concurrency` | execute-seeds, multi-agent | substantive gap |
| idea-generation | `idea-wizard-generate-ideas` | idea-wizard | already covered |
| ad-hoc-execution | `ad-hoc-execution` | editing-deterministically, TDD | complementary lens |
| investigate-and-propose | `step-1-investigate-and-propose` | research, exploring | already covered |
| iterative-deepening | `step-2-iterative-deepening` | research, grilling | complementary lens |
| inversion-analysis | `step-3-inversion-analysis` | grilling, code-review | complementary lens |
| repeated-blunder-hunt | `step-4-repeated-blunder-hunt-run-5x` | code-review, diagnosing-bugs | complementary lens |
| close-design-gaps | `step-5-close-design-gaps` | to-spec, domain-modeling | already covered |
| cross-model-review-brief | `step-6-self-contained-for-cross-model-review` | peer-review, multi-agent | complementary lens |
| multi-perspective-feedback | `step-7-multi-model-feedback` | peer-review, to-spec | complementary lens |
| reality-check | `session-opener-reality-check` | research, exploring, diagnosing-bugs | complementary lens |
| close-largest-gaps | `close-the-biggest-gaps` | to-spec, improve-codebase-architecture | already covered |
| next-session-handoff | `next-session-handoff` | intermediate-status, multi-agent | complementary lens |
| post-compaction-reset | `post-compaction-reset` | memory-routing, intermediate-status | complementary lens |
| lessons-to-agent-guidance | `fold-lessons-into-agents-md` | writing-for-agents, retro | complementary lens |
| prevent-repeat-defect | `never-do-this-again` | TDD, incident-response | already covered |
| prompt-improvement | `improve-my-prompt` | writing-skills | complementary lens |
| swarm-marching-orders | `swarm-marching-orders` | multi-agent, execute-seeds | already covered |
| orchestrator-kickoff | `orchestrator-swarm-kickoff` | multi-agent | already covered |
| fresh-eyes-review | `fresh-eyes-review` | code-review, peer-review | already covered |
| fresh-eyes-followup | `fresh-eyes-once-again` | code-review | complementary lens |
| advance-next-seed | `advance-to-next-bead` | execute-seeds | already covered |
| test-coverage-review | `test-coverage` | TDD, verification-before-completion | complementary lens |
| ui-ux-scrutiny | `ui-ux-scrutiny` | code-review | substantive gap |
| platform-polish | `platform-specific-polish` | code-review, dependency-hygiene | complementary lens |
| random-code-exploration | `random-code-exploration` | exploring | already covered |
| cross-agent-review | `cross-agent-review` | peer-review, multi-agent | already covered |
| organized-commits | `organized-commits` | git-workflow, PR | already covered |
| high-level-reality-check | `high-level-reality-check` | research, to-spec | complementary lens |
| readme-revision | `readme-reviser` | writing-docs | complementary lens |
| quick-final-sanity-check | `quick-final-sanity-check` | verification-before-completion, PR | already covered |
| documentation-de-slop | `de-slopify-documentation` | writing-docs | complementary lens |
| agent-tool-feedback | `agent-tool-feedback` | retro, diagnosing-bugs | complementary lens |
| skill-refinement-meta | `skill-refinement-meta-skill` | writing-skills | already covered |
| untapped-frontier-research | `research-the-untapped-frontier` | research | complementary lens |
| optimization-loop | `optimization-loop` | performance-profiling | already covered |
| operator-plan-first-expansion | `operator-1-plan-first-expansion` | to-spec, idea-wizard | complementary lens |
| operator-plan-triangulation | `operator-2-competing-plan-triangulation` | to-spec, peer-review | complementary lens |
| operator-scope-mismatch | `operator-3-overshoot-mismatch-hunt` | to-spec | complementary lens |
| operator-plan-seed-transfer | `operator-4-plan-to-beads-transfer-audit` | to-tickets, execute-seeds | substantive gap |
| operator-convergence-polish | `operator-5-convergence-polish-loop` | to-tickets, execute-seeds | complementary lens |
| operator-fresh-eyes-reset | `operator-6-fresh-eyes-reset` | peer-review, code-review | complementary lens |
| operator-fungible-swarm-launch | `operator-7-fungible-swarm-launch` | multi-agent, execute-seeds | complementary lens |
| operator-feedback-closure | `operator-8-feedback-to-infrastructure-closure` | retro, sync-llm-config | complementary lens |

## Priority adaptation review

- **plan-synthesis** takes the goal, constraints, and competing proposals; requires claim verification and captures disagreement in the output. It is repeatable when the same proposal set and evidence are supplied. `to-spec` could later add an explicit synthesis matrix and source attribution convention.
- **plan-audit** takes the plan plus source material and produces evidence-linked, classified findings and open items. Repeatability depends on fixing the artifact revision and evidence set. `to-spec` could later formalize claims and decision-state labels.
- **plan-to-seed-coverage-audit** takes the approved plan and a proposed Seeds graph; outputs bidirectional traceability, uncovered scope, orphan work, and dependency gaps. The read-only boundary is explicit. `to-tickets` could later provide a standard requirement-to-seed mapping format.
- **seed-concurrency-review** takes work items, ownership, file/interface overlap, and dependencies; outputs collision risks and suggested serial edges or coordination. Repeat it against the current graph before dispatch. `execute-seeds` could later require an ownership/conflict check before parallel claims.
- **reality-check** takes current repository evidence, the proposal, and the goal; returns verified mismatches, assumptions, and decisions. Pinning the artifact and evidence improves comparisons. `research` or `exploring` could later include a compact reality-check report format.

## Differences, duplicates, and follow-ups

Several entries intentionally overlap: operator 3 restates the scope-mismatch lens, operator 4 overlaps plan-to-seed transfer, and operators 5–6 overlap Seed polishing and fresh review. They remain separate source-addressable records as requested. Existing local planning, research, review, handoff, and authoring skills cover most guide operations; the most useful differences are plan-to-seed bidirectional traceability, concurrency ownership analysis, current-repository reality checks, and explicit UX walkthroughs. Existing-project research and architecture are served by `research`, `exploring`, and `improve-codebase-architecture`; spec synthesis by `to-spec`; handoff and recovery by `multi-agent` and `intermediate-status`; UX/docs by `code-review` and `writing-docs`.

Ranked follow-ups:

1. Add plan-to-Seed traceability and acceptance coverage to `to-tickets`.
2. Add explicit file/interface ownership and conflict checks to `execute-seeds` before parallel work.
3. Add evidence and artifact-revision capture to `to-spec` review outputs.
4. Add a task-oriented UX walkthrough checklist to `code-review`.
5. Add a handoff recovery summary to the relevant coordinator workflow.

These are review recommendations only; this import does not change skill invocation or approval policy. The [complete guide](https://agent-flywheel.com/complete-guide) is the source for every mapped anchor.
