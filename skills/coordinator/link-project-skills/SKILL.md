---
name: link-project-skills
description: "Link a repository's .agents/skills into .claude/skills as a relative compatibility symlink."
disable-model-invocation: true
---

# Link project skills

Run `scripts/link.nu` to make a repository's project skills visible to Claude Code. The repository keeps its skills in `.agents/skills/`; `.claude/skills` is the only compatibility link and points to `../.agents/skills`.

Pass the target repository explicitly when invoking the helper from Home or another checkout:

```nu
nu scripts/link.nu /workspace/<owner>/<repo>/<branch>
nu scripts/link.nu --init /workspace/<owner>/<repo>/<branch>
nu scripts/link.nu --init --dry-run /workspace/<owner>/<repo>/<branch>
nu scripts/link.nu --init --check /workspace/<owner>/<repo>/<branch>
nu scripts/link.nu --dry-run /workspace/<owner>/<repo>/<branch>
nu scripts/link.nu --check /workspace/<owner>/<repo>/<branch>
```

- Default mode only manages `.claude/skills`. It does not create `.agents/skills`; if the source is absent, it reports that no link is needed.
- `--init` creates missing `.agents/skills/.gitkeep` and `.claude/skills -> ../.agents/skills`. Existing paths are preserved; conflicting destinations are reported and make the command exit 1.
- `--init` leaves `.codex/skills` and `.gemini/skills` untouched and never creates `CLAUDE.md`, `CLAUDE.local.md`, `GEMINI.md`, or `AGENTS.override.md`.
- `--dry-run` prints planned actions without writing. `--check` writes nothing and exits 1 when `.claude/skills` or init setup is missing, or a conflict exists.
- Default mode retains safe migration for `.claude/skills`: it can replace a wrong symlink into `.agents/skills` or a directory containing only links into that source. Files, foreign links, and directories with other contents are preserved and reported.
- Existing source and parent paths must resolve inside the target repository. Escaping paths are reported and left unchanged.
- Run `nu scripts/test-init.nu` for disposable Nushell fixtures covering fresh init, idempotence, conflicts, dry-run/check, and untouched Codex/Gemini paths.
