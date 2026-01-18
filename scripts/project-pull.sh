#!/bin/bash
# Pull project-level Claude configs from sibling projects to myclaude/project/
#
# Usage: ./scripts/project-pull.sh [source-project] [component]
#
# Examples:
#   ./scripts/project-pull.sh                           # Interactive mode
#   ./scripts/project-pull.sh ../dev-ADDM               # Pull all from project
#   ./scripts/project-pull.sh ../dev-ADDM skills/hello  # Pull specific skill
#   ./scripts/project-pull.sh ../anot rules/protected-dirs.md  # Pull specific rule
#
# This copies:
#   - <source>/.claude/skills/*  -> project/skills/
#   - <source>/.claude/rules/*   -> project/rules/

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

# Create project directories if they don't exist
mkdir -p "$PROJECT_DIR"/{skills,rules}

if [ -n "$1" ]; then
    SOURCE="$1"
    COMPONENT="$2"

    if [ ! -d "$SOURCE" ]; then
        echo -e "${RED}Error: Source directory does not exist: $SOURCE${NC}"
        exit 1
    fi

    SOURCE_CLAUDE="$SOURCE/.claude"

    if [ ! -d "$SOURCE_CLAUDE" ]; then
        echo -e "${RED}Error: No .claude/ directory in $SOURCE${NC}"
        exit 1
    fi

    SOURCE_NAME=$(basename "$(cd "$SOURCE" && pwd)")
    echo "Pulling from: $SOURCE_NAME"
    echo ""

    if [ -n "$COMPONENT" ]; then
        # Pull specific component
        if [[ "$COMPONENT" == skills/* ]]; then
            skill_name="${COMPONENT#skills/}"
            if [ -d "$SOURCE_CLAUDE/skills/$skill_name" ]; then
                echo -e "${YELLOW}Pulling skill: $skill_name${NC}"
                cp -r "$SOURCE_CLAUDE/skills/$skill_name" "$PROJECT_DIR/skills/"
                echo -e "${GREEN}  Done${NC}"
            else
                echo -e "${RED}Skill not found: $skill_name${NC}"
                exit 1
            fi
        elif [[ "$COMPONENT" == rules/* ]]; then
            rule_name="${COMPONENT#rules/}"
            if [ -f "$SOURCE_CLAUDE/rules/$rule_name" ]; then
                echo -e "${YELLOW}Pulling rule: $rule_name${NC}"
                cp "$SOURCE_CLAUDE/rules/$rule_name" "$PROJECT_DIR/rules/"
                echo -e "${GREEN}  Done${NC}"
            else
                echo -e "${RED}Rule not found: $rule_name${NC}"
                exit 1
            fi
        else
            echo -e "${RED}Unknown component type: $COMPONENT${NC}"
            echo "Use: skills/<name> or rules/<filename>"
            exit 1
        fi
    else
        # Pull all from source

        # Pull skills (directories)
        if [ -d "$SOURCE_CLAUDE/skills" ]; then
            echo -e "${YELLOW}Pulling skills...${NC}"
            for skill in "$SOURCE_CLAUDE/skills"/*; do
                if [ -d "$skill" ]; then
                    skill_name=$(basename "$skill")
                    echo -e "  ${BLUE}$skill_name${NC}"
                    cp -r "$skill" "$PROJECT_DIR/skills/"
                fi
            done
            echo -e "${GREEN}  Done${NC}"
        fi

        # Pull rules (files)
        if [ -d "$SOURCE_CLAUDE/rules" ]; then
            echo -e "${YELLOW}Pulling rules...${NC}"
            for rule in "$SOURCE_CLAUDE/rules"/*.md; do
                if [ -f "$rule" ]; then
                    rule_name=$(basename "$rule")
                    echo -e "  ${BLUE}$rule_name${NC}"
                    cp "$rule" "$PROJECT_DIR/rules/"
                fi
            done
            echo -e "${GREEN}  Done${NC}"
        fi
    fi

    echo ""
    echo -e "${GREEN}Pull complete!${NC}"

else
    # Interactive mode: list sibling projects
    echo "Available sibling projects with .claude/ directories:"
    echo ""

    for dir in "$SIBLING_DIR"/*/; do
        dir_name=$(basename "$dir")
        if [ "$dir_name" != "myclaude" ] && [ -d "$dir/.claude" ]; then
            echo -e "  ${BLUE}$dir_name${NC}"

            # List skills
            if [ -d "$dir/.claude/skills" ]; then
                for skill in "$dir/.claude/skills"/*/; do
                    if [ -d "$skill" ]; then
                        echo -e "    skills/$(basename "$skill")"
                    fi
                done
            fi

            # List rules
            if [ -d "$dir/.claude/rules" ]; then
                for rule in "$dir/.claude/rules"/*.md; do
                    if [ -f "$rule" ]; then
                        echo -e "    rules/$(basename "$rule")"
                    fi
                done
            fi
        fi
    done

    echo ""
    echo "Usage:"
    echo "  $0 <source-project>                  # Pull all"
    echo "  $0 <source-project> skills/<name>    # Pull specific skill"
    echo "  $0 <source-project> rules/<file>     # Pull specific rule"
    echo ""
    echo "Examples:"
    echo "  $0 ../dev-ADDM"
    echo "  $0 ../dev-ADDM skills/hello"
    echo "  $0 ../anot rules/protected-dirs.md"
fi
