---
name: quick-doc
description: Quick documentation capture. Triggers on "doc this", "document this", "remember this", "note this", "save this", "add to docs", "update the docs with". Captures recent context and adds to appropriate documentation.
allowed-tools: Read, Write, Edit, Glob
---

# Quick Documentation Capture Skill

## Trigger Phrases

Activates when user says:
- "doc this"
- "document this"
- "remember this"
- "note this down"
- "save this to docs"
- "add this to documentation"
- "update docs with this"
- "put this in CLAUDE.md"
- "we should document..."

## Capture Process

### Step 1: Identify What to Capture

Look at recent conversation for:
- **Decisions made**: "We decided to use X instead of Y"
- **Commands discovered**: "This command works: ..."
- **Gotchas found**: "Watch out for X when doing Y"
- **Patterns established**: "Always do X before Y"
- **Architecture insights**: "The system works by..."
- **Rules established**: "Never do X because..."

### Step 2: Classify the Information

| Information Type | Primary Destination | Format |
|------------------|---------------------|--------|
| Command/syntax | `.claude/CLAUDE.md` | `**Command**: \`code\`` |
| File path | `.claude/CLAUDE.md` | `@path/to/file` |
| Rule/constraint | `.claude/rules/*.md` | "NEVER/ALWAYS" |
| Gotcha/pitfall | `.claude/CLAUDE.md` + `doc/` | Warning box |
| Decision rationale | `doc/*.md` | Prose explanation |
| Architecture | `doc/architecture.md` | Diagrams + explanation |
| How-to | `doc/guides/*.md` | Step-by-step |

### Step 3: Format for Destination

**For AI Memory (`.claude/`):**
```markdown
## [Topic]

**Command**: `example command here`
**Files**: @path/to/relevant/file

Key points:
- Point 1
- Point 2

NEVER: [thing to avoid]
```

**For Human Docs (`doc/`):**
```markdown
## [Topic]

[Explanation of what this is and why it matters]

### How It Works

[Detailed explanation]

### Example

[Code or usage example]

### Notes

- [Important consideration]
```

### Step 4: Propose and Confirm

Always show the user:
1. What will be added
2. Where it will go
3. Ask for confirmation

```
I'll add this to .claude/CLAUDE.md under "## Commands":

> **New Command**: `python main.py --new-flag`
> Use this when you need to X.

And to doc/reference.md under "## CLI Reference":

> ### --new-flag
> Enables X functionality. Use when...

Add to both locations? [Y/n/edit]
```

### Step 5: Execute

After approval:
1. Read the target file
2. Find the right section (or create new section)
3. Append the content
4. Confirm completion

## Smart Placement

If unsure where something goes, ask:

```
This seems like it could go in:
1. .claude/CLAUDE.md (quick reference for AI)
2. doc/guides/usage.md (detailed guide for humans)
3. Both locations

Where should I add it?
```

## Conflict Handling

If the info contradicts existing docs:

```
This new information conflicts with existing documentation:

Existing (doc/setup.md):
> Use Python 3.9 or higher

New information:
> Requires Python 3.11+

Should I:
1. Update the old info
2. Add as a note alongside old info
3. Ask you to clarify which is correct
```

## Session Memory

Keep track of things documented this session to avoid duplicates:
- If user says "doc this" about something already captured, note it
- At session end, offer to review all additions made
