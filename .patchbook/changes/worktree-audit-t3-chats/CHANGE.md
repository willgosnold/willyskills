# worktree-audit-t3-chats

intent: LAST_CHAT finds the newest agent chat that ran in each worktree, so a worktree in recent use is never bucketed safe. In T3 the chats are Claude Code's per-directory transcripts and Codex's rollout files, for any session whose cwd is at or inside the worktree, not Cursor's agent-transcripts. Codex rollouts are scanned back 30 days, which covers the recent window; an older Codex-only chat shows as "-". Keeps upstream's 4-day recent window and its guard against prefix matches (glint-482 vs glint-482-r37). stat and date go through upstream's stat_fmt and fmt_day, so they work on Linux and macOS.

edits:
- file skills/poteto-mode/scripts/worktree-audit.sh
