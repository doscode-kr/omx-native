# Context Snapshot: example-task

## Task Statement
Implement the approved example task in a downstream repository.

## Desired Outcome
The downstream repository has a clear plan, execution state, and verification evidence for the task.

## Known Facts
- the repository already uses `.codex-native/`
- the task has an approved or draft plan
- verification commands are known

## Constraints
- do not introduce tmux-specific behavior
- keep artifacts in local files
- preserve explicit verification ownership

## Unknowns
- whether the task needs a consensus planning pass
- whether execution should stay single-owner or use team lanes

## Likely Touchpoints
- `README.md`
- `src/`
- `tests/`
