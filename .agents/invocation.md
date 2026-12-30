# Skill invocation

Every `SKILL.md` is user-invoked or model-invoked.

- **User-invoked** skills set `disable-model-invocation: true` in frontmatter and `policy.allow_implicit_invocation: false` in `agents/openai.yaml`. Their descriptions are short, human-facing labels.
- **Model-invoked** skills omit both settings. Their descriptions include the task triggers that help the agent reach for them.

Keep the skill frontmatter, `agents/openai.yaml`, both bucket indexes, and the top-level README aligned. A skill can call another skill only if the target is model-invoked.
