# omx-native Self-Hosted Workflow

This repository uses its own `.codex-native/` tree as the local artifact root for maintenance work.

## Default Workflow Policy

- use `plan` for broad repository maintenance that touches docs, templates, or multiple prompt/skill files
- use `ralplan` for high-risk changes to alias policy, prompt-skill routing, state schema, or contributor-facing workflow semantics
- use `deep-interview` when the requested outcome is still ambiguous or a new workflow surface is being defined
- use `ralph` for single-owner execution once the touched files and acceptance criteria are clear
- use `team` only for clearly separated lanes such as docs, templates, and verification, and treat it as experimental

## Repo-Specific Risk Areas

- public alias-surface drift across `README.md`, `onboarding.md`, `docs/install.md`, `docs/alias-policy.md`, and `skills/README.md`
- template and schema drift between `templates/codex-native/` and `state-schema/codex-native-schema.md`
- prompt/skill contract drift against `docs/prompt-skill-contract.md`
- attribution, licensing, and upstream-delta consistency in `NOTICE.md`, `LICENSE`, and `docs/upstream-delta.md`

## Default Verification Expectations

- run `git diff --check`
- inspect changed docs for alias-surface drift and accidental promotion of unimplemented aliases
- confirm `.codex-native/` paths still match the schema and referenced workflow docs
- if a prompt or skill contract changes, update the related docs in the same change
