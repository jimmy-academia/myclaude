#!/bin/bash
# Push personal Claude configs from myclaude repo to ~/.claude/
#
# Usage: ./scripts/personal-push.sh
#
# This copies:
#   - personal/agents/*    -> ~/.claude/agents/
#   - personal/commands/*  -> ~/.claude/commands/
#   - personal/rules/*     -> ~/.claude/rules/
#   - personal/skills/*    -> ~/.claude/skills/

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PERSONAL_DIR="$REPO_DIR/personal"
CLAUDE_HOME="$HOME/.claude"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "Syncing personal configs to ~/.claude/"
echo "Source: $PERSONAL_DIR"
echo "Target: $CLAUDE_HOME"
echo ""

# Create target directories if they don't exist
mkdir -p "$CLAUDE_HOME"/{agents,commands,rules,skills}

# Sync each directory
for dir in agents commands rules skills; do
    if [ -d "$PERSONAL_DIR/$dir" ]; then
        echo -e "${YELLOW}Syncing $dir...${NC}"
        cp -r "$PERSONAL_DIR/$dir"/* "$CLAUDE_HOME/$dir/" 2>/dev/null || true
        echo -e "${GREEN}  Done${NC}"
    fi
done

echo ""
echo -e "${GREEN}Sync complete!${NC}"
echo ""
echo "Synced files:"
find "$CLAUDE_HOME"/{agents,commands,rules,skills} -type f -name "*.md" 2>/dev/null | sort
