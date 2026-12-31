---
name: editing-deterministically
description: Exact-match, verification-first multi-location code edits.
---

Use deterministic edit discipline when correctness matters more than speed. Use `linehash` for deterministic reads and exact-match edits when available; use focused file reads/searches and validation around each change.

## Use When

- Editing more than a couple of lines in a file.
- Editing the same pattern in many files.
- Replacing ambiguous strings that may match multiple places.
- The file may have drifted since the last read.
- The edit touches shared behavior, generated config, dependency metadata, or tests.

For a single unique-string replacement, standard exact string replacement (e.g. `edit` or native editor) is usually enough.

## Workflow

1. Read the target file/range before editing to ensure fresh context.
2. Confirm the target text is unique via grep/search or inspection of the read buffer.
3. Apply the smallest possible edit:
   - Use exact unique replacements with adequate surrounding anchor context.
   - Replace all occurrences only after verifying every match should change.
   - Use native edit tools (e.g. `edit`, IDE Edit) targeting exact text blocks.
4. Re-read the modified section or inspect the diff.
5. Validate with the repo's check/test command (e.g. typecheck, linter, unit test).

When an edit fails because the old text is missing or ambiguous, stop and re-read fresh; retry only against the freshly read content.

## Multi-Location Edits

Use structured scripting or Nushell pipelines when the edit plan is larger than a few operations:

1. Collect candidates with grep / ripgrep / search tool.
2. Filter matches to the exact paths/lines that should change.
3. Group by file.
4. Apply one file at a time with exact-match replacements.
5. Re-run search for the old and new patterns to verify the final state.

## Rules

1. Exactness first: edits must be anchored to current file content, not remembered line numbers alone.
2. Restrict edits to one ownership boundary at a time; coordinate agents to sequentially edit a shared file.
3. Fail loud on ambiguity: if a pattern has extra matches, narrow it before editing.
4. Validate behavior after edits; deterministic application does not prove correctness.
5. Memory: record durable, non-duplicative fixes or patterns using `memory-routing`.
## Canonical repository tools

Use the repository CLI interfaces where the task calls for them: `linehash` for deterministic file reads and edits, `scion` for worktree and session context, `humus` for durable knowledge search, `truffle` for focused repository search, `mycelium` for task handoffs, and `den` for the project environment. Use `wt-ops` for worktree operations and `gh-ops` for GitHub workflows. Preserve exact-match edits and inspect the resulting diff.
