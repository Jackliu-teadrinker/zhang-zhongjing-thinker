#!/bin/bash
# install_as_skill.sh — Install zhang-zhongjing-thinker to the target agent's skills directory.
#
# Usage:
#   bash install_as_skill.sh --target hermes
#   bash install_as_skill.sh --target codex
#   bash install_as_skill.sh --target claude
#   bash install_as_skill.sh --target openclaw
#   bash install_as_skill.sh --target auto   # auto-detect from environment
#
# Default install location per target:
#   hermes   -> $HOME/.hermes/skills/zhang-zhongjing-thinker
#   codex    -> ${CODEX_HOME:-$HOME/.codex}/skills/zhang-zhongjing-thinker
#   claude   -> $HOME/.claude/skills/zhang-zhongjing-thinker
#   openclaw -> $HOME/skills/zhang-zhongjing-thinker

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_info()    { echo -e "${BLUE}(i)  $1${NC}"; }
print_success() { echo -e "${GREEN}[OK] $1${NC}"; }
print_warning() { echo -e "${YELLOW}(!)  $1${NC}"; }
print_error()   { echo -e "${RED}[X] $1${NC}"; }
print_header()  { echo ""; echo "========================================"; echo "$1"; echo "========================================"; echo ""; }

TARGET="auto"

parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --target)
                TARGET="${2:-}"
                shift 2
                ;;
            --target=*)
                TARGET="${1#*=}"
                shift
                ;;
            -h|--help)
                echo "Usage: bash install_as_skill.sh [--target auto|hermes|codex|claude|openclaw]"
                exit 0
                ;;
            *)
                print_error "Unknown argument: $1"
                echo "Usage: bash install_as_skill.sh [--target auto|hermes|codex|claude|openclaw]"
                exit 1
                ;;
        esac
    done
}

resolve_install_target() {
    case "$TARGET" in
        auto)
            # Priority: hermes > codex > claude > openclaw
            if [ -d "$HOME/.hermes" ]; then
                echo "hermes"
            elif [ -n "${CODEX_HOME:-}" ]; then
                echo "codex"
            elif [ -d "$HOME/.codex" ]; then
                echo "codex"
            elif [ -d "$HOME/.claude" ]; then
                echo "claude"
            else
                echo "openclaw"
            fi
            ;;
        hermes|codex|claude|openclaw)
            echo "$TARGET"
            ;;
        *)
            print_error "Unsupported target: $TARGET"
            echo "Options: auto | hermes | codex | claude | openclaw"
            exit 1
            ;;
    esac
}

resolve_skill_dir() {
    case "$1" in
        hermes)
            echo "$HOME/.hermes/skills/zhang-zhongjing-thinker"
            ;;
        codex)
            echo "${CODEX_HOME:-$HOME/.codex}/skills/zhang-zhongjing-thinker"
            ;;
        claude)
            echo "$HOME/.claude/skills/zhang-zhongjing-thinker"
            ;;
        openclaw)
            echo "$HOME/skills/zhang-zhongjing-thinker"
            ;;
    esac
}

resolve_agent_label() {
    case "$1" in
        hermes)
            echo "Hermes Agent"
            ;;
        codex)
            echo "Codex"
            ;;
        claude)
            echo "Claude Code"
            ;;
        openclaw)
            echo "OpenClaw"
            ;;
    esac
}

main() {
    parse_args "$@"

    print_header "zhang-zhongjing-thinker — install"

    INSTALL_TARGET="$(resolve_install_target)"
    SKILL_DIR="$(resolve_skill_dir "$INSTALL_TARGET")"
    AGENT_LABEL="$(resolve_agent_label "$INSTALL_TARGET")"

    print_info "Target agent: $AGENT_LABEL"
    print_info "Target directory: $SKILL_DIR"

    if [ -d "$SKILL_DIR" ]; then
        print_warning "Skill directory already exists: $SKILL_DIR"
        read -p "Overwrite? (y/N) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_info "Cancelled"
            exit 0
        fi
        rm -rf "$SKILL_DIR"
    fi

    print_info "Creating skill directory..."
    mkdir -p "$SKILL_DIR"

    print_info "Copying skill files..."
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    # Use cp -R (rsync may not be available on all systems; especially Windows git-bash)
    cp -R "$SCRIPT_DIR/SKILL.md" "$SCRIPT_DIR/LICENSE" "$SCRIPT_DIR/README.md" "$SKILL_DIR/" 2>/dev/null || true

    if [ -d "$SCRIPT_DIR/references" ]; then
        cp -R "$SCRIPT_DIR/references" "$SKILL_DIR/"
    fi

    if [ -d "$SCRIPT_DIR/docs" ]; then
        cp -R "$SCRIPT_DIR/docs" "$SKILL_DIR/"
    fi

    # Excluded: .git, .gitignore (development files, not part of skill)
    if [ -f "$SCRIPT_DIR/.gitignore" ]; then
        print_info "(Skipping .gitignore — not part of skill runtime)"
    fi

    print_header "Install complete"
    print_success "Installed to $SKILL_DIR"
    print_info "Restart $AGENT_LABEL to load the skill"
    print_info ""
    print_info "Recommended companion: install nihaisha-tcm as well"
    print_info "  https://github.com/JuneYaooo/nihaixa-tcm"
    print_info ""
    print_info "Medical disclaimer: This skill is for course study only."
    print_info "  Not for medical diagnosis, prescriptions, dosage, or acupuncture operations."
}

trap 'print_error "Install failed"; exit 1' ERR

main "$@"