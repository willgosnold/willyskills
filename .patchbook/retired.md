# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## skills/why/SKILL.md.entries 1dee5fd9349d

intent: Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling.

Retired at pstack 4d5593e: upstream reduced why to a single paragraph with no spawns or role lines. It also deleted its references and retired the `why investigators` and `why synthesizer` roles.

## skills/why/SKILL.md.entries 68051d8304d7

intent: Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check.

Retired at pstack 4d5593e: why no longer spawns investigators or a synthesizer. The skill now just reads the commit and PR record itself.

## skills/why/SKILL.md.entries e13a8a92d392

intent: The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder.

Retired at pstack 4d5593e: the MCP-listing step went with the investigator fan-out, and nothing replaced it.

## skills/why/SKILL.md.entries 9aad2f123d9c

intent: Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default.

Retired at pstack 4d5593e: upstream removed the per-category investigators and retired the `why investigators` role.

## skills/why/SKILL.md.entries 9ea9cff1882e

intent: The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged.

Retired at pstack 4d5593e: upstream removed the synthesizer, its references (`epistemics.md`, `synthesizer-prompt.md`), and the `why synthesizer` role. None of why's entries apply any longer, so `skills/why/SKILL.md.entries` is deleted.

## skills/reflect/references/tooling-reviewer.md.entries 0acd819d8733

intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at pstack 4d5593e: Upstream deleted references/tooling-reviewer.md at pstack 4d5593e when reflect dropped its reviewer and synthesizer subagents; the .entries file is deleted with it.

## skills/reflect/references/synthesizer.md.entries 859b2e1104e7

intent: The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged.

Retired at pstack 4d5593e: Upstream deleted references/synthesizer.md at pstack 4d5593e when reflect dropped its reviewer and synthesizer subagents; the .entries file is deleted with it.

## skills/reflect/references/synthesizer.md.entries 12906bd834bb

intent: The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes.

Retired at pstack 4d5593e: Upstream deleted references/synthesizer.md at pstack 4d5593e when reflect dropped its reviewer and synthesizer subagents; the .entries file is deleted with it.

## skills/reflect/references/judgment-reviewer.md.entries 0acd819d8733

intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at pstack 4d5593e: Upstream deleted references/judgment-reviewer.md at pstack 4d5593e when reflect dropped its reviewer and synthesizer subagents; the .entries file is deleted with it.

## skills/reflect/references/divergent-reviewer.md.entries 0acd819d8733

intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at pstack 4d5593e: Upstream deleted references/divergent-reviewer.md at pstack 4d5593e when reflect dropped its reviewer and synthesizer subagents; the .entries file is deleted with it.

## skills/reflect/SKILL.md.entries 1fcdeb5e787b

intent: Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list.

Retired at pstack 4d5593e: Upstream dropped the command that lists transcript files; the skill now just says to read the whole transcript, and that block carries the thread-reading change.

## skills/reflect/SKILL.md.entries cb36f987c82e

intent: Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references.

Retired at pstack 4d5593e: Upstream removed the three-reviewer fan-out; the parent now mines the transcript itself, so nothing is spawned.

## skills/reflect/SKILL.md.entries 5157161f31ee

intent: Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling.

Retired at pstack 4d5593e: Upstream removed the reviewers and the synthesizer, and with them the role lines and model defaults (the `reflect tooling` and `reflect judgment, divergent, synthesizer` roles are retired).

## skills/reflect/SKILL.md.entries ef9be67a1261

intent: The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are.

Retired at pstack 4d5593e: Upstream deleted the lens / role / template table along with the reviewer subagents and their reference templates.

## skills/reflect/SKILL.md.entries ec00188f9333

intent: The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned.

Retired at pstack 4d5593e: Upstream deleted the step that passes reviewer templates to subagents; there are no reviewers or templates any more.

## skills/reflect/SKILL.md.entries b18d28d636f2

intent: The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations.

Retired at pstack 4d5593e: Upstream removed the synthesizer subagent and references/synthesizer.md; the parent presents Accepted / Rejected / Backlog itself.

## skills/reflect/SKILL.md.entries ff502e4a2467

intent: The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule.

Retired at pstack 4d5593e: Upstream deleted the routing list that handed edits to the skill-authoring skill; the new text only says a skill that should have fired gets its description tuned, with no hand-off.

## skills/reflect/SKILL.md.entries bdf8364557df

intent: The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings.

Retired at pstack 4d5593e: Upstream deleted the trigger sentence that named `/reflect`; the only trigger left is the frontmatter's "Use when the user says reflect", which writes no slash.

## skills/poteto-mode/playbooks/trace-forensics.md.entries e81871b8eaab

intent: Replaces picking a reasoning level with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Upstream dropped "fast or standard speed", so this block no longer has a Cursor term, but rule model-effort still applies to "pick each subagent's reasoning level", which otherwise reads as permission to raise it. Keep the pointer to the Subagents section and every step unchanged.

Retired at pstack 4d5593e: upstream's sentence now reads "Pick each subagent's reasoning level for the job, per the Subagents section", and that section's entry already makes the role line's effort a ceiling. The other playbooks keep the same sentence unpatched.

## skills/poteto-mode/playbooks/runtime-forensics.md.entries 714bc8df35ec

intent: Replaces picking a reasoning level with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Upstream dropped "fast or standard speed", so this block no longer has a Cursor term, but rule model-effort still applies to "pick each subagent's reasoning level", which otherwise reads as permission to raise it. Keep the pointer to the Subagents section and every step unchanged.

Retired at pstack 4d5593e: upstream's sentence now reads "Pick each subagent's reasoning level for the job, per the Subagents section", and that section's entry already makes the role line's effort a ceiling. The other playbooks keep the same sentence unpatched.

## skills/poteto-mode/playbooks/orchestrate.md.entries 25ab709f3f5f

intent: Coordinator spawns, resumes, and drains agents only through T3's task tools, and sets effort under the role line's ceiling. Workers and verifiers that write default to their own worktree the way upstream defaulted them to cloud, and the list of reasons to stay on this machine becomes a note that every child runs here; the 'cloud agents cannot read the local store' clause becomes 'briefs give the store's absolute path'. The verifier's different model family comes from the cross-judge pool. Preserve the three-layer roles, the never-edits-code rule, the rolling window cap, and one writer per worktree. Policy: verifiers run on their worker's model and effort (rule same-model-review).

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`skills/poteto-mode/playbooks/orchestrate.md`), so its coordinator, worker, and verifier spawning rules have no block left to patch.

## skills/poteto-mode/playbooks/orchestrate.md.entries 850c1a1d2385

intent: The read-only liveness probe uses `task_status`, which reads state without waking the agent. The Cursor-restart bullet becomes a T3 restart: no rule covers it, so it keeps upstream's recovery steps and drops the local-versus-cloud split, since every child runs on this machine and its worktree and pushed branches outlive the session. Preserve never resuming to check on an agent, the retry-by-mode table, and reattaching by PR and branch rather than agent id.

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`skills/poteto-mode/playbooks/orchestrate.md`), so its liveness probe and restart-recovery steps have no block left to patch.

## skills/poteto-mode/playbooks/orchestrate.md.entries da6d7e9ea334

intent: Every child runs in a worktree on this machine, so the lost-work example is a worktree removed or the machine dying, not a cloud VM. Keep the rule that output is externalized the moment it lands, and the three examples of externalizing.

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`skills/poteto-mode/playbooks/orchestrate.md`), so its externalize-output rule has no block left to patch.

## skills/poteto-mode/playbooks/orchestrate.md.entries a3856a70a3d4

intent: Policy: a dedicated verifier runs on its worker's model, not a different family, unless the user names another (rule same-model-review).

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`skills/poteto-mode/playbooks/orchestrate.md`). Its verifiers now run through the **swarm** skill (as in Autopilot-full step 4), whose model step carries the same-model rule for verifying workers, and poteto-mode's Subagents section says verification runs on the worker's model.

## skills/poteto-mode/playbooks/orchestrate.md.entries 46658be16fff

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at pstack 4d5593e: upstream deleted the Orchestrate playbook (`skills/poteto-mode/playbooks/orchestrate.md`), so there is no coordinator state file left to name for a reload. The change-level hook was retired as `reload-the-orchestrator-after` in retired.md, and poteto-mode's frontmatter entry already drops the hook.

## skills/poteto-mode/playbooks/opening-a-pr.md.entries 49969656b7a9

intent: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries.

Retired at pstack 4d5593e: Upstream cut the Worktree paragraph to one sentence that no longer mentions subagents or parallel `Task` calls on one branch, so there is nothing for `delegate_task` with `isolation: "worktree"` to replace.

## skills/poteto-mode/playbooks/opening-a-pr.md.entries a60ae6c65955

intent: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption.

Retired at pstack 4d5593e: Upstream deleted the paragraph on what a PR-opening subagent runs (`interrogate`, `/deslop`, `/no-comments`) and the Autopilot owner exemption. Nothing replaced it.

## skills/poteto-mode/playbooks/multi-phase-plan.md.entries ef26c450e81f

intent: Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash.

Retired at pstack 4d5593e: Upstream cut the playbook to five short steps. Explorer subagents (poteto-agent, effort pick), the plan file's home in the agent store, the technical-writing and unslop pass, and the plan checker are all gone, and the new steps name no Cursor term.

## skills/poteto-mode/playbooks/multi-phase-plan.md.entries c8af48ae5edc

intent: The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim.

Retired at pstack 4d5593e: Upstream dropped the Verification paragraph and its `swarm workers` slug. The new step 4 keeps the unit, live, and perf rule but names no model or lane count.

## skills/poteto-mode/playbooks/multi-phase-plan.md.entries badec09370bc

intent: The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface.

Retired at pstack 4d5593e: Upstream dropped the Control skill paragraph (`control-ui` / `control-cli` from cursor-team-kit). Step 4 now says only that each live box drives the real surface.

## skills/poteto-mode/playbooks/multi-phase-plan.md.entries a1c6fc6a1a6a

intent: In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. The PR heading placeholder says 'The task' because the bare capitalized word trips the Cursor-term check (no rule covers that). Keep every heading, sub-block, box order, and the tick prompt verbatim. Rule gap: scripts/check-plan.mjs still requires the literal "/loop 1h" marker in Program checklist, so it reports a false problem until the script's marker is patched. The PR mechanics box names the deslop and no-comments skills with no slash.

Retired at pstack 4d5593e: Upstream deleted the plan skeleton (with its `/loop 1h` audit tick, PR tool, `/deslop`, and cloud-VM boot recipe) along with the plan checker. Step 3 now describes the plan's sections in prose with no Cursor term.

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
