## What it does

Idea Wizard explores an existing repository and develops a ranked improvement shortlist from code, project knowledge, and open work. Its defining constraint is evidence: proposed improvements must connect to observed behavior or a documented gap, and approved work is checked against existing plans before it becomes new seeds.

## When to reach for it

Invoke Idea Wizard directly or allow agent routing when the user asks for broad repository improvement discovery. Use [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-spec/SKILL.md) when a particular direction is already chosen. Its ranked-shortlist approval remains required before creating or changing work items.

## Common questions

**Does it create work items immediately?**

No. It presents a ranked shortlist and waits for approval before creating specs, plans, or seeds.

**How does it avoid duplicate work?**

It compares the additional idea round with existing seeds and `espalier` plans, then checks the approved graph for overlap and cycles.

## It's working if

- Each shortlisted idea names repository evidence, expected benefit, and rough scope.
- Existing seeds and plans are accounted for before approved work is created.
- Approved work has an acyclic, priority-aligned dependency graph.

## Where it fits

Idea Wizard discovers candidate work; [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-spec/SKILL.md) defines an approved direction and [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/to-tickets/SKILL.md) shapes its implementation slices. The [shared profile index](https://github.com/RogerNavelsaker/skills/blob/main/skills/shared/README.md) lists the available engineering skills.
