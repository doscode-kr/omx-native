# Runbook: Simple Task

## Situation

- small, obvious change
- acceptance criteria are already clear
- single-owner execution is enough

## Step 1

User:

```text
Fix typo in onboarding instructions
```

Expected route:
- direct execution or `ralph` if the repo still wants tracked state

## Step 2

User:

```text
ralph fix onboarding typo
```

Expected result:
- create `.codex-native/state/ralph-onboarding-typo.json` if missing
- make the change
- run the smallest relevant verification
- write verification review

## If Scope Grows

Return to `plan` when:
- the change touches multiple files with behavior impact
- verification is no longer obvious
- user intent changed mid-run

## Completion Signal

- diff is bounded
- verification is fresh
- no new planning artifact is needed
