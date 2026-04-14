# Runbook: Bugfix Flow

## Situation

- there is a defect with a repro
- scope may start small but can widen during diagnosis

## Step 1

User:

```text
Users get duplicate rows when exporting invoices
```

Expected route:
- `plan` if the repro is clear
- `deep-interview` if the bug report is vague or missing repro conditions

## Step 2

User:

```text
plan duplicate invoice export bug
```

Expected outputs:
- bounded repro statement
- acceptance criteria for the fix
- verification steps that prove regression coverage

## Step 3

User:

```text
ralph .codex-native/plans/duplicate-invoice-export-bug.md
```

Expected route:
- `ralph`

## Escalate To `ralplan`

Switch to `ralplan` when:
- there are multiple plausible fixes with different risk profiles
- the bug touches data contracts, migrations, or API boundaries
- rollback behavior matters

## Return To `deep-interview`

Switch back when:
- the repro is inconsistent
- the user cannot confirm expected behavior
- the bug is actually a product decision conflict
