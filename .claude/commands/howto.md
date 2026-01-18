# /howto - myclaude Usage Guide

Quick reference for using the myclaude configuration management system.

## Architecture Overview

```
myclaude/
├── personal/          # Device-wide configs → ~/.claude/
│   ├── agents/        # Background agents (dogit, pypro, etc.)
│   ├── commands/      # User-invokable commands
│   ├── rules/         # Always-on behavioral rules
│   └── skills/        # On-demand skill instructions
│
├── project/           # Project templates → sibling .claude/ dirs
│   ├── skills/        # Session persistence (hello, bye)
│   └── rules/         # Protected directories, etc.
│
├── scripts/           # Sync scripts
│   ├── personal-push.sh   # personal/ → ~/.claude/
│   ├── personal-pull.sh   # ~/.claude/ → personal/
│   ├── project-push.sh    # project/ → sibling projects
│   └── project-pull.sh    # sibling projects → project/
│
└── .claude/           # This repo's own configs
    ├── commands/      # /push, /pull, /howto
    ├── skills/        # hello, bye for this repo
    └── rules/         # Rules for this repo
```

## Two Ways to Invoke

| Interface | When to Use | Example |
|-----------|-------------|---------|
| **Commands** (`/push`, `/pull`) | Inside Claude sessions | `/push personal` |
| **Scripts** (`scripts/*.sh`) | Terminal, CI, automation | `./scripts/personal-push.sh` |

Commands are wrappers that tell Claude to run the underlying scripts.

## Key Commands

| Command | Script Equivalent |
|---------|-------------------|
| `/push personal` | `./scripts/personal-push.sh` |
| `/push project <target>` | `./scripts/project-push.sh <target>` |
| `/pull personal` | `./scripts/personal-pull.sh` |
| `/pull project <source>` | `./scripts/project-pull.sh <source>` |
| `/howto` | (no script) |

## Common Workflows

### 1. New Machine Setup

After cloning myclaude on a new machine:

```bash
./scripts/personal-push.sh
```

This installs all personal configs (agents, commands, rules, skills) to `~/.claude/`.

### 2. Capture Local Changes

If you've made changes directly in `~/.claude/`:

```
/pull personal
```

Then commit the changes to myclaude.

### 3. Initialize a New Project

To add hello/bye session persistence to a project:

```
/push project ../my-new-project
```

### 4. Pull Improvements from a Project

If a project has better versions of skills/rules:

```
/pull project ../dev-ADDM skills/hello
```

### 5. Propagate Updates to All Projects

After updating project templates:

```
/push project ../sandbox
/push project ../dev-ADDM
/push project ../anot
```

## What Goes Where

| Type | personal/ | project/ |
|------|-----------|----------|
| Agents (dogit, pypro) | Yes | No |
| Commands (/doc, /orient) | Yes | No |
| Global rules (git-workflow) | Yes | No |
| Session skills (hello, bye) | No | Yes |
| Project rules (protected-dirs) | No | Yes |

## Tips

1. **Don't duplicate**: Don't put the same config in both personal/ and project/
2. **Personal = ~/.claude/**: Personal configs apply to ALL projects on the device
3. **Project = templates**: Project configs are templates pushed to specific projects
4. **Pull before push**: If unsure about state, pull first to avoid losing changes

## Related Files

- `README.md` - Full documentation
- `.claude/CLAUDE.md` - Project rules for Claude
- `personal/README.md` - Personal config details (if exists)
