# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

## check-plan-hourly-tick

Retired at upstream pstack 398a438: upstream deleted `skills/poteto-mode/scripts/check-plan.mjs` and its test, since the shorter multi-phase plan playbook never runs it.

intent: The Program checklist must arm an hourly audit tick. The patched plan skeleton arms it with schedule_task and everyMs: 3600000, so check-plan.mjs looks for that instead of /loop 1h. The test's valid-plan fixture keeps in step, in a code span as in a real plan, because the checker rejects a mid-sentence colon in prose.

edits:
- file skills/poteto-mode/scripts/check-plan.mjs
- file skills/poteto-mode/scripts/check-plan.test.ts

## Block entries for skills/poteto-mode/playbooks/orchestrate.md

Retired at upstream pstack 398a438: upstream deleted the Orchestrate playbook (program-scale work now routes to the figure-it-out skill).

- `25ab709f3f5f` (translation): Coordinator spawns, resumes, and drains agents only through T3's task tools, and sets effort under the role line's ceiling. Workers and verifiers that write default to their own worktree the way upstream defaulted them to cloud, and the list of reasons to stay on this machine becomes a note that every child runs here; the 'cloud agents cannot read the local store' clause becomes 'briefs give the store's absolute path'. The verifier's different model family comes from the cross-judge pool. Preserve the three-layer roles, the never-edits-code rule, the rolling window cap, and one writer per worktree. Policy: verifiers run on their worker's model and effort (rule same-model-review).
- `850c1a1d2385` (translation): The read-only liveness probe uses `task_status`, which reads state without waking the agent. The Cursor-restart bullet becomes a T3 restart: no rule covers it, so it keeps upstream's recovery steps and drops the local-versus-cloud split, since every child runs on this machine and its worktree and pushed branches outlive the session. Preserve never resuming to check on an agent, the retry-by-mode table, and reattaching by PR and branch rather than agent id.
- `da6d7e9ea334` (translation): Every child runs in a worktree on this machine, so the lost-work example is a worktree removed or the machine dying, not a cloud VM. Keep the rule that output is externalized the moment it lands, and the three examples of externalizing.
- `a3856a70a3d4` (policy): Policy: a dedicated verifier runs on its worker's model, not a different family, unless the user names another (rule same-model-review).
- `46658be16fff` (policy): Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

## Block entries for skills/reflect/references/divergent-reviewer.md

Retired at upstream pstack 398a438: upstream made reflect one short file with no subagents and deleted its reviewer and synthesizer references.

- `0acd819d8733` (translation): A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

## Block entries for skills/reflect/references/judgment-reviewer.md

Retired at upstream pstack 398a438: as above.

- `0acd819d8733` (translation): A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

## Block entries for skills/reflect/references/synthesizer.md

Retired at upstream pstack 398a438: as above.

- `859b2e1104e7` (translation): The new-skill route label becomes `new skill via skill-creator:`, matching reflect's SKILL.md. Keep every criterion unchanged.
- `12906bd834bb` (translation): The new-skill row drafts via `skill-creator` and routes as `new skill via skill-creator: <kebab-name>`, matching reflect's SKILL.md. Keep the three row shapes.

## Block entries for skills/reflect/references/tooling-reviewer.md

Retired at upstream pstack 398a438: as above.

- `0acd819d8733` (translation): A skill counts as used when the transcript shows it read from a skill folder, loaded with `Skill` (how Claude Code opens a skill), or named in a `delegate_task` brief. The paths rule gives only the project folders; the user-level folders (`~/.agents/skills/`, `~/.claude/skills/`, `~/.claude/plugins/`, `~/.codex/skills/`) are the closest match for Cursor's user and plugin folders.

## Block entries for skills/architect/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/architect/SKILL.md `bcaf34d31ad8` (translation): Opens the visible phase list in T3's terms (update_plan in Codex, the reply in Claude Code) and keeps it current. Preserve that it opens before starting, with one entry per phase. Retired because: upstream cut architect to a short single file with no phase list.
- skills/architect/SKILL.md `67769a2b1c21` (translation): Architect's runners come from the `architect runners` line in the project models file, else willyskills's default, replacing the arena runners line; entries apply as in arena's Phase A. The rejected-entry fallback is dropped. Retired because: upstream retired the `architect runners` role; a large design now runs the arena skill.
- skills/architect/SKILL.md `3ded7fe1302c` (translation): The quoted opt-in phrase is what the user types, so it gives both forms. Preserve that the checkpoint is opt-in and pauses for sign-off. Retired because: upstream removed the opt-in checkpoint.

## Block entries for skills/figure-it-out/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/figure-it-out/SKILL.md `bb548e38e218` (translation): Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the rest of the bullet list unchanged. Retired because: upstream dropped "and fast or standard speed"; the remaining sentence defers to poteto-mode's Subagents section, which carries the effort ceiling, as the eval playbook entry leaves it.

## Block entries for skills/interrogate/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/interrogate/SKILL.md `fc18e66f1474` (translation): The default table comes from willyskills's `interrogate reviewers` role. The placeholder expands to a list, so one row covers all reviewers in order. Preserve the table form. Retired because: upstream removed the reviewer default table; adversaries now take arena's runner step with the `interrogate reviewers` default.
- skills/interrogate/SKILL.md `2df50e629aaa` (translation): Each reviewer is a read-only child sharing the checkout, with `target` from its entry per the model-entry snippet (inherit-parent omits target). Preserve configured-entry-else-default. Retired because: upstream removed the per-reviewer spawn settings; adversaries now run through arena's Phase B and write repros in their own worktrees, so they are not read-only.
- skills/interrogate/SKILL.md `6f513b774653` (translation): Deleted: the whole block is the rejected-slug and family-prefix fallback, which model-role drops (orchestrator_capabilities lists what exists). If upstream adds non-fallback guidance here, keep that part. Retired because: upstream removed the rejected-slug fallback paragraph.
- skills/interrogate/SKILL.md `9cd5262f18c2` (translation): Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the shared reviewer template. Retired because: upstream removed the reviewer-template paragraph; the effort pointer now comes from arena's Phase A step 3.

## Block entries for skills/poteto-mode/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/SKILL.md `1bec9809dcd4` (translation): Drops the cloud-agent URL from Session pickup's sources and the Cursor restart from Pause safely's triggers, and rewrites the quoted user phrase "/loop until X" as "keep going until X". Every playbook name and description otherwise stays verbatim, since routing matches on them. Retired because: upstream replaced the described playbook list with a bare list of playbook names, so the cloud-agent URL, the Cursor restart, "/loop until X", and the Orchestrate entry are gone.

## Block entries for skills/poteto-mode/playbooks/babysit.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/babysit.md `303f48cdd024` (translation): Dropped the sentence about not routing to Cursor's built-in babysit skill; T3 has none. Keep the opening claim and the hand-off to playbooks/shipping.md. Retired because: upstream rewrote Babysit as a short bullet list and no longer mentions Cursor's built-in babysit skill.
- skills/poteto-mode/playbooks/babysit.md `e971fea959f8` (translation): drive and background run on wakes from watch_pull_request on the frontier plus a 30-minute schedule_task heartbeat (a merge ends the watch without a wake); each wake re-runs the watcher, which stays the source of the verdict. Keep rearm-after-every-push-wave, the no-second-sleep-loop rule, and unwatching before handing work back. Retired because: upstream dropped the `/loop` dynamic-mode wake and the `background` mode, so status comes only from the watch-pr watcher and no Cursor wake mechanism is left to translate.

## Block entries for skills/poteto-mode/playbooks/bug-fix.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/bug-fix.md `244bab33ef86` (translation): Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and the ownership line. Retired because: upstream 398a438 dropped "and fast or standard speed", so the ownership paragraph has no Cursor term left, and its effort sentence defers to the Subagents section of the poteto-mode skill, which carries the effort ceiling; the pointer stays as upstream wrote it.

## Block entries for skills/poteto-mode/playbooks/multi-phase-plan.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/multi-phase-plan.md `ef26c450e81f` (translation): Explorers are delegate_task children whose brief opens with the poteto-agent read line (absolute paths resolved from this skill's folder), and the effort pick becomes a ceiling taken from the role line, never raised; the plan file's default home is the shared pstack state folder. Keep the explicit model per the Subagents section, the file-pointer return contract, and every other step as written. Step 5 names the technical-writing and unslop skills with no slash. Retired because: upstream cut the playbook to five steps with no explorer subagents, no agent-store path, and no /technical-writing or /unslop step.
- skills/poteto-mode/playbooks/multi-phase-plan.md `c8af48ae5edc` (translation): The live lanes' model comes from the swarm workers role line in the project models file, else the willyskills default, with no hard-coded slug. Everything else in the verification rule stays verbatim. Retired because: upstream deleted the Verification section and no longer names a lane model.
- skills/poteto-mode/playbooks/multi-phase-plan.md `badec09370bc` (translation): The control skill is the project's own verification skill when it has one, else T3's preview tools for browser, Electron, and web UIs and the shell for CLIs and TUIs. Keep the per-surface pick, native mobile, two-surface lanes, and the Appendix C risk for an uncontrolled surface. Retired because: upstream deleted the Control skill section.
- skills/poteto-mode/playbooks/multi-phase-plan.md `a1c6fc6a1a6a` (translation): In the plan skeleton: the hourly audit tick is an interval schedule_task (reported nextRunAt, deleted at close); PRs open through origin or gh and are linked with link_pull_request; /deslop is conditional on being installed; live lanes run in their own worktree on this machine and drive the project verification skill, preview tools, or the shell, not a cloud VM. Retired because: upstream deleted the plan skeleton; the plan file is now described in one step with no Cursor terms.

## Block entries for skills/poteto-mode/playbooks/opening-a-pr.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/opening-a-pr.md `49969656b7a9` (translation): Parallel writers on one branch are `delegate_task` calls with `isolation: "worktree"`, which copies only committed work. Preserves the worktree-off-main rule, the reset alternative, and the dirty and snarled worktree recoveries. Retired because: upstream's new worktree sentence no longer mentions parallel `Task` calls on one branch or the recoveries, so nothing is left to translate.
- skills/poteto-mode/playbooks/opening-a-pr.md `a60ae6c65955` (translation): The subagent runs the interrogate, deslop, and no-comments skills, named with no slash. Preserve the no-babysitting default and the Autopilot owner exemption. Retired because: upstream deleted the paragraph about a subagent that opens a PR.

## Block entries for skills/poteto-mode/playbooks/runtime-forensics.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/runtime-forensics.md `135b89dd7690` (translation): Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and every step unchanged. Retired because: upstream 398a438 dropped "and fast or standard speed", so the step list has no Cursor term left, and its effort sentence defers to the Subagents section of the poteto-mode skill, which carries the effort ceiling; the pointer stays as upstream wrote it.

## Block entries for skills/poteto-mode/playbooks/trace-forensics.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/poteto-mode/playbooks/trace-forensics.md `8cbbfab0cb96` (translation): Replaces picking a reasoning level and fast or standard speed with the effort ceiling from the role's models-file line: lower it for routine work, never raise it. Keep the pointer to the Subagents section and every step unchanged. Retired because: upstream 398a438 dropped "and fast or standard speed", so the step list has no Cursor term left, and its effort sentence defers to the Subagents section of the poteto-mode skill, which carries the effort ceiling; the pointer stays as upstream wrote it.

## Block entries for skills/reflect/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/reflect/SKILL.md `1fcdeb5e787b` (translation): Deletes the command that lists transcript files. The thread ID from the step above names the transcript directly, so there is nothing to list. Retired because: upstream removed the transcript-file search; the new transcript entry reads this thread directly.
- skills/reflect/SKILL.md `cb36f987c82e` (translation): Three reviewers spawn together as three `delegate_task` calls in one message, each with its whole brief and its own `clientRequestId`. Drops the agent type and the `readonly: false` setting (the default), and keeps the reason: reviewers need MCP access to the context the transcript references. Retired because: upstream reflect spawns no reviewers.
- skills/reflect/SKILL.md `5157161f31ee` (translation): Each reviewer and the synthesizer take their model from their role line in the project models file, else the default in the table, applied as the model-entry snippet says. Drops the rejected-slug fallbacks, and the poteto-mode pointer now only lowers effort within the line's ceiling. Retired because: upstream reflect spawns no reviewers or synthesizer, and the `reflect tooling` and `reflect judgment, divergent, synthesizer` roles are retired.
- skills/reflect/SKILL.md `ef9be67a1261` (translation): The default column holds each role's willyskills default from models.json instead of a hard-coded model. Keeps the lens, role line, and template columns as they are. Retired because: upstream removed the reviewer table and its retired roles.
- skills/reflect/SKILL.md `ec00188f9333` (translation): The templates go verbatim as each child's `task`, with the thread reference (and how to read it) standing in for the transcript path. Reviewers return findings as their task result; each completion wakes this thread, and synthesis waits until all three have returned. Retired because: upstream reflect spawns no reviewers, so no templates are passed.
- skills/reflect/SKILL.md `b18d28d636f2` (translation): The synthesizer is one `delegate_task` call with its model from the `reflect judgment, divergent, synthesizer` line, else that role's default. Drops the agent type and `readonly: false`, and keeps the reason it needs MCP: spot-verifying citations. Retired because: upstream reflect spawns no synthesizer.
- skills/reflect/SKILL.md `ff502e4a2467` (translation): The skill-authoring handoffs go to the `skill-creator` skill, if it is installed, which has the same draft / test / iterate and description-optimization loops. The routing label becomes `new skill via skill-creator:`, matching what the synthesizer template emits. Keep the four routes and the trivial-edit-done-directly rule. Retired because: upstream removed the skill-authoring routes; a missed trigger now just gets its description tuned.
- skills/reflect/SKILL.md `bdf8364557df` (translation): The trigger is what the user types, so it gives both forms. Preserve the skip conditions and that one-offs are not learnings. Retired because: upstream removed the trigger paragraph; the frontmatter says only "reflect", with no slash.

## Block entries for skills/why/SKILL.md

Retired at upstream pstack 398a438, whose rewrite removed the text each entry changed.

- skills/why/SKILL.md `1dee5fd9349d` (translation): Every spawn takes its model from its role line in the project models file, else the role's willyskills default, applied as the model-entry snippet says. Drops the rejected-slug fallbacks; the poteto-mode pointer now only lowers effort within the line's ceiling. Retired because: upstream cut why to one paragraph that reads the record itself, with no investigators, synthesizer, MCP survey, or `why investigators`/`why synthesizer` roles.
- skills/why/SKILL.md `68051d8304d7` (translation): Every spawn is a plain `delegate_task` that keeps full tool and MCP access; never narrowing `runtimeMode` replaces "do not use readonly/Ask mode". Keeps the reason (MCP-backed investigators and citation spot-checks) and that investigators write nothing, now enforced by the brief and a `git status` check. Retired because: upstream cut why to one paragraph that reads the record itself, with no investigators, synthesizer, MCP survey, or `why investigators`/`why synthesizer` roles.
- skills/why/SKILL.md `e13a8a92d392` (translation): The available MCP servers are the MCP tools in this agent's tool list. Drops the available-tools map and the `mcps/` folder. Retired because: upstream cut why to one paragraph that reads the record itself, with no investigators, synthesizer, MCP survey, or `why investigators`/`why synthesizer` roles.
- skills/why/SKILL.md `9aad2f123d9c` (translation): Investigators spawn as one `delegate_task` per category in a single message, each owning one MCP, with the model from the `why investigators` line, else its willyskills default. Retired because: upstream cut why to one paragraph that reads the record itself, with no investigators, synthesizer, MCP survey, or `why investigators`/`why synthesizer` roles.
- skills/why/SKILL.md `9ea9cff1882e` (translation): The synthesizer takes its model from the `why synthesizer` line, else its willyskills default. The list of what it gets is unchanged. Retired because: upstream cut why to one paragraph that reads the record itself, with no investigators, synthesizer, MCP survey, or `why investigators`/`why synthesizer` roles.

## reload-the-orchestrator-after

Retired at upstream pstack 398a438: upstream deleted the Orchestrate playbook, so no coordinator keeps the state file this reloads, and compact-reload.md's directive named a playbook that no longer exists. The PreToolUse hook it added to poteto-mode's frontmatter (block entry `9ab9dbbc3978`) wrote `.claude/orchestrator-session` into every project that ran poteto-mode, and is removed with it:

```yaml
hooks:
  PreToolUse:
    - hooks:
        - type: command
          once: true
          command: mkdir -p "$CLAUDE_PROJECT_DIR/.claude" && jq -r .session_id > "$CLAUDE_PROJECT_DIR/.claude/orchestrator-session"
```

intent: Reload the orchestrator after auto-compaction. The frontmatter PreToolUse hook records the coordinator's session id once; the project's settings.json SessionStart compact hook (a compact hook in skill frontmatter does not fire) prints a reload directive and the state file for that session only. The Orchestrate playbook names the state file the coordinator keeps current, and references/compact-reload.md holds the settings snippet and script.

edits:
- add skills/poteto-mode/references/compact-reload.md
