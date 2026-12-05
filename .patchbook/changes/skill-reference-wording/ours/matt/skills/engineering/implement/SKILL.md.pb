---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Use the **matt-tdd** skill where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

<<<<<<< ours
Once done, use the **code-review** skill to review the work.
=======
Once done, commit your work to the current branch.
>>>>>>> upstream

Then call the Skill tool with "code-review" to review the work. Commit any fixes on top.
