#!/usr/bin/env bash
# ==============================================================================
# CalculiX GraphiX (GLFW Edition) — Universal Uninstaller
#
# 1-Liner Usage:
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/carlomontec/CalculiX-GraphiX-GLFW/main/uninstall.sh)"
#
# Local Usage:
#   ./uninstall.sh
# ==============================================================================

set -e

# Color codes
BOLD="\033[1m"
GREEN="\033[0;32m"
BLUE="\033[0;34m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m" # No Color

# Helper for interactive reading (handles stdin pipe and non-TTY safely)
prompt_read() {
    local prompt_msg="$1"
    local default_val="$2"
    local var_name="$3"
    local input_val=""

    if [ -n "$NON_INTERACTIVE" ]; then
        eval "$var_name=\"$default_val\""
        return 0
    fi

    if [ -t 0 ]; then
        read -r -p "$prompt_msg" input_val || true
    elif [ -f "$0" ]; then
        printf "%s" "$prompt_msg"
        IFS= read -r input_val || input_val="$default_val"
    elif (true < /dev/tty) 2>/dev/null; then
        read -r -p "$prompt_msg" input_val < /dev/tty || true
    else
        input_val="$default_val"
    fi

    input_val="${input_val:-$default_val}"
    eval "$var_name=\"$input_val\""
}

echo -e "${BOLD}${BLUE}=====================================================${NC}"
echo -e "${BOLD}${BLUE}   CalculiX GraphiX (GLFW Edition) — Uninstaller     ${NC}"
echo -e "${BOLD}${BLUE}=====================================================${NC}"

# Target install directory (~/.local/bin default, user level)
DEFAULT_INSTALL_DIR="${HOME}/.local/bin"
INSTALL_DIR="${CGX_INSTALL_DIR:-$DEFAULT_INSTALL_DIR}"
SOURCE_DIR="${HOME}/.cgx"
GLOBAL_BIN="/usr/local/bin/cgx_glfw"
GLOBAL_ALIAS="/usr/local/bin/cgx"
GLOBAL_DEV_ALIAS="/usr/local/bin/cgx_dev"

OS_RAW="$(uname -s)"
BIN_EXT=""
if [[ "${OS_RAW}" =~ ^MINGW ]] || [[ "${OS_RAW}" =~ ^MSYS ]] || [[ "${OS_RAW}" =~ ^CYGWIN ]] || [ "${OS_RAW}" = "Windows_NT" ]; then
    BIN_EXT=".exe"
fi

NON_INTERACTIVE=""
KEEP_SOURCE=""
CUSTOM_DIR_SPECIFIED=""

# CLI Argument parsing
while [[ $# -gt 0 ]]; do
    case "$1" in
        -y|--yes)
            NON_INTERACTIVE="1"
            shift
            ;;
        --keep-source)
            KEEP_SOURCE="1"
            shift
            ;;
        --prefix|--bin-dir|--dir)
            if [ -n "$2" ]; then
                INSTALL_DIR="$2"
                INSTALL_DIR="${INSTALL_DIR/#\~/$HOME}"
                CUSTOM_DIR_SPECIFIED="1"
                shift 2
            else
                echo -e "${RED}Error: $1 requires a directory argument.${NC}"
                exit 1
            fi
            ;;
        --help|-h)
            echo "Usage: uninstall.sh [OPTION]"
            echo "Options:"
            echo "  -y, --yes           Non-interactive mode (uninstall without prompting)"
            echo "  --keep-source       Keep cached source build directory (~/.cgx)"
            echo "  --prefix, --dir     Specify custom binary installation directory (Default: ~/.local/bin)"
            echo "  --help, -h          Show this help message"
            exit 0
            ;;
        *)
            echo "Unknown argument: $1"
            exit 1
            ;;
    esac
done

TARGET_BIN="${INSTALL_DIR}/cgx_glfw${BIN_EXT}"
TARGET_ALIAS="${INSTALL_DIR}/cgx${BIN_EXT}"
TARGET_DEV_ALIAS="${INSTALL_DIR}/cgx_dev${BIN_EXT}"

# Detect installed components
FOUND_ITEMS=0
echo -e "\n${BOLD}--> Detecting installed components...${NC}"

if [ -f "${TARGET_BIN}" ] || [ -L "${TARGET_BIN}" ]; then
    echo -e "  [Found] Binary: ${BOLD}${TARGET_BIN}${NC}"
    FOUND_ITEMS=$((FOUND_ITEMS + 1))
fi

if [ -f "${TARGET_ALIAS}" ] || [ -L "${TARGET_ALIAS}" ]; then
    echo -e "  [Found] User Alias (Stable): ${BOLD}${TARGET_ALIAS}${NC}"
    FOUND_ITEMS=$((FOUND_ITEMS + 1))
fi

if [ -f "${TARGET_DEV_ALIAS}" ] || [ -L "${TARGET_DEV_ALIAS}" ]; then
    echo -e "  [Found] User Alias (Dev): ${BOLD}${TARGET_DEV_ALIAS}${NC}"
    FOUND_ITEMS=$((FOUND_ITEMS + 1))
fi

if [ -w "/usr/local/bin" ] && { [ -f "${GLOBAL_BIN}" ] || [ -L "${GLOBAL_BIN}" ]; }; then
    echo -e "  [Found] Global Link: ${BOLD}${GLOBAL_BIN}${NC}"
    FOUND_ITEMS=$((FOUND_ITEMS + 1))
fi

FOUND_APPS=()
if [ "${OS_RAW}" = "Darwin" ]; then
    APP_NAME="CalculiX GraphiX GLFW.app"
    for candidate_app in "/Applications/${APP_NAME}" "${HOME}/Applications/${APP_NAME}" "${CGX_APP_DIR:+${CGX_APP_DIR/#\~/$HOME}/${APP_NAME}}"; do
        if [ -n "${candidate_app}" ] && [ -d "${candidate_app}" ]; then
            already_listed=0
            for existing_app in "${FOUND_APPS[@]}"; do
                if [ "${existing_app}" = "${candidate_app}" ]; then
                    already_listed=1
                    break
                fi
            done
            if [ "$already_listed" -eq 0 ]; then
                FOUND_APPS+=("${candidate_app}")
                echo -e "  [Found] macOS App Bundle: ${BOLD}${candidate_app}${NC}"
                FOUND_ITEMS=$((FOUND_ITEMS + 1))
            fi
        fi
    done
fi

if [ -d "${SOURCE_DIR}" ]; then
    echo -e "  [Found] Build Source Cache: ${BOLD}${SOURCE_DIR}${NC}"
    FOUND_ITEMS=$((FOUND_ITEMS + 1))
fi

if [ "$FOUND_ITEMS" -eq 0 ]; then
    echo -e "${YELLOW}No installed CGX GLFW components found in standard locations.${NC}"
    if [ -z "$NON_INTERACTIVE" ]; then
        prompt_read "Check a custom directory for 'cgx_glfw'? [y/N] " "N" CHECK_CUSTOM
        if [[ "$CHECK_CUSTOM" =~ ^[Yy]$ ]]; then
            prompt_read "Enter custom directory path: " "${DEFAULT_INSTALL_DIR}" CUSTOM_PATH
            CUSTOM_PATH="${CUSTOM_PATH/#\~/$HOME}"
            INSTALL_DIR="${CUSTOM_PATH}"
            TARGET_BIN="${CUSTOM_PATH}/cgx_glfw${BIN_EXT}"
            TARGET_ALIAS="${CUSTOM_PATH}/cgx${BIN_EXT}"
            TARGET_DEV_ALIAS="${CUSTOM_PATH}/cgx_dev${BIN_EXT}"
            if [ -f "${TARGET_BIN}" ] || [ -L "${TARGET_BIN}" ]; then
                echo -e "  [Found] Binary: ${BOLD}${TARGET_BIN}${NC}"
                FOUND_ITEMS=1
            else
                echo -e "${RED}Binary not found at ${TARGET_BIN}. Exiting.${NC}"
                exit 0
            fi
        else
            exit 0
        fi
    else
        exit 0
    fi
fi

# Confirmation prompt
if [ -z "$NON_INTERACTIVE" ]; then
    echo ""
    prompt_read "Are you sure you want to uninstall CalculiX GraphiX (GLFW)? [y/N] " "N" CONFIRM
    if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}Uninstall cancelled.${NC}"
        exit 0
    fi
fi

# 1. Remove user binary & user aliases (no sudo needed)
if [ -f "${TARGET_BIN}" ] || [ -L "${TARGET_BIN}" ]; then
    rm -f "${TARGET_BIN}"
    echo -e "${GREEN}[OK] Removed binary: ${TARGET_BIN}${NC}"
fi

if [ -f "${TARGET_ALIAS}" ] || [ -L "${TARGET_ALIAS}" ]; then
    rm -f "${TARGET_ALIAS}"
    echo -e "${GREEN}[OK] Removed user alias: ${TARGET_ALIAS}${NC}"
fi

if [ -f "${TARGET_DEV_ALIAS}" ] || [ -L "${TARGET_DEV_ALIAS}" ]; then
    rm -f "${TARGET_DEV_ALIAS}"
    echo -e "${GREEN}[OK] Removed dev alias: ${TARGET_DEV_ALIAS}${NC}"
fi

# 2. Clean /usr/local/bin symlink only if writable
if [ -w "/usr/local/bin" ]; then
    rm -f "${GLOBAL_BIN}" "${GLOBAL_ALIAS}" "${GLOBAL_DEV_ALIAS}" 2>/dev/null || true
fi

# 2b. Remove macOS App Bundle if detected and parent directory is writable
if [ "${#FOUND_APPS[@]}" -gt 0 ]; then
    for app_item in "${FOUND_APPS[@]}"; do
        app_parent="$(dirname "${app_item}")"
        if [ -w "${app_parent}" ]; then
            REMOVE_APP="Y"
            if [ -z "$NON_INTERACTIVE" ]; then
                echo ""
                prompt_read "Remove macOS App Bundle (${app_item})? [Y/n] " "Y" REMOVE_APP
            fi
            if [[ "$REMOVE_APP" =~ ^[Yy]$ ]]; then
                rm -rf "${app_item}"
                echo -e "${GREEN}[OK] Removed macOS App Bundle: ${app_item}${NC}"
            else
                echo -e "${YELLOW}Preserved macOS App Bundle: ${app_item}${NC}"
            fi
        else
            echo -e "${YELLOW}Notice: '${app_item}' is in a protected folder (${app_parent}). Drag it to Trash manually to remove it without sudo.${NC}"
        fi
    done
fi

# 3. Clean source cache directory
if [ -d "${SOURCE_DIR}" ]; then
    REMOVE_SRC="Y"
    if [ -z "$NON_INTERACTIVE" ]; then
        echo ""
        prompt_read "Remove source repository build cache (~/.cgx)? [Y/n] " "Y" REMOVE_SRC
    elif [ -n "$KEEP_SOURCE" ]; then
        REMOVE_SRC="N"
    fi

    if [[ "$REMOVE_SRC" =~ ^[Yy]$ ]]; then
        rm -rf "${SOURCE_DIR}"
        echo -e "${GREEN}[OK] Removed build source cache: ${SOURCE_DIR}${NC}"
    else
        echo -e "${YELLOW}Preserved build source cache at: ${SOURCE_DIR}${NC}"
    fi
fi

# 4. Clean PATH entries in shell config
clean_shell_path() {
    local profile="$1"
    if [ -f "$profile" ] && grep -q "# CalculiX GraphiX PATH" "$profile"; then
        local tmp_profile="${profile}.cgxbak"
        awk -v target_line="export PATH=\"${INSTALL_DIR}:\$PATH\"" '
            $0 == "# CalculiX GraphiX PATH" { skip_next=1; next }
            skip_next && ($0 == target_line || $0 ~ /^export PATH=".*\.local\/bin:\$PATH"$/) { skip_next=0; next }
            { skip_next=0; print }
        ' "$profile" > "$tmp_profile" && mv -f "$tmp_profile" "$profile"
        echo -e "${GREEN}[OK] Cleaned PATH entry from ${profile}${NC}"
    fi
}

clean_shell_path "${HOME}/.bashrc"
clean_shell_path "${HOME}/.zshrc"
clean_shell_path "${HOME}/.bash_profile"
clean_shell_path "${HOME}/.profile"

echo -e "\n${BOLD}${GREEN}=====================================================${NC}"
echo -e "${BOLD}${GREEN}   Uninstall Complete! (Zero Sudo / No Root)      ${NC}"
echo -e "${BOLD}${GREEN}=====================================================${NC}"
