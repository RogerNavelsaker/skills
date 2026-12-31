---
name: flywheel
description: "Use when the user asks to choose or route among Flywheel workflows; show named choices for a bare request and route a clearly stated goal directly without adding a selection gate."
disable-model-invocation: true
---

# Flywheel workflow selector

Flywheel is the collection of workflows in this repository. `/project-delivery` is the optional five-phase path for coordinated delivery; `/reality-check` is an independent read-only assessment of an existing project. Other skills cover discovery, research, specs, Seeds, execution, UX, review, handoff, and retrospectives.

## Select or route

- If the user names a workflow or states a clear goal that directly matches one, route to that workflow immediately and pass its stated inputs and existing artifact context. Do not ask them to choose again.
- If the user invokes `/flywheel` without a workflow or actionable objective, show the named choices and when to use each, then wait. Do not create coordinator artifacts or start a phase.
- For a request to start a phased Flywheel delivery, route to `/project-delivery` with the same objective, repositories, artifact pointers, scope, approvals, budget, placement, and pause preference.
- For a request to resume an existing Flywheel delivery checkpoint, route to `/project-delivery` with the checkpoint and its artifact pointers unchanged. Preserve current phase and pending approval; do not migrate old records. If the harness needs explicit invocation, return `/project-delivery` with the exact checkpoint context.

## Named choices

- **Phased project delivery** — `/project-delivery` when the user explicitly chooses the five-phase route or supplies its checkpoint to resume.
- **Reality check** — `/reality-check` when the user asks whether an existing project's verified behavior and open Seeds meet its intended outcomes.
- **Idea discovery** — `/idea-wizard`, `/wayfinder`, or `/grilling` while direction or decisions remain open.
- **External design research** — `/research-and-reimagine` for an explicitly scoped external project/design and a local decision proposal.
- **Specification** — `/to-spec` for an approved direction that needs a reviewed durable spec.
- **Seed breakdown** — `/to-tickets` after the reviewed spec is user-visible.
- **Implementation** — `/execute-seeds` only for an approved, reviewed, ready graph with dispatch constraints approved.
- **User interface review** — `/ux-audit` when requested or required by acceptance/release criteria; `/agent-ergonomics` for agent-facing tools and workflows.
- **Pinned candidate hardening** — `/review-and-harden` when implementation evidence is ready; `/retro` when the user explicitly wants durable retrospective lessons.

A selection response names the matching entry point and the inputs it needs. It does not create, publish, dispatch, or modify anything.
