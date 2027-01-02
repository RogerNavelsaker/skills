---
name: memory-routing
description: Route information to project Mulch, cross-repository Humus, live Scion handoffs, or harness-provided memory.
---

# Memory routing

## Choose by scope and lifetime

| Need | Use | Observed commands and fallback |
|---|---|---|
| Project-specific expertise, decisions, or reusable lessons | Mulch | `mulch record`, `mulch query`, `mulch search`, and `mulch recall --path <path>`; recall requires a project path. If unavailable, keep the note in a relevant project file or task record and link it from the work item. |
| Knowledge intended to span repositories | Humus | `humus scratch`, `humus promote`, `humus search`, `humus get`, `humus validate`, `humus audit`, `humus doctor`, and `humus status`. Treat Humus as cross-repository knowledge, distinct from Pi LLM Wiki. If unavailable, keep source-backed material with its owning repo and link it from the cross-repo coordinator record. |
| A live handoff or resumable task | Scion | `scion intent`, `scion outcome`, and `scion resume`. If unavailable, put the objective, current state, blockers, and next action in the task or handoff record. |
| Information that must survive only within the current assistant harness | Harness memory, if supplied | Use only the memory interface actually exposed by the harness. If none is available, retain the needed context in the current conversation or task record; do not claim it was persisted. |

## Optional integrations

Mnemosyne, LCM, Blackhole, and Pi LLM Wiki are optional. Use them only when their runtime interface is present and verified in the current environment. No `mnemosyne` executable or tool is registered in the coordinator harness. Do not infer a command from a project name, extension file, or another machine's setup. If an optional interface is absent or uncertain, use the routing and fallbacks above.

## Rules

- Keep project Mulch scoped to expertise useful in that project. Use `mulch recall --path <path>` with the relevant project path; do not assume a global recall command.
- Keep cross-repository Humus source-backed and link claims to their source. Do not confuse it with Pi LLM Wiki or assume `humus capture` or `humus lint` exists.
- Use Scion for live handoff state, not as a durable knowledge base.
- Never store credentials, secrets, or whole transcripts in durable memory. Keep sensitive incident details in the approved incident record with its existing access controls.
- Save only durable information that is not already easy to recover from source files. Keep detailed rationale and sourced facts with the artifact that owns them.
- Treat retrieved memory as fallible. Verify fast-changing state against live configuration or source files.
- Do not trigger model calls, compaction, retention changes, memory writes, or service restarts as a side effect of routing advice. Follow the user's explicit authorization and the tool's documented behavior for any such action.
