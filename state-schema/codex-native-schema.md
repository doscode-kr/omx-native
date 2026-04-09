# `.codex-native` State Schema

## Purpose

`.codex-native/` is the canonical runtime artifact root for downstream projects that use `omx-lite`.

## Directory Contract

```text
.codex-native/
├── artifacts/
├── context/
├── plans/
├── reviews/
├── specs/
└── state/
```

## Directory Meanings

### `context/`

Task grounding snapshots before planning or execution.

Suggested filename:
- `{slug}-{timestamp}.md`

Suggested fields:
- task statement
- desired outcome
- known facts
- constraints
- unknowns
- likely touchpoints

### `plans/`

Approved or draft execution plans.

Suggested files:
- `{slug}.md`
- `adr-{slug}.md`

### `specs/`

Clarified requirement artifacts from interview-style workflows.

Suggested files:
- `{slug}.md`
- `test-spec-{slug}.md`

### `reviews/`

Independent review or verification outputs.

Suggested files:
- `review-{slug}-{timestamp}.md`
- `verify-{slug}-{timestamp}.md`

### `artifacts/`

Captured command outputs, screenshots, logs, or intermediate evidence.

Suggested files:
- `build-{slug}-{timestamp}.log`
- `test-{slug}-{timestamp}.log`
- `interview-{slug}-{timestamp}.md`

### `state/`

Machine-readable run state for iterative workflows.

Suggested files:
- `ralph-{slug}.json`
- `team/{run-id}/manifest.json`

## JSON State Guidance

Keep JSON state small and operational.

Recommended fields:
- `task`
- `status`
- `current_phase`
- `updated_at`
- `plan_path`
- `artifacts`
- `open_risks`

Do not store large transcripts in JSON. Put long narrative artifacts in markdown and reference them by path.
