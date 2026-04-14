# omx-native Contributor Guide

## Intent

This repository defines reusable Codex-native prompts, skills, and state schemas. It is not an application runtime.

## Core Rules

- Keep orchestration native to Codex tools and local files.
- Do not add `tmux`, `psmux`, pane control, or mailbox runtime assumptions.
- Store target-project runtime artifacts under `.codex-native/`, not `.omx/`.
- Prefer rewrite over upstream copy.
- Preserve attribution in `NOTICE.md` when text or structure remains materially derived.

## File Ownership

- `prompts/`: reusable agent role prompts
- `skills/`: reusable workflow instructions
- `docs/`: architecture, porting rationale, MVP scope
- `state-schema/`: canonical artifact layout and data contracts
- `templates/`: bootstrappable directory and file templates
- `examples/`: overlay examples for downstream projects

## Overlay Boundary

Shared workflow logic belongs here. Project-specific constraints belong in the downstream project's `AGENTS.md` or overlay file.

## Self-Hosted Overlay

This repository also acts as a target project for its own workflow.

- Keep live maintenance artifacts under `.codex-native/`.
- Always decide the correct skill BEFORE executing.
- Never skip planning for non-trivial tasks.
- Use `plan` by default for broad repository maintenance.
- Use `ralplan` for alias policy, state schema, prompt-skill contract, or other workflow-semantics changes.
- Use `deep-interview` when a new workflow surface or contributor-facing behavior is still ambiguous.
- Use `ralph` for single-owner execution once acceptance criteria are clear.
- Treat `team` as experimental and only use it for clearly separable lanes.
- Follow `docs/auto-routing.md` for the default routing order.
- Follow `docs/state-lifecycle.md` for JSON creation and update rules.
- Follow `docs/verification-contract.md` for execution completion evidence.

## Repo-Specific Risk Areas

- alias-surface consistency across `README.md`, `onboarding.md`, `docs/install.md`, `docs/alias-policy.md`, and `skills/README.md`
- alignment between `templates/codex-native/` and `state-schema/codex-native-schema.md`
- prompt/skill routing consistency with `docs/prompt-skill-contract.md`
- attribution and licensing consistency across `NOTICE.md`, `LICENSE`, and `docs/upstream-delta.md`

## Editing Standard

- Keep docs and prompts concise and operational.
- Prefer explicit artifact paths.
- Avoid introducing a workflow step that depends on unavailable custom tools.
- If a skill needs state, describe the file written and the reader of that file.
- Runbooks under `docs/runbooks/` should show concrete user inputs, routing decisions, and rollback paths.
