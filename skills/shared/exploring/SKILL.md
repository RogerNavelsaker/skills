---
name: exploring
description: Navigate code and docs via symbol lookup, search, targeted reads.
---

# Exploring (code + docs)

Understand codebase topology and interfaces through structural indexes (symbols, outlines, targeted grep/find) before reading implementation bodies. Never read thousands of lines of raw code when targeted grep/search or line slices suffice.

## Fundamental principle

**Spend fewer tokens by targeting reads to relevant scopes.**

Preferred read order (cheapest first):

1. **Symbol / file search**: Locate filenames or exact symbol references (`file search`, `rg`).
2. **Structural outlines**: Check exports, classes, functions, and signatures without loading entire file bodies.
3. **Focused line ranges**: View only the relevant function or block (`read` with `StartLine`/`EndLine`).
4. **Git diffs / deltas**: View only changed hunks when reviewing changes (`git diff`).
5. **Full file reads**: Last resort for small files or complex cross-cutting implementations.

## Tool selection — code

| Task | Tool / Method |
|---|---|
| Project directory map | `file search` (or `tree -L 2`, `ls -R`) |
| Locate a symbol by name/kind | `rg` / `rg` (regex or exact string) |
| Inspect a function/class implementation | Read focused line range around the symbol |
| Who calls this? | `rg` across source tree for function/class name |
| What does this call? | Inspect imports and function body |
| Blast radius of a change | `rg` for symbol across tests, callers, configs |
| Routes / endpoints | `rg` for route decorators, HTTP verbs, or route tables |
| Check memory for past decisions | `memory-routing` (Mnemosyne or LLM Wiki, when relevant) |

## Tool selection — docs

| Task | Tool / Method |
|---|---|
| Docs file structure | `file search` on `docs/` or repo root |
| Keyword search across docs | `rg` on `*.md` files |
| Read one doc section | `read` with `StartLine` and `EndLine` for the heading |
| Find broken / stale links | Check docs links via grep or repo link checker (e.g. `lychee`) |

## Workflows

### Exploring an unknown part of the code

1. List directory structure to understand module layout.
2. Search for entry points, main exports, or route definitions via grep.
3. Read the declarations/signatures of top-level interfaces.
4. Read implementation details only for relevant sub-modules.
5. Check the LLM Wiki or Mnemosyne for relevant durable context via `memory-routing`.

### Preparing a refactor

1. Find all references to the symbol across source and tests (`rg`).
2. Identify dependencies, callers, and test files affected.
3. Check test suite status (`git status`, project test command).
4. Keep the refactor plan and blast radius in a repo plan file; store only generally reusable insights via `memory-routing`.

### Code review

1. Inspect `git diff --stat` to see touched files.
2. Review hunks with `git diff`.
3. Verify test runs locally.

### Docs audit after a code change

1. Identify changed symbols, commands, flags, or configuration keys.
2. Search for references to those names in `docs/` and `README.md`.
3. Check for deprecated terms or old parameter names.
4. Update docs in-place.