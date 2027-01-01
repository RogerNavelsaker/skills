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
nu scripts/link.nu --dry-run
nu scripts/link.nu --check
```

- No `.agents/skills`: the script does nothing and says so.
- Link already correct: no change.
- Existing directory holding only links into `.agents/skills`, or nothing: replaced with the link.
- Anything else (real files, foreign links, links elsewhere): that tool is left unchanged, reported, and the script exits 1.
- `--dry-run` prints planned actions without writing.
- `--check` writes nothing and exits 1 when any link is missing, wrong, or conflicting.
