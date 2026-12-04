# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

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
