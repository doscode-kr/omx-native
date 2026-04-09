# ADR: example-task

## Decision
Use Codex-native workflow artifacts instead of a custom runtime.

## Drivers
- portability
- inspectability
- lower operational overhead

## Alternatives Considered
- custom runtime-managed state
- terminal/pane orchestration

## Why Chosen
The native file-based approach is easier to adopt and maintain.

## Consequences
- more discipline is required in artifact writing
- less magic and fewer hidden runtime assumptions

## Follow-ups
- add any project-specific overlay rules in the downstream `AGENTS.md`
