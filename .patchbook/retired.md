# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## Block entries in skills/why/SKILL.md

Retired at pstack 43fc4fd.

- `1dee5fd9349d` (translation; rules: model-role, model-effort). Intent: Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling. Why retired: upstream cut why to one paragraph with no spawns, MCP discovery or model roles; the block is gone and the file has no Cursor term.
- `68051d8304d7` (translation; rules: delegate, general-purpose, read-only). Intent: Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check. Why retired: upstream cut why to one paragraph with no spawns, MCP discovery or model roles; the block is gone and the file has no Cursor term.
- `e13a8a92d392` (translation; rules: verify-surface). Intent: The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder. Why retired: upstream cut why to one paragraph with no spawns, MCP discovery or model roles; the block is gone and the file has no Cursor term.
- `9aad2f123d9c` (translation; rules: delegate, model-role). Intent: Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default. Why retired: upstream cut why to one paragraph with no spawns, MCP discovery or model roles; the block is gone and the file has no Cursor term.
- `9ea9cff1882e` (translation; rules: delegate, model-role). Intent: The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged. Why retired: upstream cut why to one paragraph with no spawns, MCP discovery or model roles; the block is gone and the file has no Cursor term.

## Block entries in skills/reflect/references/tooling-reviewer.md

Retired at pstack 43fc4fd.

- `0acd819d8733` (translation; rules: paths, delegate). Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders. Why retired: upstream deleted the file; the new SKILL.md only says findings route to a skill the session used, with no folder-based definition and no Cursor term.

## Block entries in skills/reflect/references/synthesizer.md

Retired at pstack 43fc4fd.

- `859b2e1104e7` (translation; rules: create-skill). Intent: The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged. Why retired: upstream deleted the file; its criteria folded into SKILL.md in shorter form, without the create-skill route.
- `12906bd834bb` (translation; rules: create-skill). Intent: The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes. Why retired: upstream deleted the file, and the new SKILL.md has no create-skill route.

## Block entries in skills/reflect/references/judgment-reviewer.md

Retired at pstack 43fc4fd.

- `0acd819d8733` (translation; rules: paths, delegate). Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders. Why retired: upstream deleted the file; the new SKILL.md only says findings route to a skill the session used, with no folder-based definition and no Cursor term.

## Block entries in skills/reflect/references/divergent-reviewer.md

Retired at pstack 43fc4fd.

- `0acd819d8733` (translation; rules: paths, delegate). Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders. Why retired: upstream deleted the file; the new SKILL.md only says findings route to a skill the session used, with no folder-based definition and no Cursor term.

## Block entries in skills/reflect/SKILL.md

Retired at pstack 43fc4fd.

- `f52fea82398f` (translation; rules: transcripts, capabilities). Intent: The active transcript is this thread: get its ID as `parentThreadId` from `orchestrator_capabilities` instead of finding a transcript file. Keep the warning against reading other threads, which holds private chats from unrelated projects. Why retired: upstream cut reflect to one agent with no subagents and deleted the step that finds the transcript.
- `1fcdeb5e787b` (translation; rules: transcripts). Intent: Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list. Why retired: upstream deleted the block.
- `612bf39b7f1c` (translation; rules: transcripts). Intent: Replaces the transcript-file layouts and the opening-prompt match with how the thread is read: `t3_thread_read` on `parentThreadId`, and a subagent's chat on its `childThreadId`. Keeps the fallback to a tight digest. This block has no Cursor term, but without the change it describes files that no longer exist. Why retired: upstream deleted the block.
- `cb36f987c82e` (translation; rules: delegate, general-purpose, read-only). Intent: Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references. Why retired: reflect no longer has reviewers.
- `5157161f31ee` (translation; rules: model-role, model-effort). Intent: Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling. Why retired: reflect no longer spawns anything.
- `ef9be67a1261` (translation; rules: model-role). Intent: The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are. Why retired: upstream deleted the model table.
- `ec00188f9333` (translation; rules: delegate, background, transcripts). Intent: The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned. Why retired: reflect no longer has reviewers.
- `b18d28d636f2` (translation; rules: delegate, general-purpose, read-only, model-role). Intent: The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations. Why retired: reflect no longer has a synthesizer.
- `ff502e4a2467` (translation; rules: create-skill). Intent: The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule. Why retired: upstream deleted the routing list; the new text only says a skill gets its description tuned, with no create-skill.
- `bdf8364557df` (translation; rules: invoke). Intent: The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings. Why retired: upstream deleted the block; the frontmatter now says "Use when the user says reflect", with no slash.

## Block entries in skills/poteto-mode/playbooks/trace-forensics.md

Retired at pstack 43fc4fd.

- `8cbbfab0cb96` (translation; rules: model-effort). Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and every step unchanged. Why retired: upstream dropped "and fast or standard speed", so the block has no Cursor term left and defers to the poteto-mode Subagents section, whose patched text keeps the effort ceiling.

## Block entries in skills/poteto-mode/playbooks/runtime-forensics.md

Retired at pstack 43fc4fd.

- `135b89dd7690` (translation; rules: model-effort). Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and every step unchanged. Why retired: upstream dropped "and fast or standard speed", so the block has no Cursor term left and defers to the poteto-mode Subagents section, whose patched text keeps the effort ceiling.

## Block entries in skills/poteto-mode/playbooks/opening-a-pr.md

Retired at pstack 43fc4fd.

- `49969656b7a9` (translation; rules: delegate, isolation). Intent: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries. Why retired: upstream folded Worktree into one sentence that no longer mentions `Task` or parallel writers.
- `a60ae6c65955` (translation; rules: invoke). Intent: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption. Why retired: upstream deleted the paragraph about subagents that open PRs.

## Block entries in skills/poteto-mode/playbooks/multi-phase-plan.md

Retired at pstack 43fc4fd.

- `ef26c450e81f` (translation; rules: agent-brief, delegate, model-effort, store, invoke). Intent: Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash. Why retired: upstream cut the steps to five short ones; the explore-in-subagents step, the agent-store plan location, the technical-writing/unslop step and the check-plan step are gone, and the new block has no Cursor term.
- `c8af48ae5edc` (translation; rules: model-role). Intent: The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim. Why retired: upstream deleted the Verification paragraph; the short version in the new step 4 names no model.
- `badec09370bc` (translation; rules: verify-surface, team-kit). Intent: The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface. Why retired: upstream deleted the Control skill paragraph.
- `a1c6fc6a1a6a` (translation; rules: loop, pr-tool, cursor-only, team-kit, isolation, verify-surface, invoke). Intent: In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. The PR heading placeholder says 'The task' because the bare capitalized word trips the Cursor-term check (no rule covers that). Keep every heading, sub-block, box order, and the tick prompt verbatim. Rule gap: scripts/check-plan.mjs still requires the literal "/loop 1h" marker in Program checklist, so it reports a false problem until the script's marker is patched. The PR mechanics box names the deslop and no-comments skills with no slash. Why retired: upstream deleted the whole plan skeleton, including the hourly audit tick (see check-plan-hourly-tick).

## Block entries in skills/poteto-mode/playbooks/bug-fix.md

Retired at pstack 43fc4fd.

- `244bab33ef86` (translation; rules: model-effort). Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the ownership line. Why retired: upstream dropped "and fast or standard speed", so the block has no Cursor term left and defers to the poteto-mode Subagents section, whose patched text keeps the effort ceiling.

## Block entries in skills/poteto-mode/playbooks/babysit.md

Retired at pstack 43fc4fd.

- `303f48cdd024` (translation; rules: cursor-only). Intent: Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md. Why retired: upstream deleted the sentence about Cursor's built-in babysit skill and the hand-off sentence; the new block has no Cursor term.
- `e971fea959f8` (translation; rules: loop, pr-wait). Intent: drive and background run on wakes from watch_pull_request on the frontier plus a 30-minute schedule_task heartbeat (a merge ends the watch without a wake); each wake re-runs the watcher, which stays the source of the verdict. Keep rearm-after-every-push-wave, the no-second-sleep-loop rule, and unwatching before handing work back. Why retired: upstream cut babysit to six bullets; `background` mode and the `/loop` dynamic-mode step are gone, so no Cursor term remains.

## Block entries in skills/poteto-mode/SKILL.md

Retired at pstack 43fc4fd.

- `1bec9809dcd4` (translation; rules: cursor-only, loop). Intent: Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them. Why retired: upstream replaced the described playbook list with one line of names: no descriptions, no `/loop`, no cloud agent, no Cursor restart, and Orchestrate is gone.

## Block entries in skills/interrogate/SKILL.md

Retired at pstack 43fc4fd.

- `fc18e66f1474` (translation; rules: model-role). Intent: The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form. Why retired: upstream deleted the default table; adversaries now spawn through the arena skill on the `interrogate reviewers` line.
- `2df50e629aaa` (translation; rules: general-purpose, read-only, model-role). Intent: Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default. Why retired: adversaries are now arena runners that write in their own worktrees, so read-only no longer applies; the general-purpose part is carried into 396b0b06eb52.
- `6f513b774653` (translation; rules: model-role). Intent: Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part. Why retired: upstream deleted the block.
- `9cd5262f18c2` (translation; rules: model-effort). Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template. Why retired: upstream deleted the block; effort now comes from arena Phase A step 3.

## Block entries in skills/figure-it-out/SKILL.md

Retired at pstack 43fc4fd.

- `bb548e38e218` (translation; rules: model-effort). Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the rest of the bullet list unchanged. Why retired: upstream dropped "and fast or standard speed", so the block has no Cursor term left and defers to the poteto-mode Subagents section, whose patched text keeps the effort ceiling.

## Block entries in skills/architect/SKILL.md

Retired at pstack 43fc4fd.

- `bcaf34d31ad8` (translation; rules: todolist). Intent: Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase. Why retired: upstream deleted the phases.
- `67769a2b1c21` (translation; rules: model-role). Intent: Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped. Why retired: upstream deleted the block; architect now runs arena, so the `arena runners` line applies.
- `3ded7fe1302c` (translation; rules: invoke). Intent: The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off. Why retired: upstream deleted the checkpoint phase.

## reload-the-orchestrator-after

Retired at pstack 43fc4fd. Intent: reload the orchestrator after auto-compaction. The poteto-mode frontmatter PreToolUse hook recorded the coordinator's session id once; the project's settings.json SessionStart compact hook printed a reload directive and the state file for that session only. The Orchestrate playbook named the state file the coordinator kept current, and references/compact-reload.md held the settings snippet and script. Why retired: upstream deleted the Orchestrate playbook (playbooks/orchestrate.md), so there is no standing coordinator to reload, and the reload script read that playbook. The frontmatter hook is dropped from the poteto-mode frontmatter entry. If a compaction reload is still wanted for poteto-mode in general, it needs a new change with its own intent.

## Block entries for skills/poteto-mode/playbooks/orchestrate.md

Retired at pstack 43fc4fd, because upstream deleted the Orchestrate playbook. The entries were:

- (translation: delegate, resume, background, isolation, model-effort): the coordinator spawns, resumes and drains agents only through T3's task tools, and sets effort under the role line's ceiling; writers default to their own worktree.
- (translation: stop, cursor-only): the read-only liveness probe uses `task_status`; the Cursor-restart bullet became a T3 restart.
- (translation: isolation): every child runs in a worktree on this machine, so the lost-work example is a removed worktree or a dead machine, not a cloud VM.
- (policy: same-model-review): a dedicated verifier runs on its worker's model unless the user names another.
- (policy): the store list names `$CLAUDE_PROJECT_DIR/.claude/orchestrator-state.md`, part of reload-the-orchestrator-after.

## check-plan-hourly-tick

Retired at pstack 43fc4fd. Intent: the Program checklist must arm an hourly audit tick; the patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h, and the test's valid-plan fixture keeps in step. Why retired: upstream deleted check-plan.mjs and check-plan.test.ts, and the multi-phase plan skeleton no longer has an hourly audit tick or a check-plan step, so there is nothing left to patch.
