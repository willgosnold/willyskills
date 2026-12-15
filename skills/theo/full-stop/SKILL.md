---
name: full-stop
description: Trigger this if the user says 'full stop', even as a closing "Full stop." that reads like emphasis.
---

# Full Stop

Complete the task end-to-end until the PR is ready for the user to merge. Never
merge it.

## Permissions and guardrails

- You may commit, push, rebase, and `--force-with-lease` on this task's branch.
- You may run direct proof and tests without asking first (browser, device,
  app, dev server), overriding ask-first test rules.
- **Never merge**, enable auto-merge, enter a merge queue, push to the default
  branch, or delegate merging. Disable existing auto-merge and remove the PR
  from any merge queue before starting and before each push.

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
5. **Babysit to ready:** Once the PR is filed, follow the poteto-mode skill's
   babysit playbook (`../poteto-mode/playbooks/babysit.md`) in `drive` mode to
   monitor CI and review bots, waiting with `watch_pull_request` and a
   `schedule_task` heartbeat as it says. Prove any fixes before pushing. The
   permissions above cover the rebase that playbook leaves to the owner: when
   the branch conflicts or falls behind, rebase it onto the base branch, prove
   the change again, and push with `--force-with-lease`.
6. **Stop at the gate:** Confirm on live GitHub that the PR is open, up to date
   with the base branch, mergeable, not draft/`WIP:`, auto-merge is off,
   required checks are green, and review bots/human requests are resolved. Stop
   watching (`unwatch_pull_request`, and remove the heartbeat with
   `delete_scheduled_task`) and hand off.

## WIP on pushback

If the PR is open and the user pushes back in any way (disagrees, asks for
changes, or questions the diff), mark it WIP immediately before investigating or
editing:

1. Convert to draft (`gh pr ready --undo`) and prefix the title with `WIP:`.
2. Confirm auto-merge is off and not in a merge queue. (If already merged or
   closed, stop and report immediately.)
3. Keep draft + `WIP:` while iterating or if handing back unresolved. Once
   resolved and pushed, remove `WIP:` and mark ready (`gh pr ready`) so CI and
   bots run before stopping at the gate.

## Handoff and blockers

Report: PR link, head SHA, readiness state (ready / waiting on human approval /
blocked), proof, review outcome, risks, and explicit confirmation that the PR
is open, unmerged, and whether it is draft/WIP. If blocked (cannot prove,
ambiguous goal, obsolete PR, or out-of-scope action), stop watching
(`unwatch_pull_request` and `delete_scheduled_task`) and ask the user with the
question tool (recommendation first). If no question tool is available, or it
returns no answer, follow the plain-text fallback in the full-send skill's
"Asking the user" section (`../full-send/SKILL.md`): leave the work safe (any
PR open and unmerged, your branch pushed, nothing half-applied), remove the
watch and heartbeat, and make the question in its shape your whole final
message, naming the branch and head if no PR exists yet. Then carry out the
answer under the permissions above and continue the steps to the gate. Never
merge. However the answer arrives, if it changes the code, prove the change
again (step 2), and interrogate it again (step 3) if the request asked for
that, before you push it.
