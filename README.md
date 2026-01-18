# myclaude

Curated Claude Code skills, rules, and patterns for ML/research projects.

## Quick Start

### New Machine Setup

```bash
git clone <repo-url> myclaude
cd myclaude
./scripts/personal-push.sh    # Install personal configs to ~/.claude/
```

### Initialize a New Project

```bash
./scripts/project-push.sh ../my-project    # Push templates to project
```

## Architecture

Three-tier config management with bidirectional sync:

| Directory | Syncs With | Scope |
|-----------|------------|-------|
| `personal/` | `~/.claude/` | Device-wide (agents, commands, rules, skills) |
| `project/` | Sibling `.claude/` dirs | Project templates (skills, rules) |
| `.claude/` | N/A | This repo's own tools |

```
myclaude/
├── personal/                  # Device-wide → ~/.claude/
│   ├── agents/                # 7 agents
│   ├── commands/              # 6 commands
│   ├── rules/                 # 3 rules
│   └── skills/                # 4 skills
├── project/                   # Templates → sibling projects
│   ├── skills/hello/          # Session startup
│   ├── skills/bye/            # Clean exit
│   └── rules/protected-dirs.md
├── scripts/
│   ├── personal-push.sh       # personal/ → ~/.claude/
│   ├── personal-pull.sh       # ~/.claude/ → personal/
│   ├── project-push.sh        # project/ → sibling .claude/
│   └── project-pull.sh        # sibling .claude/ → project/
└── .claude/                   # This repo's configs
```

## Commands

| Command | Purpose |
|---------|---------|
| `/push personal` | Push personal/ → ~/.claude/ |
| `/push project <target>` | Push project/ → sibling project |
| `/pull personal` | Pull ~/.claude/ → personal/ |
| `/pull project <source>` | Pull sibling project → project/ |
| `/howto` | Show usage guide |

## Core Patterns

### Session Persistence (/hello + /bye)

```
Session 1:
  ... work ...
  /bye  → writes docs/logs/session_2025-01-18_topic.md

Session 2:
  /hello  → reads logs, produces briefing
  ... continue work ...
```

### Protected Directories

Never auto-delete: `results/`, `output/`, `logs/`, `data/`

## Scripts

```bash
# Personal configs (device-wide)
./scripts/personal-push.sh       # Install to ~/.claude/
./scripts/personal-pull.sh       # Capture changes from ~/.claude/

# Project templates
./scripts/project-push.sh ../sandbox           # Push to project
./scripts/project-pull.sh ../dev-ADDM          # Pull from project
./scripts/project-pull.sh ../anot skills/hello # Pull specific skill
```

## What's Included

### Personal Configs (`personal/`)

**Agents**: dogit, pypro, ppp, code-reviewer, commit-helper, doc-sync, experiment-runner

**Commands**: /doc, /orient, /smart-commit, /sync-docs, /add-method, /run-exp

**Rules**: session-startup, git-workflow, python-research

**Skills**: doc-keeper, quick-doc, python-research, registry-pattern

### Project Templates (`project/`)

**Skills**: hello (session startup), bye (clean exit)

**Rules**: protected-dirs (prevent data deletion)

## License

MIT
