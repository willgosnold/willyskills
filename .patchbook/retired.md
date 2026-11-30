# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## skills/figure-it-out/SKILL.md.entries bb548e38e218

intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the rest of the bullet list unchanged.

Retired at pstack 4d5593e: upstream dropped "and fast or standard speed", so the bullet now says only "Pick each subagent's reasoning level for the job, per the Subagents section of the **poteto-mode** skill" and has no Cursor term. The T3 version of that Subagents section already makes the role line's effort a ceiling, so the pointer carries the rule unchanged.

## skills/architect/SKILL.md.entries bcaf34d31ad8

intent: Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase.

Retired at pstack 4d5593e: upstream cut architect to two paragraphs with no phases, so the "Open a todolist with one entry per phase" line is gone and nothing replaced it.

## skills/architect/SKILL.md.entries 67769a2b1c21

intent: Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped.

Retired at pstack 4d5593e: upstream retired the `architect runners` role. Architect now sketches alone, or for a large or contested design runs the **arena** skill, which reads the `arena runners` line through its own entry.

## skills/architect/SKILL.md.entries 3ded7fe1302c

intent: The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off.

Retired at pstack 4d5593e: upstream dropped the opt-in checkpoint along with the rest of architect's phases. No block quotes `/architect` now.

## reload-the-orchestrator-after (change)

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`playbooks/orchestrate.md`), so there is no coordinator or orchestrator state file left to reload. The frontmatter `PreToolUse` hook that recorded the coordinator's session id is removed from poteto-mode's frontmatter entry with it.

## check-plan-hourly-tick (change)

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

Retired at pstack 4d5593e: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and its test, and the Multi-phase plan playbook no longer has a Program checklist or a plan checker. Nothing is left to patch.
