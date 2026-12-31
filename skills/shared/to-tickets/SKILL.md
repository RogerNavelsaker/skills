---
name: to-tickets
description: Use when a user requests an implementation breakdown from an existing plan or conversation, or in the project-delivery path after the user has seen the reviewed spec; propose tracer-bullet seeds and require breakdown approval before publishing the plan, seeds, or dependency edges.
---

# To Tickets

Break a plan, spec, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it.

Use `espalier` for the spec and plan, and `seeds` for work items and dependency edges.

## Scope modes

- **Single-repository (default):** create the plan and graph in the implementation repository as described below.
- **Multi-agent:** when requested, split coordination/rollout into an agent-home plan and seed graph; create linked implementation specs/plans and actionable seeds in each named repository. Review both levels independently for coverage, acceptance, overlap, blockers, priorities, and cycles before handoff. State repository placement and worker budget before any delegation. Keep `seeds dep add` edges inside their owning graph; represent cross-repo prerequisites as referenced rollout gates in the coordinator plan unless installed CLI help and behavior demonstrate supported cross-repo edges.
- **Cross-repository, single-agent:** preserve those same ownership boundaries and link the artifacts; use one graph only when all work has one repository owner. Keep cross-repo prerequisites as referenced rollout gates unless installed CLI help and behavior demonstrate supported cross-repo edges.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a spec path, an issue number or URL) as an argument, fetch it and read its full body and comments.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code. Ticket titles and descriptions should use the project's domain glossary vocabulary, and respect ADRs in the area you're touching.

Look for opportunities to prefactor the code to make the implementation easier. "Make the change easy, then make the easy change."

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (schema, API, UI, tests): vertical, NOT a horizontal slice of one layer
- A completed slice is demoable or verifiable on its own
- Each slice is sized to fit in a single fresh context window
- Any prefactoring should be done first

</vertical-slice-rules>

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. A ticket with no blockers can start immediately.

**Wide refactors are the exception to vertical slicing.** A **wide refactor** is one mechanical change (rename a column, retype a shared symbol) whose **blast radius** fans across the whole codebase, so a single edit breaks thousands of call sites at once and no vertical slice can land green. Don't force it into a tracer bullet; sequence it as **expand–contract**. First expand: add the new form beside the old so nothing breaks. Then migrate the call sites over in batches sized by blast radius (per package, per directory), each batch its own ticket blocked by the expand, keeping CI green batch to batch because the old form still exists. Finally contract: delete the old form once no caller remains, in a ticket blocked by every migrate batch. When even the batches can't stay green alone, keep the sequence but let them share an integration branch that all block a final integrate-and-verify ticket; green is promised only there.

### 4. Quiz the user

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers**: the end-to-end behaviour this ticket makes work

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the blocking edges correct: does each ticket only depend on tickets that genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Materialize the approved draft

After the user approves the numbered breakdown, persist the initial plan, seeds, and within-graph dependency edges before polishing. Create the plan with `espalier plan create <id> --title "..." --seed <seed-id> --spec <spec-id> --step <step>`, repeating `--step` in order. Create one seed per approved ticket with `seeds create`, then wire each real same-graph dependency with `seeds dep add <id> <blocker-id>`. In multi-agent mode do this first for the agent-home coordination/rollout graph and then for each per-repo implementation graph; include identifiers for referenced cross-repo rollout gates in coordinator plan/seed artifacts, not as unsupported cross-graph edges.

### 6. Review persisted artifacts

Use a **check N times, implement once** loop against persisted plan and seed IDs; revise those artifacts between rounds and review again until a full pass finds no material issues. In requested multi-agent mode, commission independent reviewers for the agent-home graph and for every per-repo graph, then reconcile their findings at each level. Confirm that:

- Every slice is a vertical, independently verifiable path and fits one fresh context window.
- No slices duplicate or substantially overlap each other or existing seeds/plans.
- Every genuine blocking edge is present, and no edge exists without a real gate.
- The graph is acyclic and its ordering matches the work's priority.

With persisted seed IDs and edges, run `seeds graph --format json`, `seeds insights --format json`, `seeds priority --format json`, and `seeds find-cycles --format json` for each graph. Use the outputs to correct missing/overlapping work, blockers, cycles, and priority ordering; when ordered steps change, update the plan using `espalier plan update <id> --step <step>`, repeating `--step` for the full desired ordered list, then rerun checks against persisted IDs. Optionally use the read-only `operator-plan-seed-transfer` Canopy brief for a two-way audit: every approved plan outcome maps to owned Seeds, and every Seed maps back to an outcome. Keep cross-repository prerequisites as referenced coordinator rollout gates, not cross-graph dependency edges. When independent work may overlap, inspect actual file/interface ownership and use `seed-concurrency-review` on the pinned graph before handoff; record the frontier, critical path, and suggested edges without changing them in the review. Only hand off when every graph passes `seeds find-cycles` and its graph, insights, and priority views agree with the intended frontier, and plan coverage and acceptance match the owning spec at every level. Confirm every named command and flag in installed `seeds --help` and subcommand help before use.

### 7. Check readiness and hand off

Use `seeds update --claim --as <agent> <id>` when claiming work, and `seeds label add <id> <label>` for requested triage labels. Check `espalier ready` and `espalier verify <plan-id>` before handoff. The persisted multi-round review in step 6 must pass before implementation starts.

Work the **frontier**: any ticket whose blockers are all done. For a purely linear chain that means top to bottom.

Do NOT close or modify any parent issue.

For each seed, include a title, user-visible outcome, acceptance criteria, and blocking seed IDs in the description or dependency edges. Avoid file paths unless a prototype established a specific shape.

In either form, avoid specific file paths or code snippets: they go stale fast. Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.
