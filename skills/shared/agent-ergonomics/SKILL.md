---
name: agent-ergonomics
description: "Use when reviewing an agent-facing CLI, API, or workflow for whether a fresh operator can discover it, run it safely, interpret machine-readable outcomes, recover from failure, and verify completion."
---

Audit an agent-facing interface from a fresh operator's point of view. Work read-only by default; inspect source, docs, installed help, and tests, and use only a disposable fixture for behavior that requires execution.

## Review path

1. Capture the target CLI/API/workflow revision, supported environment, representative task, permissions, and expected completion evidence. If unavailable, list the assumption rather than inventing the interface.
2. Trace discovery from repository instructions and help to a first safe invocation. Check prerequisites, defaults, required arguments, examples, and whether machine output is explicit and parseable.
3. Walk one success path and relevant failure paths: invalid input, missing prerequisite, partial completion, conflict/ownership loss, interruption, and retry. Record actual output, status, side effects, and recovery action from source or a disposable fixture.
4. Check whether a caller can distinguish success, no-op, warning, retryable failure, and terminal failure without parsing prose. Verify identifiers and evidence needed to resume.
5. Review authorization and blast radius: read-only inspection, scoped mutation, dispatch, publication, and remote effects must be visible and separately gated. Never claim that a prompt or agent role grants permission.
6. Use `writing-for-agents` for agent instructions and `codebase-design` when interface or seam changes are relevant; route implementation findings to the owning skill after approval.

## Output

Return a task walkthrough and findings with severity, observed evidence (command/help/source/test and revision), user or operator impact, safe recovery, and a concrete acceptance check. Separate verified defects from questions and optional improvements. State paths not exercised and why. Do not run real dispatch, publishing, destructive, or remote-account actions as part of the review.

Canopy is optional. With an accessible catalog checkout, `canopy render agent-ergonomics` can add a review brief. Without it, follow this checklist using the target's local help and evidence; no network catalog fetch is required.
