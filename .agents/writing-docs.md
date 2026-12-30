# Writing skill docs pages

Each skill in `skills/engineering/` and `skills/productivity/` has a page at the matching path under `docs/`. Keep exactly one docs page per shipped skill. Do not retain pages for removed skills.

Pages use no H1. Use these sections in order:

1. `## What it does`: one or two paragraphs describing the job and defining constraint.
2. `## When to reach for it`: invocation mode and the task boundary.
3. `## Common questions`: real reader questions, with concise answers. Omit filler rather than inventing questions.
4. `## It's working if`: observable results a reader can check without opening `SKILL.md`.
5. `## Where it fits`: the skill's role and its closest shipped neighbors.

Keep the page an orientation guide, not a copy of the skill's runbook. Explain the defining idea in the skill's own vocabulary. Link repository files with absolute GitHub URLs under `RogerNavelsaker/skills`; link related skills only when they are in the shipped set. Do not add install commands or describe plugin and marketplace publishing.
