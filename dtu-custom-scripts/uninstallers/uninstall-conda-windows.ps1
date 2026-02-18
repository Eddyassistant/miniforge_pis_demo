# DTU Python Support - Conda Uninstaller for Windows
#
# Removes conda installations (Miniforge, Miniconda, Anaconda), cleans
# shell configuration, PATH, environment variables, and config files.
#
# Follows the official uninstall procedure:
#   1. conda init --reverse  (undo shell/profile modifications while conda still exists)
#   2. Remove installation    (delete the base environment directory)
#   3. Clean up              (PATH, env vars, config files)
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File uninstall-conda-windows.ps1

$ErrorActionPreference = "Continue"

Write-Host "=== DTU Python Support - Conda Uninstall ===" -ForegroundColor Cyan
Write-Host ""

# ---------------------------------------------------------------------------
# 1. Find the conda installation
# ---------------------------------------------------------------------------
Write-Host "Looking for conda installations..." -ForegroundColor Cyan

$condaBase = $null
$condaPaths = @()

# Try conda info --base first (if conda is on PATH)
try {
    $condaBase = & conda info --base 2>$null
    if ($condaBase -and (Test-Path $condaBase)) {
        $condaPaths += $condaBase
        Write-Host "  Found (via conda): $condaBase" -ForegroundColor Yellow
    }
}
catch {}

# Also check common default locations
$possiblePaths = @(
    "$env:USERPROFILE\miniforge3",
    "$env:USERPROFILE\miniconda3",
    "$env:USERPROFILE\anaconda3",
    "$env:USERPROFILE\miniforge",
    "$env:USERPROFILE\miniconda",
    "$env:USERPROFILE\anaconda",
    "$env:ProgramData\miniforge3",
    "$env:ProgramData\miniconda3",
    "$env:ProgramData\anaconda3"
)

foreach ($path in $possiblePaths) {
    if ((Test-Path $path) -and ($condaPaths -notcontains $path)) {
        $condaPaths += $path
        Write-Host "  Found: $path" -ForegroundColor Yellow
    }
}

if ($condaPaths.Count -eq 0) {
    Write-Host "No conda installations found." -ForegroundColor Green
    Write-Host ""
    Write-Host "Cleaning up config files anyway..."
    foreach ($p in @("$env:USERPROFILE\.condarc", "$env:USERPROFILE\.conda")) {
        if (Test-Path $p) { Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue; Write-Host "  Removed: $p" }
    }
    Write-Host "Done."
    exit 0
}

Write-Host ""

# ---------------------------------------------------------------------------
# 2. Undo shell/profile modifications (while conda still exists)
# ---------------------------------------------------------------------------
Write-Host "Step 1/3: Undoing shell modifications..." -ForegroundColor Cyan

# Source conda hook if available (pick the first installation found)
$hookPath = Join-Path $condaPaths[0] "shell\condabin\conda-hook.ps1"
if (Test-Path $hookPath) {
    try {
        & $hookPath
    }
    catch {}
}

# Run conda init --reverse if conda is available
$condaExe = $null
foreach ($cp in $condaPaths) {
    $candidate = Join-Path $cp "Scripts\conda.exe"
    if (Test-Path $candidate) { $condaExe = $candidate; break }
    $candidate = Join-Path $cp "condabin\conda.bat"
    if (Test-Path $candidate) { $condaExe = $candidate; break }
}

if ($condaExe) {
    Write-Host "  Running conda init --reverse..."
    try {
        & $condaExe init --reverse 2>$null
        Write-Host "  Done." -ForegroundColor Green
    }
    catch {
        Write-Host "  conda init --reverse failed - will clean profiles manually" -ForegroundColor Yellow
    }
}
else {
    Write-Host "  conda executable not found - will clean profiles manually" -ForegroundColor Yellow
}

# Manual cleanup of PowerShell profiles as a safety net
$profiles = @(
    $PROFILE.CurrentUserCurrentHost,
    $PROFILE.CurrentUserAllHosts,
    $PROFILE.AllUsersCurrentHost,
    $PROFILE.AllUsersAllHosts
)

foreach ($profilePath in $profiles) {
    if (Test-Path $profilePath) {
        $content = Get-Content $profilePath -Raw -ErrorAction SilentlyContinue
        if ($content -and $content -match '#region conda initialize') {
            Write-Host "  Removing conda init block from: $profilePath"
            Copy-Item $profilePath "${profilePath}.bak_$(Get-Date -Format 'yyyyMMdd_HHmmss')" -Force
            $cleaned = $content -replace '(?s)#region conda initialize.*?#endregion', ''
            Set-Content $profilePath $cleaned.Trim()
            Write-Host "  Cleaned (backup created)" -ForegroundColor Green
        }
    }
}

Write-Host ""

# ---------------------------------------------------------------------------
# 3. Remove conda installations
# ---------------------------------------------------------------------------
Write-Host "Step 2/3: Removing conda installations..." -ForegroundColor Cyan

foreach ($path in $condaPaths) {
    Write-Host "  Removing: $path"
    try {
        Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
        Write-Host "  Removed: $path" -ForegroundColor Green
    }
    catch {
        Write-Host "  ERROR: Failed to remove ${path}: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""

# ---------------------------------------------------------------------------
# 4. Clean up PATH, env vars, config files
# ---------------------------------------------------------------------------
Write-Host "Step 3/3: Cleaning up..." -ForegroundColor Cyan

# Clean PATH
Write-Host "  Cleaning PATH..."
try {
    $userPath = [Environment]::GetEnvironmentVariable("PATH", "User")
    if ($userPath) {
        $cleanPath = ($userPath -split ';' | Where-Object {
            $_ -and ($_ -notmatch 'conda|miniforge|miniconda|anaconda')
        }) -join ';'
        [Environment]::SetEnvironmentVariable("PATH", $cleanPath, "User")
        Write-Host "  User PATH cleaned" -ForegroundColor Green
    }
}
catch {
    Write-Host "  ERROR: Failed to clean PATH: $($_.Exception.Message)" -ForegroundColor Red
}

# Remove conda environment variables
Write-Host "  Removing conda environment variables..."
$condaEnvVars = @(
    "CONDA_DEFAULT_ENV", "CONDA_EXE", "CONDA_PREFIX",
    "CONDA_PROMPT_MODIFIER", "CONDA_PYTHON_EXE", "CONDA_SHLVL",
    "_CE_CONDA", "_CE_M"
)
foreach ($var in $condaEnvVars) {
    $value = [Environment]::GetEnvironmentVariable($var, "User")
    if ($null -ne $value) {
        [Environment]::SetEnvironmentVariable($var, $null, "User")
        Write-Host "  Removed: $var" -ForegroundColor Green
    }
}

# Remove config files
Write-Host "  Removing config files..."
foreach ($path in @("$env:USERPROFILE\.condarc", "$env:USERPROFILE\.conda")) {
    if (Test-Path $path) {
        Remove-Item -Path $path -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  Removed: $path" -ForegroundColor Green
    }
    else {
        Write-Host "  Not found (skipping): $path"
    }
}

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "=== Conda uninstall complete ===" -ForegroundColor Cyan
Write-Host "Restart your terminal for changes to take effect." -ForegroundColor Yellow
