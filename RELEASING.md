# Releasing

This project uses **git tags** to trigger releases via GitHub Actions.
The tag name determines whether a release is **stable** or **dev** (pre-release).

## Tag format

| Type | Tag pattern | Example | GitHub status |
|------|-------------|---------|---------------|
| **Stable** | `YYYY.N` | `2026.1` | Latest release |
| **Dev** | `YYYY.N-dev.M` | `2026.2-dev.1` | Pre-release |

Any tag containing `dev` is automatically marked as a pre-release.
All other tags become the latest stable release.

## How to create a release

### Stable release

```bash
git checkout minimal
git pull
git tag 2026.2
git push origin 2026.2
```

This triggers CI, builds all platforms, and uploads assets to a new GitHub
Release marked as **Latest**.

### Dev / pre-release

```bash
git checkout minimal   # or any branch you want to test
git pull
git tag 2026.2-dev.1
git push origin 2026.2-dev.1
```

This triggers the same CI build but the release is marked as **Pre-release**
and does **not** replace the Latest release.

## Download URLs

- **Stable (latest):** `https://github.com/philipnickel/miniforge_pis_demo/releases/latest/download/Miniforge3-<OS>-<ARCH>.<ext>`
- **Specific version:** `https://github.com/philipnickel/miniforge_pis_demo/releases/download/<tag>/Miniforge3-<OS>-<ARCH>.<ext>`

## Incrementing versions

Follow [CalVer](https://calver.org/) — `YYYY.N`:

- First stable release of 2026: `2026.1`
- Second stable release: `2026.2`
- Dev builds before `2026.2`: `2026.2-dev.1`, `2026.2-dev.2`, ...

## Deleting a bad release

```bash
# Delete the GitHub release and its tag
gh release delete 2026.2-dev.1 --yes --cleanup-tag

# Or just delete the git tag
git push origin :refs/tags/2026.2-dev.1
git tag -d 2026.2-dev.1
```
