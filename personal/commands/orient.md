---
description: Orient to current project - read all memory files and understand context
allowed-tools: Read, Glob
---

# Project Orientation

Let me get up to speed on this project.

## Memory Files

!`find . -maxdepth 3 -name "CLAUDE.md" -o -name "CLAUDE.local.md" 2>/dev/null`

## Rules

!`find .claude/rules -name "*.md" 2>/dev/null`

## Key Files

!`ls -la README.md pyproject.toml package.json Makefile 2>/dev/null | head -10`

## Recent Activity

!`git log --oneline -10 2>/dev/null`

---

I'll now read the memory files and summarize what I understand about this project.
