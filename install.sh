#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
REPO_SKILLS_DIR="$SCRIPT_DIR/skills"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

get_skill_description() {
    local skill_dir="$1"
    local skill_md="$skill_dir/SKILL.md"

    if [ ! -f "$skill_md" ]; then
        echo "No description available"
        return
    fi

    local in_frontmatter=false
    local in_description=false
    local description=""

    while IFS= read -r line; do
        if [ "$line" = "---" ]; then
            if [ "$in_frontmatter" = true ]; then
                break
            fi
            in_frontmatter=true
            continue
        fi

        if [ "$in_frontmatter" = true ]; then
            if [[ "$line" =~ ^description: ]]; then
                local after_key="${line#description:}"
                after_key="${after_key#"${after_key%%[![:space:]]*}"}"

                if [ "$after_key" = "|" ] || [ "$after_key" = ">" ] || [ -z "$after_key" ]; then
                    in_description=true
                else
                    description="$after_key"
                    break
                fi
                continue
            fi

            if [ "$in_description" = true ]; then
                if [[ "$line" =~ ^[[:space:]] ]]; then
                    local trimmed="${line#"${line%%[![:space:]]*}"}"
                    if [ -n "$description" ]; then
                        description="$description $trimmed"
                    else
                        description="$trimmed"
                    fi
                else
                    break
                fi
            fi
        fi
    done < "$skill_md"

    if [ ${#description} -gt 80 ]; then
        echo "${description:0:77}..."
    else
        echo "$description"
    fi
}

skill_exists() {
    local skill="$1"
    [ -d "$REPO_SKILLS_DIR/$skill" ]
}

skill_installed() {
    local skill="$1"
    local target="$SKILLS_DIR/$skill"

    if [ -L "$target" ]; then
        local link_target=$(readlink "$target")
        [[ "$link_target" == "$REPO_SKILLS_DIR/$skill" || "$link_target" == "$REPO_SKILLS_DIR/$skill/" ]]
    else
        return 1
    fi
}

cmd_list() {
    echo "Available skills:"
    echo ""

    for skill_dir in "$REPO_SKILLS_DIR/"*/; do
        if [ -d "$skill_dir" ]; then
            local skill_name=$(basename "$skill_dir")
            local description=$(get_skill_description "$skill_dir")
            printf "  ${GREEN}%-25s${NC} %s\n" "$skill_name" "$description"
        fi
    done
    echo ""
}

cmd_add() {
    if [ $# -eq 0 ]; then
        echo -e "${RED}Error: No skill specified${NC}"
        echo "Usage: $0 add <skill> [skill2] ..."
        echo ""
        echo "Run '$0 list' to see available skills"
        exit 1
    fi

    mkdir -p "$SKILLS_DIR"

    local errors=0

    for skill in "$@"; do
        if ! skill_exists "$skill"; then
            echo -e "${RED}Error: Skill '$skill' not found${NC}"
            echo "Run '$0 list' to see available skills"
            errors=1
            continue
        fi

        local target="$SKILLS_DIR/$skill"
        local source="$REPO_SKILLS_DIR/$skill"

        if skill_installed "$skill"; then
            echo -e "${YELLOW}Skipped: '$skill' is already installed${NC}"
            continue
        fi

        if [ -e "$target" ]; then
            if [ -L "$target" ]; then
                echo -e "${YELLOW}Warning: '$skill' exists but points elsewhere, skipping${NC}"
                echo "  Current target: $(readlink "$target")"
            else
                echo -e "${YELLOW}Warning: '$skill' exists as a file/directory, skipping${NC}"
            fi
            continue
        fi

        ln -sf "$source" "$target"
        echo -e "${GREEN}Installed: $skill${NC}"
    done

    [ $errors -eq 0 ]
}

cmd_remove() {
    if [ $# -eq 0 ]; then
        echo -e "${RED}Error: No skill specified${NC}"
        echo "Usage: $0 remove <skill> [skill2] ..."
        exit 1
    fi

    for skill in "$@"; do
        local target="$SKILLS_DIR/$skill"

        if [ ! -e "$target" ] && [ ! -L "$target" ]; then
            echo -e "${YELLOW}Skipped: '$skill' is not installed${NC}"
            continue
        fi

        if [ -L "$target" ]; then
            local link_target=$(readlink "$target")
            if [[ "$link_target" == "$REPO_SKILLS_DIR/$skill" || "$link_target" == "$REPO_SKILLS_DIR/$skill/" ]]; then
                rm "$target"
                echo -e "${GREEN}Removed: $skill${NC}"
            else
                echo -e "${YELLOW}Warning: '$skill' points to a different location, skipping${NC}"
                echo "  Current target: $link_target"
            fi
        else
            echo -e "${YELLOW}Warning: '$skill' is not a symlink, skipping${NC}"
        fi
    done
}

cmd_status() {
    echo "Skill status:"
    echo ""

    for skill_dir in "$REPO_SKILLS_DIR/"*/; do
        if [ -d "$skill_dir" ]; then
            local skill_name=$(basename "$skill_dir")

            if skill_installed "$skill_name"; then
                echo -e "  ${GREEN}[installed]${NC} $skill_name"
            else
                echo -e "  [ ] $skill_name"
            fi
        fi
    done
    echo ""
    echo "Target directory: $SKILLS_DIR"
}

cmd_all() {
    echo "Installing all skills..."
    echo ""

    mkdir -p "$SKILLS_DIR"

    for skill_dir in "$REPO_SKILLS_DIR/"*/; do
        if [ -d "$skill_dir" ]; then
            local skill_name=$(basename "$skill_dir")
            local target="$SKILLS_DIR/$skill_name"
            local source="$REPO_SKILLS_DIR/$skill_name"

            if [ -L "$target" ]; then
                echo "  Updating: $skill_name"
                rm "$target"
            elif [ -d "$target" ]; then
                echo -e "  ${YELLOW}Warning: $skill_name exists as directory, skipping${NC}"
                continue
            else
                echo "  Installing: $skill_name"
            fi

            ln -sf "$source" "$target"
        fi
    done

    echo ""
    echo -e "${GREEN}Done!${NC} Skills installed to $SKILLS_DIR"
}

cmd_help() {
    echo "Claude Code Skills Installer"
    echo ""
    echo "Usage: $0 <command> [args]"
    echo ""
    echo "Commands:"
    echo "  list              Show available skills with descriptions"
    echo "  add <skill>...    Install specific skill(s)"
    echo "  remove <skill>... Remove specific skill(s)"
    echo "  status            Show installed vs available skills"
    echo "  all               Install all skills"
    echo "  help              Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 list                    # See what's available"
    echo "  $0 add wrap-up             # Install the wrap-up skill"
    echo "  $0 remove wrap-up          # Uninstall a skill"
    echo "  $0 status                  # Check what's installed"
    echo "  $0 all                     # Install everything"
    echo ""
}

case "${1:-}" in
    list)
        cmd_list
        ;;
    add)
        shift
        cmd_add "$@"
        ;;
    remove)
        shift
        cmd_remove "$@"
        ;;
    status)
        cmd_status
        ;;
    all)
        cmd_all
        ;;
    help|--help|-h)
        cmd_help
        ;;
    *)
        cmd_help
        ;;
esac
