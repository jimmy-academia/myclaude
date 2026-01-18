#!/bin/bash
# Push project-level Claude configs to sibling project .claude/ directories
#
# Usage: ./scripts/project-push.sh [target-project]
#
# Examples:
#   ./scripts/project-push.sh ../sandbox     # Push to specific project
#   ./scripts/project-push.sh                # Interactive mode: list siblings
#
# This copies:
#   - project/skills/*  -> <target>/.claude/skills/
#   - project/rules/*   -> <target>/.claude/rules/

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PROJECT_DIR="$REPO_DIR/project"
SIBLING_DIR="$(cd "$REPO_DIR/.." && pwd)"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}Error: project/ directory not found${NC}"
    exit 1
fi

# If target specified, push to it
if [ -n "$1" ]; then
    TARGET="$1"

    if [ ! -d "$TARGET" ]; then
        echo -e "${RED}Error: Target directory does not exist: $TARGET${NC}"
        exit 1
    fi

    TARGET_CLAUDE="$TARGET/.claude"

    echo "Pushing project configs to: $TARGET_CLAUDE"
    echo ""

    # Create target directories if they don't exist
    mkdir -p "$TARGET_CLAUDE"/{skills,rules}

    # Push skills (directories)
    if [ -d "$PROJECT_DIR/skills" ]; then
        echo -e "${YELLOW}Pushing skills...${NC}"
        for skill in "$PROJECT_DIR/skills"/*; do
            if [ -d "$skill" ]; then
                skill_name=$(basename "$skill")
                echo -e "  ${BLUE}$skill_name${NC}"
                cp -r "$skill" "$TARGET_CLAUDE/skills/"
            fi
        done
        echo -e "${GREEN}  Done${NC}"
    fi

    # Push rules (files)
    if [ -d "$PROJECT_DIR/rules" ]; then
        echo -e "${YELLOW}Pushing rules...${NC}"
        for rule in "$PROJECT_DIR/rules"/*.md; do
            if [ -f "$rule" ]; then
                rule_name=$(basename "$rule")
                echo -e "  ${BLUE}$rule_name${NC}"
                cp "$rule" "$TARGET_CLAUDE/rules/"
            fi
        done
        echo -e "${GREEN}  Done${NC}"
    fi

    echo ""
    echo -e "${GREEN}Push complete!${NC}"

else
    # Interactive mode: list sibling projects
    echo "Available sibling projects with .claude/ directories:"
    echo ""

    for dir in "$SIBLING_DIR"/*/; do
        dir_name=$(basename "$dir")
        if [ "$dir_name" != "myclaude" ] && [ -d "$dir/.claude" ]; then
            echo -e "  ${BLUE}$dir_name${NC}"
        fi
    done

    echo ""
    echo "Usage: $0 <target-project>"
    echo ""
    echo "Example:"
    echo "  $0 ../sandbox"
    echo "  $0 ../dev-ADDM"
fi
