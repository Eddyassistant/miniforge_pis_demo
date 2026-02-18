#!/bin/bash
# DTU Python Support — VS Code Uninstaller for macOS
#
# Removes Visual Studio Code and all user data/extensions.
#
# Usage:
#   bash uninstall-vscode-macos.sh
#   CLI_MODE=true bash uninstall-vscode-macos.sh   # skip GUI auth dialog

set -euo pipefail

echo "=== DTU Python Support — VS Code Uninstall ==="
echo ""

# ---------------------------------------------------------------------------
# 1. Remove VS Code application
# ---------------------------------------------------------------------------
remove_vscode_app() {
    local app_path="/Applications/Visual Studio Code.app"

    if [ ! -d "$app_path" ]; then
        echo "VS Code application not found at $app_path — skipping."
        return 0
    fi

    echo "Found VS Code at: $app_path"

    # Determine if we need elevated privileges
    if [[ "$EUID" -eq 0 ]]; then
        rm -rf "$app_path"
    elif [[ "${CLI_MODE:-}" == "true" ]]; then
        echo "Please enter your password to remove VS Code"
        sudo rm -rf "$app_path"
    else
        if ! osascript -e "do shell script \"rm -rf '$app_path'\" with prompt \"DTU Python Support needs administrator privileges to remove VS Code.\" with administrator privileges" 2>/dev/null; then
            echo "ERROR: Authentication cancelled or removal failed."
            exit 1
        fi
    fi

    echo "VS Code application removed."
}

# ---------------------------------------------------------------------------
# 2. Remove user data and extensions
# ---------------------------------------------------------------------------
remove_user_data() {
    echo "Removing VS Code user data..."

    if [ -d "$HOME/Library/Application Support/Code" ]; then
        rm -rf "$HOME/Library/Application Support/Code"
        echo "  Removed: ~/Library/Application Support/Code"
    fi

    if [ -d "$HOME/.vscode" ]; then
        rm -rf "$HOME/.vscode"
        echo "  Removed: ~/.vscode"
    fi

    echo "User data cleanup complete."
}

# ---------------------------------------------------------------------------
# 3. Remove CLI symlink
# ---------------------------------------------------------------------------
remove_symlink() {
    if [ -L "/usr/local/bin/code" ]; then
        echo "Removing /usr/local/bin/code symlink..."
        if [[ "$EUID" -eq 0 ]]; then
            rm -f /usr/local/bin/code
        elif [[ "${CLI_MODE:-}" == "true" ]]; then
            sudo rm -f /usr/local/bin/code
        else
            osascript -e "do shell script \"rm -f /usr/local/bin/code\" with prompt \"DTU Python Support needs administrator privileges to remove the VS Code CLI symlink.\" with administrator privileges" 2>/dev/null || true
        fi
        echo "  Symlink removed."
    fi

    if [ -L "$HOME/bin/code" ]; then
        rm -f "$HOME/bin/code"
        echo "  Removed: ~/bin/code"
    fi
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
remove_vscode_app
remove_user_data
remove_symlink

echo ""
echo "=== VS Code uninstall complete ==="
