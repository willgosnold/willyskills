# Retired entries

Patches that no longer apply, newest first. Each keeps its intent and says why it was retired.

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
