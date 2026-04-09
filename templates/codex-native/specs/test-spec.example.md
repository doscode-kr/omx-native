# Test Spec: example-task

## Goal
Define what must be checked before the task can be called complete.

## Automated Checks
- `pnpm test`
- `pnpm build`

## Manual Checks
- confirm the user-visible behavior matches the acceptance criteria

## Evidence Outputs
- `.codex-native/artifacts/test-example-task-YYYYMMDDTHHMMSSZ.log`
- `.codex-native/reviews/verify-example-task-YYYYMMDDTHHMMSSZ.md`

## Failure Handling
- capture the failing command
- store the output path
- return the task to execution with the blocker made explicit
