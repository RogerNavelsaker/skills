## What it does

Bootstrap a repository in the Agent Flywheel workspace with shared `den` tooling, git-native stores, Orca registration, and concise agent guidance. Existing state is inspected and preserved.

## When to reach for it

You invoke it by typing `/init-repo`, and the agent will not reach for it on its own. Reach for it when a new repo is created or the workspace foundation is missing.

## Common questions

**Does it create a glossary and ADR directory up front?**

No. Both stay lazy until terminology or a real decision needs recording.

## It's working if

- The shared environment and stores are available, docs/agents references explain the CLI flows, and Orca sees the main checkout.
- The next action or artifact is clear to the person using the skill.

## Where it fits

A one-time workspace setup. It provides the foundation used by [triage](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/triage/SKILL.md), [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md), and other skills. The [repository README](https://github.com/RogerNavelsaker/skills/blob/main/README.md) indexes the full skill set.
