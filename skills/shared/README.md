# Shared skills

Profile skills installed globally for shared agent workflows.
`sync-llm-config` stays shared because its Nushell hook uses this installed path. Shared routing that names coordinator skills must ask for an explicit invocation or return the exact slash command and required context when the coordinator profile is absent.

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/shared -g -s '*' -y
```

- [agent-ergonomics](agent-ergonomics/SKILL.md)
- [code-review](code-review/SKILL.md)
- [codebase-design](codebase-design/SKILL.md)
- [dependency-hygiene](dependency-hygiene/SKILL.md)
- [diagnosing-bugs](diagnosing-bugs/SKILL.md)
- [domain-modeling](domain-modeling/SKILL.md)
- [exploring](exploring/SKILL.md)
- [grilling](grilling/SKILL.md)
- [idea-wizard](idea-wizard/SKILL.md)
- [incident-response](incident-response/SKILL.md)
- [investigating-rigor](investigating-rigor/SKILL.md)
- [managing-environments](managing-environments/SKILL.md)
- [memory-routing](memory-routing/SKILL.md)
- [nushell](nushell/SKILL.md)
- [peer-review](peer-review/SKILL.md)
- [performance-profiling](performance-profiling/SKILL.md)
- [piping-structured-data](piping-structured-data/SKILL.md)
- [pr](pr/SKILL.md)
- [product-interrogation](product-interrogation/SKILL.md)
- [reality-check](reality-check/SKILL.md)
- [research](research/SKILL.md)
- [research-and-reimagine](research-and-reimagine/SKILL.md)
- [sync-llm-config](sync-llm-config/SKILL.md)
- [tdd](tdd/SKILL.md)
- [to-spec](to-spec/SKILL.md)
- [to-tickets](to-tickets/SKILL.md)
- [user-survey](user-survey/SKILL.md)
- [ux-audit](ux-audit/SKILL.md)
- [writing-docs](writing-docs/SKILL.md)
- [writing-for-agents](writing-for-agents/SKILL.md)
- [writing-skills](writing-skills/SKILL.md)
