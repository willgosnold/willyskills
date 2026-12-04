# worktree-audit-t3-chats

intent: LAST_CHAT finds the newest agent chat that ran in each worktree, so a worktree in recent use is never bucketed safe. In T3 the chats are Claude Code's per-directory transcripts and Codex's rollout files, for any cwd at or inside the worktree, not Cursor's agent-transcripts. Codex rollouts are scanned for the last 30 days, so an older Codex chat shows as `-`; the recent window is 4 days, so the bucket is unaffected. Keeps upstream's 4-day recent window and its guard against prefix matches (glint-482 vs glint-482-r37). stat and date are called so they work on Linux and macOS.

edits:
- file skills/poteto-mode/scripts/worktree-audit.sh
