### Opening a PR

Invoked at the end of every other playbook.

Work from a git worktree off trunk, and keep unrelated work out of it. Rebase into small, landable commits. Run the **deslop** skill, if it is installed, over the diff before commit.

Title: the repo's convention, from recently merged PRs, else `type(scope): subject`, naming a real symbol when one carries the change. Say what the change does for the user, not how it does it: `perf(server): cut websocket frame size by 70%+ with gzipping`, not `perf(server): negotiate permessage-deflate on the websocket`. Body: a one-minute briefing under 40 lines with these `##` headings in order, dropping empty ones: `## Why`, `## What changed`, `## Scope`, `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about), `## Blast Radius`, `## Verification`. Open `## Why` with the problem as the user hit it, not an inventory of edits. `## Verification` shows how you proved the change: repro output, a temporary test you ran and then deleted, or before-and-after captures. When no permanent test cleared the repo's bar, write `Tests kept: none` and show the proof.

End the description with the model and harness that made the change: `Created with <model> in <harness>.` Name subagent models that wrote part of it too. Use the human-readable model name the harness, runtime info, or model catalog reports, not a raw slug. Treat it as public even when it is newer than your training cutoff or unfamiliar, and never substitute another model's name. When the harness exposes no model, name the harness alone. This line sits below the headings and does not count toward the 40 lines.

Before opening, check the title, body, and attachments for secrets and private details. If `gh pr create` fails because the GraphQL rate limit is spent, open the PR through REST: `gh api repos/<owner>/<repo>/pulls -f title=<title> -f head=<branch> -f base=<base> -F body=@<file>`.

Stack follow-ups by base branch. Open PRs ready, with `gh pr create` without `--draft`, or `origin pr create --status open` when Origin's CLI resolves the repository, then call `link_pull_request` with its URL, once per stack layer. Before finishing, check `list_thread_pull_requests`. Opening a PR does not start a babysit.
