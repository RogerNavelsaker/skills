## What it does

`review-and-harden` independently reviews pinned changes across repositories, verifies integration and rollout gates, records confirmed issues as fix seeds, and rechecks affected behavior after fixes.

## When to reach for it

Invoke `/review-and-harden` directly or allow agent routing when pinned implementation changes and their verification evidence are ready for release review. It may offer `/retro` when useful. Review-only scope stops at readiness; when coding work is authorized on an in-scope PR, the coordinator follows the reviewed-head merge rule in canonical operating rules. Release remains a separate explicit approval.

## Common questions

**Does review completion authorize release?**

No. Review readiness does not merge a PR on its own; when coding work is authorized on an in-scope PR, the coordinator follows the exact-head merge rule. Release remains a separate explicit approval. When user tasks or acceptance/release criteria call for UX evidence, `/ux-audit` can review the pinned build or a disposable fixture.

**How are findings handled?**

Confirmed issues become linked fix seeds; affected behavior and integration gates are rechecked on new pinned revisions.

## It's working if

- Each repository and candidate revision is pinned.
- Acceptance, integration, and rollout checks have recorded results.
- Confirmed findings have fix seeds and post-fix checks.

## Where it fits

It follows [execute-seeds](https://github.com/RogerNavelsaker/skills/blob/main/skills/coordinator/execute-seeds/SKILL.md) and uses [code-review](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/code-review/SKILL.md) with [verification-before-completion](https://github.com/RogerNavelsaker/skills/blob/main/skills/worker/verification-before-completion/SKILL.md).
