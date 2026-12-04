# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## reload-the-orchestrator-after

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook, its coordinator and its store, and routes large work to the figure-it-out skill, which keeps no live state file. The reload script pointed at `playbooks/orchestrate.md` and `.claude/orchestrator-state.md`, neither of which exists now. The `PreToolUse` hook in poteto-mode's frontmatter goes with it.

## check-plan-hourly-tick

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

Retired at upstream pstack aa9d1df: upstream deleted `scripts/check-plan.mjs` and `scripts/check-plan.test.ts`, so there is no checker left to patch.
