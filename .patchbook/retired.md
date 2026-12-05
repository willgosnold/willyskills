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

Why: Upstream rewrote Babysit as a short bullet list with no `/loop` dynamic mode and no `background` mode. `drive` now loops through the watch-pr watcher alone, so there is no loop command to translate. The new text has no Cursor term.

## skills/poteto-mode/playbooks/opening-a-pr.md [49969656b7a9] (translation)

Intent: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries.

Why: upstream cut the **Worktree.** paragraph down to "Work from a git worktree off trunk, and keep unrelated work out of it." It no longer mentions `Task` calls, subagents sharing a branch, the reset alternative, or the dirty and snarled recoveries, so there is nothing left to translate. The surviving sentence is in entry ec7234b3df12.

## skills/poteto-mode/playbooks/opening-a-pr.md [a60ae6c65955] (translation)

Intent: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption.

Why: upstream deleted the paragraph about a subagent that opens a PR (interrogate, deslop, no-comments, return without babysitting, the Autopilot owner exemption). Opening a PR now ends with "Opening a PR does not start a babysit." (entry 53f0e8e91cdb), and the subagent-specific text does not appear elsewhere in the new upstream.
