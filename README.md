<img src="assets/icon.svg" width="64" height="64" alt="">

# willyskills

Created in [T3 Code](https://t3.codes).

[pstack](https://github.com/cursor/plugins/tree/main/pstack), Lauren Tan's skills for Cursor, rewritten for Claude Code and Codex running in T3 Code. The build replaces each upstream paragraph that uses Cursor's names with one that uses T3's, so agents read only the finished skills. Every change, and the intent behind it, is recorded in `patchbook/`. It also ships some of [Matt Pocock's skills](https://github.com/mattpocock/skills), [Theo Browne's tstack](https://github.com/t3dotgg/tstack) (full-send, full-stop, leaving-pr-comments, modernize, sol-loop, takeover), and [Jane Street's socratic-tutor](https://github.com/janestreet/agent_skills). The A/B testing skills (`design-ab-test`, `analyse-ab-test`, and the `ab-*` steps they compose) are our own, condensed from a private A/B testing wiki, with scripts for every calculation (they need [uv](https://docs.astral.sh/uv/)).

## Layout

| Path | What it is |
| --- | --- |
| `.patchbook/` | Every change to upstream, for the [patchbook](https://github.com/willgosnold/patchbook) CLI: `config.toml` (the upstreams and their mounts), `upstream.lock` (the pins), `blocks/` (paragraph edits, one file per upstream file), `changes/` (file edits and moves), `patch.md` (the rules for writing them), `hooks.ts`. |
| `models.json` | The default model for each pstack role. A project's `.agents/pstack-models.md` overrides it line by line (`/setup-pstack` writes that file). |
| `skills/` | Build output, one folder per source, each holding one folder per skill: `poteto/` (pstack, plus the `pstack` support skill holding the subagent briefs), `matt-pocock/`, `theo/` (tstack), `janestreet/`, and `ab-testing/` (our own). The `skills` CLI installs them flat, by name. To change a skill, edit it here and commit: the pre-commit hook records the edit in `.patchbook/`. See `AGENTS.md`. |
| `tools/update-projects.sh` | Runs `npx skills update` in every project under `~/Projects` that installed willyskills, then commits and pushes the result. |

## Use

Install into a project with the [`skills` CLI](https://github.com/vercel-labs/skills). Take every skill: they read each other, and the `pstack` folder.

```sh
cd <project>
npx skills add willgosnold/willyskills --skill '*' -a claude-code -a codex   # or a local checkout's path
```

This puts one copy of each skill in `.agents/skills/`, which Codex reads, and symlinks `.claude/skills/` to it. Invoke `/poteto-mode` in Claude Code and `$poteto-mode` in Codex. pstack's own scripts need [Bun](https://bun.sh).

Maintaining the build needs the [patchbook](https://github.com/willgosnold/patchbook) CLI:

```sh
patchbook check              # has upstream pstack moved? exits 10 if so
patchbook sync [pstack ref]  # move the pin to upstream (or <ref>) and carry the changes forward
patchbook status             # list what broke (--json for agents)
patchbook scaffold           # append a skeleton entry for each missing block
patchbook blocks <f>         # print an upstream file's blocks and hashes
patchbook upstream pstack    # read pstack at the pin: a file, --diff of the last sync, or --export <dir>
patchbook build              # pinned pstack + .patchbook/ + models.json -> skills/
```

`build` fails if `status` reports any problem, or if a conflict marker reaches `skills/`. A build at an unchanged pin leaves `git status` clean. After a sync, resolve what `status` lists as `.patchbook/patch.md` describes.

A daily T3 scheduled task does this on its own with the repo's `willyskills-update` skill (`.agents/skills/willyskills-update/`, its own copy of patchbook's `patchbook-update` with a different name so the global one doesn't shadow it): it syncs, repairs, builds, has a reviewer check every change against its intent, merges once the review passes, and runs `tools/update-projects.sh`. There is no test. It asks you only when the review fails twice or an intent needs a choice it can't make.
