# Coordinator skills

Main-agent skills for planning, routing, repository initialization, and delivery. Install in the home coordinator repository.
The coordinator profile is the main-agent profile. `/execute-seeds`, `/project-delivery`, and `/review-and-harden` remain directly invokable with their existing approval behavior. Target repos carry repo-specific skills; do not install this profile or the worker profile by default there.

```sh
bunx skills@latest add https://github.com/RogerNavelsaker/skills/tree/main/skills/coordinator -p -s '*' -y
```

- [execute-seeds](execute-seeds/SKILL.md)
- [grill-me](grill-me/SKILL.md)
- [grill-with-docs](grill-with-docs/SKILL.md)
- [improve-codebase-architecture](improve-codebase-architecture/SKILL.md)
- [init-repo](init-repo/SKILL.md)
- [intermediate-status](intermediate-status/SKILL.md)
- [link-project-skills](link-project-skills/SKILL.md)
- [multi-agent](multi-agent/SKILL.md)
- [multiplexing-tasks](multiplexing-tasks/SKILL.md)
- [project-delivery](project-delivery/SKILL.md)
- [repo-ops](repo-ops/SKILL.md)
- [retro](retro/SKILL.md)
- [review-and-harden](review-and-harden/SKILL.md)
- [suggestion](suggestion/SKILL.md)
- [triage](triage/SKILL.md)
- [wayfinder](wayfinder/SKILL.md)
- [wizard](wizard/SKILL.md)
