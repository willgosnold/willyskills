# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick (change)

Retired at pstack a19705b. Intent: the Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step.

Why: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and `check-plan.test.ts` along with the Orchestrate playbook's plan checklist, and no skill runs a plan checker any more. The hourly audit that remains (autopilot-full's `/loop 1h`) is a block entry under rule `loop`.
