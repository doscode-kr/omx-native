# omx-native Onboarding

This file is for Codex or another coding agent that is helping bootstrap `omx-native` into a different project.

## Goal

Apply the `omx-native` workflow to the current project without modifying the `omx-native` source repository.

## Source Of Truth

When bootstrapping a project, use these documents from the `omx-native` repository as the canonical reference:

- `templates/codex-native/`
- `docs/install.md`
- `docs/alias-policy.md`
- `docs/auto-routing.md`
- `docs/prompt-skill-contract.md`
- `docs/state-lifecycle.md`
- `docs/verification-contract.md`
- `docs/versioning.md`
- `state-schema/codex-native-schema.md`
- `skills/plan-native/SKILL.md`
- `skills/ralplan-native/SKILL.md`
- `skills/deep-interview-native/SKILL.md`
- `skills/ralph-native/SKILL.md`
- `skills/team-native/SKILL.md`

## What To Do In The Target Project

1. inspect the current project structure before copying anything
2. copy `templates/codex-native/` into the target project as `.codex-native/`
3. create or update the target project's `AGENTS.md` with project-specific overlay rules
4. tailor the copied `.codex-native/` example files to the target project's stack, commands, and risk areas
5. document which `omx-native` workflows should be used by default in this project
6. keep `team` optional and mark it experimental unless the project clearly benefits from parallel lanes
7. copy or adapt the relevant `docs/runbooks/` examples into the target project's workflow notes
8. if the user wants searchable aliases like `$ralph`, install the home skill wrappers from the cloned `omx-native` repo

## Hard Constraints

- do not modify the `omx-native` repository while bootstrapping another project
- only modify the target project
- do not advertise unimplemented aliases such as `deepsearch`, `trace`, or `ultraqa`
- use local file artifacts under the target project's `.codex-native/`
- keep state JSON small and update it on every workflow phase change
- keep home-installed aliases and project-local `.codex-native/` responsibilities separate

## Public Alias Surface

These are the user-facing workflow names that currently exist:

- `plan`
- `ralplan`
- `deep-interview`
- `ralph`
- `team` (`experimental`)

Canonical file names still use the `-native` suffix.

## Recommended Default Policy

For most projects:
- default to `plan` for broad work
- use `ralplan` for high-risk or multi-option work
- use `deep-interview` when requirements are unclear
- use `ralph` for single-owner execution with verification
- use `team` only when the work decomposes cleanly into 2-4 non-overlapping lanes

The default routing order is documented in `docs/auto-routing.md`.

## Expected Outputs In The Target Project

At minimum, the target project should end up with:

- `.codex-native/`
- target-project `AGENTS.md` overlay updates
- a short project-specific note explaining when to use `plan`, `ralplan`, `deep-interview`, `ralph`, and `team`
- adapted runbooks for the project's common task shapes

## Copy-Paste Prompt

Use this prompt in the target project after cloning or checking out `omx-native` nearby:

```text
Use `E:\path\to\omx-native\onboarding.md` as the source of truth and bootstrap omx-native into the current project.

Requirements:
1. Inspect the current project first.
2. Copy the needed `templates/codex-native/` structure into this project as `.codex-native/`.
3. Update this project's `AGENTS.md` with a thin overlay for project-specific rules.
4. Tailor commands, examples, and risk areas to this project.
5. Treat `plan`, `ralplan`, `deep-interview`, and `ralph` as the main workflow surface.
6. Treat `team` as experimental and optional.
7. Do not modify the omx-native repo itself. Only modify the current project.
8. Explain what you changed and why.
```

## Review Checklist

Before finishing the bootstrap:
- confirm `.codex-native/` exists in the target project
- confirm examples were adapted instead of copied blindly
- confirm `AGENTS.md` overlay is project-specific
- confirm unimplemented aliases are not documented as available
