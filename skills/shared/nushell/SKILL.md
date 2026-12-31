---
name: nushell
description: Write Nushell syntax, pipelines, and external-command idioms.
---

The shell tool runs Nushell — a modern shell with structured data, typed pipelines, and first-class JSON/tables. This skill covers everything needed to write correct, idiomatic Nushell commands.

## Syntax Rules

| Pattern | Nushell | Bash (wrong) |
|---------|---------|--------------|
| Pipe | `ls \| where type == "dir"` | `ls \| grep dir` |
| Chain commands | `echo "1"; sleep 2sec; echo "2"` | `echo "1" && sleep 2 && echo "2"` |
| External command | `git status` (when `which git` reports external) | Bash syntax differs |
| Variable | `let x = 42; $x + 1` | `x=42; echo $((x+1))` |
| Duration | `sleep 2sec` | `sleep 2` |
| Redirect stdout | `cmd out> file.txt` | `cmd > file.txt` |
| Redirect stderr | `cmd err> file.txt` | `cmd 2> file.txt` |
| Redirect both | `cmd out+err> file.txt` | `cmd > file.txt 2>&1` |
| Boolean false | `false` (Nushell keyword) or `exit 1` | `false` |

**Critical: `false` is a Nushell keyword, not an external command.** Use `exit 1` or `^false` for failure tests.

## External Commands and Resolution

Run commands directly by default. Nushell resolves an external executable when no built-in, alias, or custom command shadows its name. Check resolution with `which name` when ambiguous.

Use `^name` only when `which name` shows that a Nu command or alias shadows the external and you intentionally want the external instead. The caret bypasses Nu resolution; it does not choose a particular executable or verify that the external on `PATH` is the intended one. Do not prefix every external command reflexively.

```nushell
which git
git status
bun install
rg -n "pattern" "src/"

# Nu's ls is structured. Use ^ls only when raw external ls output is intentional.
which ls
ls -la
^ls -la

# Project aliases such as read/edit intentionally route through linehash.
which read
read file.txt
```

## Variables and Math

```nushell
let x = 42
let y = 13
$x + $y           # 55
$x * $y           # 546
let name = "test"
$"hello ($name)"  # hello test (string interpolation)
```

## Pipelines

Nushell pipelines operate on structured data. Use Nu-native commands and project aliases when they are the intended interface. Call external commands directly for raw text output when `which` reports them as external; use `^` only to bypass a confirmed collision.

```nushell
# Filter and select columns from Nu's structured ls output
ls /path | where type == "dir" | select name size

# Transform values
["a","b","c"] | each { |item| $item | str upcase }

# Group and count
$matches | group-by path | each { |g| { path: $g.path, count: ($g.items | length) } }

# Unique values
$matches | get path | uniq | sort

# Check existence
("/some/path" | path exists)    # true/false
not ("/some/path" | path exists)
```

## Output Modes

| Mode | Use for |
|------|---------|
| `raw` | Plain text, file reading, debugging |
| `json` | Structured data, programmatic parsing |
| `toon` | Compact output, LLM-friendly |

## Display Modes

| Mode | Use for |
|------|---------|
| `compact` | Quick status, 1-5 visible lines |
| `full` | Detailed output, debugging |
| `table` | Tabular data display |

## Environment Modes

| Mode | Description |
|------|-------------|
| `auto` | Auto-detect devenv/direnv and project environment configuration |
| `current` / `none` | Inherit current environment |
| `clean` | Minimal: HOME, USER, PATH, TERM only |
| `devenv` | Enter the project's devenv environment |
| `direnv` | Use direnv exec for cwd |

## Duration Types

Nushell requires typed durations — not bare numbers:

```nushell
sleep 2sec        # 2 seconds
sleep 5min        # 5 minutes
sleep 1hour       # 1 hour
timeout_ms: 30000 # 30 seconds (tool parameter)
```

## Common Patterns

### Check if path exists
```nushell
("/path/to/file" | path exists)
```

### Grep with structured output
```nushell
grep -r "pattern" "/dir" | complete
```

### JSON transformation
```nushell
open data.json | where status == "active" | select id name | to json
```

### CSV transformation
```nushell
open data.csv | select name value | sort-by name | to csv
```

### Error handling
```nushell
let result = (some_command | complete)
if $result.exit_code != 0 {
  print $"Error: ($result.stderr)"
}
```

### List files by type
```nushell
ls /path | where type == "file" | select name size modified
ls /path | where type == "dir" | select name
```

### String operations
```nushell
"hello" | str upcase       # HELLO
"hello" | str downcase     # hello
"hello world" | str substring 0..5   # hello
"hello" | str contains "ell"  # true
```

### Date operations
```nushell
date | into datetime
now() | format date "%Y-%m-%d"
```

## Pitfalls to Avoid

1. **Don't use `&&`** — use `;` for command chaining.
2. **Don't use `2>&1`** — use `out+err>` or `o+e>`.
3. **Don't use `$()`** — use `()` for string interpolation.
4. **Use `^` selectively** — check `which name` first and bypass Nu resolution only for a confirmed name collision.
5. **Don't use bare numbers for sleep** — use `2sec`, `5min`, etc.
6. **Don't pipe raw text through `where`** — use built-in `ls` for structured data; use `^ls` only when raw external ls text is intentional.
7. **Don't use `false` as a command** — it's a Nushell keyword; use `exit 1` or `^false`.

## When to Use This Skill

- Writing shell tool commands that use Nushell syntax
- Building data transformation pipelines
- Troubleshooting Nushell parse errors
- Converting bash patterns to Nushell
- Working with structured data (JSON, CSV, tables) in pipelines