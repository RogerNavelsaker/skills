# Role-based profiles

The repository distributes skills through three profiles. Install globally with the matching command below.

- Shared: `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y`
- Coordinator: `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -g -s '*' -y`
- Worker: `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/worker -g -s '*' -y`

Each profile directory has an index of its skills. Existing skill references live under `docs/shared/`; the `coordinator` and `worker` profile skills are documented in their skill files.

The shared profile contains 33 skills, including `sync-llm-config`, which synchronizes repository `rules/` and `prompts/` into a user's `~/.llm` configuration.
