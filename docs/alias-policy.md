# Alias Policy

## Purpose

Define the public alias surface for the skills that exist today.

## Canonical Names

Canonical skill names keep the `-native` suffix:
- `plan-native`
- `ralplan-native`
- `deep-interview-native`
- `ralph-native`
- `team-native`

## Public Aliases

These are the user-facing names that should be treated as the public surface:

| Public Alias | Canonical Skill | Status |
| --- | --- | --- |
| `plan` | `plan-native` | available |
| `ralplan` | `ralplan-native` | available |
| `deep-interview` | `deep-interview-native` | available |
| `ralph` | `ralph-native` | available |
| `team` | `team-native` | experimental |

## Not Yet Available

Do not advertise aliases for skills that do not exist yet.

- `deepsearch`
- `trace`
- `ultraqa`

`team` exists, but it should be presented as experimental until the automation/runtime story is stronger.

## Rules

- canonical names remain the file and implementation names
- public aliases are for docs and user-facing guidance
- unimplemented surfaces stay out of the public alias list until the corresponding skill exists
- if a future skill is added, update this file first

## Usage Guidance

When writing docs or onboarding material:
- use public aliases in prose when speaking to users
- use canonical names in file paths, skill manifests, and cross-references
- do not mix the two in the same table unless the mapping is explicit
