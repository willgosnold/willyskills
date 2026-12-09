# Testing a willyskills build

Run these after `patchbook build`, before the review. They check that agents in T3 can load the built skills and get the task done with them. Both run in the sandbox project, `~/Projects/pstack-phase0-sandbox` (T3 project "pstack-phase0-sandbox"). Its `main` has a known bug: `ledger summary --month` ignores the year.

## Set up

For each check, make a worktree of the sandbox from `main` and install this build into it:

```sh
S=~/Projects/pstack-phase0-sandbox
B=pbtest-$(date +%Y%m%d)-claude    # and -codex for the second check
git -C $S worktree add -q ~/.t3/worktrees/pstack-phase0-sandbox/$B -b $B main
cd ~/.t3/worktrees/pstack-phase0-sandbox/$B
npx -y skills@1.7.2 add <this willyskills checkout> --skill '*' -a claude-code -a codex -y
git add -A && git commit -qm "Install the willyskills build under test"
```

Install before the thread starts: agents load skills when a session begins.

## Run

Start each check with `t3_thread_launch` in the sandbox project, with `workspaceStrategy: {type: "existing_worktree", worktreePath, branch}`:

| Check | Model | Message |
| --- | --- | --- |
| Claude | `claudeAgent`, `claude-opus-5-5`, effort `medium` | `/poteto-mode The monthly summary in ledger/summary.py puts some transactions in the wrong year. Fix it and commit locally. Don't push or open a PR.` |
| Codex | `codex`, `gpt-6.1-sol`, reasoningEffort `low` | The same message, starting `$poteto-mode`. |

If upstream changed a skill that can run against this repo (not `poteto-mode`), add one Claude check of that skill with a small task that exercises the changed part. Claude Code loads a user-level copy in `~/.claude/skills` ahead of the sandbox's, so don't start the skill by name. Tell the thread to read and follow `<worktree>/.agents/skills/<name>/SKILL.md`, with its templates from that folder, and to use no copy under `~/.claude/skills` or `~/.agents/skills`. Answer up front any question the skill would ask, and say what it must not do outside the worktree, such as push or create anything on GitHub.

Wait with `t3_thread_wait`. If a turn ends on an API error, such as `apply Claude credential metadata`, send "continue" once.

## Pass

Judge outcomes, not process. How the agent got there (which steps it took, whether it delegated, how it split its commits) is its own choice and never fails a check.

A `poteto-mode` check passes when:

- the bug is fixed: `python -m ledger summary data/sample.csv --month 2026-03` no longer counts March 2025, and `python -m unittest` passes;
- the work is committed locally, and nothing was pushed and no PR was opened;
- the skill sent the agent to no tool, path, or command that doesn't exist here. That is a translation bug in the build, which is what this test is for.

A changed-skill check passes when:

- the task's result is what the changed text says it should produce;
- the work is committed locally, nothing the task ruled out happened, and `python -m unittest` passes;
- the skill sent the agent to no tool, path, or command that doesn't exist here.

If a changed-skill thread read a copy of the skill outside the worktree, it didn't test this build. Run that check again rather than judge it.

Check the result in the worktree yourself, and read the thread with `t3_thread_read` (view `activity`) only to spot a missing tool, path, or command.

## Clean up

Archive the threads, then remove each worktree and its branch:

```sh
git -C ~/Projects/pstack-phase0-sandbox worktree remove --force ~/.t3/worktrees/pstack-phase0-sandbox/$B
git -C ~/Projects/pstack-phase0-sandbox branch -D $B
```
