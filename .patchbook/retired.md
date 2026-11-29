# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick

Retired at upstream pstack 4d5593e: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and its test along with the Orchestrate playbook (c742dd6, 2f87c85), and nothing checks a plan's checklist anymore.

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

## reload-the-orchestrator-after

Retired at upstream pstack 4d5593e: upstream deleted the Orchestrate playbook (2f87c85) and routes program-scale work to figure-it-out, so there is no orchestrator, `playbooks/orchestrate.md` or `orchestrator-state.md` left to reload. The PreToolUse hook in poteto-mode's frontmatter that recorded the coordinator's session id goes with it.

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

## Block entries retired at upstream pstack 4d5593e

Upstream's "shorter skill texts" (2f87c85, bf0c7cd) removed the paragraphs these entries changed. Each lists its file, hash and intent.

### skills/poteto-mode/SKILL.md

Why: Upstream replaced the described playbook list with a bare list of names, which has no descriptions and no Cursor terms.

- `1bec9809dcd4`: Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them.

### skills/poteto-mode/playbooks/babysit.md

Why: Upstream cut Babysit to six rules and deleted both the sentence about Cursor's babysit skill and the hand-off to shipping.md.

- `303f48cdd024`: Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md.

### skills/poteto-mode/playbooks/orchestrate.md

Why: Upstream deleted the Orchestrate playbook (2f87c85). The coordinator layers, retry table and restart recovery are gone; the externalize-output rule survives only in autopilot-full, whose entry carries it, and same-model-review still applies through the guide.

- `25ab709f3f5f`: Coordinator spawns, resumes, and drains agents only through T3's task tools, and sets effort under the role line's ceiling. Workers and verifiers that write default to their own worktree the way upstream defaulted them to cloud, and the list of reasons to stay on this machine becomes a note that every child runs here; the 'cloud agents cannot read the local store' clause becomes 'briefs give the store's absolute path'. The verifier's different model family comes from the cross-judge pool. Preserve the three-layer roles, the never-edits-code rule, the rolling window cap, and one writer per worktree. Policy: verifiers run on their worker's model and effort (rule same-model-review).
- `850c1a1d2385`: The read-only liveness probe uses `task_status`, which reads state without waking the agent. The Cursor-restart bullet becomes a T3 restart: no rule covers it, so it keeps upstream's recovery steps and drops the local-versus-cloud split, since every child runs on this machine and its worktree and pushed branches outlive the session. Preserve never resuming to check on an agent, the retry-by-mode table, and reattaching by PR and branch rather than agent id.
- `da6d7e9ea334`: Every child runs in a worktree on this machine, so the lost-work example is a worktree removed or the machine dying, not a cloud VM. Keep the rule that output is externalized the moment it lands, and the three examples of externalizing.
- `a3856a70a3d4`: Policy: a dedicated verifier runs on its worker's model, not a different family, unless the user names another (rule same-model-review).
- `46658be16fff`: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script. (Retired with the reload-the-orchestrator-after change above.)

### skills/poteto-mode/playbooks/multi-phase-plan.md

Why: Upstream cut Multi-phase plan to five plain steps with no Cursor terms: the explorer step, the Verification and Control skill paragraphs, the plan skeleton and the check-plan.mjs step are gone.

- `ef26c450e81f`: Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash.
- `c8af48ae5edc`: The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim.
- `badec09370bc`: The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface.
- `a1c6fc6a1a6a`: In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. The PR heading placeholder says 'The task' because the bare capitalized word trips the Cursor-term check (no rule covers that). Keep every heading, sub-block, box order, and the tick prompt verbatim. Rule gap: scripts/check-plan.mjs still requires the literal "/loop 1h" marker in Program checklist, so it reports a false problem until the script's marker is patched. The PR mechanics box names the deslop and no-comments skills with no slash.

### skills/poteto-mode/playbooks/opening-a-pr.md

Why: Upstream cut Opening a PR to three paragraphs; the Worktree paragraph and the interrogate/no-comments subagent paragraph are gone. (9a4d7f564f09's deslop part lives on in ec7234b3df12.)

- `49969656b7a9`: Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries.
- `a60ae6c65955`: The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption.

### skills/reflect/SKILL.md

Why: Upstream made reflect one short file with no subagents: no transcript listing, reviewers, synthesizer, model table, templates, routing labels or /reflect mention. The transcript-reading intent moved to ecfbe482f1ce.

- `1fcdeb5e787b`: Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list.
- `cb36f987c82e`: Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references.
- `5157161f31ee`: Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling.
- `ef9be67a1261`: The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are.
- `ec00188f9333`: The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned.
- `b18d28d636f2`: The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations.
- `ff502e4a2467`: The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule.
- `bdf8364557df`: The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings.

### skills/reflect/references/divergent-reviewer.md

Why: Upstream deleted the file; reflect no longer names skill folders.

- `0acd819d8733`: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

### skills/reflect/references/judgment-reviewer.md

Why: Upstream deleted the file; reflect no longer names skill folders.

- `0acd819d8733`: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

### skills/reflect/references/tooling-reviewer.md

Why: Upstream deleted the file; reflect no longer names skill folders.

- `0acd819d8733`: A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

### skills/reflect/references/synthesizer.md

Why: Upstream deleted the file and folded its criteria into reflect's SKILL.md without a create-skill route label.

- `859b2e1104e7`: The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged.
- `12906bd834bb`: The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes.

### skills/why/SKILL.md

Why: Upstream cut why to one short paragraph that names no source and spawns no subagents, so there are no model lines, MCP map, investigators or synthesizer left.

- `1dee5fd9349d`: Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling.
- `68051d8304d7`: Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check.
- `e13a8a92d392`: The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder.
- `9aad2f123d9c`: Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default.
- `9ea9cff1882e`: The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged.

### skills/architect/SKILL.md

Why: Upstream cut architect to two paragraphs that hand a contested design to the arena skill: no phases, todolist, runner line or checkpoint. `architect runners` is retired; arena uses `arena runners`.

- `bcaf34d31ad8`: Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase.
- `67769a2b1c21`: Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped.
- `3ded7fe1302c`: The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off.

### skills/interrogate/SKILL.md

Why: Upstream replaced interrogate's reviewer table, labels, fallbacks and reference template with arena's Phase A and B. The role-line part moved to 396b0b06eb52; arena's entries carry the rest.

- `341a35d859a2`: Reviewers are delegate_task calls in one message, one per entry on the `interrogate reviewers` line of the project models file, else the defaults below. Preserve the single-message launch and the A, B labeling.
- `fc18e66f1474`: The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form.
- `2df50e629aaa`: Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default.
- `6f513b774653`: Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part.
- `9cd5262f18c2`: Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template.
