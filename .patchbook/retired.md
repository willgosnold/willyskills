# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## skills/poteto-mode/playbooks/bug-fix.md.entries f9245a2027b0

intent: Replaces picking a reasoning level with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Upstream dropped "fast or standard speed", so this block no longer has a Cursor term, but rule model-effort still applies to "pick each subagent's reasoning level", which otherwise reads as permission to raise it. Keep the pointer to the Subagents section and the ownership line.

Retired at pstack 4d5593e: upstream's sentence now reads "Pick each subagent's reasoning level for the job, per the Subagents section", and that section's entry already makes the role line's effort a ceiling. The other playbooks keep the same sentence unpatched.

## skills/poteto-mode/playbooks/babysit.md.entries 303f48cdd024

intent: Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md.

Retired at pstack 4d5593e: Upstream cut the sentence about Cursor's built-in babysit skill, and the hand-off to shipping.md with it. The new opening block names nothing Cursor-only.

## skills/poteto-mode/playbooks/babysit.md.entries e971fea959f8

intent: drive and background run on wakes from watch_pull_request on the frontier plus a 30-minute schedule_task heartbeat (a merge ends the watch without a wake); each wake re-runs the watcher, which stays the source of the verdict. Keep rearm-after-every-push-wave, the no-second-sleep-loop rule, and unwatching before handing work back.

Retired at pstack 4d5593e: Upstream rewrote Babysit as a short bullet list. It no longer names `/loop` or any wake mechanism (`drive` just loops to merge-ready) and dropped `background` mode, so the T3 wake wiring has no block to land on.

## skills/poteto-mode/SKILL.md.entries 1bec9809dcd4

intent: Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them.

Retired at pstack 4d5593e: upstream replaced the described playbook list with a bare comma-separated list of names, which no longer mentions cloud-agent URLs, a Cursor restart, `/loop until X`, or the Orchestrate playbook. It has no Cursor term, so nothing is left to patch.

## skills/interrogate/SKILL.md.entries fc18e66f1474

intent: The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form.

Retired at pstack 4d5593e: upstream deleted the reviewer default-model table. Interrogate now reads the `interrogate reviewers` line in place of arena's runner line. The new Fan out entry (396b0b06eb52) gives `{{model:interrogate reviewers}}` as the default.

## skills/interrogate/SKILL.md.entries 2df50e629aaa

intent: Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default.

Retired at pstack 4d5593e: upstream deleted the block. Adversaries are no longer read-only: they run through arena's Phase B, each in its own worktree where it keeps its repros. Arena's step 3 entry now handles entry-to-`target` mapping, and the Fan out entry (396b0b06eb52) drops upstream's `generalPurpose`.

## skills/interrogate/SKILL.md.entries 6f513b774653

intent: Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part.

Retired at pstack 4d5593e: upstream deleted the fallback paragraph itself, so no entry is needed to delete it.

## skills/interrogate/SKILL.md.entries 9cd5262f18c2

intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template.

Retired at pstack 4d5593e: upstream deleted the reviewer-template paragraph and its reference files (`references/reviewer-prompt.md`, `rubric.md`, `code-quality-review.md`). The adversary brief is now inline, and effort follows arena's step 3.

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
