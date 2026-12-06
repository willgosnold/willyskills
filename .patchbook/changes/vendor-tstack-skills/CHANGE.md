# vendor-tstack-skills

intent: Brings six of Theo Browne's tstack skills into the top-level skills folder so the skills CLI installs them alongside the others: modernize (rebase an old PR and decide whether it should still exist), takeover (finish someone else's PR, branch, or thread and keep their credit), leaving-pr-comments (attribute comments the agent posts for the user), full-stop with the full-send workflow it reads, and sol-loop, the single-reviewer Sol loop full-send uses for review. The user chose sol-loop over the interrogate skill for full-send's review, because interrogate's two adversaries in separate worktrees are too heavy for every full-send or full-stop run. Each copy carries tstack's license. tstack's council, file-pr, babysit-pr, and catch-up are left out because poteto-mode's playbooks and the interrogate and ketchup skills cover them, so the shipped tstack skills are pointed at those instead.

edits:
- copy tstack/skills/full-send -> skills/full-send
- copy tstack/skills/full-stop -> skills/full-stop
- copy tstack/skills/leaving-pr-comments -> skills/leaving-pr-comments
- copy tstack/skills/modernize -> skills/modernize
- copy tstack/skills/sol-loop -> skills/sol-loop
- copy tstack/skills/takeover -> skills/takeover
- copy tstack/LICENSE -> skills/full-send/LICENSE
- copy tstack/LICENSE -> skills/full-stop/LICENSE
- copy tstack/LICENSE -> skills/leaving-pr-comments/LICENSE
- copy tstack/LICENSE -> skills/modernize/LICENSE
- copy tstack/LICENSE -> skills/sol-loop/LICENSE
- copy tstack/LICENSE -> skills/takeover/LICENSE
