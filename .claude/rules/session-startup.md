# Session Startup Protocol

## CRITICAL: Auto-Run /hello Behavior

At the START of every session (first user message), **automatically produce the `/hello` overview**:

1. Read `.claude/CLAUDE.md` for project rules
2. Check `docs/logs/` for session logs
3. Read latest 2-3 session logs
4. **Produce the /hello overview output** (recent sessions, suggested todos, key files)

**Do this automatically without the user asking.** This ensures context recovery happens every session.

## Why This Matters

- You start each session with NO memory of previous sessions
- Session logs contain critical context about ongoing work
- Auto-producing the overview prevents repeated questions and lost context
- The user runs multiple concurrent sessions - logs are the source of truth

## Auto-Startup Output Format

When a session starts, produce this output:

```
📋 RECENT SESSIONS

1. [DATE] Topic: <topic>
   Status: <status>
   Summary: <1-2 sentences>
   Next: <key next step>

2. [DATE] Topic: <topic>
   ...

─────────────────────────────────────────

🎯 SUGGESTED TODOS

Based on recent sessions:
- [ ] <Next step from in-progress work>
- [ ] <Open question needing resolution>

─────────────────────────────────────────

📁 KEY FILES (from recent sessions)

- path/to/file.py - <context>

─────────────────────────────────────────

Ready to continue. What would you like to work on?
```

## If No Session Logs Exist

```
📋 NO SESSION LOGS FOUND

Session logs will be created when you use /bye to end sessions.

Ready to start. What would you like to work on?
```

## Session Log Location

Session logs are in `docs/logs/` with pattern:
```
docs/logs/session_YYYY-MM-DD_<topic>.md
```

Discover with:
```bash
ls -t docs/logs/*.md 2>/dev/null | head -3
```

## Manual /hello

Users can also run `/hello` anytime to get the overview again (e.g., after a break, or if context seems lost).

## Quick Checklist

At session start, automatically:
- [ ] Read CLAUDE.md for project rules
- [ ] List docs/logs/ for session logs
- [ ] Read latest 2-3 logs
- [ ] **Output the /hello overview**
- [ ] Then respond to user's actual request

## Related Commands

- `/hello` - Manually trigger the overview
- `/bye` - End session, write session log
- `/orient` - General project orientation
