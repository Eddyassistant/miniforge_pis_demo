#!/bin/bash
# DTU Python Support — Conda Uninstaller for macOS/Linux
#
# Removes conda installations (Miniforge, Miniconda, Anaconda), cleans
# shell configuration, and removes global config files.
#
# Works by following the official uninstall procedure:
#   1. conda init --reverse  (undo shell modifications while conda still exists)
#   2. rm -rf <base env>     (remove the installation)
#   3. rm config files       (clean up .condarc, .conda)
#
# Usage:
#   bash uninstall-conda-macos.sh

set -euo pipefail

echo "=== DTU Python Support — Conda Uninstall ==="
echo ""

# ---------------------------------------------------------------------------
# 1. Find the conda base environment
# ---------------------------------------------------------------------------
CONDA_BASE=""

if command -v conda >/dev/null 2>&1; then
    CONDA_BASE=$(conda info --base 2>/dev/null || echo "")
fi

# If conda wasn't on PATH, check common default locations
if [ -z "$CONDA_BASE" ] || [ ! -d "$CONDA_BASE" ]; then
    CONDA_BASE=""
    for dir in "$HOME/miniforge3" "$HOME/miniconda3" "$HOME/anaconda3" \
               "$HOME/miniforge" "$HOME/miniconda" "$HOME/anaconda"; do
        if [ -d "$dir" ]; then
            CONDA_BASE="$dir"
            break
        fi
    done
fi

if [ -z "$CONDA_BASE" ]; then
    echo "No conda installation found."
    echo "Checked: conda info --base, ~/miniforge3, ~/miniconda3, ~/anaconda3"
    echo ""
    echo "Cleaning up config files anyway..."
    rm -f "$HOME/.condarc"
    rm -rf "$HOME/.conda"
    echo "Done."
    exit 0
fi

echo "Found conda installation at: $CONDA_BASE"
echo ""

# ---------------------------------------------------------------------------
# 2. Undo shell modifications (while conda still exists)
# ---------------------------------------------------------------------------
echo "Step 1/3: Undoing shell modifications..."

# Source conda so we can use it even if the current shell isn't initialized
if [ -f "$CONDA_BASE/etc/profile.d/conda.sh" ]; then
    # shellcheck disable=SC1091
    source "$CONDA_BASE/etc/profile.d/conda.sh"
fi

# Show what will be changed
if command -v conda >/dev/null 2>&1; then
    echo "  Dry run — these files will be updated:"
    conda init --reverse --dry-run 2>/dev/null | grep -E '^\s*/' || echo "  (none found by conda)"
    echo ""
    echo "  Applying conda init --reverse..."
    conda init --reverse 2>/dev/null || true
    echo "  Done."
else
    echo "  conda command not available — cleaning shell files manually..."
fi

# Manual cleanup as a safety net (catches cases conda init --reverse misses)
for file in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.bash_profile" "$HOME/.profile"; do
    if [ -f "$file" ] && grep -q '# >>> conda initialize >>>' "$file"; then
        echo "  Removing conda init block from $file"
        sed -i.bak '/# >>> conda initialize >>>/,/# <<< conda initialize <<</d' "$file"
        rm -f "${file}.bak"
    fi
done

echo ""

# ---------------------------------------------------------------------------
# 3. Remove the conda installation
# ---------------------------------------------------------------------------
echo "Step 2/3: Removing conda installation..."
echo "  The following directory will be deleted: $CONDA_BASE"

rm -rf "$CONDA_BASE"

echo "  Removed: $CONDA_BASE"
echo ""

# ---------------------------------------------------------------------------
# 4. Remove global config files
# ---------------------------------------------------------------------------
echo "Step 3/3: Removing config files..."

for path in "$HOME/.condarc" "$HOME/.conda"; do
    if [ -e "$path" ]; then
        rm -rf "$path"
        echo "  Removed: $path"
    else
        echo "  Not found (skipping): $path"
    fi
done

echo ""
echo "=== Conda uninstall complete ==="
echo "Restart your terminal for changes to take effect."
