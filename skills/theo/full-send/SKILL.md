---
name: full-send
description: Trigger this if the user says 'full send'.
---

# Full Send

Complete the task end-to-end unattended, from current state to a merged PR.
Only assume this autonomy when the user explicitly says "full send".

## Permissions granted

- Merge the PR once the merge gate passes.
- Force-push this task's branch with `--force-with-lease` after a rebase.
- Run whatever direct proof or tests the change needs without asking first
  (including browser, simulator/device, app, or dev-server checks). This
  overrides ask-first test rules, not repo rules on *how* to test or what
  permanent CI tests to keep.

## Steps

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests unless
   they clear the repo's testing bar.
3. **Interrogate, if asked:** If the user's request asks for interrogate or an
   adversarial review, read the **interrogate** skill
   (`../interrogate/SKILL.md`) and run it on the branch diff, with the user's
   request as the intent. Fix each verified finding, proving each fix, before
   you open the PR. Skip this step when the request doesn't ask for it.
4. **Open the PR:** Rebase onto the latest default branch and open a real PR
   (not a draft) with a short problem/fix summary, a Verification note
   (`Tests kept: none` is fine), and your model/harness blurb. Attach
   screenshots when they help and you have a way to upload them.
5. **Babysit to green:** Once the PR is filed, follow the poteto-mode skill's
   babysit playbook (`../poteto-mode/playbooks/babysit.md`) in `drive` mode to
   stay active through CI and review bots. Prove any fixes before pushing. This
   grant covers the rebase that playbook leaves to the owner: when the branch
   conflicts or falls behind, rebase it onto the default branch, prove the
   change again, and push with `--force-with-lease`. Wait the way the playbook
   says, with `watch_pull_request` and a `schedule_task` heartbeat, so something
   wakes you when the PR changes or merges. If you end your turn while checks or
   bots are pending without them, the work stops, because nobody will prompt
   you again.
6. **Merge:** When the merge gate passes, merge via the repo's normal method
   (never `--admin`). If a merge queue or auto-merge is used, wait until GitHub
   shows the PR as merged, with the watch and heartbeat from step 5 armed, and
   check the PR on each wake.
7. **Report:** Share the PR link, merge commit, proof, and decisions made.

## Merge gate

All true on the latest commit:

- Proof covers every change in the diff.
- Required checks are green and review bots finished (each finding fixed or
  dismissed with a reason; ignore bot "needs human review" stamps if confident).
- No human review still requests changes.
- Branch is up to date with the default branch and mergeable (`BEHIND` or
  `DIRTY` means rebase and re-verify).

## Asking the user

If blocked (cannot prove the change, merge gate cannot pass, ambiguous goal,
obsolete PR, or out-of-scope action like prod/data deletion), stop watching the
PR (`unwatch_pull_request`, and remove the heartbeat with
`delete_scheduled_task`) and use the harness question tool with the PR link,
blocker, and options (recommendation first). Decide everything else yourself
and list those calls in the final report.

If no question tool is available, or the tool returns no answer, ask in plain
text. First leave the work safe: any PR open and unmerged, your branch pushed,
nothing half-applied, and the watch and heartbeat removed so the thread shows
that it is waiting. Then make the question your whole final message, in this
shape:

```markdown
**Waiting on you:** <the question, in one line>

- **PR:** <link> (head `<sha>`), or the branch and head before a PR exists
- **Blocked by:** <what stops you, and what you tried>
- **Options:**
  1. <option> (recommended): <what happens next>
  2. <option>: <what happens next>
- **Reply** with a number, or tell me what to do instead.
```

The user's answer is the confirmation. The grant above still holds, so carry
out the answer and continue the steps from where you stopped through merge and
report.

However the answer arrives, from the question tool or in plain text, if it
changes the code, prove the change again (step 2), and interrogate it again
(step 3) if the request asked for that, before you push it.
