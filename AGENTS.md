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

## Editing Standard

- Keep docs and prompts concise and operational.
- Prefer explicit artifact paths.
- Avoid introducing a workflow step that depends on unavailable custom tools.
- If a skill needs state, describe the file written and the reader of that file.
