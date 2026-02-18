# DTU Python Support - VS Code Installer for Windows
#
# Downloads and installs Visual Studio Code, adds it to PATH,
# installs the full set of extensions used in DTU courses,
# and configures Python development settings.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File install-vscode-windows.ps1
#
# Requirements: Windows 10/11, PowerShell 5.1+, internet connection

$ErrorActionPreference = "Stop"

Write-Host "=== DTU Python Support - VS Code Installation ===" -ForegroundColor Cyan
Write-Host ""

# ---------------------------------------------------------------------------
# 1. Install VS Code if not already present
# ---------------------------------------------------------------------------
function Install-VSCode {
    $vscodePaths = @(
        "$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe",
        "$env:ProgramFiles\Microsoft VS Code\Code.exe",
        "${env:ProgramFiles(x86)}\Microsoft VS Code\Code.exe"
    )

    $vscodeFound = $false
    foreach ($path in $vscodePaths) {
        if (Test-Path $path) {
            Write-Host "Found existing VS Code at: $path" -ForegroundColor Green
            $vscodeFound = $true
            break
        }
    }

    if (-not $vscodeFound) {
        Write-Host "VS Code not found - downloading..."

        # Architecture detection
        $architecture = $env:PROCESSOR_ARCHITECTURE
        Write-Host "Architecture: $architecture"

        switch ($architecture) {
            "ARM64" {
                $vscodeUrl = "https://update.code.visualstudio.com/latest/win32-arm64-user/stable"
                $installerPath = Join-Path $env:TEMP "VSCodeUserSetup-arm64.exe"
            }
            default {
                $vscodeUrl = "https://update.code.visualstudio.com/latest/win32-x64-user/stable"
                $installerPath = Join-Path $env:TEMP "VSCodeUserSetup-x64.exe"
            }
        }

        Write-Host "Downloading VS Code installer..."
        try {
            Invoke-WebRequest -Uri $vscodeUrl -OutFile $installerPath -UseBasicParsing
        }
        catch {
            Write-Host "ERROR: Failed to download VS Code: $($_.Exception.Message)" -ForegroundColor Red
            throw
        }

        Write-Host "Installing VS Code..."
        try {
            $process = Start-Process -FilePath $installerPath `
                -ArgumentList "/VERYSILENT /NORESTART /TASKS=addcontextmenufiles,addcontextmenufolders,associatewithfiles,addtopath" `
                -Wait -PassThru
            if ($process.ExitCode -ne 0) {
                throw "VS Code installer exited with code $($process.ExitCode)"
            }
        }
        catch {
            Write-Host "ERROR: Failed to install VS Code: $($_.Exception.Message)" -ForegroundColor Red
            throw
        }

        # Clean up installer
        if (Test-Path $installerPath) {
            Remove-Item $installerPath -Force
        }

        Write-Host "VS Code installed successfully." -ForegroundColor Green
    }

    # Add VS Code to PATH for the current session
    $vscodeBinPath = "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin"
    if (Test-Path $vscodeBinPath) {
        $env:PATH = "$vscodeBinPath;$env:PATH"
        Write-Host "Added VS Code to current session PATH."
    }
}

# ---------------------------------------------------------------------------
# 2. Install extensions (full DTU course set)
# ---------------------------------------------------------------------------
function Install-Extensions {
    Write-Host ""
    Write-Host "Installing VS Code extensions..." -ForegroundColor Cyan

    # Verify code CLI is available
    try {
        $null = & code --version 2>$null
        if ($LASTEXITCODE -ne 0) { throw "code CLI not available" }
    }
    catch {
        Write-Host "WARNING: VS Code CLI not available - skipping extension installation." -ForegroundColor Yellow
        Write-Host "You can install extensions manually later from the VS Code UI."
        return
    }

    # Full extension list for DTU courses
    $extensions = @(
        # Python development
        "ms-python.python"
        "ms-python.pylint"
        "ms-python.black-formatter"
        "ms-python.isort"
        "ms-python.flake8"
        "ms-python.mypy-type-checker"
        "ms-python.vscode-pylance"
        "kevinrose.vscode-python-indent"

        # Jupyter support
        "ms-toolsai.jupyter"
        "ms-toolsai.jupyter-keymap"
        "ms-toolsai.jupyter-renderers"

        # Git integration
        "eamodio.gitlens"

        # File management & formatting
        "yzhang.markdown-all-in-one"
        "esbenp.prettier-vscode"

        # Themes and icons
        "PKief.material-icon-theme"
        "zhuangtongfa.Material-theme"
    )

    $successCount = 0
    $failedCount = 0

    foreach ($ext in $extensions) {
        Write-Host "  Installing $ext..."
        try {
            & code --install-extension $ext --force 2>$null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "  OK: $ext" -ForegroundColor Green
                $successCount++
            }
            else {
                Write-Host "  FAILED: $ext" -ForegroundColor Yellow
                $failedCount++
            }
        }
        catch {
            Write-Host "  FAILED: $ext - $($_.Exception.Message)" -ForegroundColor Yellow
            $failedCount++
        }
    }

    Write-Host ""
    Write-Host "Extensions installed: $successCount / $($extensions.Count)" -ForegroundColor $(if ($failedCount -eq 0) { "Green" } else { "Yellow" })
    if ($failedCount -gt 0) {
        Write-Host "Failed: $failedCount (can be installed manually later)"
    }
}

# ---------------------------------------------------------------------------
# 3. Configure VS Code settings for Python development
# ---------------------------------------------------------------------------
function Set-PythonSettings {
    Write-Host ""
    Write-Host "Configuring VS Code settings for Python development..." -ForegroundColor Cyan

    $settingsPath = "$env:APPDATA\Code\User\settings.json"
    $settingsDir = Split-Path $settingsPath -Parent

    try {
        if (-not (Test-Path $settingsDir)) {
            New-Item -ItemType Directory -Path $settingsDir -Force | Out-Null
        }

        $pythonSettings = @{
            "python.defaultInterpreterPath"      = "python"
            "python.linting.enabled"             = $true
            "python.linting.pylintEnabled"       = $true
            "python.formatting.provider"         = "black"
            "python.sortImports.args"            = @("--profile", "black")
            "editor.formatOnSave"                = $true
            "editor.codeActionsOnSave"           = @{
                "source.organizeImports" = $true
            }
            "python.terminal.activateEnvironment" = $true
            "jupyter.askForKernelRestart"         = $false
            "files.autoSave"                     = "onFocusChange"
        }

        # Merge with existing settings if present
        if (Test-Path $settingsPath) {
            try {
                $existing = Get-Content $settingsPath -Raw | ConvertFrom-Json
                $existing.PSObject.Properties | ForEach-Object {
                    $pythonSettings[$_.Name] = $_.Value
                }
            }
            catch {
                Write-Host "  Existing settings file could not be parsed - will be overwritten." -ForegroundColor Yellow
            }
        }

        $pythonSettings | ConvertTo-Json -Depth 10 | Set-Content $settingsPath
        Write-Host "VS Code settings configured." -ForegroundColor Green
    }
    catch {
        Write-Host "WARNING: Failed to configure settings: $($_.Exception.Message)" -ForegroundColor Yellow
        Write-Host "You can configure settings manually in VS Code."
    }
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
Install-VSCode
Install-Extensions
Set-PythonSettings

Write-Host ""
Write-Host "=== VS Code installation complete ===" -ForegroundColor Cyan
