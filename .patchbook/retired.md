# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## skills/poteto-mode/playbooks/orchestrate.md [25ab709f3f5f]

kind: translation
intent: Coordinator spawns, resumes, and drains agents only through T3's task tools, and sets effort under the role line's ceiling. Workers and verifiers that write default to their own worktree the way upstream defaulted them to cloud, and the list of reasons to stay on this machine becomes a note that every child runs here; the 'cloud agents cannot read the local store' clause becomes 'briefs give the store's absolute path'. The verifier's different model family comes from the cross-judge pool. Preserve the three-layer roles, the never-edits-code rule, the rolling window cap, and one writer per worktree. Policy: verifiers run on their worker's model and effort (rule same-model-review).

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook.

## skills/poteto-mode/playbooks/orchestrate.md [850c1a1d2385]

kind: translation
intent: The read-only liveness probe uses `task_status`, which reads state without waking the agent. The Cursor-restart bullet becomes a T3 restart: no rule covers it, so it keeps upstream's recovery steps and drops the local-versus-cloud split, since every child runs on this machine and its worktree and pushed branches outlive the session. Preserve never resuming to check on an agent, the retry-by-mode table, and reattaching by PR and branch rather than agent id.

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook.

## skills/poteto-mode/playbooks/orchestrate.md [da6d7e9ea334]

kind: translation
intent: Every child runs in a worktree on this machine, so the lost-work example is a worktree removed or the machine dying, not a cloud VM. Keep the rule that output is externalized the moment it lands, and the three examples of externalizing.

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook.

## skills/poteto-mode/playbooks/orchestrate.md [a3856a70a3d4]

kind: policy
intent: Policy: a dedicated verifier runs on its worker's model, not a different family, unless the user names another (rule same-model-review).

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook.

## skills/poteto-mode/playbooks/orchestrate.md [46658be16fff]

kind: policy
intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook; goes with reload-the-orchestrator-after.

## skills/poteto-mode/SKILL.md [1bec9809dcd4]

kind: translation
intent: Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them.

Retired at upstream pstack aa9d1df: upstream folded the playbook descriptions into one list of names with no Cursor terms.

## skills/interrogate/SKILL.md [fc18e66f1474]

kind: translation
intent: The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form.

Retired at upstream pstack aa9d1df: upstream removed the default reviewer table; the default now sits in the fan-out block.

## skills/interrogate/SKILL.md [2df50e629aaa]

kind: translation
intent: Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default.

Retired at upstream pstack aa9d1df: reviewers are now arena runners in worktrees, not read-only children.

## skills/interrogate/SKILL.md [6f513b774653]

kind: translation
intent: Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part.

Retired at upstream pstack aa9d1df: upstream removed the rejected-slug fallback block.

## skills/interrogate/SKILL.md [9cd5262f18c2]

kind: translation
intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template.

Retired at upstream pstack aa9d1df: upstream deleted the reviewer template files.

## skills/architect/SKILL.md [bcaf34d31ad8]

kind: translation
intent: Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase.

Retired at upstream pstack aa9d1df: upstream cut architect to one paragraph with no phases.

## skills/architect/SKILL.md [67769a2b1c21]

kind: translation
intent: Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped.

Retired at upstream pstack aa9d1df: upstream retired the architect runners role; architect now runs arena.

## skills/architect/SKILL.md [3ded7fe1302c]

kind: translation
intent: The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off.

Retired at upstream pstack aa9d1df: upstream removed the opt-in checkpoint.

## skills/reflect/references/synthesizer.md [859b2e1104e7]

kind: translation
intent: The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged.

Retired at upstream pstack aa9d1df: upstream deleted this file; reflect no longer uses subagent briefs.

## skills/reflect/references/synthesizer.md [12906bd834bb]

kind: translation
intent: The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes.

Retired at upstream pstack aa9d1df: upstream deleted this file; reflect no longer uses subagent briefs.

## skills/reflect/references/tooling-reviewer.md [0acd819d8733]

kind: translation
intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at upstream pstack aa9d1df: upstream deleted this file; reflect no longer uses subagent briefs.

## skills/reflect/references/judgment-reviewer.md [0acd819d8733]

kind: translation
intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at upstream pstack aa9d1df: upstream deleted this file; reflect no longer uses subagent briefs.

## skills/reflect/references/divergent-reviewer.md [0acd819d8733]

kind: translation
intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Retired at upstream pstack aa9d1df: upstream deleted this file; reflect no longer uses subagent briefs.

## skills/reflect/SKILL.md [f52fea82398f]

kind: translation
intent: The active transcript is this thread: get its ID as `parentThreadId` from `orchestrator_capabilities` instead of finding a transcript file. Keep the warning against reading other threads, which holds private chats from unrelated projects.

Retired at upstream pstack aa9d1df: the block is gone; reading this thread is carried by entry ecfbe482f1ce.

## skills/reflect/SKILL.md [1fcdeb5e787b]

kind: translation
intent: Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list.

Retired at upstream pstack aa9d1df: upstream removed the command that lists transcript files.

## skills/reflect/SKILL.md [612bf39b7f1c]

kind: translation
intent: Replaces the transcript-file layouts and the opening-prompt match with how the thread is read: `t3_thread_read` on `parentThreadId`, and a subagent's chat on its `childThreadId`. Keeps the fallback to a tight digest. This block has no Cursor term, but without the change it describes files that no longer exist.

Retired at upstream pstack aa9d1df: upstream removed the transcript layout text; how to read it is carried by entry ecfbe482f1ce.

## skills/reflect/SKILL.md [cb36f987c82e]

kind: translation
intent: Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references.

Retired at upstream pstack aa9d1df: upstream removed the three reviewers; reflect is now one pass.

## skills/reflect/SKILL.md [5157161f31ee]

kind: translation
intent: Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling.

Retired at upstream pstack aa9d1df: upstream reflect spawns nothing.

## skills/reflect/SKILL.md [ef9be67a1261]

kind: translation
intent: The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are.

Retired at upstream pstack aa9d1df: upstream removed the reviewer table.

## skills/reflect/SKILL.md [ec00188f9333]

kind: translation
intent: The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned.

Retired at upstream pstack aa9d1df: upstream removed the reviewer templates.

## skills/reflect/SKILL.md [b18d28d636f2]

kind: translation
intent: The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations.

Retired at upstream pstack aa9d1df: upstream retired the synthesizer and its role.

## skills/reflect/SKILL.md [ff502e4a2467]

kind: translation
intent: The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule.

Retired at upstream pstack aa9d1df: upstream removed the routing list; it now only says to tune the description.

## skills/reflect/SKILL.md [bdf8364557df]

kind: translation
intent: The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings.

Retired at upstream pstack aa9d1df: upstream removed the trigger paragraph.

## skills/why/SKILL.md [1dee5fd9349d]

kind: translation
intent: Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling.

Retired at upstream pstack aa9d1df: upstream why is one paragraph with no spawns.

## skills/why/SKILL.md [68051d8304d7]

kind: translation
intent: Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check.

Retired at upstream pstack aa9d1df: upstream why has no spawns or MCP investigators.

## skills/why/SKILL.md [e13a8a92d392]

kind: translation
intent: The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder.

Retired at upstream pstack aa9d1df: upstream removed the step that lists MCP servers.

## skills/why/SKILL.md [9aad2f123d9c]

kind: translation
intent: Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default.

Retired at upstream pstack aa9d1df: upstream retired the investigators and the why investigators role.

## skills/why/SKILL.md [9ea9cff1882e]

kind: translation
intent: The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged.

Retired at upstream pstack aa9d1df: upstream retired the synthesizer and the why synthesizer role.

## skills/poteto-mode/playbooks/opening-a-pr.md [49969656b7a9]

kind: translation
intent: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries.

Retired at upstream pstack aa9d1df: upstream cut the Worktree paragraph; its successor says only "work from a worktree off trunk", with no parallel-writer text to translate.

## skills/poteto-mode/playbooks/opening-a-pr.md [a60ae6c65955]

kind: translation
intent: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption.

Retired at upstream pstack aa9d1df: upstream deleted the paragraph about a subagent that opens a PR, with no successor.

## skills/poteto-mode/playbooks/opening-a-pr.md [9a4d7f564f09]

kind: translation
intent: `/deslop` loses its plugin name and runs only if installed. Preserves the order (deslop before commit, no-comments before review) and the technical-writing and unslop requirements. The deslop, no-comments, technical-writing, and unslop skills are named with no slash.

Retired at upstream pstack aa9d1df: upstream dropped the no-comments, technical-writing and unslop requirements from this file; the deslop part is carried by entry ec7234b3df12.

## skills/poteto-mode/playbooks/multi-phase-plan.md [ef26c450e81f]

kind: translation
intent: Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash.

Retired at upstream pstack aa9d1df: upstream removed the explore-in-subagents step, the store path, the check-plan step and the Orchestrate pointer.

## skills/poteto-mode/playbooks/multi-phase-plan.md [c8af48ae5edc]

kind: translation
intent: The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim.

Retired at upstream pstack aa9d1df: upstream removed the Verification block; the new step 4 names no model.

## skills/poteto-mode/playbooks/multi-phase-plan.md [badec09370bc]

kind: translation
intent: The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface.

Retired at upstream pstack aa9d1df: upstream removed the Control skill block.

## skills/poteto-mode/playbooks/multi-phase-plan.md [a1c6fc6a1a6a]

kind: translation
intent: In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. The PR heading placeholder says 'The task' because the bare capitalized word trips the Cursor-term check (no rule covers that). Keep every heading, sub-block, box order, and the tick prompt verbatim. Rule gap: scripts/check-plan.mjs still requires the literal "/loop 1h" marker in Program checklist, so it reports a false problem until the script's marker is patched. The PR mechanics box names the deslop and no-comments skills with no slash.

Retired at upstream pstack aa9d1df: upstream removed the whole plan skeleton, and check-plan.mjs is deleted.

## skills/poteto-mode/playbooks/babysit.md [303f48cdd024]

kind: translation
intent: Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md.

Retired at upstream pstack aa9d1df: upstream deleted the sentence about Cursor's built-in babysit skill and the hand-off, so the opening block has no Cursor term.

## skills/poteto-mode/playbooks/babysit.md [e971fea959f8]

kind: translation
intent: drive and background run on wakes from watch_pull_request on the frontier plus a 30-minute schedule_task heartbeat (a merge ends the watch without a wake); each wake re-runs the watcher, which stays the source of the verdict. Keep rearm-after-every-push-wave, the no-second-sleep-loop rule, and unwatching before handing work back.

Retired at upstream pstack aa9d1df: upstream rewrote the steps as bullets; the background mode and the /loop wake instruction are gone, and nothing left needs translating.

## reload-the-orchestrator-after

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Retired at upstream pstack aa9d1df: upstream deleted the Orchestrate playbook, its coordinator and its store, and routes large work to the figure-it-out skill, which keeps no live state file. The reload script pointed at `playbooks/orchestrate.md` and `.claude/orchestrator-state.md`, neither of which exists now. The `PreToolUse` hook in poteto-mode's frontmatter goes with it.

## check-plan-hourly-tick

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

Retired at upstream pstack aa9d1df: upstream deleted `scripts/check-plan.mjs` and `scripts/check-plan.test.ts`, so there is no checker left to patch.
