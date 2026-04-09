# Spec: example-task

## Desired Outcome
Deliver the requested feature or fix with a clear evidence trail.

## In Scope
- bounded implementation work for the named task
- test and verification artifacts

## Non-goals
- reproducing tmux orchestration
- introducing a custom daemon

## Constraints
- use local file artifacts
- keep verification explicit

## Decision Boundaries
- the workflow may choose `plan-native` or `ralph-native`
- the workflow may not silently widen scope

## Acceptance Criteria
- the task outcome is specific and testable
- verification commands are known
- final evidence can be reviewed independently

## Brownfield Evidence
- existing repository structure confirmed before planning

## Open Risks
- task may still need consensus planning if tradeoffs remain unresolved

## Recommended Next Step
Run `plan-native` or `ralplan-native` depending on ambiguity and risk.
