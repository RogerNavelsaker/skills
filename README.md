# Agent Flywheel Skills

A library of role-based skills for the Agent Flywheel toolchain. Shared skills cover common workflows; coordinator skills support planning and delegation; worker skills support focused implementation and verification. The skills use the canonical CLIs directly: `seeds`, `espalier`, `mulch`, `scion`, `humus`, `truffle`, `mycelium`, `gh-ops`, `wt-ops`, `orca-ops`, `linehash`, `canopy`, and `den`.

## Focused installs

Install one profile globally with the skills CLI:

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -g -s '*' -y
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/worker -g -s '*' -y
```

Install only the profile that fits the agent's role. The profile indexes list each included skill.

## Profiles

- [Shared profile](skills/shared/README.md)
- [Coordinator profile](skills/coordinator/README.md)
- [Worker profile](skills/worker/README.md)

See [agent guidance](AGENTS.md) and [docs/agents](docs/agents/) for repository conventions and CLI references.

## Global configuration

The root [`rules/`](rules/) directory holds shared agent guidance, and [`prompts/`](prompts/) is the source directory for reusable global prompts. The user-invoked [sync-llm-config skill](skills/shared/sync-llm-config/SKILL.md) streams these files into `~/.llm` and updates its managed `AGENTS.md` block.
