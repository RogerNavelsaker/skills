---
name: research-and-reimagine
description: "Use when the user asks to study a named external project or design within an explicit scope and reimagine its useful principles using verified local primitives; return an evidence-backed proposal for to-spec."
---

Study a specifically named external project or design and prepare a local decision proposal. Work read-only by default; the caller must authorize any change to the local repository.

## Inputs and evidence

1. Capture the user's objective, what external project or design is in scope, allowed sources, target local repository, relevant constraints, and questions the proposal must answer. If scope or source access is missing, report that gap and continue with available local evidence.
2. Use `research` to follow claims to primary sources and `exploring` to map the relevant local modules, interfaces, and existing behavior. Read source, tests, official docs, and the local skill/plan context that bears on the question. Use authorized copies or browsing the user requested; never fetch or import an external skill bundle as a hidden dependency.
3. Describe the external design's principles and tradeoffs in original language. Separate verified fact, interpretation, and unresolved claim; cite source paths, revisions, URLs, or line references.
4. Identify local primitives that can reproduce, improve, or uniquely enable the useful behavior. Verify each primitive in the target repository. Use `codebase-design` terms for module, interface, seam, and testability.
5. Compare keep/adapt/reject options against the user's goal, compatibility, cost, risk, and evidence. Do not assume the external design is portable or that local names imply matching behavior.

## Output and handoff

Return a self-contained proposal with objective and scope, evidence ledger, external principles, local primitive map, options and tradeoffs, recommendation, open decisions, risks, and acceptance/test seams. Cite every material claim and mark unknowns. Keep it ready for `/to-spec` to synthesize; do not create or publish specs, Seeds, code, or configuration unless separately authorized through their existing workflow.

Canopy is optional. When an accessible catalog checkout exists, `canopy render untapped-frontier-research` or `canopy render reality-check` can supply a review brief. If unavailable, use this skill's evidence and comparison steps directly; do not fetch the catalog at runtime.
