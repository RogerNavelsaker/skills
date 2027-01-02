---
name: to-spec
description: "Use for an approved engineering objective that needs a durable Espalier spec, or when the user explicitly asks to draft or review a spec; do not trigger for general chat or raw ideas that still need direction-setting."
---

This skill takes the current conversation context and codebase understanding and produces a spec. Do NOT interview the user; just synthesize what you already know.

Use `espalier` for specs and `seeds` for the work item that owns them. Preserve the conversation’s decisions and do not invent unresolved details.

## Scope modes

- **Single-repository (default):** use the process below in the current repository.
- **Multi-agent:** when requested, commission independent research and competing spec drafts for the named repositories through `orca-ops`. Pin each repo and artifact revision, then synthesize an agent-home Espalier draft linked to a coordinator seed. Keep implementation-repo specs linked to that coordinator artifact and scoped to their repository. Select stronger reasoning where warranted, without prescribing a provider or model. Confirm the worker and runtime budget before dispatch.
- **Cross-repository, single-agent:** map shared contracts and per-repository boundaries, recording one coordinator spec and linked implementation specs only where separate ownership requires them.

The draft, critique, tunable three-to-five-round checkpoint, bounded probes, and no-material-gaps convergence rule below apply in every mode.

## Optional evidence and design lenses

The phase procedure below remains authoritative. When independent proposal drafts exist, use the `plan-synthesis` and `plan-audit` Canopy records as optional review briefs inside the existing critique, then verify every claim against the pinned source and close findings in the same spec. For a named external design, use `/research-and-reimagine` to prepare a cited local decision proposal before synthesis. Add `/agent-ergonomics` for an agent-facing interface or `/ux-audit` when the user requests UX evidence or acceptance criteria require it. These lenses are conditional and do not add mandatory rounds or change the user-visible spec gate. See the [Flywheel workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md).

Canopy is optional: use a known catalog checkout or supplied rendered brief; otherwise follow the skill and the lens's self-contained input/evidence procedure. Never fetch the catalog from the network as a hidden dependency.

## Process

1. Explore the repo to understand its current state. Use the project's domain glossary vocabulary and respect relevant ADRs. Sketch the highest useful test seams, preferring existing seams and keeping the number small. Check with the user that the proposed seams match their expectations.

2. Link or create the owning Seeds item, then create the Espalier draft before critique: `espalier spec create <id> --title "..." --seed <seed-id>`. If no owning seed exists, create one with `seeds create`. Check the installed `espalier spec create --help` and `espalier spec update --help` before using flags; revise the same draft through critique using its supported update interface. Use one `seeds label add <id> <label>` operation only when the user requested a label or the workflow calls for one. Keep supporting narrative linked when it outgrows structured fields; do not duplicate the authoritative contract.

3. **Critique the spec in multiple rounds.** Review the draft with fresh attention to edge cases, assumptions, test seams, and contradictions with `GLOSSARY.md`, relevant `docs/adr/` decisions, and `mulch` expertise. Keep each material finding traceable to the contract it challenges and a check that will close it. Resolve findings in the same draft. After each fix, review the changed contract across affected sections and consumers and check for stale references. Group independent findings; use a broader fresh-eyes pass when a shared contract materially changes and for the final review. In multi-agent mode, critique competing drafts before synthesis and critique the synthesized draft independently. Close findings by revision or a traceable check and rationale. Around three to five rounds, checkpoint remaining findings and choose a focused follow-up, a user decision, or a bounded runtime probe; every probe must state an observable pass condition and fit the agreed budget. This is a tunable checkpoint, not a cap or a convergence rule. Convergence requires a later full pass that finds no material gaps. If that pass still finds gaps, continue focused work and checkpoint again as needed. Expose round findings and checks to the user. Optionally request fresh-eyes cross-model review through `orca-ops`; incorporate actionable findings and record disagreements.

4. Suggest stronger reasoning for initial synthesis or unresolved cross-repo decisions without prescribing a provider, model tier, or version.

5. Do not move to `to-tickets` until critique is complete and the user has seen the spec. Preserve the existing user visibility gate and compatibility requirements before handing off. For multiple repositories, preserve separate ownership: agent-home coordination and rollout seed/spec, plus linked per-repository implementation specs/seeds. Use only installed CLI flags.

<spec-template>

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## Implementation Decisions

A list of implementation decisions that were made. This can include:

- The modules that will be built/modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

## Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (i.e. similar types of tests in the codebase)

## Out of Scope

A description of the things that are out of scope for this spec.

## Further Notes

Any further notes about the feature.

</spec-template>
