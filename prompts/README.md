# Global prompts

Cross-agent slash prompts are packaged as user-invoked skills (`disable-model-invocation: true`) under [`skills/prompts/`](../skills/prompts/). This lets them install uniformly across Claude Code, Codex, Antigravity, and Pi via `bunx skills`.

Keep `prompts/` free of duplicate prompt files; this `README.md` is its only file. The `sync-llm-config` skill synchronizes the directory as part of global configuration.
