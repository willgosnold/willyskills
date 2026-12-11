# willyskills

`skills/` is built by the [patchbook](https://github.com/willgosnold/patchbook) CLI from pinned upstreams plus the changes in `.patchbook/`. Read `README.md` for the layout and `.patchbook/patch.md` for the rules a change must follow.

## Changing a skill

1. Edit the built skill under `skills/`, the way the result should read.
2. Commit. patchbook's pre-commit hook records the edit in `.patchbook/` as a block entry or a change, has a model write its intent from the edit, rebuilds, and stages all of it. To record before committing, run `patchbook record`.
3. Read what it recorded with `git diff --cached .patchbook`. A new entry gets `kind: policy`; change it to `translation` or `keep` if `patch.md` says so. patchbook marks the intents it writes `intent (by patchbook):` and rewrites them whenever their edits change. If the edit carries a reason the diff can't show, such as a choice the user made, rewrite the line as `intent: <yours>` with that reason. patchbook then stops rewriting it, so it is yours to keep current.
4. Run `patchbook status`. It must report no problems.

Don't write `.patchbook` entries or changes by hand to change a skill, and don't edit their patched text directly. Edits made that way skip the hook, so nothing checks that their intents still match them. If the hook reports an intent "may be stale", rewrite that intent to cover the new edits.

To add an upstream, use `patchbook track`, then record the copies with a change in `.patchbook/changes/`, as `vendor-tstack-skills` does.

## Syncing upstreams

A sync follows the **willyskills-update** skill (`.agents/skills/willyskills-update/`), the repo's own copy of patchbook-update. It repairs entries from their intents and makes every commit with `PATCHBOOK_HOOK=0`, so it never edits `skills/` by hand. That rule is for syncs only. To change what a skill says, use the steps above.
