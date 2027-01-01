---
name: link-project-skills
description: "Link a repository's .agents/skills into .claude/skills, .codex/skills and .gemini/skills as relative symlinks."
disable-model-invocation: true
---

# Link project skills

Run `scripts/link.nu` to make a repository's project skills visible to Claude Code, Codex, and Gemini. The repository keeps its skills in `.agents/skills/`; each agent directory gets `skills` as a relative symlink to `../.agents/skills`.

```nu
nu scripts/link.nu
nu scripts/link.nu /path/to/repo
nu scripts/link.nu --init /workspace/<owner>/<repo>/main
nu scripts/link.nu --init --dry-run
nu scripts/link.nu --init --check
nu scripts/link.nu --init --no-instruction-links
nu scripts/link.nu --dry-run
nu scripts/link.nu --check
```

- Default mode does not create `.agents/skills`; if it is absent, the script says so and exits successfully.
- `--init` creates missing `.agents/skills/.gitkeep`, agent skill links, and root `CLAUDE.md`/`GEMINI.md` links when `AGENTS.md` exists. If `AGENTS.md` is absent, both instruction links are skipped and the skills setup still completes. Use `--no-instruction-links` when the repository forbids instruction links.
- `--init` never replaces any existing path, including broken symlinks; conflicting or escaping paths are reported and left unchanged. Correct links are idempotent no-ops.
- In `--init` mode, `--dry-run` prints planned creations without writing, and `--check` writes nothing and exits 1 for missing setup or conflicts. With absent `AGENTS.md`, instruction links are reported as skipped. Existing `AGENTS.md` must resolve to a file; directories and broken links are reported as invalid.
- Run `nu scripts/test-init-mixed-conflict.nu` to verify that one blocked destination does not prevent valid sibling links from being created.
- Link already correct: no change.
- Existing directory holding only links into `.agents/skills`, or nothing: replaced with the link.
- Anything else (real files, foreign links, links elsewhere): that tool is left unchanged, reported, and the script exits 1.
- `--dry-run` prints planned actions without writing.
- `--check` writes nothing and exits 1 when any link is missing, wrong, or conflicting.
