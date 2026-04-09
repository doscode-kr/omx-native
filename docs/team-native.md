# team-native Design

## Goal

Reinterpret `team` as Codex-native orchestration built on `spawn_agent` and file-based state instead of `tmux`.

## Core Model

- one leader context owns orchestration
- 2-4 bounded worker lanes are preferred
- each lane gets explicit file ownership and a concrete outcome
- shared artifacts are written under `.codex-native/state/team/{run-id}/`

## Suggested State Layout

```text
.codex-native/state/team/{run-id}/
├── manifest.json
├── plan.md
├── lanes/
│   ├── lane-01.json
│   ├── lane-02.json
│   └── lane-verify.json
├── reports/
│   ├── lane-01.md
│   ├── lane-02.md
│   └── verify.md
└── events.log
```

## Lane Types

- delivery lane: implements a bounded slice
- research lane: gathers missing facts without editing production files
- verification lane: owns tests, evidence gathering, and final gaps

## Orchestration Rules

1. leader loads approved plan or explicit task
2. leader writes `manifest.json` with scope, lanes, and completion gate
3. leader spawns native subagents with non-overlapping ownership
4. workers report changed files and evidence paths
5. leader integrates, resolves conflicts, and decides whether another wave is needed
6. verification lane must pass before the run is considered complete

## Why This Is Better Than Porting tmux Team

- works in plain Codex sessions
- no pane, terminal, or backend dependency
- easier to reason about in one thread
- state is inspectable with normal files
- delegation stays optional and bounded

## Open Design Questions

- whether lane reports should be markdown only or markdown plus JSON
- whether resumability needs one canonical `resume` file or just lane manifests
- how much automatic re-dispatch is useful before the leader should intervene
