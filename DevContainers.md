# Development Containers (Dev Containers)

Development Containers (“Dev Containers”) provide a standardized, containerized development environment that is versioned alongside the source code. This allows developers to clone a repository and immediately begin working with a consistent toolchain, runtime, and configuration—independent of what is installed on their local machine.

By encapsulating the development environment in a container, Dev Containers:

- Eliminate “works on my machine” discrepancies  
- Reduce onboarding and setup time  
- Improve parity between developer, CI/CD, Agents, and production-adjacent environments  
- Provide strong isolation between projects  

This project supports **two Dev Container consumption models** that share the same underlying configuration but differ in how and where the environment is accessed:

1. **Remote, browser-based environments via Coder (code-server)**
2. **Local, desktop-based environments via VS Code Dev Containers**

Both approaches use the same `devcontainer.json` specification.

---

## Dev Container Variants at a Glance

| Aspect | Coder / code-server | VS Code Dev Containers |
|------|---------------------|------------------------|
| Access model | Web browser | Local VS Code desktop |
| Execution | Remote (cloud or on-prem) | Local machine |
| Target audience | Teams, shared infrastructure | Individual developers |
| Performance profile | Server-backed compute | Local hardware |
| Extension source | Open-VSX | Microsoft Marketplace |

---

# Coder (code-server)

Coder is a platform for hosting remote development environments using **code-server** (VS Code running in a browser). It integrates natively with Dev Containers to deliver consistent, reproducible, centrally managed development environments.

This model is well suited for multi-user teams, centralized Cloud Development Environments (CDEs), and scenarios where local hardware is constrained or security policies require code to remain on controlled infrastructure.

## How Coder and Dev Containers Work Together

- **Environment as Code**  
  Development environments are defined declaratively in `devcontainer.json`, ensuring reproducibility and eliminating configuration drift.

- **Infrastructure Provisioning**  
  Coder provisions workspaces using infrastructure-as-code tools (e.g., Terraform) on cloud or on-prem infrastructure.

- **IDE Interface**  
  code-server provides a browser-based VS Code experience running inside the workspace or directly inside the dev container.

- **Dev Container Integration**  
  Coder uses the standard `@devcontainers/cli` and Docker to build and manage containers. When a workspace starts, Coder automatically detects and launches the defined Dev Container.

## Access and Management

- **Dashboard**  
  Dev Containers appear as managed agents within the Coder UI, where they can be started, stopped, or rebuilt.

- **SSH Access**  
  Each container is addressable via the Coder CLI, for example:  
  `coder ssh <workspace>.<agent>`

- **Port Forwarding**  
  Ports defined in `devcontainer.json` are forwarded automatically and exposed through the Coder interface.

## Key Benefits

- **Scalability**  
  Compute-intensive workloads (builds, tests, ML, data processing) run on server-class hardware.

- **Security**  
  Source code and credentials remain on centralized infrastructure; base images and registries can be tightly controlled.

- **Flexibility**  
  Supports multiple IDEs and access patterns (browser, SSH, JetBrains, etc.) under a single management plane.

### References

- https://coder.com/docs/admin/integrations/devcontainers  
- https://github.com/coder/code-server  

---

# Visual Studio Code (Desktop Edition)

VS Code Dev Containers provide a **local-first** development workflow where a Docker container is used as the development environment, while the VS Code desktop application remains the user interface.

This approach is optimized for individual developers who want full IDE responsiveness and local control while still benefiting from environment standardization.

## How It Works

The workflow is driven by a `.devcontainer/devcontainer.json` file in the repository, which defines:

- The base image or Dockerfile  
- Ports to forward  
- VS Code extensions to install automatically  
- Post-creation commands (e.g., dependency installation)

VS Code builds and runs the container locally and transparently connects the editor to it.

## Key Benefits

- **Consistency**  
  All developers use the same toolchain and runtime configuration.

- **Isolation**  
  Dependencies live inside the container, keeping the host system clean.

- **Fast Onboarding**  
  New developers can start working by opening the project in a container.

- **Low Latency**  
  Full desktop IDE experience with native keyboard shortcuts and extensions.

## Prerequisites

To use Dev Containers locally, you need:

- Visual Studio Code  
- The **Dev Containers** extension  
  https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers  
- Docker or a compatible runtime (Podman Desktop, Rancher Desktop, etc.)

**Windows users:** WSL2 is strongly recommended for performance and Linux parity.

## Common Commands

From the VS Code Command Palette (`F1` or `Ctrl+Shift+P`):

- **Dev Containers: Add Development Container Configuration Files…**
- **Dev Containers: Reopen in Container**

---

# Pros and Cons by Environment

## Coder / code-server

### Pros
- Browser-based access from any modern device
- Centralized user and environment management
- Improved security posture (no local code copies)
- Server-backed performance for heavy workloads
- More permissive licensing for multi-user hosting than VS Code Server

### Cons
- Limited to Open-VSX extension registry
- Potential keyboard shortcut conflicts in browsers
- Slightly higher latency than a fully local IDE

---

## VS Code Dev Containers (Local)

### Pros
- Full desktop VS Code experience
- Access to the official Microsoft Extension Marketplace
- Excellent performance for local iteration
- Strong isolation between projects

### Cons
- Requires a sufficiently powerful local machine
- Docker setup and authentication can be non-trivial
- Not designed for thin clients or browser-only workflows

---

## Summary

Dev Containers provide a single, portable definition of the development environment that can be consumed either locally (VS Code) or remotely (Coder). This project intentionally supports both models, allowing teams and individuals to choose the workflow that best fits their constraints while maintaining full environment parity.

The same `devcontainer.json` remains the source of truth across all environments.
