# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick (change)

Retired at pstack a19705b. Intent: the Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step.

Why: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and `check-plan.test.ts` along with the Orchestrate playbook's plan checklist, and no skill runs a plan checker any more. The hourly audit that remains (autopilot-full's `/loop 1h`) is a block entry under rule `loop`.

## reload-the-orchestrator-after (change, with the poteto-mode frontmatter hook)

Retired at pstack a19705b. Intent: reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Why: upstream deleted the Orchestrate playbook and the coordinator role with it. The reload script pointed at `playbooks/orchestrate.md` and at a state file only that playbook kept, so nothing would be reloaded. The `hooks:` key is also gone from the poteto-mode frontmatter entry. To bring it back for another long-running role (autopilot-full's root, or figure-it-out), re-target the script and name a state file in that playbook.

## skills/poteto-mode/SKILL.md [1bec9809dcd4] (translation)

Intent: Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them.

Why: Upstream replaced the described playbook list with a bare comma-separated list of playbook names, so Session pickup's cloud-agent URL, Pause safely's Cursor restart and the quoted "/loop until X" are gone and the new line has nothing to translate.

## skills/poteto-mode/playbooks/orchestrate.md [25ab709f3f5f] (translation)

Intent: Coordinator spawns, resumes, and drains agents only through T3's task tools, and sets effort under the role line's ceiling. Workers and verifiers that write default to their own worktree the way upstream defaulted them to cloud, and the list of reasons to stay on this machine becomes a note that every child runs here; the 'cloud agents cannot read the local store' clause becomes 'briefs give the store's absolute path'. The verifier's different model family comes from the cross-judge pool. Preserve the three-layer roles, the never-edits-code rule, the rolling window cap, and one writer per worktree. Policy: verifiers run on their worker's model and effort (rule same-model-review).

Why: Upstream deleted playbooks/orchestrate.md (the Orchestrate playbook and its orch scripts are gone in a19705b), so the coordinator spawn, store and verifier block it translated no longer exists.

## skills/poteto-mode/playbooks/orchestrate.md [850c1a1d2385] (translation)

Intent: The read-only liveness probe uses `task_status`, which reads state without waking the agent. The Cursor-restart bullet becomes a T3 restart: no rule covers it, so it keeps upstream's recovery steps and drops the local-versus-cloud split, since every child runs on this machine and its worktree and pushed branches outlive the session. Preserve never resuming to check on an agent, the retry-by-mode table, and reattaching by PR and branch rather than agent id.

Why: Upstream deleted playbooks/orchestrate.md, so the liveness probe and restart-recovery block it translated no longer exists.

## skills/poteto-mode/playbooks/orchestrate.md [da6d7e9ea334] (translation)

Intent: Every child runs in a worktree on this machine, so the lost-work example is a worktree removed or the machine dying, not a cloud VM. Keep the rule that output is externalized the moment it lands, and the three examples of externalizing.

Why: Upstream deleted playbooks/orchestrate.md, so the externalize-output block it translated no longer exists.

## skills/poteto-mode/playbooks/orchestrate.md [a3856a70a3d4] (policy)

Intent: Policy: a dedicated verifier runs on its worker's model, not a different family, unless the user names another (rule same-model-review).

Why: Upstream deleted playbooks/orchestrate.md, so there is no dedicated Orchestrate verifier left to pin to its worker's model. same-model-review still applies elsewhere (poteto-mode's second-opinion block carries it).

## skills/poteto-mode/playbooks/orchestrate.md [46658be16fff] (policy)

Intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

Why: Upstream deleted playbooks/orchestrate.md, the coordinator chat and the state file this reload policy points at, so there is no orchestrator to reload after compaction.

## skills/poteto-mode/playbooks/multi-phase-plan.md [ef26c450e81f] (translation)

Intent: Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash.

Why: Upstream rewrote the Multi-phase plan playbook into five short steps: no explorer subagents, no agent store, no plan skeleton or check-plan.mjs, and no slash-named skills, so nothing in it needs translating.

## skills/poteto-mode/playbooks/multi-phase-plan.md [c8af48ae5edc] (translation)

Intent: The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim.

Why: Upstream dropped the plan skeleton's verification rule with its `swarm workers` model default. The new step 4 keeps the verification rule but names no model.

## skills/poteto-mode/playbooks/multi-phase-plan.md [badec09370bc] (translation)

Intent: The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface.

Why: Upstream dropped the plan skeleton's Control skill paragraph. The new step 4 says only that each live box drives the real surface, with no control-ui or control-cli.

## skills/poteto-mode/playbooks/multi-phase-plan.md [a1c6fc6a1a6a] (translation)

Intent: In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. The PR heading placeholder says 'The task' because the bare capitalized word trips the Cursor-term check (no rule covers that). Keep every heading, sub-block, box order, and the tick prompt verbatim. Rule gap: scripts/check-plan.mjs still requires the literal "/loop 1h" marker in Program checklist, so it reports a false problem until the script's marker is patched. The PR mechanics box names the deslop and no-comments skills with no slash.

Why: Upstream deleted the plan skeleton (and check-plan.mjs), so the hourly /loop tick, PR tool, deslop, cloud-VM boot recipe and other skeleton boxes it translated are gone.

## skills/poteto-mode/playbooks/babysit.md [303f48cdd024] (translation)

Intent: Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md.

Why: Upstream rewrote Babysit as a short bullet list. The opening line no longer mentions Cursor's built-in babysit skill, so there is nothing to drop.

## skills/poteto-mode/playbooks/babysit.md [e971fea959f8] (translation)

Intent: drive and background run on wakes from watch_pull_request on the frontier plus a 30-minute schedule_task heartbeat (a merge ends the watch without a wake); each wake re-runs the watcher, which stays the source of the verdict. Keep rearm-after-every-push-wave, the no-second-sleep-loop rule, and unwatching before handing work back.

Why: Upstream rewrote Babysit as a short bullet list with no `/loop` dynamic mode and no `background` mode. The wake-based `watch_pull_request` + heartbeat model and non-blocking `watch-pr --once` read now live in the new bullet-list entry `9f86390ce5ff`.

## skills/poteto-mode/playbooks/opening-a-pr.md [49969656b7a9] (translation)

Intent: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries.

Why: upstream cut the **Worktree.** paragraph down to "Work from a git worktree off trunk, and keep unrelated work out of it." It no longer mentions `Task` calls, subagents sharing a branch, the reset alternative, or the dirty and snarled recoveries, so there is nothing left to translate. The surviving sentence is in entry ec7234b3df12.

## skills/poteto-mode/playbooks/opening-a-pr.md [a60ae6c65955] (translation)

Intent: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption.

Why: upstream deleted the paragraph about a subagent that opens a PR (interrogate, deslop, no-comments, return without babysitting, the Autopilot owner exemption). Opening a PR now ends with "Opening a PR does not start a babysit." (entry 53f0e8e91cdb), and the subagent-specific text does not appear elsewhere in the new upstream.

## skills/reflect/SKILL.md [1fcdeb5e787b] (translation)

Intent: Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list.

Why: Upstream deleted the locate-the-transcript step and its `ls` command; reflect now just says to read the whole transcript, and the thread-reading instruction is carried onto that block (ecfbe482f1ce).

## skills/reflect/SKILL.md [cb36f987c82e] (translation)

Intent: Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references.

Why: Upstream removed the three-reviewer fan-out; reflect now mines the transcript itself and spawns no subagents.

## skills/reflect/SKILL.md [5157161f31ee] (translation)

Intent: Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling.

Why: Upstream removed every reviewer and synthesizer spawn and their role lines, so there is no model to pick.

## skills/reflect/SKILL.md [ef9be67a1261] (translation)

Intent: The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are.

Why: Upstream deleted the lens / role line / default model / template table along with the reviewer fan-out and the references/ prompt files.

## skills/reflect/SKILL.md [ec00188f9333] (translation)

Intent: The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned.

Why: Upstream deleted the reviewer templates (references/*.md) and the step that passed them to subagents.

## skills/reflect/SKILL.md [b18d28d636f2] (translation)

Intent: The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations.

Why: Upstream removed the synthesizer subagent; the agent now presents Accepted / Rejected / Backlog itself.

## skills/reflect/SKILL.md [ff502e4a2467] (translation)

Intent: The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule.

Why: Upstream deleted the routing list that handed edits to Cursor's skill-authoring skill; the new text only says a skill that should have fired gets its description tuned, with no skill-authoring handoff or route labels.

## skills/reflect/SKILL.md [bdf8364557df] (translation)

Intent: The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings.

Why: Upstream deleted the trigger paragraph; the frontmatter description now says only "Use when the user says reflect.", with no `/reflect` to translate.

## skills/reflect/references/divergent-reviewer.md [0acd819d8733] (translation)

Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Why: Upstream deleted the reviewer prompt files. The folded-in SKILL.md only says a finding must route to "a skill the session used", with no skill-folder paths or Task prompts to translate.

## skills/reflect/references/judgment-reviewer.md [0acd819d8733] (translation)

Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Why: Upstream deleted the reviewer prompt files. The folded-in SKILL.md only says a finding must route to "a skill the session used", with no skill-folder paths or Task prompts to translate.

## skills/reflect/references/tooling-reviewer.md [0acd819d8733] (translation)

Intent: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

Why: Upstream deleted the reviewer prompt files. The folded-in SKILL.md only says a finding must route to "a skill the session used", with no skill-folder paths or Task prompts to translate.

## skills/reflect/references/synthesizer.md [859b2e1104e7] (translation)

Intent: The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged.

Why: Upstream deleted the synthesizer prompt and its criteria list; the folded-in SKILL.md keeps the criteria in prose with no `new skill via create-skill:` route label.

## skills/reflect/references/synthesizer.md [12906bd834bb] (translation)

Intent: The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes.

Why: Upstream deleted the synthesizer prompt and its routing table; the new SKILL.md has no `create-skill` route.

## skills/why/SKILL.md [1dee5fd9349d] (translation)

Intent: Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling.

Why: Upstream cut why to one paragraph that answers from the commit and PR record itself; it spawns no subagents, so there are no role lines or models to pick.

## skills/why/SKILL.md [68051d8304d7] (translation)

Intent: Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check.

Why: Upstream removed every why spawn (investigators and synthesizer), so there is no agent mode or readonly setting to translate.

## skills/why/SKILL.md [e13a8a92d392] (translation)

Intent: The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder.

Why: Upstream removed the MCP-listing step along with the investigator fan-out.

## skills/why/SKILL.md [9aad2f123d9c] (translation)

Intent: Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default.

Why: Upstream removed the per-MCP investigator fan-out and the `why investigators` role (setup-pstack now names it a retired role).

## skills/why/SKILL.md [9ea9cff1882e] (translation)

Intent: The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged.

Why: Upstream removed the synthesizer spawn, the `why synthesizer` role, and the references/ epistemics and prompt files it was fed.

## skills/interrogate/SKILL.md [341a35d859a2] (translation)

Intent: Reviewers are delegate_task calls in one message, one per entry on the `interrogate reviewers` line of the project models file, else the defaults below. Preserve the single-message launch and the A, B labeling.

Why: Upstream rewrote interrogate to run arena's Phase A steps 3 and 4 and Phase B with adversaries, so the launch paragraph and the Reviewer A/B labels are gone. Arena's Phase B entry covers the one-message `delegate_task` fan-out, and the new Fan out entry carries the `interrogate reviewers` default.

## skills/interrogate/SKILL.md [fc18e66f1474] (translation)

Intent: The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form.

Why: Upstream deleted the default-model table. The `interrogate reviewers` default now sits in the Fan out paragraph's entry (396b0b06eb52).

## skills/interrogate/SKILL.md [2df50e629aaa] (translation)

Intent: Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default.

Why: Upstream's adversaries are no longer read-only. Each one runs repros in its own arena worktree, which arena's Phase B entry covers. The model-entry handling now comes from arena's step 3 entry.

## skills/interrogate/SKILL.md [6f513b774653] (translation)

Intent: Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part.

Why: Upstream deleted the fallback paragraph along with the reviewer table, so nothing is left to remove.

## skills/interrogate/SKILL.md [9cd5262f18c2] (translation)

Intent: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template.

Why: Upstream deleted `references/reviewer-prompt.md`, `rubric.md`, and `code-quality-review.md` and replaced the template with an inline adversary brief that has no Cursor term. The effort sentence now comes from arena's step 3, whose entry applies model-effort.

## skills/architect/SKILL.md [bcaf34d31ad8] (translation)

Intent: Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase.

Why: Upstream cut architect down to two paragraphs with no phases, and the todolist step went with them.

## skills/architect/SKILL.md [67769a2b1c21] (translation)

Intent: Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped.

Why: Upstream removed the `architect runners` role: architect now just runs the arena skill for large or contested designs, so it uses arena's runners. setup-pstack lists `architect runners` as retired.

## skills/architect/SKILL.md [3ded7fe1302c] (translation)

Intent: The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off.

Why: Upstream deleted the opt-in checkpoint paragraph when it shrank architect to two paragraphs.
