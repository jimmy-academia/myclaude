---
description: Quick capture - document recent context, decisions, or learnings to the right location
allowed-tools: Read, Write, Edit, Glob, Grep
argument-hint: [what to document - or leave empty to document recent context]
---

# Quick Documentation Capture

## What to Document

$ARGUMENTS

## Context

Recent conversation has covered topics that may need documentation.

## Process

1. **Identify what to capture**:
   - If argument provided: document that specific thing
   - If empty: summarize key points from recent conversation

2. **Determine destination**:
   - **AI memory** (`.claude/CLAUDE.md`): Commands, rules, quick reference, patterns
   - **Human docs** (`doc/`): Architecture, rationale, guides, explanations
   - **Both**: If it's important for both audiences

3. **Format appropriately**:
   - AI memory: Concise, actionable, bullet points
   - Human docs: Explanatory, contextual

4. **Show proposed addition** before writing

5. **Append to correct file** after approval

## Quick Categorization

| Type of Info | Goes To |
|--------------|---------|
| Command syntax | `.claude/CLAUDE.md` |
| File locations | `.claude/CLAUDE.md` |
| "Never do X" rules | `.claude/rules/` |
| Why we built it this way | `doc/` |
| Architecture decisions | `doc/` |
| Setup instructions | `README.md` or `doc/` |
| Gotchas and pitfalls | Both |

## Output Format

```markdown
## Proposed Documentation

### Target: [file path]
### Section: [existing section or "New Section: X"]

[Content to add]

---
Add this? [Y/n/edit destination]
```
