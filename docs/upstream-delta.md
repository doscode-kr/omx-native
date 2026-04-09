# Upstream Delta

## What Stayed

- specialist prompt roles
- intent-first planning
- explicit review and verification stages
- durable local artifact mindset

## What Changed

- `.omx/` becomes `.codex-native/`
- `tmux` worker runtime becomes native subagent orchestration
- custom state APIs become plain local files
- mailbox/pane lifecycle becomes leader-managed lanes and reports
- heavyweight operator workflows are reduced in MVP

## Why

- plain Codex should be enough for the common path
- native subagents are simpler than pane orchestration for most work
- file-based state is easier to inspect, version, and overlay
- a smaller surface is easier to maintain and explain
