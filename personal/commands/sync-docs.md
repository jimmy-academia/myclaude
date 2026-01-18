---
description: Synchronize .claude/ (AI memory) and doc/ (human docs) - find conflicts, update stale info, harmonize
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

# Sync Documentation

## Current Documentation State

AI Memory files:
!`find .claude -name "*.md" 2>/dev/null | head -20`

Human doc files:
!`find doc -name "*.md" 2>/dev/null | head -20`

Root docs:
!`ls -la CLAUDE.md README.md 2>/dev/null`

## Process

I will:
1. Read all documentation files
2. Compare against actual codebase
3. Identify outdated info, gaps, and conflicts
4. Show you what needs updating
5. Update both .claude/ and doc/ with your approval

Starting audit...
