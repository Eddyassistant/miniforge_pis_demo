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


## Installers

Latest installers with **Python 3.12** in the base environment:

| OS | Architecture | Download |
|----|-------------|----------|
| Linux | x86_64 (amd64) | [Miniforge3-Linux-x86_64.sh](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Linux-x86_64.sh) |
| Linux | aarch64 (arm64) | [Miniforge3-Linux-aarch64.sh](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Linux-aarch64.sh) |
| Linux | ppc64le (POWER8/9) | [Miniforge3-Linux-ppc64le.sh](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Linux-ppc64le.sh) |
| macOS | x86_64 | [Miniforge3-MacOSX-x86_64.sh](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-MacOSX-x86_64.sh) |
| macOS | arm64 (Apple Silicon) | [Miniforge3-MacOSX-arm64.sh](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-MacOSX-arm64.sh) |
| Windows | x86_64 | [Miniforge3-Windows-x86_64.exe](https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Windows-x86_64.exe) |

### Download statistics (per platform)

![Linux x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Linux-x86_64.sh?label=Linux%20x86_64)
![Linux aarch64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Linux-aarch64.sh?label=Linux%20aarch64)
![macOS x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-MacOSX-x86_64.sh?label=macOS%20x86_64)
![macOS arm64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-MacOSX-arm64.sh?label=macOS%20arm64)
![Windows x86_64](https://img.shields.io/github/downloads/philipnickel/miniforge_pis_demo/latest/Miniforge3-Windows-x86_64.exe?label=Windows%20x86_64)


## Oneliners

All oneliners below use the latest release. Restart your terminal after running
any install or uninstall command.

### Install

| Action | macOS / Linux | Windows (PowerShell) |
|--------|---------------|----------------------|
| Miniforge3 | [command](#install-miniforge3--macos--linux) | [command](#install-miniforge3--windows) |
| VS Code | [command](#install-vs-code--macos) | [command](#install-vs-code--windows) |
| Both | [command](#install-both--macos--linux) | [command](#install-both--windows) |

### Uninstall

| Action | macOS / Linux | Windows (PowerShell) |
|--------|---------------|----------------------|
| Miniforge3 | [command](#uninstall-miniforge3--macos--linux) | [command](#uninstall-miniforge3--windows) |
| VS Code | [command](#uninstall-vs-code--macos) | [command](#uninstall-vs-code--windows) |
| Both | [command](#uninstall-both--macos--linux) | [command](#uninstall-both--windows) |

### Nuke (uninstall + reinstall)

| Action | macOS / Linux | Windows (PowerShell) |
|--------|---------------|----------------------|
| Miniforge3 | [command](#nuke-miniforge3--macos--linux) | [command](#nuke-miniforge3--windows) |
| VS Code | [command](#nuke-vs-code--macos) | [command](#nuke-vs-code--windows) |
| Everything | [command](#nuke-everything--macos--linux) | [command](#nuke-everything--windows) |

---

### Install Miniforge3 — macOS / Linux

```sh
curl -fLo /tmp/Miniforge3.sh "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-$(uname -s)-$(uname -m).sh" && bash /tmp/Miniforge3.sh -bu && ~/miniforge3/bin/conda init && rm -f /tmp/Miniforge3.sh
```

The `-bu` flags run in batch mode (no prompts) and update an existing
installation if present.

### Install Miniforge3 — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"
```

### Install VS Code — macOS

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-macos.sh)"
```

### Install VS Code — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

### Install Both — macOS / Linux

```sh
curl -fLo /tmp/Miniforge3.sh "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-$(uname -s)-$(uname -m).sh" && bash /tmp/Miniforge3.sh -bu && ~/miniforge3/bin/conda init && rm -f /tmp/Miniforge3.sh && /bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-macos.sh)"
```

### Install Both — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

### Uninstall Miniforge3 — macOS / Linux

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-macos.sh)"
```

### Uninstall Miniforge3 — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"
```

### Uninstall VS Code — macOS

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-macos.sh)"
```

### Uninstall VS Code — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force
```

### Uninstall Both — macOS / Linux

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-macos.sh)" && /bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-macos.sh)"
```

### Uninstall Both — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"
```

### Nuke Miniforge3 — macOS / Linux

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-macos.sh)" && curl -fLo /tmp/Miniforge3.sh "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-$(uname -s)-$(uname -m).sh" && bash /tmp/Miniforge3.sh -bu && ~/miniforge3/bin/conda init && rm -f /tmp/Miniforge3.sh
```

### Nuke Miniforge3 — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"
```

### Nuke VS Code — macOS

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-macos.sh)" && /bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-macos.sh)"
```

### Nuke VS Code — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

### Nuke Everything — macOS / Linux

```sh
/bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-macos.sh)" && /bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-macos.sh)" && curl -fLo /tmp/Miniforge3.sh "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-$(uname -s)-$(uname -m).sh" && bash /tmp/Miniforge3.sh -bu && ~/miniforge3/bin/conda init && rm -f /tmp/Miniforge3.sh && /bin/bash -c "$(curl -fsSL https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-macos.sh)"
```

### Nuke Everything — Windows

```powershell
irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-vscode-windows.ps1" -OutFile "$env:TEMP\uninstall-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-vscode.ps1" -Force; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/uninstall-conda-windows.ps1" -OutFile "$env:TEMP\uninstall-conda.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\uninstall-conda.ps1"; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-Windows-x86_64.exe" -OutFile "$env:TEMP\Miniforge3.exe"; Start-Process "$env:TEMP\Miniforge3.exe" "/S" -NoNewWindow -Wait; & "$env:USERPROFILE\miniforge3\condabin\conda.bat" init; del "$env:TEMP\Miniforge3.exe"; irm "https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/install-vscode-windows.ps1" -OutFile "$env:TEMP\install-vscode.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\install-vscode.ps1"
```

---

### Interactive installation

Download an installer from the [table above](#installers) and run it.
On macOS/Linux, the installer will ask whether to initialize conda.
On Windows, the most convenient way to use conda/mamba is via the
"Miniforge Prompt" added to the Start Menu.

### Course environments (dtu-pyenv)

`dtu-pyenv` is an interactive TUI tool for browsing and installing course-specific
conda environments. It fetches available environments from the
[DTU Python Support](https://github.com/dtudk/pythonsupport-page) repository.

#### Install dtu-pyenv

```sh
conda install https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/dtu-pyenv-0.1.0-pyh4616a5c_0.conda
```

#### Usage

```sh
dtu-pyenv
```
This opens an interactive terminal interface where you can:
- See which course environments are already installed
- Browse available course environments (filterable by course name/number)
- Select and install multiple environments at once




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
