---
name: idea-wizard
description: Use when the user asks for broad, evidence-grounded improvement discovery for an existing repository; present a ranked shortlist and wait for approval before creating or modifying specs, plans, or seeds.
---

Use this skill when the user wants a broad, evidence-grounded improvement backlog for an existing repository. Explore first and present a shortlist for approval before creating or changing work items.

## Ground in the repository

1. Read `AGENTS.md`, `GLOSSARY.md` when present, and relevant decisions in `docs/adr/` when present.
2. Inspect `seeds ready` and `seeds list` to understand open and blocked work. Use machine-readable output with `--format json` when available.
3. Load project expertise with `mulch prime --render markdown`.
4. Orient with `mycelium orient` and search existing knowledge using `truffle search` for the relevant domain and code areas.
5. Inspect the actual code, tests, and docs behind likely opportunities. Treat repository evidence and open seeds as the grounding for ideas; do not invent weaknesses from filenames alone.

## Ideation and winnowing

1. Generate 30 distinct, concrete improvement ideas tied to observed codebase behavior, maintenance costs, gaps, or open seeds. Keep the working list concise but specific enough to distinguish each idea.
2. Evaluate the 30 against user impact, leverage, evidence, feasibility, risk, and overlap with existing work. Explain the strongest evidence and tradeoffs, then winnow to the five highest-leverage candidates.
3. Use those five to trigger 10 additional ideas. Compare all 10 with `seeds list` and `espalier` specs/plans; remove exact duplicates and consolidate overlapping ideas into the strongest candidate. Do not silently duplicate existing work.
4. Present a final ranked shortlist with the problem, repository evidence, expected benefit, rough scope, and overlap status for each item. Wait for the user's approval before creating or modifying specs, plans, or seeds.

## Turn approved ideas into work

For approved items, use `espalier spec create` for durable problem and solution decisions, `espalier plan create` for ordered implementation slices, and `seeds create` for the work items. Add only real blocker edges with `seeds dep add`. Follow repository vocabulary and decisions, and keep each implementation slice independently verifiable.

After creating the graph, inspect it with `seeds insights --format json`, `seeds priority --format json`, and `seeds find-cycles --format json`. Resolve duplicate work, missing blockers, cycles, and priority mismatches before handing over the result. Report created artifact names and IDs, the approved ranking, and any ideas intentionally left untracked.
