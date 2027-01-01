# Global prompts

This directory contains this index only. User-invoked `intermediate-status` and `suggestion` are packaged in the [coordinator (main-agent) profile](../skills/coordinator/README.md). The shared [sync-llm-config guidance](../docs/shared/sync-llm-config.md) explains how root `prompts/` and `rules/` are synchronized. The Flywheel guide catalog lives in the Git-tracked [Canopy store](../.canopy/prompts.jsonl); it contains concise local adaptations linked to all 58 source anchors, not copied guide text. See the [catalog review](../docs/shared/flywheel-catalog-review.md) for the full coverage map and prioritized gaps.

## Use the catalog

Run commands from this repository root with installed Canopy:

```sh
canopy list --format json
canopy list --tag plan --format json
canopy render plan-audit
canopy emit plan-audit --output /workspace/tmp/plan-audit-brief.md
```

`render` displays the composed prompt; `emit` writes the complete brief. An Orca coordinator can attach or paste the emitted `/workspace/tmp/plan-audit-brief.md` in a worker task, along with scope, inputs, and evidence. Rendering or emitting grants no authority. Analyze first and apply only scoped edits the caller authorized; retain explicit approvals for publishing plans or Seeds, dispatching workers, merging, releasing, sending external messages, and changing remote accounts or configuration.

For repeatable version comparisons, record the catalog name and version, use `canopy pin <name> <version>` to pin the selected version, and compare versions with the CLI-verified `canopy diff <name> <from> <to>`. `canopy render` and `canopy emit` do not accept a version argument; preserve exact rendered text by saving the emitted artifact and comparing that file. Canopy’s tracked prompt records are the source of truth; generated indexes, databases, and caches are disposable.
