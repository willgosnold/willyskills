# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick

Retired at pstack 43fc4fd. Intent: the Program checklist must arm an hourly audit tick; the patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h, and the test's valid-plan fixture keeps in step. Why retired: upstream deleted check-plan.mjs and check-plan.test.ts, and the multi-phase plan skeleton no longer has an hourly audit tick or a check-plan step, so there is nothing left to patch.
