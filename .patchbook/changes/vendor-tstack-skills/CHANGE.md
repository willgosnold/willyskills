# vendor-tstack-skills

intent: Brings the five tstack skills (full-send, full-stop, leaving-pr-comments, modernize, and takeover) into a theo folder under skills/, so the skills CLI installs them alongside the others. Each skill folder also carries the tstack license file, so the license travels with the skills. sol-loop is left out because the user dropped it once tstack's full-send stopped calling it. council, file-pr, and babysit-pr are left out because poteto-mode's playbooks and the interrogate skill cover them, and the shipped skills point there instead. catch-up is left out because the ketchup skill covers it.

edits:
- copy tstack/skills/full-send -> skills/theo/full-send
- copy tstack/skills/full-stop -> skills/theo/full-stop
- copy tstack/skills/leaving-pr-comments -> skills/theo/leaving-pr-comments
- copy tstack/skills/modernize -> skills/theo/modernize
- copy tstack/skills/takeover -> skills/theo/takeover
- copy tstack/LICENSE -> skills/theo/full-send/LICENSE
- copy tstack/LICENSE -> skills/theo/full-stop/LICENSE
- copy tstack/LICENSE -> skills/theo/leaving-pr-comments/LICENSE
- copy tstack/LICENSE -> skills/theo/modernize/LICENSE
- copy tstack/LICENSE -> skills/theo/takeover/LICENSE
