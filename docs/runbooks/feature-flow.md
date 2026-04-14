# Runbook: Feature Flow

## Situation

- new capability
- usually broader than a typo or isolated bugfix

## Step 1

User:

```text
Add export feature
```

Expected route:
- `deep-interview` if the request is still product-language
- `plan` if the scope is already concrete

## Step 2

User:

```text
plan export feature
```

Expected result:
- approved plan for straightforward work, or
- decision to move to `ralplan` if the feature has multiple viable designs

## Step 3

User:

```text
ralplan export feature
```

Use this when:
- design options matter
- staffing or lane split matters
- verification needs careful ownership

## Step 4

User:

```text
ralph .codex-native/plans/export-feature.md
```

Expected route:
- `ralph` for single-owner delivery
- `team` only if the approved plan already shows a clean lane split

## Failure Path

Return to `plan` when:
- the implementation changes the approved sequencing
- new risks appear that the plan did not cover

Return to `deep-interview` when:
- acceptance criteria stop being testable
- user goals changed during execution
