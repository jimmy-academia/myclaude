# /pull - Pull Configs from Sources

Pull Claude configs from their sources into myclaude.

## Usage

```
/pull personal                      # Pull ~/.claude/ to personal/
/pull project <source>              # Pull <source>/.claude/ to project/
/pull project <source> <component>  # Pull specific component
```

## Behavior

### `/pull personal`

Runs `scripts/personal-pull.sh` to sync:
- `~/.claude/agents/*` → `personal/agents/`
- `~/.claude/commands/*` → `personal/commands/`
- `~/.claude/rules/*` → `personal/rules/`
- `~/.claude/skills/*` → `personal/skills/`

### `/pull project <source>`

Runs `scripts/project-pull.sh <source>` to sync:
- `<source>/.claude/skills/*` → `project/skills/`
- `<source>/.claude/rules/*` → `project/rules/`

Can also pull specific components:
- `skills/<name>` - Pull a specific skill
- `rules/<filename>` - Pull a specific rule

If no source specified, lists available sibling projects.

## Examples

```
/pull personal                              # Capture ~/.claude/ changes
/pull project ../dev-ADDM                   # Pull all from dev-ADDM
/pull project ../dev-ADDM skills/hello      # Pull just hello skill
/pull project ../anot rules/protected-dirs.md  # Pull just one rule
```

## Implementation

Run the appropriate script:

```bash
# For personal
./scripts/personal-pull.sh

# For project
./scripts/project-pull.sh <source> [component]
```

## Related

- `/push` - Push configs to targets
- `/howto` - Overall usage guide
