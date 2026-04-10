# Plan: self-host-bootstrap

## Requirements Summary
- set up this repository to use its own Codex-native workflow immediately
- keep the setup aligned with `onboarding.md`, the template tree, and the published alias policy
- avoid blind template copy by tailoring the initial artifacts to this repository's maintenance model

## Relevant Files
- `.gitignore`
- `AGENTS.md`
- `.codex-native/README.md`
- `.codex-native/context/self-host-bootstrap-20260411T000000Z.md`
- `.codex-native/state/plan-self-host-bootstrap.json`
- `.codex-native/reviews/verify-self-host-bootstrap-20260411T000000Z.md`

## Acceptance Criteria
- a committed `.codex-native/` tree exists in this repository
- `AGENTS.md` includes a thin project-specific overlay for self-hosted use
- this repository has a short note describing when to use `plan`, `ralplan`, `deep-interview`, `ralph`, and `team`
- initial context, plan, state, and verification artifacts are tailored to this repository
- unimplemented aliases are not promoted as available

## Implementation Steps
1. stop ignoring the entire `.codex-native/` tree and allow committed bootstrap artifacts
2. add a repository-specific workflow note under `.codex-native/`
3. update `AGENTS.md` with self-hosted overlay rules and repo-specific risk areas
4. create the first context, plan, state, and verification artifacts for this bootstrap task
5. run lightweight verification and record the result

## Risks and Mitigations
- risk: self-hosted artifacts drift from the canonical template and schema
  mitigation: keep the note and starter files narrow and cross-check them against `onboarding.md` and `state-schema/codex-native-schema.md`
- risk: docs start advertising workflows that are not implemented
  mitigation: keep the alias surface aligned with `docs/alias-policy.md`
- risk: runtime logs create repository noise
  mitigation: ignore transient `.log` and `.tmp` artifacts under `.codex-native/artifacts/`

## Verification Steps
- `git diff --check`
- `git status --short`
- inspect `.gitignore`, `AGENTS.md`, and `.codex-native/README.md` for consistency with `onboarding.md`

## Execution Mode
`ralph`
