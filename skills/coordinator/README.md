# Coordinator skills

Profile skills for coordinator agents. Install with:

The shared `/wayfinder` skill is the user-only entry point for the workflow collection and remains the decision-map workflow; this profile provides `/project-delivery` for user-chosen phased delivery or an existing delivery checkpoint. `/execute-seeds` and `/review-and-harden` remain independently invokable and retain their approval and readiness gates.

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -g -s '*' -y
```

- [execute-seeds](execute-seeds/SKILL.md)
- [multi-agent](multi-agent/SKILL.md)
- [multiplexing-tasks](multiplexing-tasks/SKILL.md)
- [project-delivery](project-delivery/SKILL.md)
- [review-and-harden](review-and-harden/SKILL.md)
- [repo-ops](repo-ops/SKILL.md)
