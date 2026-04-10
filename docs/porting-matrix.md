# Porting Matrix

## Skills

| Upstream | Proposed Target | Classification | Why |
| --- | --- | --- | --- |
| `analyze` | `analyze-native` later | Reuse with light rewrite | Mostly analysis workflow; low runtime coupling. |
| `ask-claude` | `ask-claude` later | Reuse with light rewrite | Portable as an external consultation helper; only artifact path needs migration. |
| `code-review` | `code-review-native` later | Reuse with light rewrite | Review logic is portable; replace custom delegation assumptions with native review roles. |
| `deep-interview` | `deep-interview-native` | Rewrite | Good concept, but `.omx` state and custom user-input/state tooling must become plain files and native prompts. |
| `deepsearch` | `deepsearch-native` later | Reuse with light rewrite | Search/research behavior is portable if grounded in native browsing and local inspection. |
| `plan` | `plan-native` | Rewrite | Core workflow is useful, but `.omx`, custom question UI, and OMX-specific handoff need native redesign. |
| `ralplan` | `ralplan-native` | Rewrite | Alias concept survives; consensus output and handoff need Codex-native artifacts. |
| `ralph` | `ralph-native` | Rewrite | Persistence loop is useful, but current state tooling and deslop/runtime hooks are OMX-specific. |
| `review` | `review-native` later | Reuse with light rewrite | Reviewer separation stays; artifact paths and runtime assumptions change. |
| `tdd` | `tdd-native` later | Reuse with light rewrite | Flow is portable; replace custom Codex bridge calls with native role prompts and local commands. |
| `team` | `team-native` | Redesign | Current value depends on `tmux`, panes, mailbox, and long-lived runtime state. |
| `ultraqa` | `ultraqa-native` later | Rewrite | QA loop is useful but current mode/state contract is OMX-specific. |
| `trace` | `trace-native` later | Defer / shrink | High redesign cost and lower MVP value. |
| `worker` | none | Drop | Native subagents replace most worker-specific instructions. |

## Prompts

| Upstream Prompt | Target | Classification | Why |
| --- | --- | --- | --- |
| `planner.md` | `prompts/planner.md` | Rewrite | Preserve role intent, drop `.omx` and UI-specific assumptions. |
| `architect.md` | `prompts/architect.md` | Reuse with rewrite | Architectural review role is portable with lighter adaptation. |
| `critic.md` | `prompts/critic.md` | Reuse with rewrite | Quality gate role is portable once rewritten around native evidence. |
| `executor.md` | `prompts/executor.md` | Reuse with rewrite | Execution role remains useful with stricter scope guard. |
| `code-reviewer.md` | `prompts/code-reviewer.md` | Reuse with rewrite | Reviewer role ports well. |
| `qa-tester.md` | `prompts/qa-tester.md` | Reuse with rewrite | Verification role ports well. |
| `researcher.md` | `prompts/researcher.md` | Reuse with rewrite | Primary-source researcher role ports well. |
| `analyst.md` | `prompts/analyst.md` | Reuse with rewrite | Problem framing role ports well. |
| `team-orchestrator.md` | `prompts/team-orchestrator.md` | Rewrite | Shift from tmux runtime operator to native subagent orchestrator. |
| `team-executor.md` | `prompts/team-executor.md` | Rewrite | Needs lane ownership contract instead of worker mailbox protocol. |
| `verifier.md` | `prompts/verifier.md` | Reuse with rewrite | Independent verification role ports well. |

## MVP Decision

Ship now:
- prompt catalog v1
- `plan-native`
- `ralplan-native`
- `deep-interview-native`
- `ralph-native`
- `team-native` skill draft
- state schema
- `team-native` design doc

Defer:
- `team-native` automation/runtime
- `trace-native`
- `ultraqa-native`
- the remaining helper skills
