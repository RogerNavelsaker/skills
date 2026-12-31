---
name: writing-docs
description: Author READMEs, ADRs, docstrings, changelogs, runbooks.
---

Doc changes are part of the change, not a follow-up. Write docs against the actual code/behavior, not against intent.

## Decide the artifact

| Need | Artifact |
|------|----------|
| First impression / quickstart | `README.md` |
| Why we chose X over Y | ADR (`docs/adr/NNNN-<slug>.md` or `decisions/`) |
| What changed in this version | `CHANGELOG.md` |
| How an operator handles incident X | runbook (`docs/runbooks/<topic>.md`) |
| API surface / config keys | reference page or generated docs |
| Per-symbol behavior | docstring on the symbol |
| User-facing tutorial | `docs/guides/<topic>.md` |

If the project already has a convention, follow it; do not introduce a parallel system.

## Workflow

1. Locate the right file with [exploring](../exploring/SKILL.md) (file tree, search/grep).
2. Read the surrounding sections for tone, depth, and link conventions.
3. Verify every claim against current code (targeted reads, search/grep). Out-of-date docs are worse than missing docs.
4. Write the smallest correct addition — one section, one example, one runnable command.
5. Cross-link: existing pages should reach the new content via search or an existing index.
6. Run any doc build / link check the project ships (`mdbook build`, `mkdocs build --strict`, `vale`, `lychee`).
7. Update the index/table-of-contents if the project keeps one.

## Style rules

- Imperative voice for instructions ("Run", not "You should run").
- One concept per section; nest sparingly.
- Show a runnable example, not a sketch.
- Prefer concrete file paths and command lines over prose paraphrase.
- Resolve relative dates to absolute (`2026-05-06`, not "today").
- Never paste secrets, internal hostnames, or tokens — use placeholders.

## ADR template

```markdown
# NNNN: <decision>
- Status: Proposed | Accepted | Superseded by NNNN
- Date: YYYY-MM-DD
- Deciders: <names or roles>

## Context
<forces in tension>

## Decision
<what we will do>

## Consequences
<positive, negative, follow-ups>

## Alternatives considered
<X — rejected because Y>
```

## Docstring rules

- One-line summary; expand only if the WHY is non-obvious.
- Document parameters, return value, and raised errors when not derivable from the signature.
- Skip restating types already in the signature.
- Keep examples runnable; broken examples lose trust.

## Verification

- Build the docs locally (or run the link checker) before requesting review.
- Check that every example command actually runs against the current code.
- Search for stale references to renamed symbols/files: grep/search for the old name.