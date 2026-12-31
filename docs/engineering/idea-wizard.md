## What it does

Idea Wizard explores an existing repository and develops a ranked improvement shortlist from code, project knowledge, and open work. Its defining constraint is evidence: proposed improvements must connect to observed behavior or a documented gap, and approved work is checked against existing plans before it becomes new seeds.

## When to reach for it

Idea Wizard is model-invoked for broad repository improvement discovery. Use it when the user wants opportunities ranked across a codebase; use [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md) when a particular direction is already chosen.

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

Idea Wizard discovers candidate work; [to-spec](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-spec/SKILL.md) defines an approved direction and [to-tickets](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/to-tickets/SKILL.md) shapes its implementation slices. The [engineering index](https://github.com/RogerNavelsaker/skills/blob/main/skills/engineering/README.md) lists the available engineering skills.
