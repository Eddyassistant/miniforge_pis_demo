# DTU Python Support - VS Code Uninstaller for Windows
#
# Removes Visual Studio Code, user data, extensions, PATH entries,
# and shortcuts. Terminal-only (no GUI dialogs).
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File uninstall-vscode-windows.ps1
#   powershell -ExecutionPolicy Bypass -File uninstall-vscode-windows.ps1 -Force   # skip confirmation
#
# Requirements: Windows 10/11, PowerShell 5.1+

param(
    [switch]$Force = $false
)

$ErrorActionPreference = "Continue"

Write-Host "=== DTU Python Support - VS Code Uninstall ===" -ForegroundColor Cyan
Write-Host ""

# ---------------------------------------------------------------------------
# 1. Find VS Code installations
# ---------------------------------------------------------------------------
$vscodePaths = @()
$possiblePaths = @(
    "$env:LOCALAPPDATA\Programs\Microsoft VS Code",
    "$env:ProgramFiles\Microsoft VS Code",
    "${env:ProgramFiles(x86)}\Microsoft VS Code"
)

foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        $vscodePaths += $path
        $location = if ($path -like "*LOCALAPPDATA*") { "User" } else { "System" }
        Write-Host "  Found VS Code ($location): $path" -ForegroundColor Yellow
    }
}

if ($vscodePaths.Count -eq 0) {
    Write-Host "No VS Code installations found." -ForegroundColor Green
    exit 0
}

# ---------------------------------------------------------------------------
# 2. Confirm
# ---------------------------------------------------------------------------
if (-not $Force) {
    Write-Host ""
    Write-Host "This will completely remove VS Code, user data, extensions, and shortcuts." -ForegroundColor Yellow
    Write-Host "WARNING: This action cannot be undone!" -ForegroundColor Red
    Write-Host ""
    $response = Read-Host "Continue? (y/N)"
    if ($response -ne "y" -and $response -ne "Y") {
        Write-Host "Uninstall cancelled." -ForegroundColor Yellow
        exit 0
    }
}

# ---------------------------------------------------------------------------
# 3. Remove VS Code installations
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "Removing VS Code installations..." -ForegroundColor Cyan

foreach ($path in $vscodePaths) {
    try {
        # Try the bundled uninstaller first
        $uninstallerPath = Join-Path $path "unins000.exe"
        if (Test-Path $uninstallerPath) {
            Write-Host "  Running uninstaller for: $path"
            $process = Start-Process -FilePath $uninstallerPath -ArgumentList "/SILENT" -Wait -PassThru
            if ($process.ExitCode -ne 0) {
                Write-Host "  Uninstaller failed — removing manually" -ForegroundColor Yellow
                Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
            }
        }
        else {
            Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
        }
        Write-Host "  OK: Removed $path" -ForegroundColor Green
    }
    catch {
        Write-Host "  ERROR: Failed to remove ${path}: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# ---------------------------------------------------------------------------
# 4. Remove user data and extensions
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "Cleaning up user data..." -ForegroundColor Cyan

$userDataPaths = @(
    "$env:APPDATA\Code",
    "$env:USERPROFILE\.vscode"
)

foreach ($path in $userDataPaths) {
    if (Test-Path $path) {
        try {
            Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
            Write-Host "  OK: Removed $path" -ForegroundColor Green
        }
        catch {
            Write-Host "  ERROR: Failed to remove ${path}: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

# ---------------------------------------------------------------------------
# 5. Clean PATH
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "Cleaning PATH..." -ForegroundColor Cyan

try {
    $userPath = [Environment]::GetEnvironmentVariable("PATH", "User")
    if ($userPath) {
        $cleanPath = ($userPath -split ';' | Where-Object {
            $_ -notmatch 'Microsoft VS Code'
        }) -join ';'
        [Environment]::SetEnvironmentVariable("PATH", $cleanPath, "User")
        Write-Host "  OK: User PATH cleaned" -ForegroundColor Green
    }
    Write-Host "  Note: Machine PATH not modified (may require administrator privileges)"
}
catch {
    Write-Host "  ERROR: Failed to clean PATH: $($_.Exception.Message)" -ForegroundColor Red
}

# ---------------------------------------------------------------------------
# 6. Remove shortcuts
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "Removing shortcuts..." -ForegroundColor Cyan

$shortcutPatterns = @(
    "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Visual Studio Code*",
    "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Microsoft VS Code*"
)

foreach ($pattern in $shortcutPatterns) {
    Get-ChildItem -Path $pattern -ErrorAction SilentlyContinue | ForEach-Object {
        try {
            Remove-Item -Path $_.FullName -Force -ErrorAction Stop
            Write-Host "  OK: Removed $($_.Name)" -ForegroundColor Green
        }
        catch {
            Write-Host "  ERROR: Failed to remove $($_.Name): $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

$desktopShortcuts = @(
    "$env:USERPROFILE\Desktop\Visual Studio Code.lnk",
    "$env:USERPROFILE\Desktop\Microsoft VS Code.lnk"
)

foreach ($shortcut in $desktopShortcuts) {
    if (Test-Path $shortcut) {
        try {
            Remove-Item -Path $shortcut -Force -ErrorAction Stop
            Write-Host "  OK: Removed $(Split-Path $shortcut -Leaf)" -ForegroundColor Green
        }
        catch {
            Write-Host "  ERROR: Failed to remove shortcut: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
Write-Host ""
Write-Host "=== VS Code uninstall complete ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Note: You may need to restart your terminal for PATH changes to take effect." -ForegroundColor Yellow
