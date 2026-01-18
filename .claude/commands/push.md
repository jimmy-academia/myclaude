# /push - Push Configs to Target

Push Claude configs from myclaude to their destinations.

## Usage

```
/push personal          # Push personal/ to ~/.claude/
/push project <target>  # Push project/ to <target>/.claude/
```

## Behavior

### `/push personal`

Runs `scripts/personal-push.sh` to sync:
- `personal/agents/*` → `~/.claude/agents/`
- `personal/commands/*` → `~/.claude/commands/`
- `personal/rules/*` → `~/.claude/rules/`
- `personal/skills/*` → `~/.claude/skills/`

### `/push project <target>`

Runs `scripts/project-push.sh <target>` to sync:
- `project/skills/*` → `<target>/.claude/skills/`
- `project/rules/*` → `<target>/.claude/rules/`

If no target specified, lists available sibling projects.

## Examples

```
/push personal                    # Update ~/.claude/ from personal/
/push project ../sandbox          # Push templates to sandbox project
/push project ../dev-ADDM         # Push templates to dev-ADDM
```

## Implementation

Run the appropriate script:

```bash
# For personal
./scripts/personal-push.sh

# For project
./scripts/project-push.sh <target>
```

## Related

- `/pull` - Pull configs from sources
- `/howto` - Overall usage guide
