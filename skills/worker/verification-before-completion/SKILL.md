---
name: verification-before-completion
description: Gate completion on diff review, tests, lint/type checks, requirements check.
---

Use this skill to turn completion into an evidence-backed status. The final answer should cite verification, skipped checks, and residual risk.

## Verification gate

Pass each item before claiming completion. Skipping a step requires an explicit reason in the final status.

1. **Requirement check** — re-read the original task description or plan. List each requirement and mark it satisfied with a file/line reference.
2. **Diff review** — run `git diff` and inspect the entire diff. Look for accidental edits, stray debug prints, TODOs left behind, scope creep.
3. **Local test run** — run the full relevant test suite via shell. Record the exact command and the pass count. Skipped or excluded tests belong in the residual-risk line.
4. **Lint / type check / formatter** — run whatever the project ships (e.g. `bun run typecheck`, `cargo check`, `ruff check`). Treat warnings as findings.
5. **Smoke run** — when the change has a runtime side (CLI, server, UI), exercise the golden path manually or via a script.
6. **Non-goals respected** — check the diff for files outside scope; if any appear, justify them or revert.
7. **Documentation alignment** — when the change touches public behavior, check that README, docstrings, or schemas are updated.
8. **Optional memory hygiene** — use `memory-routing` only for durable, non-duplicative learnings; no session-close memory step is required.

## Final status template

```text
Task: <one-line goal>
Requirements satisfied: <ref per requirement>
Diff: <files changed, +/- lines>
Tests: <command> → <result>
Lint/type: <command> → <result>
Smoke: <what was exercised>
Residual risk: <known unknowns or skipped checks>

Verify (executable):
  $ <exact command 1>   # expected: <pass criterion>
  $ <exact command 2>   # expected: <pass criterion>
```

The "Verify (executable)" block must let a reviewer or downstream agent confirm the work **without reading the source**. If the only way to verify is by reading the diff, the status is incomplete.

## Required behaviors

- Cite the exact verification command and its result.
- Record flaky tests as findings, including pass/fail counts.
- Put skipped checks in the final status with the reason.
- Route defects found during verification through `investigating-rigor`, then resume this gate after the fix.

## Use this skill before

- Reporting done to the coordinator or user (e.g. via the Orca worker's completion report).
- Requesting peer-review.
- Running [git-workflow](../git-workflow/SKILL.md) for branch-finish checks.