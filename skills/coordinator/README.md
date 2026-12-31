# Coordinator skills

Profile skills for coordinator agents. Install with:

`/flywheel` remains user-invoked only. `/execute-seeds` and `/review-and-harden` can be invoked directly or routed by an agent when their task-specific conditions match; both retain their approval and readiness gates.

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -g -s '*' -y
```

- [execute-seeds](execute-seeds/SKILL.md)
- [flywheel](flywheel/SKILL.md)
- [multi-agent](multi-agent/SKILL.md)
- [multiplexing-tasks](multiplexing-tasks/SKILL.md)
- [review-and-harden](review-and-harden/SKILL.md)
- [repo-ops](repo-ops/SKILL.md)
