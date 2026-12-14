# vendor-tstack-skills

intent: Brings six of Theo Browne's tstack skills into skills/theo/ so the skills CLI installs them alongside the others: modernize (rebase an old PR and decide whether it should still exist), takeover (finish someone else's PR, branch, or thread and keep their credit), leaving-pr-comments (attribute comments the agent posts for the user), full-stop and full-send (the end-to-end PR workflows, stopping before or after the merge), and sol-loop, the single-reviewer Sol review loop. Each copy carries tstack's license. tstack's council, file-pr, babysit-pr, and catch-up are left out because poteto-mode's playbooks and the interrogate and ketchup skills cover them, so the shipped tstack skills are pointed at those instead.

edits:
- copy tstack/skills/full-send -> skills/theo/full-send
- copy tstack/skills/full-stop -> skills/theo/full-stop
- copy tstack/skills/leaving-pr-comments -> skills/theo/leaving-pr-comments
- copy tstack/skills/modernize -> skills/theo/modernize
- copy tstack/skills/sol-loop -> skills/theo/sol-loop
- copy tstack/skills/takeover -> skills/theo/takeover
- copy tstack/LICENSE -> skills/theo/full-send/LICENSE
- copy tstack/LICENSE -> skills/theo/full-stop/LICENSE
- copy tstack/LICENSE -> skills/theo/leaving-pr-comments/LICENSE
- copy tstack/LICENSE -> skills/theo/modernize/LICENSE
- copy tstack/LICENSE -> skills/theo/sol-loop/LICENSE
- copy tstack/LICENSE -> skills/theo/takeover/LICENSE
