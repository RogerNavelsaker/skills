# Agent Flywheel Skills

A library of role-based skills for the Agent Flywheel toolchain. The skills use the canonical CLIs directly: `seeds`, `espalier`, `mulch`, `scion`, `humus`, `truffle`, `mycelium`, `gh-ops`, `wt-ops`, `orca-ops`, `linehash`, `canopy`, and `den`.

## Repository layout

- `skills/shared/`: workflows useful across agent roles
- `skills/coordinator/`: planning and delegation workflows
- `skills/worker/`: focused implementation and verification workflows
- `skills/prompts/`: user-invoked cross-agent slash prompts
- `rules/`: global agent guidance synced to `~/.llm/rules/`
- `prompts/`: global prompt source directory; slash prompts live in `skills/prompts/`

## Install profiles

Install the shared profile globally:

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y
```

Install prompt skills globally or in a project:

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/prompts -g -s '*' -y
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/prompts -p -s '*' -y
```

Install coordinator skills in your home/coordinator repository:

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -p -s '*' -y
```

Install worker skills in implementation repositories:

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/worker -p -s '*' -y
```

Profile indexes list every included skill: [shared](skills/shared/README.md), [coordinator](skills/coordinator/README.md), [worker](skills/worker/README.md), and [prompts](skills/prompts/README.md). See the [profile guide](docs/profiles.md) for additional details. The [Flywheel workflow recipes](docs/shared/flywheel-workflows.md) show how independent workflows and the optional five-phase delivery path fit together.

## Skill domains

### Planning & Specs

`idea-wizard`, `grilling`, `grill-me`, `grill-with-docs`, `product-interrogation`, `research-and-reimagine`, `to-spec`, `to-tickets`, `user-survey`

### Triage & Wayfinding

`triage`, `wayfinder`, `incident-response`, `init-repo`

### Domain & Memory

`domain-modeling`, `memory-routing`, `reality-check`, `research`

### Implementation & Verification

`codebase-design`, `improve-codebase-architecture`, `diagnosing-bugs`, `tdd`, `dependency-hygiene`, `performance-profiling`, `piping-structured-data`, `exploring`, `agent-ergonomics`, `ux-audit`, `code-review`, `peer-review`, `editing-deterministically`, `verification-before-completion`

### Shipping & Retro

`pr`, `git-workflow`, `retro`

### Meta & Authoring

`writing-docs`, `writing-for-agents`, `writing-skills`, `managing-environments`, `nushell`, `sync-llm-config`, `link-project-skills`, `wizard`

### Coordinator

`project-delivery`, `multi-agent`, `multiplexing-tasks`, `execute-seeds`, `review-and-harden`, `repo-ops`

Flywheel is the umbrella for this workflow collection: some workflows prepare, review, or continue work outside a delivery cycle. `/wayfinder` is a user-only selector when asked to choose a workflow, and it remains the decision-map skill for loose ideas and map references. `/project-delivery` is the five-phase coordinator for an explicitly chosen phased delivery or existing delivery checkpoint. `/reality-check` is an independent, read-only assessment after or outside delivery. The existing phase skills remain directly user- and agent-invokable with their approval gates. See [workflow recipes](docs/shared/flywheel-workflows.md), [Wayfinder](docs/shared/wayfinder.md), [project delivery](docs/coordinator/project-delivery.md), and [reality check](docs/shared/reality-check.md).

### Worker

`editing-deterministically`, `git-workflow`, `verification-before-completion`

### Prompts

`intermediate-status`, `suggestion`

## Global configuration

The shared [sync-llm-config skill](skills/shared/sync-llm-config/SKILL.md) synchronizes root `rules/` and `prompts/` into `~/.llm`. Run `/sync-llm-config` or invoke its script directly:

```sh
nu ~/.agents/skills/sync-llm-config/scripts/sync.nu --link-agents
```

`--check` warns when `~/.llm` has drifted and writes nothing; see the [sync-llm-config skill](skills/shared/sync-llm-config/SKILL.md) for the `on_enter` hook line. Link a repository's project skills for each agent with `nu ~/.agents/skills/link-project-skills/scripts/link.nu`.

See [agent guidance](AGENTS.md) and [docs/agents](docs/agents/) for repository conventions and CLI references.

## Canopy prompt catalog

The Git-tracked [Canopy store](.canopy/prompts.jsonl) contains 58 concise, source-linked adaptations of the [Complete Flywheel Guide](https://agent-flywheel.com/complete-guide). List and discover prompts with `canopy list --tag plan --format json`, render with `canopy render <name>`, or emit a handoff brief with `canopy emit <name> --output <path>`. See [prompts/README.md](prompts/README.md) for pinning and worker handoff guidance, and the [catalog review](docs/shared/flywheel-catalog-review.md) for the complete coverage map and follow-ups. A prompt never grants authorization; explicit approval remains necessary for edits and external or coordination actions.
