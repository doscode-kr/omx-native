# Plan: example-task

## Requirements Summary
- implement the requested change without introducing custom runtime dependencies
- preserve a clear artifact trail under `.codex-native/`

## Relevant Files
- `src/example.ts`
- `tests/example.test.ts`

## Acceptance Criteria
- the requested change is implemented
- the documented verification commands pass
- evidence is written to `.codex-native/artifacts/` or `.codex-native/reviews/`

## Implementation Steps
1. inspect the relevant files and confirm the existing pattern
2. implement the bounded code changes
3. update or add tests
4. run verification commands
5. record the result and remaining risks

## Risks and Mitigations
- risk: scope drift
  mitigation: keep file ownership and acceptance criteria explicit
- risk: incomplete verification
  mitigation: require evidence paths in the final review

## Verification Steps
- `pnpm test`
- `pnpm build`

## Open Questions
- should this remain single-owner or become a team run?
