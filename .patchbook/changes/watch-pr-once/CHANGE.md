# watch-pr-once

intent: Adds a `--once` flag to `scripts/watch-pr` so T3's wake-driven Babysit and Shipping playbooks can evaluate one full verdict pass (single, `--stack`, or `--queued-stack`, including `READY`, `BLOCKER`, `COMPLETE`, or `WAITING` + exit-5 `TIMEOUT`) and exit immediately without sleeping or polling. Wait cycles stay in `watch_pull_request` + `schedule_task` heartbeat.

edits:
- file skills/poteto-mode/scripts/watch-pr/types.ts
- file skills/poteto-mode/scripts/watch-pr/cli.ts
- file skills/poteto-mode/scripts/watch-pr/policy.ts
- file skills/poteto-mode/scripts/watch-pr/cli.test.ts
- file skills/poteto-mode/scripts/watch-pr/policy.test.ts
