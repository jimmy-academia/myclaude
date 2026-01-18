#!/bin/bash
# Pull personal Claude configs from ~/.claude/ to myclaude repo
#
# Usage: ./scripts/personal-pull.sh
#
# This copies:
#   - ~/.claude/agents/*    -> personal/agents/
#   - ~/.claude/commands/*  -> personal/commands/
#   - ~/.claude/rules/*     -> personal/rules/
#   - ~/.claude/skills/*    -> personal/skills/

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PERSONAL_DIR="$REPO_DIR/personal"
CLAUDE_HOME="$HOME/.claude"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "Pulling personal configs from ~/.claude/"
echo "Source: $CLAUDE_HOME"
echo "Target: $PERSONAL_DIR"
echo ""

if [ ! -d "$CLAUDE_HOME" ]; then
    echo -e "${RED}Error: $CLAUDE_HOME does not exist${NC}"
    exit 1
fi

# Create target directories if they don't exist
mkdir -p "$PERSONAL_DIR"/{agents,commands,rules,skills}

# Sync each directory
for dir in agents commands rules skills; do
    if [ -d "$CLAUDE_HOME/$dir" ]; then
        echo -e "${YELLOW}Pulling $dir...${NC}"
        # Use rsync for better handling of directories with subdirs (skills)
        rsync -av --exclude='.DS_Store' "$CLAUDE_HOME/$dir/" "$PERSONAL_DIR/$dir/" 2>/dev/null || \
            cp -r "$CLAUDE_HOME/$dir"/* "$PERSONAL_DIR/$dir/" 2>/dev/null || true
        echo -e "${GREEN}  Done${NC}"
    else
        echo -e "${YELLOW}Skipping $dir (not found in ~/.claude/)${NC}"
    fi
done

echo ""
echo -e "${GREEN}Pull complete!${NC}"
echo ""
echo "Pulled files:"
find "$PERSONAL_DIR"/{agents,commands,rules,skills} -type f -name "*.md" 2>/dev/null | sort
