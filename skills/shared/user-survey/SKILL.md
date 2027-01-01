---
name: user-survey
description: Ask clarifying questions one at a time with choices and a recommendation.
disable-model-invocation: true
---

Use when the cost of a wrong assumption is higher than the cost of one extra round-trip. Default mode is direct execution (see AGENTS.md); this skill is the deliberate exception.

## When to use

- Multiple independent decisions whose answers shape later questions.
- Irreversible or expensive choices where the agent's guess could waste user time.
- Conflicting signals in the project where only the user can break the tie.
- Surveys/audits where the user's preference forms the deliverable.

## When NOT to use

- A single small clarification — just ask inline.
- The answer is derivable from code, docs, or prior memory — verify first.
- The user has already given a directive that covers the case.

## Protocol

1. **State the survey scope** in one sentence so the user knows the loop will end.
2. **Ask one question per turn.** Never batch.
3. For each question, present:
   - The question (specific, concrete, ends with `?`).
   - 2–4 mutually exclusive options with one-line consequences.
   - The agent's **recommendation** when a bias exists, marked `(Recommended)`, listed first.
   - The **reason** for the bias — past evidence, code state, convention, risk profile.
4. **Wait for the answer** before composing the next question. Apply the answer immediately if it unlocks irreversible work; otherwise queue and keep going.
5. After the final question, **summarize decisions** and proceed without further confirmation.

## Question shape

```
Q: <one specific question>?
- <Option A> (Recommended) — <consequence>. Bias: <reason>.
- <Option B> — <consequence>.
- <Option C> — <consequence>.
```

When using `AskUserQuestion`, put the recommended option first with `(Recommended)` in the label and the bias in the description.

## Bias rules

- Declare a bias only when one option is materially better given visible evidence; otherwise present neutrally.
- Anchor bias in a fact ("violates own rule X", "matches existing convention Y", "lower blast radius"), not preference.
- If the user picks against the bias, accept silently and continue — never re-litigate.

## Anti-patterns

- Asking "is this OK?" instead of presenting options.
- Hiding the recommendation in prose; it must be a labeled option.
- Asking a question whose answer the user already gave.
- Stacking three questions in one turn ("also, and, plus").
- Treating the user as a search engine — verify in-code first.

## Closing

Restate the resolved choices in one block at the end so the user has a single record of what was decided. Hand off once the survey is complete: to `to-spec` for an approved engineering objective, or to `to-tickets` for an implementation breakdown.