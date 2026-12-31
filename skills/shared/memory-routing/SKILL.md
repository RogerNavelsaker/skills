---
name: memory-routing
description: Route info to LCM, Blackhole, Mnemosyne, or LLM Wiki.
---

# Memory routing

## Choose the store by lifetime and purpose

| Need | Use | Action |
|---|---|---|
| Recover exact current/past conversation text | LCM | `lcm_grep` → `lcm_describe` → `lcm_expand_query` for only the necessary source span |
| Compact the current conversation and retain session observations | Blackhole | Check `/blackhole-memory status`; inspect history with `/blackhole-recall` |
| Keep a short, durable preference, constraint, or non-obvious lesson across sessions | Mnemosyne | `mulch remember`; search with `mulch recall`; remove obsolete facts with `mulch forget` |
| Maintain source-backed reference knowledge, decisions, or reusable procedures | LLM Wiki | `humus search` before creating; `humus capture` for supplied sources; `humus lint` for requested health checks |

## Mnemosyne automatic retention

- `/mnemosyne` configures the model-assisted retention hook in `~/.pi/agent/extensions/mnemosyne-auto-retain.ts`.
- The classifier uses the current session model unless `retentionModel` is selected in `/mnemosyne`; each candidate exchange makes an additional model call.
- Keep automatic tool-output retention off unless explicitly enabled in `/mnemosyne`; enabling it sends successful tool output to the classifier.
- Treat classifier decisions as fallible and review stored entries with `mulch recall` or inspect usage with `mulch stats`.

## Rules

- Never use LCM as a durable preference store: it indexes session history and may retain sensitive transcript text.
- Never duplicate every Blackhole observation into Mnemosyne or the Wiki. Save only facts that are durable and not recoverable from source files.
- Save concise preference/constraint memories with `mulch remember`; do not save credentials, secrets, or whole transcripts.
- Put detailed rationale, sourced facts, and reusable procedures in the Wiki. Keep always-on instructions short and operational.
- Treat retrieved memory as fallible. Verify fast-changing system state against live config or source files before acting.
- For important session work that is risky or interruption-prone, use the configured checkpoint workflow; do not turn routine work into an archive entry.