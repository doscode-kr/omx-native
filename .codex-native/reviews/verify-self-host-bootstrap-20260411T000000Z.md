# Verification: self-host-bootstrap

## Evidence Reviewed
- `.codex-native/plans/self-host-bootstrap.md`
- `.codex-native/state/plan-self-host-bootstrap.json`
- `.codex-native/README.md`
- `AGENTS.md`
- `.gitignore`

## Checks Executed
- `git diff --check`
- `git status --short`
- manual consistency review against `onboarding.md`, `docs/install.md`, `docs/alias-policy.md`, and `state-schema/codex-native-schema.md`

## Verdict
PASS

## Remaining Risks
- no automated markdown or link lint exists yet, so cross-document consistency still relies on human review
- `git status --short` still shows the pre-existing untracked file `start.md`, which is unrelated to this bootstrap change
