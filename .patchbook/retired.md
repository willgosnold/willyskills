# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick (change)

Retired at pstack a19705b. Intent: the Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step.

Why: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and `check-plan.test.ts` along with the Orchestrate playbook's plan checklist, and no skill runs a plan checker any more. The hourly audit that remains (autopilot-full's `/loop 1h`) is a block entry under rule `loop`.

## reload-the-orchestrator-after (change, with the poteto-mode frontmatter hook)

Retired at pstack a19705b. Intent: reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Why: upstream deleted the Orchestrate playbook and the coordinator role with it. The reload script pointed at `playbooks/orchestrate.md` and at a state file only that playbook kept, so nothing would be reloaded. The `hooks:` key is also gone from the poteto-mode frontmatter entry. To bring it back for another long-running role (autopilot-full's root, or figure-it-out), re-target the script and name a state file in that playbook.
