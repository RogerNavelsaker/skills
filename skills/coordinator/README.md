# Coordinator skills

Profile skills for coordinator agents. Install with:

`/flywheel` is a user-only selector across the workflow collection; it creates no artifacts for a bare request. `/project-delivery` is user- and agent-invokable only for a user-chosen phased delivery or an existing delivery checkpoint. `/execute-seeds` and `/review-and-harden` remain independently invokable and retain their approval and readiness gates.

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -g -s '*' -y
```

- [execute-seeds](execute-seeds/SKILL.md)
- [flywheel](flywheel/SKILL.md)
- [multi-agent](multi-agent/SKILL.md)
- [multiplexing-tasks](multiplexing-tasks/SKILL.md)
- [project-delivery](project-delivery/SKILL.md)
- [review-and-harden](review-and-harden/SKILL.md)
- [repo-ops](repo-ops/SKILL.md)
