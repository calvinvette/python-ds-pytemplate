Devcontainers is a way for developers to be able to check out a project along with the development environment, ensuring consistency from one developer to another regardless of other installed environments on a given machine. Containers provide isolation and cnsistency and significanlty simplify the setup process and reducee the time-to-code for a new developer or a developer just beginniing on a project.

There are two variants of Devcontainers with a similar purpose but with different approaches.

Coder's code-server provides a web-based VS Code experience that is ideal for multi-user, centralized cloud development environment (CDE) platforms, while VS Code Dev Containers is a local-first extension designed for individual developers to create consistent, isolated, containerized environments on their own machines. 

The VS Code Dev Containers extension allows you to use a local Docker container as a full-featured development environment. The configuration is defined in a devcontainer.json file within your project repository, ensuring everyone on a team has the exact same, pre-configured environment. Using WSL2 with Podman Desktop, Windows users can enjoy developing for a *nix environment like Linux and Mac developers, reducing friction between development and server enviroonments.


We'll discuss both in this document.


# Coder.com's Code-Server

Coder is a platform that uses code-server (VS Code in a web browser) and integrates natively with dev containers (development containers) to provide consistent, reproducible, and cloud-hosted development environments. 

## How Coder and Dev Containers Work Together

* Standardized Environments: Dev containers define the development environment as code in a devcontainer.json file, which eliminates "works on my machine" issues and allows teams to use consistent setups.

* Coder Platform: Coder uses infrastructure-as-code tools (like Terraform) to provision these remote environments on your chosen cloud or on-premises infrastructure.

* code-server as the Interface: code-server provides the web-based VS Code interface that runs within the remote workspace or directly inside the dev container, allowing access from any device.

* Integration Mechanism: Coder's Dev Containers Integration uses the standard @devcontainers/cli and Docker to manage containers inside your workspace. When a workspace starts, Coder detects and can automatically build and start the defined dev container.

* Access and Management:

    * Dashboard: Discovered dev containers appear in the Coder dashboard, and users can manage their status (start, stop, rebuild) from there.

    * SSH: Each dev container gets its own sub-agent name, allowing direct SSH access using the Coder CLI (e.g., coder ssh <workspace>.<agent>).

    * Port Forwarding: The integration supports port forwarding and other features defined in the devcontainer.json file. 

## Key Benefits

* Scalability: Offloads intensive tasks (builds, tests, compilations) to powerful cloud servers.

* Security: Centralizes security policies by using hardened base images and controlled registries.

* Flexibility: Supports multiple environments and IDEs (VS Code Remote SSH, JetBrains, etc.) all managed through the Coder platform. 



For detailed documentation, refer to the official Coder Docs on Dev Containers or explore their open-source projects on GitHub. 
https://coder.com/docs/admin/integrations/devcontainers
https://github.com/coder/code-server




# Visual Studio Code (Desktop Edition)

VS Code Dev Containers provide a way to use a Docker container as a consistent, full-featured development environment. This allows developers to work with a well-defined tool and runtime stack without installing dependencies on their local machine, ensuring everyone on a team uses the exact same environment. 

## Key Benefits

* Consistency: Guarantees all team members have the same setup, eliminating "works on my machine" problems.

* Isolation: Keeps your local computer clean by running all tools and dependencies inside an isolated container environment.

* Quick Onboarding: New team members can start contributing immediately by simply opening the project in a container, which handles all necessary configuration.

* Flexibility: Easily switch between different project environments or try out new technologies without conflicts. 
How They Work

* The process revolves around a configuration file named .devcontainer.json located in your project's root directory (often inside a .devcontainer folder). This file tells VS Code how to create and connect to the container, including: 

    * The base Docker image or Dockerfile to use.

    * Ports to forward to your local machine.

    * VS Code extensions to automatically install inside the container.

    * Post-creation commands to run, such as installing specific libraries. 

## Getting Started

To use dev containers, you need the following prerequisites installed on your local machine: 

* Visual Studio Code.

* The Dev Containers extension for VS Code. https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers

* Docker (or a compatible container runtime like Podman Desktop or Rancher Desktop) installed and running. 

    * On Windows, WSL2 is recommended for performance. 

Once these are set up, you can open the command palette in VS Code (F1 or Ctrl+Shift+P) and use commands like Dev Containers: Add Development Container Configuration Files... to get started or Dev Containers: Reopen in Container to run an existing configuration. 



# Pros and Cons of each environment

## Code Server

### Pros:
* Remote Access: Code from any device with a modern web browser, including tablets, without needing a powerful local machine.
* Centralized Management: Designed for teams and enterprises, offering user management, authentication, audit logging, and centralized control over extensions via an internal marketplace.
* Security: Source code and sensitive data remain on the central server, not on individual developer machines.
* Performance: Intensive tasks like compilations and tests run on powerful cloud servers, preserving local device battery life.
* Licensing: Coder's license is more permissive for running a multi-user, self-hosted service compared to Microsoft's VS Code Server license. 

### Cons:
* Extension Limitations: Cannot access the official Microsoft Extension Marketplace due to licensing restrictions, relying instead on the Open-VSX registry, which may lack some specific extensions (like Microsoft's Remote Extensions).
* Keyboard Shortcuts: Some keyboard shortcuts may be lost or conflict with browser shortcuts.
* Latency: The developer experience might have slightly higher latency compared to a fully local IDE. 

## VS Code Dev Containers

### Pros:
* Environment Consistency: Ensures reproducible builds and fewer "it works on my machine" issues by standardizing the toolchain and dependencies across all developers and CI/CD pipelines.
* Full Local Experience: Provides the full, low-latency VS Code desktop experience, including all keyboard shortcuts and direct access to the official Microsoft Extension Marketplace.
* Isolation: Project environments are isolated from each other and the host machine, keeping your local system clean.
* Flexibility: Easily switch between different project environments, each with its specific configuration. 

### Cons:

* Local Requirements: Requires a powerful enough local machine with Docker installed and configured correctly.
* Setup Complexity: Initial setup can be complex, especially with issues like port forwarding or authenticating with private Docker registries.
* Not Browser-Based: Primarily a local desktop experience, not designed for web access from thin clients (though the underlying server tech is shared with GitHub Codespaces/VS Code Server). 