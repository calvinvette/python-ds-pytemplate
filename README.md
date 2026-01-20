# Python-DS Project Template

A minimal, production-oriented Python data-science / ML project template with strong guarantees around **environment consistency**, **dependency management**, and **source hygiene**, from local development through CI/CD and into managed execution environments such as AWS SageMaker or OpenShift.

This template intentionally layers multiple safeguards (“belt and suspenders”) so that **mistakes are caught early, repeatedly, and automatically**—without relying on developer discipline alone.

## Included Components

- **uv** – Fast, deterministic Python environment and dependency management
- **pytest** – Unit and integration testing
- **lefthook** – Git hooks for local enforcement
- **Dev Containers** – Reproducible development environments
- **nbstripout + .gitattributes** – Notebook output sanitation

---

## Why uv (and why not `pip + venv + requirements.txt`)?

**uv** is a modern Python packaging tool that replaces the traditional combination of:

- `venv` / `virtualenv`
- `pip`
- `pip-tools`
- ad-hoc shell scripts

### What uv Provides

- **Single tool** for environment creation *and* dependency resolution
- **Lockfile-driven installs** for deterministic builds
- **Very fast resolution and installs** (written in Rust)
- **PEP-compliant** (`pyproject.toml`, PEP 517/518)
- Clean separation of runtime and development dependencies (`--extra dev`)

### Why This Matters

Traditional Python workflows fail in subtle but costly ways:

- Dependency drift between developers
- CI using different versions than local machines
- “Works on my machine” bugs caused by transitive dependency changes
- Inconsistent environments between CI and managed platforms (e.g., SageMaker)

uv eliminates these classes of problems by making **the lockfile the source of truth everywhere**.

---

## Source Hygiene: Notebooks, Hooks, and Filters

This project explicitly treats **Git as a source-code system, not a data-dump**.

### `.gitattributes` + `nbstripout`

Jupyter notebooks are powerful—but dangerous when committed naïvely. Execution output causes:

- Massive diffs
- Merge conflicts
- Binary noise in code review
- Accidental leakage of data or credentials

This repository enforces **output-free notebooks** via:

- `.gitattributes`
- `nbstripout` as a Git clean filter

Result:
- Notebook *inputs* are versioned
- Notebook *outputs* are stripped automatically on commit

This happens **before content ever reaches Git history**.

---

## lefthook and Local Enforcement

**lefthook** is used to enforce quality checks *locally*, at commit time.

Typical hooks in this project include:
- Running tests (`pytest`)
- Formatting / lint checks (if enabled)
- Notebook sanitation verification

### Why lefthook?

- Cross-platform
- Fast
- Declarative
- No Python runtime dependency
- Works equally well on macOS, Linux, and WSL2

The goal is **fast feedback**:
- Developers get errors *before* pushing
- CI failures become the exception, not the norm

---

## The “Belt-and-Suspenders” Philosophy

This template intentionally enforces rules **multiple times, in multiple places**:

| Layer | Purpose |
|------|---------|
| `.gitattributes` | Prevents bad artifacts from entering Git |
| `nbstripout` | Sanitizes notebooks automatically |
| lefthook | Enforces checks before commits |
| CI/CD | Enforces checks before merge |
| Runtime platforms | Re-install from lockfile |

No single layer is trusted on its own.

---

## Dev Containers (Recommended)

This project includes **Dev Container support** so that every developer works in an identical environment.

Benefits:
- No “it works on my laptop” issues
- No local Python version drift
- Zero-friction onboarding
- Alignment with CI and production images

See `DevContainers.md` for full details.

---

## Developer Workflow Walkthrough

### 1. Clone the Repository

```bash
git clone <repo-url>
cd <repo>
```

### 2. Choose Your Development Mode

#### Option A: Dev Container (Recommended)

- Install Docker / Podman / Rancher Desktop
- Install VS Code + Dev Containers extension
- Open the repo and select **“Reopen in Container”**

Everything else is handled automatically.

##### Podman and WSL2
For Windows VSCode users, make sure to set "podman" and "podman-compose" as your container runtime if you've installed that in place of Docker. These are in your VSCode "settings.json", not your project-level settings.

You need to configure VS Code to use Podman instead. Here's what you should do:

In VS Code settings (Ctrl+, or Cmd+,), search for "Dev Containers" and find the setting:

Dev Containers: Docker Path - Set this to podman
Dev Containers: Docker Compose Path - Set this to podman-compose (if needed)
Or add these to your workspace settings.json:

```json
{
  "dev.containers.dockerPath": "podman",
  "dev.containers.dockerComposePath": "podman-compose"
}
```

Make sure your Podman installation is available in WSL2 as well:

```bash
sudo apt update && sudo apt install -y podman podman-compose
mkdir -p /run/user/1000/
sudo chown -R $(whoami):docker /run/user/1000
podman system service --time=0 unix:///run/user/1000/podman/podman.sock
```

Make sure your WSL shell's /etc/wsl.conf disables systemd and uses cgroups v1:

```
[interop]
enabled=true
appendWindowsPath=true

[boot]
systemd=false
```

Restart WSL if necessary (from a Windows CMD or Powershell prompt):

```
wsl --shutdown
# Restart WSL terminal
```

You may have an issue setting up the DevContainer on windows if your ~/.ssh/known_hosts (%USERPROFILE%\.ssh\known_hosts) is non-existent. Make sure it has at least a placeholder text in it:

```text
# Empty
```

#### Option B: Local (No Dev Container)

Install uv first:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Then from the repo root:

```bash
uv sync --extra dev
lefthook install
pytest
```

---

### 3. Configure Git Filters (Notebook Safety)

This repo expects `nbstripout` to be available.

```bash
pip install nbstripout

git config --global filter.nbstripout.clean "nbstripout --strip-output"
git config --global filter.nbstripout.smudge "cat"
git config --global filter.nbstripout.required true
```

Or simply run:

```bash
scripts/setup-git-filters.sh
```

---

### 4. Make Changes

- Edit Python code
- Modify notebooks
- Add tests

Work normally—no special steps required.

Run your tests with "uv":

```bash
uv run pytest
```

---

### 5. Commit Changes

On `git commit`:

1. lefthook runs locally
2. Tests execute
3. Notebooks are stripped
4. Invalid commits are rejected early

---

## CI/CD Execution

In CI (GitHub Actions, GitLab CI, etc.):

- uv installs from the lockfile
- Tests run in a clean environment
- CI re-validates everything (hooks are advisory, not authoritative)

---

## Execution in Production Environments

### AWS / SageMaker

- Dependencies installed from the same lockfile
- No dev dependencies included
- Environment parity with CI and local dev

### OpenShift / Kubernetes

- Deterministic container builds
- Identical dependency resolution
- No reliance on developer machines

---

## Summary

This template is intentionally conservative and layered:

- Fast local iteration
- Deterministic builds
- Early failure
- Clean Git history
- Enterprise-safe defaults

Designed to scale from a single developer to a multi-team ML platform without changing workflows.
