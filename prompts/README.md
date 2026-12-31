# Global prompts

This directory contains this index only. The Flywheel guide catalog lives in the Git-tracked [Canopy store](../.canopy/prompts.jsonl); it contains concise local adaptations linked to all 58 source anchors, not copied guide text. See the [catalog review](../docs/shared/flywheel-catalog-review.md) for coverage and prioritized gaps.

## Use the catalog

Run commands from this repository root with installed Canopy:

```sh
canopy list --format json
canopy list --tag plan --format json
canopy render plan-audit
canopy emit plan-audit --output /tmp/plan-audit-brief.md
```

`render` displays the composed prompt; `emit` writes the complete brief for handoff. An Orca coordinator can attach or paste the emitted brief to a worker task, including its scope, inputs, and evidence. The prompt itself grants no authority: workers still need explicit authorization for scoped edits, dispatch, publication, merge, release, or external actions.

For repeatable comparisons, record the catalog name and version, render once, then pin that version with `canopy pin <name> <version>` when the text is ready to freeze. Render again and compare the pinned output with `canopy diff` or a saved emitted artifact; avoid changing the pin during the comparison. Canopy’s tracked prompt records are the source of truth; generated indexes, databases, and caches are disposable. Use `canopy diff <name> <from> <to>` to compare versions.
