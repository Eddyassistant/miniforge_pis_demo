#!/bin/bash
# DTU Python Support — VS Code Installer for macOS
#
# Downloads and installs Visual Studio Code, creates the 'code' CLI symlink,
# and installs extensions used in DTU courses.
#
# Usage (one-liner):
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/philipnickel/miniforge_pis_demo/main/dtu-custom-scripts/vscode/install-vscode-macos.sh)"
#
# Supports three modes:
#   CLI_MODE=true  — uses sudo directly for symlink creation
#   PIS_ENV=CI     — no sudo, uses $HOME/bin
#   (default)      — GUI mode, uses osascript for native auth dialog

set -euo pipefail

echo "=== DTU Python Support — VS Code Installation ==="
echo ""

# ---------------------------------------------------------------------------
# 1. Check for existing VS Code / install if missing
# ---------------------------------------------------------------------------
install_vscode() {
    if command -v code > /dev/null 2>&1; then
        echo "VS Code CLI already available at: $(which code)"
        return 0
    fi

    if [ -d "/Applications/Visual Studio Code.app" ]; then
        echo "VS Code app found — setting up CLI symlink..."
        create_code_symlink
        return 0
    fi

    echo "VS Code not found — downloading..."

    # Architecture-specific download URL
    ARCH=$(uname -m)
    echo "Detected architecture: $ARCH"
    if [[ "$ARCH" == "arm64" ]]; then
        VSCODE_URL="https://code.visualstudio.com/sha/download?build=stable&os=darwin-arm64"
    else
        VSCODE_URL="https://code.visualstudio.com/sha/download?build=stable&os=darwin"
    fi

    echo "Downloading VS Code..."
    curl -fsSL "$VSCODE_URL" -o /tmp/VSCode.zip

    echo "Extracting..."
    unzip -qq /tmp/VSCode.zip -d /tmp/

    # Replace any existing installation
    if [ -d "/Applications/Visual Studio Code.app" ]; then
        rm -rf "/Applications/Visual Studio Code.app"
    fi

    mv "/tmp/Visual Studio Code.app" "/Applications/"
    rm -f /tmp/VSCode.zip
    echo "VS Code installed to /Applications."

    create_code_symlink
}

# ---------------------------------------------------------------------------
# 2. Create /usr/local/bin/code symlink (or $HOME/bin in CI)
# ---------------------------------------------------------------------------
create_code_symlink() {
    if command -v code > /dev/null 2>&1; then
        return 0
    fi

    local vscode_bin="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"

    if [[ "${PIS_ENV:-}" == "CI" ]]; then
        mkdir -p "$HOME/bin" 2>/dev/null || true
        ln -sf "$vscode_bin" "$HOME/bin/code" 2>/dev/null || true
        export PATH="$HOME/bin:$PATH"
    elif [[ "${CLI_MODE:-}" == "true" ]]; then
        echo "Please enter your password to create the VS Code CLI symlink"
        sudo mkdir -p /usr/local/bin 2>/dev/null || true
        sudo ln -sf "$vscode_bin" /usr/local/bin/code 2>/dev/null || true
    else
        # GUI mode — native macOS auth dialog
        if ! osascript -e "do shell script \"mkdir -p /usr/local/bin && ln -sf '$vscode_bin' /usr/local/bin/code\" with prompt \"DTU Python Support needs administrator privileges to set up VS Code command line tools.\" with administrator privileges" 2>/dev/null; then
            echo "ERROR: Authentication cancelled or symlink creation failed."
            exit 1
        fi
    fi

    # Ensure PATH is updated for this session
    if [[ "${PIS_ENV:-}" == "CI" ]]; then
        export PATH="$HOME/bin:$PATH"
    else
        export PATH="/usr/local/bin:$PATH"
    fi

    echo "VS Code CLI symlink created."
}

# ---------------------------------------------------------------------------
# 3. Install extensions
# ---------------------------------------------------------------------------
install_extensions() {
    echo ""
    echo "Installing VS Code extensions..."

    # Resolve the code CLI
    local code_cli=""
    if command -v code >/dev/null 2>&1; then
        code_cli="code"
    elif [ -x "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ]; then
        code_cli="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
    else
        echo "WARNING: VS Code CLI not found — skipping extension installation."
        echo "You can install extensions manually later from the VS Code UI."
        return 0
    fi

    # Extensions used in DTU courses
    local extensions=(
        "ms-python.python"
        "ms-toolsai.jupyter"
    )

    local failed=()
    for ext in "${extensions[@]}"; do
        echo "  Installing $ext..."
        if "$code_cli" --install-extension "$ext" --force; then
            echo "  OK: $ext"
        else
            echo "  FAILED: $ext"
            failed+=("$ext")
        fi
    done

    if [ ${#failed[@]} -eq 0 ]; then
        echo "All extensions installed successfully."
    else
        echo "Some extensions failed: ${failed[*]}"
        echo "You can install them manually later."
    fi
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
install_vscode
hash -r
install_extensions

echo ""
echo "=== VS Code installation complete ==="
