# Claude Code Best Practices Repository

The canonical source of truth for Claude Code skills, rules, and agents.

## Quick Commands

| Command | Purpose |
|---------|---------|
| `/push personal` | Push personal/ → ~/.claude/ |
| `/push project <target>` | Push project/ → sibling project |
| `/pull personal` | Pull ~/.claude/ → personal/ |
| `/pull project <source>` | Pull sibling project → project/ |
| `/howto` | Show usage guide |

## Purpose

1. **Maintain best practices** - Central repository for proven Claude Code patterns
2. **Sync from other projects** - When improvements are discovered in active projects, bring them back here
3. **Initialize new projects** - Use this as the template when starting new projects

## Architecture

Three-tier config management with bidirectional sync:

| Directory | Syncs With | Scope |
|-----------|------------|-------|
| `personal/` | `~/.claude/` | Device-wide (agents, commands, rules, skills) |
| `project/` | Sibling `.claude/` dirs | Project templates (skills, rules) |
| `.claude/` | N/A | This repo's own tools |

```
myclaude/
├── personal/                  # Device-wide configs → ~/.claude/
│   ├── agents/                # 7 agents (dogit, pypro, ppp, etc.)
│   ├── commands/              # 6 commands (doc, orient, etc.)
│   ├── rules/                 # 3 rules (git-workflow, session-startup, etc.)
│   └── skills/                # 4 skills (doc-keeper, quick-doc, etc.)
├── project/                   # Project templates → sibling .claude/ dirs
│   ├── skills/
│   │   ├── hello/             # Session startup - context recovery
│   │   └── bye/               # Clean exit - session persistence
│   └── rules/
│       └── protected-dirs.md  # Prevent accidental data deletion
├── scripts/
│   ├── personal-push.sh       # personal/ → ~/.claude/
│   ├── personal-pull.sh       # ~/.claude/ → personal/
│   ├── project-push.sh        # project/ → sibling .claude/ dirs
│   └── project-pull.sh        # sibling .claude/ → project/
├── .claude/                   # This repo's own tools
│   ├── commands/              # /push, /pull, /howto
│   ├── skills/                # hello, bye for this repo
│   └── rules/                 # Rules for this repo
└── README.md
```

## Personal Configs (`personal/`)

Device-wide Claude Code configs that apply across all projects. Synced to `~/.claude/`.

**Agents** (7):
- `dogit.md` - Git commit + push with auto-generated messages
- `pypro.md` - Python code organization
- `ppp.md` - Prompt engineering patterns
- `code-reviewer.md` - Code review agent
- `commit-helper.md` - Meaningful git commits
- `doc-sync.md` - Documentation synchronization
- `experiment-runner.md` - ML experiment runner

**Commands** (6):
- `/doc` - Quick documentation capture
- `/orient` - Project orientation
- `/smart-commit` - Create meaningful commits
- `/sync-docs` - Sync AI memory with human docs
- `/add-method` - Add to registry-based codebases
- `/run-exp` - Run experiments

**Rules** (3):
- `session-startup.md` - Auto-run /hello at session start
- `git-workflow.md` - Commit message standards
- `python-research.md` - Python/UV conventions

**Skills** (4):
- `doc-keeper/` - Auto-trigger after code changes
- `quick-doc/` - Capture context on "doc this"
- `python-research/` - Python ML project expertise
- `registry-pattern/` - Registry/factory pattern help

## Project Templates (`project/`)

Templates for initializing new projects with session persistence and safety rules.

**Skills**:
- `hello/` - Session startup, context recovery
- `bye/` - Clean exit, session persistence

**Rules**:
- `protected-dirs.md` - Protect results/, output/, data/ from deletion

## Common Workflows

### New Machine Setup

```bash
git clone <repo-url> myclaude
cd myclaude
./scripts/personal-push.sh
```

### Capture Local Changes

```
/pull personal     # Pull from ~/.claude/ to personal/
```

### Initialize a New Project

```
/push project ../my-new-project
```

### Pull Improvements from a Project

```
/pull project ../dev-ADDM                   # Pull all
/pull project ../dev-ADDM skills/hello      # Pull specific skill
```

### Propagate Updates to All Projects

```
/push project ../sandbox
/push project ../dev-ADDM
/push project ../anot
```

## Core Patterns

### 1. Session Persistence (/hello + /bye)

**Problem**: Claude has no memory between sessions.

**Solution**:
- `/bye` writes session context to `docs/logs/session_YYYY-MM-DD_<topic>.md`
- `/hello` reads recent logs and produces a briefing
- `session-startup.md` auto-triggers /hello behavior

### 2. Protected Directories

**Problem**: Accidental `rm -rf` deletes irreplaceable experiment data.

**Solution**: `protected-dirs.md` rule warns against:
- Deleting `results/`, `output/`, `logs/`, `data/`
- Running `git clean -fd`
- Any destructive command on result files

### 3. Registry/Factory Pattern

**Problem**: Adding new methods/schemes/benchmarks to a codebase.

**Solution**: Document the registry pattern in CLAUDE.md, use `registry-pattern` skill.

### 4. Project Memory (CLAUDE.md)

Each project has a `.claude/CLAUDE.md` with:
- Quick reference commands
- Critical rules (NEVER do X)
- Architecture overview
- Current status
- Key file locations

## Source Projects

Active projects that contribute patterns back to this repository:

- **dev-ADDM**: PolicyIR system, Batch API, 72-task benchmark
- **anot**: Three-phase design, attack testing, method registry
- **MOTO**: Scheme/Benchmark registries, meta-optimization

## Contributing Back

When working in other projects and you discover:
- A better skill implementation
- A useful new rule
- An improved agent pattern

Use `/pull project <source>` to bring improvements back here.
