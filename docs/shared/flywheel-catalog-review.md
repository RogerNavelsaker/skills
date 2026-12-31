# Flywheel guide prompt catalog review

The [Canopy store](../../.canopy/prompts.jsonl) has one active, concise adaptation per guide anchor. Each record links directly to the anchor. Judgments describe current coverage in this repository; “gap” means the adaptation adds a useful repeatable operation not yet explicit in one existing local skill.

## Inventory and coverage

| Canopy name | Guide anchor | Current local coverage | Judgment |
|---|---|---|---|
| new-project-kickoff | [prompt-new-project-kickoff](https://agent-flywheel.com/complete-guide#prompt-new-project-kickoff) | idea-wizard, grilling, to-spec | already covered |
| plan-synthesis | [prompt-best-of-all-worlds-synthesis](https://agent-flywheel.com/complete-guide#prompt-best-of-all-worlds-synthesis) | to-spec, research | complementary lens |
| synthesis-integration | [prompt-integrate-synthesis-revisions](https://agent-flywheel.com/complete-guide#prompt-integrate-synthesis-revisions) | to-spec | complementary lens |
| plan-refinement | [prompt-plan-refinement-prompt](https://agent-flywheel.com/complete-guide#prompt-plan-refinement-prompt) | to-spec, grilling | already covered |
| plan-audit | [prompt-plan-audit](https://agent-flywheel.com/complete-guide#prompt-plan-audit) | code-review, to-spec | complementary lens |
| plan-audit-revision | [prompt-revise-after-the-audit](https://agent-flywheel.com/complete-guide#prompt-revise-after-the-audit) | to-spec | already covered |
| disagreement-check | [prompt-do-you-disagree](https://agent-flywheel.com/complete-guide#prompt-do-you-disagree) | grilling, code-review | complementary lens |
| agent-ergonomics | [prompt-agent-ergonomics-pass](https://agent-flywheel.com/complete-guide#prompt-agent-ergonomics-pass) | writing-for-agents, multi-agent | complementary lens |
| scope-mismatch-hunt | [prompt-overshoot-mismatch-hunt](https://agent-flywheel.com/complete-guide#prompt-overshoot-mismatch-hunt) | to-spec, grilling | complementary lens |
| plan-to-seed-conversion | [prompt-plan-to-beads-conversion](https://agent-flywheel.com/complete-guide#prompt-plan-to-beads-conversion) | to-tickets | already covered |
| seed-polish | [prompt-bead-polishing-prompt](https://agent-flywheel.com/complete-guide#prompt-bead-polishing-prompt) | to-tickets, execute-seeds | complementary lens |
| seed-fresh-eyes | [prompt-fresh-eyes-on-beads](https://agent-flywheel.com/complete-guide#prompt-fresh-eyes-on-beads) | code-review, execute-seeds | complementary lens |
| seed-second-review | [prompt-fresh-review-of-beads](https://agent-flywheel.com/complete-guide#prompt-fresh-review-of-beads) | execute-seeds, review-and-harden | complementary lens |
| seed-deduplication | [prompt-bead-deduplication](https://agent-flywheel.com/complete-guide#prompt-bead-deduplication) | to-tickets | already covered |
| seed-concurrency-review | [prompt-rewire-for-concurrency](https://agent-flywheel.com/complete-guide#prompt-rewire-for-concurrency) | execute-seeds, multi-agent | substantive gap |
| idea-generation | [prompt-idea-wizard-generate-ideas](https://agent-flywheel.com/complete-guide#prompt-idea-wizard-generate-ideas) | idea-wizard | already covered |
| ad-hoc-execution | [prompt-ad-hoc-execution](https://agent-flywheel.com/complete-guide#prompt-ad-hoc-execution) | editing-deterministically, TDD | complementary lens |
| investigate-and-propose | [prompt-step-1-investigate-and-propose](https://agent-flywheel.com/complete-guide#prompt-step-1-investigate-and-propose) | research, exploring | already covered |
| iterative-deepening | [prompt-step-2-iterative-deepening](https://agent-flywheel.com/complete-guide#prompt-step-2-iterative-deepening) | research, grilling | complementary lens |
| inversion-analysis | [prompt-step-3-inversion-analysis](https://agent-flywheel.com/complete-guide#prompt-step-3-inversion-analysis) | grilling, code-review | complementary lens |
| repeated-blunder-hunt | [prompt-step-4-repeated-blunder-hunt-run-5x](https://agent-flywheel.com/complete-guide#prompt-step-4-repeated-blunder-hunt-run-5x) | code-review, diagnosing-bugs | complementary lens |
| close-design-gaps | [prompt-step-5-close-design-gaps](https://agent-flywheel.com/complete-guide#prompt-step-5-close-design-gaps) | to-spec, domain-modeling | already covered |
| cross-model-review-brief | [prompt-step-6-self-contained-for-cross-model-review](https://agent-flywheel.com/complete-guide#prompt-step-6-self-contained-for-cross-model-review) | peer-review, multi-agent | complementary lens |
| multi-perspective-feedback | [prompt-step-7-multi-model-feedback](https://agent-flywheel.com/complete-guide#prompt-step-7-multi-model-feedback) | peer-review, to-spec | complementary lens |
| reality-check | [prompt-session-opener-reality-check](https://agent-flywheel.com/complete-guide#prompt-session-opener-reality-check) | research, exploring, diagnosing-bugs | complementary lens |
| close-largest-gaps | [prompt-close-the-biggest-gaps](https://agent-flywheel.com/complete-guide#prompt-close-the-biggest-gaps) | to-spec, improve-codebase-architecture | already covered |
| next-session-handoff | [prompt-next-session-handoff](https://agent-flywheel.com/complete-guide#prompt-next-session-handoff) | intermediate-status, multi-agent | complementary lens |
| post-compaction-reset | [prompt-post-compaction-reset](https://agent-flywheel.com/complete-guide#prompt-post-compaction-reset) | memory-routing, intermediate-status | complementary lens |
| lessons-to-agent-guidance | [prompt-fold-lessons-into-agents-md](https://agent-flywheel.com/complete-guide#prompt-fold-lessons-into-agents-md) | writing-for-agents, retro | complementary lens |
| prevent-repeat-defect | [prompt-never-do-this-again](https://agent-flywheel.com/complete-guide#prompt-never-do-this-again) | TDD, incident-response | already covered |
| prompt-improvement | [prompt-improve-my-prompt](https://agent-flywheel.com/complete-guide#prompt-improve-my-prompt) | writing-skills | complementary lens |
| swarm-marching-orders | [prompt-swarm-marching-orders](https://agent-flywheel.com/complete-guide#prompt-swarm-marching-orders) | multi-agent, execute-seeds | already covered |
| orchestrator-kickoff | [prompt-orchestrator-swarm-kickoff](https://agent-flywheel.com/complete-guide#prompt-orchestrator-swarm-kickoff) | multi-agent | already covered |
| fresh-eyes-review | [prompt-fresh-eyes-review](https://agent-flywheel.com/complete-guide#prompt-fresh-eyes-review) | code-review, peer-review | already covered |
| fresh-eyes-followup | [prompt-fresh-eyes-once-again](https://agent-flywheel.com/complete-guide#prompt-fresh-eyes-once-again) | code-review | complementary lens |
| advance-next-seed | [prompt-advance-to-next-bead](https://agent-flywheel.com/complete-guide#prompt-advance-to-next-bead) | execute-seeds | already covered |
| test-coverage-review | [prompt-test-coverage](https://agent-flywheel.com/complete-guide#prompt-test-coverage) | TDD, verification-before-completion | complementary lens |
| ui-ux-scrutiny | [prompt-ui-ux-scrutiny](https://agent-flywheel.com/complete-guide#prompt-ui-ux-scrutiny) | code-review | substantive gap |
| platform-polish | [prompt-platform-specific-polish](https://agent-flywheel.com/complete-guide#prompt-platform-specific-polish) | code-review, dependency-hygiene | complementary lens |
| random-code-exploration | [prompt-random-code-exploration](https://agent-flywheel.com/complete-guide#prompt-random-code-exploration) | exploring | already covered |
| cross-agent-review | [prompt-cross-agent-review](https://agent-flywheel.com/complete-guide#prompt-cross-agent-review) | peer-review, multi-agent | already covered |
| organized-commits | [prompt-organized-commits](https://agent-flywheel.com/complete-guide#prompt-organized-commits) | git-workflow, PR | already covered |
| high-level-reality-check | [prompt-high-level-reality-check](https://agent-flywheel.com/complete-guide#prompt-high-level-reality-check) | research, to-spec | complementary lens |
| readme-revision | [prompt-readme-reviser](https://agent-flywheel.com/complete-guide#prompt-readme-reviser) | writing-docs | complementary lens |
| quick-final-sanity-check | [prompt-quick-final-sanity-check](https://agent-flywheel.com/complete-guide#prompt-quick-final-sanity-check) | verification-before-completion, PR | already covered |
| documentation-de-slop | [prompt-de-slopify-documentation](https://agent-flywheel.com/complete-guide#prompt-de-slopify-documentation) | writing-docs | complementary lens |
| agent-tool-feedback | [prompt-agent-tool-feedback](https://agent-flywheel.com/complete-guide#prompt-agent-tool-feedback) | retro, diagnosing-bugs | complementary lens |
| skill-refinement-meta | [prompt-skill-refinement-meta-skill](https://agent-flywheel.com/complete-guide#prompt-skill-refinement-meta-skill) | writing-skills | already covered |
| untapped-frontier-research | [prompt-research-the-untapped-frontier](https://agent-flywheel.com/complete-guide#prompt-research-the-untapped-frontier) | research | complementary lens |
| optimization-loop | [prompt-optimization-loop](https://agent-flywheel.com/complete-guide#prompt-optimization-loop) | performance-profiling | already covered |
| operator-plan-first-expansion | [prompt-operator-1-plan-first-expansion](https://agent-flywheel.com/complete-guide#prompt-operator-1-plan-first-expansion) | to-spec, idea-wizard | complementary lens |
| operator-plan-triangulation | [prompt-operator-2-competing-plan-triangulation](https://agent-flywheel.com/complete-guide#prompt-operator-2-competing-plan-triangulation) | to-spec, peer-review | complementary lens |
| operator-scope-mismatch | [prompt-operator-3-overshoot-mismatch-hunt](https://agent-flywheel.com/complete-guide#prompt-operator-3-overshoot-mismatch-hunt) | to-spec | complementary lens |
| operator-plan-seed-transfer | [prompt-operator-4-plan-to-beads-transfer-audit](https://agent-flywheel.com/complete-guide#prompt-operator-4-plan-to-beads-transfer-audit) | to-tickets, execute-seeds | complementary lens |
| operator-convergence-polish | [prompt-operator-5-convergence-polish-loop](https://agent-flywheel.com/complete-guide#prompt-operator-5-convergence-polish-loop) | to-tickets, execute-seeds | complementary lens |
| operator-fresh-eyes-reset | [prompt-operator-6-fresh-eyes-reset](https://agent-flywheel.com/complete-guide#prompt-operator-6-fresh-eyes-reset) | peer-review, code-review | complementary lens |
| operator-fungible-swarm-launch | [prompt-operator-7-fungible-swarm-launch](https://agent-flywheel.com/complete-guide#prompt-operator-7-fungible-swarm-launch) | multi-agent, execute-seeds | complementary lens |
| operator-feedback-closure | [prompt-operator-8-feedback-to-infrastructure-closure](https://agent-flywheel.com/complete-guide#prompt-operator-8-feedback-to-infrastructure-closure) | retro, sync-llm-config | complementary lens |

## Priority adaptation review

- **plan-synthesis** takes the goal, constraints, and competing proposals; requires claim verification and captures disagreement in the output. It is repeatable when the same proposal set and evidence are supplied. `to-spec` could later add an explicit synthesis matrix and source attribution convention.
- **plan-audit** takes the plan plus source material and produces evidence-linked, classified findings and open items. Repeatability depends on fixing the artifact revision and evidence set. `to-spec` could later formalize claims and decision-state labels.
- **plan-to-seed-conversion** proposes vertical implementation slices from an approved plan, with context, acceptance evidence, and real dependencies; publication remains behind the existing `to-tickets` breakdown approval. **operator-plan-seed-transfer** is the distinct read-only two-way coverage audit against an existing plan and proposed or persisted Seeds graph; it reports uncovered outcomes, orphan work, evidence gaps, and dependency defects without editing.
- **seed-concurrency-review** uses a pinned graph snapshot to record its ready frontier and critical path, inspect ownership and conflicts, then compare those measures before and after any proposed safe removal of a false edge. It is read-only; `execute-seeds` could later require this ownership/conflict check before parallel claims.
- **reality-check** compares verified current behavior and open Seeds with intended outcomes, including what would still be missing if all open work were delivered. `research` or `exploring` could later include this explicit completeness check.

## Differences, duplicates, and follow-ups

Several entries intentionally overlap: operator 3 restates the scope-mismatch lens, operator 4 is the plan-to-Seed transfer audit; it is distinct from the plan-to-Seed conversion prompt, and operators 5–6 overlap Seed polishing and fresh review. They remain separate source-addressable records as requested. Existing local planning, research, review, handoff, and authoring skills cover most guide operations; the most useful differences are plan-to-seed bidirectional traceability, concurrency ready-frontier and critical-path analysis, current-repository completeness checks, and explicit UX walkthroughs. Existing-project research and architecture are served by `research`, `exploring`, and `improve-codebase-architecture`; spec synthesis by `to-spec`; handoff and recovery by `multi-agent` and `intermediate-status`; UX/docs by `code-review` and `writing-docs`.

Ranked follow-ups:

1. Add a standard plan-to-Seed traceability matrix to `to-tickets`; keep its approved vertical-slice breakdown distinct from the operator 4 audit.
2. Add explicit file/interface ownership and conflict checks to `execute-seeds` before parallel work.
3. Add evidence and artifact-revision capture to `to-spec` review outputs.
4. Add a task-oriented UX walkthrough checklist to `code-review`.
5. Add a handoff recovery summary to the relevant coordinator workflow.

These are review recommendations only; this import does not change skill invocation or approval policy. The [complete guide](https://agent-flywheel.com/complete-guide) is the source for every mapped anchor.
