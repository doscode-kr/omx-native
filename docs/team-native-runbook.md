# team-native Runbook

## Purpose

This runbook turns the `team-native` spec into an operator checklist for the current draft workflow.

## Reality Check

`team-native` is manual-first today.

- the leader writes manifests and lane files directly
- workers are dispatched intentionally, not by hidden runtime automation
- file state is the coordination layer

## Start Checklist

1. confirm plan path
2. confirm context snapshot path
3. choose 2-4 lanes
4. assign explicit ownership paths
5. write `manifest.json`
6. write lane manifests
7. start workers

## During Run

1. watch lane reports
2. update `events.log`
3. merge only terminal lane outputs
4. keep verification lane active until the end

## Close Checklist

1. all required lanes terminal
2. verification report present
3. final verifier or architect verdict recorded
4. manifest marked `complete`

## Escalate Back To Planning When

- lane ownership cannot be separated cleanly
- acceptance criteria are too vague to verify
- the plan changes enough that lane decomposition is no longer valid
