# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## reload-the-orchestrator-after (change)

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`playbooks/orchestrate.md`), so there is no coordinator or orchestrator state file left to reload. The frontmatter `PreToolUse` hook that recorded the coordinator's session id is removed from poteto-mode's frontmatter entry with it.

## check-plan-hourly-tick (change)

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

Retired at pstack 4d5593e: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and its test, and the Multi-phase plan playbook no longer has a Program checklist or a plan checker. Nothing is left to patch.
