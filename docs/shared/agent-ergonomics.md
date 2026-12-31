## What it does

`agent-ergonomics` audits an agent-facing CLI, API, or workflow from a fresh operator's point of view. It checks discoverability, safe invocation, machine-readable outcomes, recovery, and verification using source/help/test or disposable-fixture evidence.

## When to reach for it

Use it when an agent-facing interface or workflow needs a focused usability and safety review. It defaults to read-only inspection and names paths it could not exercise.

## Common questions

**Does it run the workflow to see what happens?**

It may inspect read-only behavior or a disposable fixture. Real dispatch, publication, destructive, and remote-account actions stay outside the audit.

**What should a finding contain?**

A pinned target, observed evidence, operator impact, safe recovery, and an acceptance check.

## It's working if

- A fresh operator can find prerequisites and a safe first command.
- Success, no-op, warning, retryable and terminal failure can be distinguished from evidence.
- Recovery and verification are explicit, with unsupported paths marked.

## Where it fits

It complements [writing-for-agents](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/writing-for-agents/SKILL.md) for instruction clarity and [codebase-design](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/codebase-design/SKILL.md) for interfaces and seams. Use [code-review](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/code-review/SKILL.md) for implementation findings and the [workflow recipes](https://github.com/RogerNavelsaker/skills/blob/main/docs/shared/flywheel-workflows.md) when it is a relevant spec lens.
