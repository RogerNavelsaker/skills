# Skill profiles

The repository distributes skills through three profiles. Install shared and worker skills globally. Install the coordinator (main-agent) profile project-locally in the Home repository. Target projects carry only repo-specific skills; do not install the worker profile there by default.

- Shared (global): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y`
- Coordinator (home/main-agent): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -p -s '*' -y`
- Worker (global): `bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/worker -g -s '*' -y`

The profile indexes list every included skill: [shared](../skills/shared/README.md), [coordinator](../skills/coordinator/README.md), and [worker](../skills/worker/README.md). Coordinator is the main-agent profile and contains all user-only skills, including `intermediate-status` and `suggestion`. The former prompts profile is retired; global prompt sources remain in root `prompts/`, and the Canopy catalog remains at `.canopy/prompts.jsonl`.

`/wayfinder` is a coordinator skill and the workflow-collection selector. When coordinator is not installed, shared guidance should ask the user to invoke `/wayfinder` after installing the coordinator profile, or provide the explicit command and required context for a directly named workflow. `/reality-check` remains shared and usable without coordinator. A clear request for a workflow bypasses selection. `/execute-seeds`, `/project-delivery`, and `/review-and-harden` remain in coordinator with current invocation behavior.

The shared profile contains the cross-agent skills, including `sync-llm-config`, which synchronizes repository `rules/` and `prompts/` into a user's canonical `~/.agents` configuration. Keep its installed path and hook script unchanged. Target repos carry only repo-specific skills.
