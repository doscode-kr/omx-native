# Prompt Catalog v1

These prompts are intentionally short operational role definitions for Codex-native workflows.

Principles:
- prompt roles should compose cleanly with native subagents
- prompts should assume file-based artifacts, not a custom runtime
- each role should state its output contract and stop conditions

Contract:
- skill-to-prompt routing is defined in `docs/prompt-skill-contract.md`
- critical review roles are not interchangeable: `architect`, `critic`, and `verifier` each have a different gate

Catalog:
- `planner.md`
- `architect.md`
- `critic.md`
- `executor.md`
- `code-reviewer.md`
- `qa-tester.md`
- `researcher.md`
- `analyst.md`
- `team-orchestrator.md`
- `team-executor.md`
- `verifier.md`
