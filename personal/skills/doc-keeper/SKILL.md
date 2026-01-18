---
name: doc-keeper
description: Documentation maintenance skill. Auto-triggers after significant code changes, refactoring, adding new features, or when user mentions documentation is stale/outdated. Keeps AI memory and human docs synchronized.
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Documentation Keeper Skill

## When to Activate

This skill activates when:
- User completed a significant code change (new feature, refactor)
- User mentions docs being "stale", "outdated", "wrong"
- User asks to "update docs", "sync documentation"
- You notice documented commands/paths don't match reality
- Session is ending after major changes

## Documentation Hierarchy

### AI Memory (`.claude/`) - For Claude Code
Purpose: Quick reference, rules, protections
Format: Concise, actionable, bullet points

```
.claude/
├── CLAUDE.md           # Main memory (auto-loaded)
├── rules/              # Behavioral rules
│   ├── protected-dirs.md
│   └── code-style.md
├── commands/           # Slash commands
├── agents/             # Custom agents
└── skills/             # Auto-trigger skills
```

Key elements:
- Command syntax with examples
- File paths as `@path/to/file`
- NEVER/ALWAYS rules (prominent)
- Quick reference tables

### Human Docs (`doc/`, `README.md`) - For Humans
Purpose: Understanding, onboarding, design rationale
Format: Explanatory, contextual, narrative

```
doc/
├── architecture.md     # System design
├── guides/             # How-to guides
├── reference/          # Technical specs
└── paper/              # Research docs (if applicable)
```

Key elements:
- Why decisions were made
- Conceptual explanations
- Diagrams and flows
- Setup instructions

## Synchronization Process

### Step 1: Audit
```
What exists?
- .claude/CLAUDE.md?
- doc/*.md?
- README.md?
- Root CLAUDE.md?

What's the last modified date?
When was code last changed?
```

### Step 2: Detect Issues

**Outdated Info**:
- Commands that no longer work
- File paths that don't exist
- Descriptions that don't match code

**Missing Info**:
- New features not documented
- New commands not listed
- New patterns not explained

**Conflicts**:
- .claude/ says X, doc/ says Y
- Multiple docs describe same thing differently

### Step 3: Propose Updates

Show user:
```markdown
## Proposed Changes

### .claude/CLAUDE.md
- Line 42: Update command from `--old` to `--new`
- Line 78: Add new method `foo` to registry list

### doc/architecture.md
- Section 3: Update diagram to include new module
- Add section on new caching layer

### Conflicts to Resolve
- Topic: "Default model"
  - .claude/ says: gpt-4
  - doc/ says: gpt-3.5-turbo
  - Actual code uses: gpt-5-nano

  Which should it be? [Enter to use code value]
```

### Step 4: Execute with Approval

Only make changes after user confirms.

## Templates

### AI Memory Entry
```markdown
## [Feature Name]

**Command**: `python main.py --feature X`

**Key files**:
- @path/to/main.py
- @path/to/module/

**Rules**:
- NEVER do X
- ALWAYS do Y
```

### Human Doc Entry
```markdown
# [Feature Name]

## Overview
[What this feature does and why it exists]

## Architecture
[How it works at a high level]

## Usage
[How to use it with examples]

## Design Decisions
[Why it was built this way]
```

## Conflict Resolution

When docs conflict:

1. **Check the code** - What does the actual implementation say?
2. **Check git history** - Which doc was updated more recently?
3. **Ask user** - "I found conflicting info about X. Which is correct?"
4. **Update both** - Ensure .claude/ and doc/ agree

Never silently pick one version - always surface conflicts to user.
