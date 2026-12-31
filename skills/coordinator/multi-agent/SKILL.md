---
name: multi-agent
description: "Coordinate multi-agent and multi-machine work: roles, delegation, verification."
---

## Herdr authority

When the user names Herdr or asks to use it, run `herdr --skill` before any Herdr command and follow its current workflow. It is the source of truth for agent/pane control, machine selection, remote coordination, permissions, and CLI syntax. Keep those details out of this skill so installed Herdr changes stay authoritative.

For non-Herdr coordination, use the explicitly requested tool or process. Use `warren-dispatch` only when the user requests Warren Seeds/branches/PRs. Use `multiplexing-tasks` for background commands and workers; use `executing-plans` to execute an approved sequential plan.

## Coordination rules

- Give each worker a bounded task, exact file scope, acceptance criteria, and verification command.
- Assign one writer per shared file. Run dependent edits sequentially; parallelize only independent work.
- Keep the orchestrator responsible for integration, final diff review, and verification.
- Ask workers to report status, files changed, checks run, results, and blockers.
- Inspect actual worker output and repository state; a submitted task or success message alone does not prove completion.
- Preserve user focus and existing workspace/session state; follow `herdr --skill` for Herdr-specific controls.

## Multi-machine coordination

Use a remote machine only when the user identifies or approves the target. For Herdr remote work, read `herdr --skill` and apply its `--machine` selection consistently to discovery and every subsequent command. Treat machine IDs, pane IDs, and agent names as server-scoped; discover them on the target machine. Confirm remote state after actions, and inspect before retrying when a connection fails because a mutation may already have completed.

For repository work outside Warren, use `worktrunk` (`wt`) only when separate branch/worktree isolation is needed. Use project `devenv` commands for toolchains and `burrow` (`bw`) when OS-level sandboxing is appropriate.

## Shared memory

Search Engram before unfamiliar coordination work when relevant. Save important decisions and non-obvious discoveries with `mem_save`; close completed sessions with `mem_session_summary`.
