# Verification Contract

## Purpose

Standardize what counts as valid completion evidence for `ralph-native` and `team-native`.

## Required Verification

Verification must include:

1. build success, when the project has a build step
2. test execution, when the project has runnable tests for the touched surface
3. acceptance-criteria mapping from each criterion to concrete evidence

Optional additions:
- manual verification
- logs
- screenshots
- repro notes for known gaps

## Required Artifacts

At minimum, a valid verification pass needs:
- current-run command output captured under `.codex-native/artifacts/` when commands are executed
- a verification review under `.codex-native/reviews/`
- explicit verdict: `PASS`, `PARTIAL`, or `FAIL`
- remaining risks section

## Freshness Rules

Verification is INVALID if:
- it was not executed in the current run
- logs are missing for executed commands
- acceptance criteria are only partially mapped
- evidence predates the latest relevant code change

## Verifier Rules

Verifier MUST:
- reject stale verification
- reject partial verification when the workflow claims completion
- reject evidence that does not map back to acceptance criteria
- call out missing build or test coverage explicitly instead of inferring success

## Manual Verification Rules

Manual verification is allowed only when:
- the plan names it explicitly, or
- automation is unavailable and that limitation is documented

Manual verification should still produce:
- reproducible steps
- observed outcome
- who performed the check
- when it was performed

## Review Shape

Use this minimum shape for verification reviews:

```md
# Verification: {task}

## Acceptance Criteria Mapping
## Checks Executed
## Logs Reviewed
## Verdict
## Remaining Risks
```

## Rejection Conditions

Reject completion when any of these is true:
- build step failed
- tests failed
- only a subset of required commands ran
- logs are referenced but missing
- acceptance criteria are vague or unmapped
- verification was copied from a prior run without rerunning
