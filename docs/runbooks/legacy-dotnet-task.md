# Runbook: Legacy .NET Task

## Situation

- .NET Framework 4.8
- build is slow
- tests are limited or selective
- brownfield constraints matter more than greenfield ideals

## Step 1

User:

```text
Add export feature
```

Expected route:
- `deep-interview`

Why:
- intent, UI shape, output format, and failure handling are usually unclear in legacy .NET work
- build cost is high, so acceptance criteria must be pinned down before execution

## Step 2

User:

```text
ralplan export feature
```

Expected route:
- `ralplan`

Expected outputs:
- `.codex-native/specs/export-feature.md` or equivalent clarified spec
- `.codex-native/plans/export-feature.draft.md`
- architect and critic reviews
- approved `.codex-native/plans/export-feature.md`

## Step 3

User:

```text
ralph .codex-native/plans/export-feature.md
```

Expected route:
- `ralph`

Execution expectations:
- keep scope single-owner unless the plan explicitly recommends `team`
- use targeted verification commands first
- capture build or test logs under `.codex-native/artifacts/`
- write acceptance-criteria-to-evidence mapping in the verification review

## Verification Guidance

Prefer this order:
1. targeted test or repro command
2. relevant project build
3. manual verification note for surfaces without automation

If the build is too expensive for every loop:
- document the narrow fast checks during implementation
- still run the agreed final verification before claiming completion

## Failure Paths

Return to `plan` when:
- implementation reveals new system constraints
- the approved plan no longer matches the codebase reality
- verification commands need to be redefined

Return to `deep-interview` when:
- users disagree on export format or scope
- hidden requirements appear, such as permissions or batch size limits

## Anti-Pattern

Do not do this:

```text
Add export feature
ralph export feature
```

without first clarifying the feature or approving a plan.
