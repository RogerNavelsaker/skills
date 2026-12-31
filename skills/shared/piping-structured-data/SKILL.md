---
name: piping-structured-data
description: Compose nu pipelines for batch transforms and multi-file edit plans.
---

Use Nushell as the priority for transforming and filtering structured data between tools. Prefer this skill when a task involves rows, files, matches, package lists, JSON, CSV, or command output that would otherwise flood the LLM context.

## Tool Choice

| | Native Shell / CLI | `nu` MCP server |
|---|---|---|
| Backend | Bash / zsh / nu subshell | Persistent Nushell session |
| Output | Text streams / stdout | Structured NUON records/tables |
| History across calls | No | Yes |
| Command help | man / --help | `list_commands` / `command_help` |
| Use when | One-shot commands, scripts, builds | Multi-step pipelines where `$history` or structured values matter |

Default to native shell execution for standard commands. Use the `nu` MCP server or `nu -c` when you need persistent `$history`, structured intermediate values, or table transformations across calls.

## Use When

- The transformation is "for each row, do X" over more than a handful of items.
- You need to fan out: search -> unique paths -> focused reads.
- You need to group candidate edits by file before applying them.
- You are filtering JSON/CSV/NDJSON/package output.
- You would otherwise paste a big table or JSON blob into context and hand-edit it.

For one-off small transforms, inline work in the assistant is fine.

## Patterns

Unique paths from search results:

```nushell
$matches | get path | uniq | sort
```

Filter candidate rows before editing:

```nushell
$matches
| where path =~ "src/"
| where text =~ "old_name"
| select path line text
```

Build a per-file edit checklist:

```nushell
$matches
| group-by path
| transpose path hits
| each { |row| { path: $row.path, count: ($row.hits | length) } }
```

Transform command JSON without loading it into the LLM context:

```nushell
open data.json
| where status == "active"
| select id name updated_at
| to json
```

## Editing Integration

- Input side: grep / find / native search and targeted file reads.
- Planning side: use `nu` to filter, group, sort, and reduce candidate rows.
- Output side: apply edits one file at a time with exact-match replacements; see `editing-deterministically`.
- Memory: retain only durable, reusable discoveries through `memory-routing`.

## Rules

- Keep structured transforms in Nu; keep semantic decisions in the assistant.
- Select only needed columns before emitting JSON or tables.
- Group edit plans by file to ensure edits remain logically isolated.
- Re-run grep/search after batch edits to verify old patterns are gone and new patterns appear where expected.
- Use absolute paths when passing files between tools.