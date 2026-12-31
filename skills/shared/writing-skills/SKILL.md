---
name: writing-skills
description: Create and update local SKILL.md files.
---

Use this skill when changing `.agents/skills/**/SKILL.md`. Skills are compact operational procedures, not copied upstream docs.

## Authoring Rules

1. Store each skill at `.agents/skills/<skill-name>/SKILL.md`.
2. Use lowercase letters, digits, and hyphens for `<skill-name>`; set `name: <skill-name>` to match the parent directory exactly.
3. Start every `SKILL.md` with YAML frontmatter containing `name` and `description`.
4. Write `description` in third person and include activation triggers: “Use when ...”.
5. Keep `SKILL.md` usually 40-80 lines; split larger material into one-level reference files linked from `SKILL.md`.
6. Link reference files directly from `SKILL.md`; keep nested reference chains out of skills.
7. Use standard subdirs: `references/` for dense context, `scripts/` for tiny CLIs, `assets/` for templates/static files.
8. Match freedom to risk: prose for judgment work, checklists for multi-step work, exact commands for fragile operations.
9. Use validation loops: run command, fix errors, rerun command.
10. Use stable terminology throughout one skill.
11. Route boundary cases with positive alternatives: “Use `security-review` for auth or sensitive data” instead of negative trigger lists.

## Local Tool Mapping

Use native runtime equivalents when authoring skills:

- Discovery & inspection: file search (`file search`, `rg`), targeted file reading (`read`), native shell commands.
- Edits: native edit tools (e.g. `edit`, `write`).
- Structured transforms: native shell pipelines or `nu` MCP / Nushell.
- Agent dispatch / IPC: Orca (`orchestration` and `orca-cli` skills; use Orca's worker-start or one-way worktree handoff as appropriate).
- Durable state / knowledge: use `memory-routing` to choose Mnemosyne, LCM, Blackhole, or LLM Wiki.

## Update Workflow

1. Identify the trigger phrases and concrete user problem.
2. Check uniqueness across existing skills in `.agents/skills`.
3. Draft the smallest workflow that solves the recurring task.
4. Name exact files, commands, flags, tools, and stop conditions.
5. Phrase instructions as positive action gates: state what to do, then the condition.
6. Add hard-stop boundaries only for secrets, destructive actions, unavailable tools, or validation failures; pair each boundary with the safe action.
7. Add scripts or checklists for fragile sequences.
8. Add evaluation notes or examples when the skill has branching behavior.
9. Test discovery from frontmatter alone: ask for 3 trigger prompts, 3 route-to-other-skill prompts, and a tighter `description`.
10. Test logic by simulating one realistic request step by step; identify any line that forces guessing.
11. Test edge cases by asking for 3-5 specific failure states and missing fallbacks.
12. Search for stale tool names and copied upstream assumptions.
13. Use `memory-routing` to record only durable skill-design decisions.

## Validation Checklist

- Frontmatter starts and ends with `---`, contains `name`, and contains a third-person `description`.
- `description` names what the skill does and when to use it.
- Body references only installed MCP servers, local scripts, local CLIs, and available edit tools.
- Reference files are linked directly from `SKILL.md`.
- `name` matches the parent directory.
- Every directive names a concrete tool, file, command, flag, or output shape.
- Every prohibition has a positive replacement in the same line, or is a hard-stop boundary.
- Fragile workflows include exact commands or scripts.
- Validation commands are real and tested.
- Branching skills include discovery, logic, and edge-case eval notes.

## Design Heuristics

- Concision wins: keep only context the agent needs to act.
- Progressive disclosure wins: `SKILL.md` is the table of contents and first workflow.
- Specificity wins: a named command beats category guidance.
- Scripts win for exact, repeatable operations.
- Evals win for behavior that can regress; store small test prompts or fixtures under `evals/`.