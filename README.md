# DTU Miniforge3

[![Build DTU Miniforge3](https://github.com/philipnickel/miniforge_pis_demo/actions/workflows/ci.yml/badge.svg)](https://github.com/philipnickel/miniforge_pis_demo/actions/workflows/ci.yml)
![Total downloads](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/total?label=total%20downloads)
![Latest release downloads](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/total?label=latest%20release)

Customized [Miniforge3](https://github.com/conda-forge/miniforge) installers for
**DTU (Technical University of Denmark)** courses. Each installer ships
[conda](https://conda.io/) and [mamba](https://github.com/mamba-org/mamba)
pre-configured with the [conda-forge](https://conda-forge.org/) channel and the
following scientific Python packages:

| Package | Description |
|---------|-------------|
| `dtumathtools` | DTU course math utilities |
| `pandas` | Data analysis |
| `scipy` | Scientific computing |
| `statsmodels` | Statistical models |
| `uncertainties` | Error propagation |


## Oneliners

Every oneliner below starts by setting `BASE_URL`. Run the command as-is for the
latest stable release. To test a dev pre-release, change `releases/latest/download`
to `releases/download/dev`.

Restart your terminal after running any install or uninstall command.

### Download statistics

![Linux x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Linux-x86_64.sh?label=Linux%20x86_64)
![Linux aarch64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Linux-aarch64.sh?label=Linux%20aarch64)
![macOS x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-MacOSX-x86_64.sh?label=macOS%20x86_64)
![macOS arm64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-MacOSX-arm64.sh?label=macOS%20arm64)
![Windows x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Windows-x86_64.exe?label=Windows%20x86_64)

---

## macOS / Linux

### Install

#### Miniforge3

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
echo "Downloading Miniforge3..." && \
curl -fLo Miniforge3.sh "$BASE_URL/Miniforge3-$(uname -s)-$(uname -m).sh" && \
echo "Installing Miniforge3 to ${HOME}/miniforge3..." && \
bash Miniforge3.sh -b -p "${HOME}/miniforge3" && \
echo "Initializing conda..." && \
source "${HOME}/miniforge3/etc/profile.d/conda.sh" && \
conda init bash zsh && \
echo "Cleaning up..." && \
rm -f Miniforge3.sh && \
echo "Done! Restart your terminal to use conda."
```

#### VS Code

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/install-vscode-macos.sh")"
```

#### Both

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
echo "Downloading Miniforge3..." && \
curl -fLo Miniforge3.sh "$BASE_URL/Miniforge3-$(uname -s)-$(uname -m).sh" && \
echo "Installing Miniforge3 to ${HOME}/miniforge3..." && \
bash Miniforge3.sh -b -p "${HOME}/miniforge3" && \
echo "Initializing conda..." && \
source "${HOME}/miniforge3/etc/profile.d/conda.sh" && \
conda init bash zsh && \
echo "Cleaning up..." && \
rm -f Miniforge3.sh && \
echo "Miniforge3 installed!" && \
/bin/bash -c "$(curl -fsSL "$BASE_URL/install-vscode-macos.sh")" && \
echo "Done! Restart your terminal to use conda."
```

### Uninstall

#### Miniforge3

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-conda-macos.sh")"
```

#### VS Code

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-vscode-macos.sh")"
```

#### Both

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-vscode-macos.sh")" && /bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-conda-macos.sh")"
```

### Nuke (uninstall + reinstall)

#### Miniforge3

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-conda-macos.sh")" && \
echo "Downloading Miniforge3..." && \
curl -fLo Miniforge3.sh "$BASE_URL/Miniforge3-$(uname -s)-$(uname -m).sh" && \
echo "Installing Miniforge3 to ${HOME}/miniforge3..." && \
bash Miniforge3.sh -b -p "${HOME}/miniforge3" && \
echo "Initializing conda..." && \
source "${HOME}/miniforge3/etc/profile.d/conda.sh" && \
conda init bash zsh && \
echo "Cleaning up..." && \
rm -f Miniforge3.sh && \
echo "Done! Restart your terminal to use conda."
```

#### VS Code

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-vscode-macos.sh")" && /bin/bash -c "$(curl -fsSL "$BASE_URL/install-vscode-macos.sh")"
```

#### Everything

```sh
export BASE_URL="https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-vscode-macos.sh")" && \
/bin/bash -c "$(curl -fsSL "$BASE_URL/uninstall-conda-macos.sh")" && \
echo "Downloading Miniforge3..." && \
curl -fLo Miniforge3.sh "$BASE_URL/Miniforge3-$(uname -s)-$(uname -m).sh" && \
echo "Installing Miniforge3 to ${HOME}/miniforge3..." && \
bash Miniforge3.sh -b -p "${HOME}/miniforge3" && \
echo "Initializing conda..." && \
source "${HOME}/miniforge3/etc/profile.d/conda.sh" && \
conda init bash zsh && \
echo "Cleaning up..." && \
rm -f Miniforge3.sh && \
echo "Miniforge3 installed!" && \
/bin/bash -c "$(curl -fsSL "$BASE_URL/install-vscode-macos.sh")" && \
echo "Done! Restart your terminal to use conda."
```

---

## Windows (PowerShell)

### Install

#### Miniforge3

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"
```

#### VS Code

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

#### Both

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"; irm "$BASE_URL/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

### Uninstall

#### Miniforge3

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"
```

#### VS Code

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force
```

#### Both

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "$BASE_URL/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"
```

### Nuke (uninstall + reinstall)

#### Miniforge3

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"; irm "$BASE_URL/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"
```

#### VS Code

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "$BASE_URL/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

#### Everything

```powershell
$BASE_URL = "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download"
irm "$BASE_URL/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "$BASE_URL/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"; irm "$BASE_URL/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"; irm "$BASE_URL/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

---

## Release

Releases are created automatically using a git flow workflow:

| Branch | Tag format | Release type | Example |
|--------|-----------|-------------|---------|
| `main` | `YYYY.N` | Full release (latest) | `2025.3` |
| `dev` | `YYYY.N-dev.M` | Pre-release | `2025.4-dev.1` |

**Workflow:**
1. Create feature branches from `dev`
2. Open PRs to `dev` — CI builds and tests (no release)
3. Merge to `dev` — auto-tags and creates a pre-release
4. When ready, open a PR from `dev` to `main`
5. Merge to `main` — auto-tags and creates the latest release

The `latest` download URLs (used by the oneliners) always point to `main`
releases. Dev pre-releases are available on the
[releases page](https://github.com/philipnickel/miniforge_pis_demo/releases)
but never become "latest".


## License

[BSD 3-Clause](./LICENSE)
