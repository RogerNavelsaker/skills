# Skill profiles

The repository distributes skills through four profiles. Install shared skills globally, coordinator and worker skills in their respective project repositories, and prompt skills globally or per project.

- Shared (global): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y`
- Prompts (global or project): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/prompts -g -s '*' -y` or use `-p`
- Coordinator (home/coordinator repo): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -p -s '*' -y`
- Worker (implementation repos): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/worker -p -s '*' -y`

Each profile directory has an index of its skills. Existing shared skill references live under `docs/shared/`; coordinator workflow skills have orientation pages under `docs/coordinator/`, and other coordinator and worker profile skills are documented in their skill files. Prompt skills are user-invoked and indexed in `skills/prompts/README.md`.

The shared profile contains 33 skills, including `sync-llm-config`, which synchronizes repository `rules/` and `prompts/` into a user's `~/.llm` configuration. The prompts profile contains two cross-agent slash prompts.
