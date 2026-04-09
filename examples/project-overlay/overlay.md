# Overlay Example

## Project Rules

- primary test command: `pnpm test`
- build command: `pnpm build`
- deployment-sensitive areas: `src/auth`, `src/billing`

## Workflow Overrides

- prefer `plan-native --consensus` for auth, billing, and schema changes
- require verifier output in `.codex-native/reviews/` before merge
- keep architecture decisions in project ADRs, not in shared prompt files
