## Development Containers and Reproducible Environments


### Overview

A **development container** (dev container) is a container used as a full-featured development environment rather than only as a deployment artifact. A **container** is an isolated Linux process tree, restricted by kernel namespaces and cgroups, whose filesystem comes from a layered **OCI image**. A dev container adds an editor-facing contract on top: the project's source is mounted in, the toolchain, debuggers, and language servers run inside, and a declarative file describes how to build and start the environment.

The **Development Containers Specification** (published at containers.dev) standardizes that contract. Its central artifact is `devcontainer.json`. Tools that implement it include Visual Studio Code (Dev Containers extension), GitHub Codespaces, the reference `@devcontainers/cli`, DevPod, and some JetBrains IDE workflows. Support level and feature coverage vary by tool and version.

**Reproducibility** means that two people, or one person at two different times, who follow the same recipe get functionally equivalent environments. Dev containers move the environment definition from a wiki page into version control, next to the code it builds.

| Without a dev container | With a dev container |
| --- | --- |
| Onboarding is a long document of install steps | Onboarding is "open the folder in the container" |
| Compiler, library, and ROS versions drift per machine | One versioned environment definition |
| CI uses a different toolchain than developers | CI can run the same image developers use |
| Old releases cannot be rebuilt after OS upgrades | The environment definition is checked out with the release |
| Host is polluted by conflicting toolchains | Host stays clean; environments are disposable |

In robotics and automation, the benefits are strong. Workspaces depend on a specific middleware distribution (for example a ROS 2 release tied to one Ubuntu release), many system libraries, simulators, and hardware-facing tools. Reproducing that on every laptop is costly, and a mismatch can produce failures that appear only on the robot.

A conceptual model of reproducibility treats each environment input (base image, apt packages, language packages, tool versions, configuration) as having a probability $r_i$ of resolving identically across two builds. The chance that the whole environment is identical is:

$$P_{\text{identical}} = \prod_{i=1}^{n} r_i$$

A fully pinned input has $r_i = 1$. A floating input such as `latest` or an unpinned `apt-get install` has $r_i < 1$, and the product shrinks as unpinned inputs accumulate. [Inference] This is an illustrative model, not a measured quantity, but it explains why pinning many inputs matters more than perfecting a few.

### Reproducibility Levels

| Level | Technique | What is controlled | Residual drift |
| --- | --- | --- | --- |
| 0 | Written setup instructions | Nothing enforced | Everything |
| 1 | Setup script | Steps, not results | Package versions, OS state |
| 2 | Dev container from a Dockerfile | Userland and tools | Floating base tags and package indexes |
| 3 | Dev container with pinned image digest, locked language dependencies, pinned features | Nearly all userland inputs | Host kernel, GPU driver, hardware |
| 4 | Hermetic build systems (Nix, Bazel) with a dev shell | Dependency graph by content hash | Host kernel, hardware |

Dev containers typically target Level 2 to Level 3. Level 4 tools offer stronger guarantees at higher adoption cost, and they can be used inside a dev container.

### Architecture

```mermaid
flowchart LR
    subgraph Host["Developer Host"]
        ED["Editor / IDE (client UI)"]
        CLI["devcontainer CLI or editor extension"]
        ENG["Container engine (Docker or Podman)"]
        WS["Source repository (bind mount or volume)"]
    end
    subgraph Ctr["Dev Container"]
        SRV["Editor server + extensions"]
        TOOLS["Compilers, debuggers, ROS, linters"]
        PROC["Build, test, run processes"]
    end
    CFG[".devcontainer/devcontainer.json"] --> CLI
    DF["Dockerfile or Compose file"] --> CLI
    FEAT["Features (OCI artifacts)"] --> CLI
    CLI -->|"build, create, start"| ENG
    ENG --> Ctr
    WS -->|"mounted into"| Ctr
    ED <-->|"remote protocol"| SRV
    SRV --> TOOLS
    TOOLS --> PROC
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img" aria-labelledby="dc-title">
<title id="dc-title">Dev Container Composition Layers (svg_diagram)</title>
<rect x="8" y="8" width="804" height="344" rx="10" fill="#f8f9fb" stroke="#444" stroke-width="1.5" />
<text x="410" y="32" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Dev Container Composition Layers (svg_diagram)</text>
<rect x="40" y="52" width="420" height="40" rx="5" fill="#fce7f3" stroke="#9d174d" />
<text x="250" y="77" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Lifecycle commands (onCreate, postCreate, postStart)</text>
<rect x="40" y="98" width="420" height="40" rx="5" fill="#fef9c3" stroke="#854d0e" />
<text x="250" y="123" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Runtime config (mounts, env, ports, devices, user)</text>
<rect x="40" y="144" width="420" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="250" y="169" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Features (tool installers layered at build time)</text>
<rect x="40" y="190" width="420" height="40" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="250" y="215" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Project Dockerfile layers (workspace dependencies)</text>
<rect x="40" y="236" width="420" height="40" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="250" y="261" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Base image (pinned by digest)</text>
<rect x="40" y="290" width="420" height="38" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="250" y="314" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Host kernel and hardware (shared, not versioned by image)</text>
<rect x="500" y="52" width="290" height="110" rx="6" fill="#fff7ed" stroke="#9a3412" />
<text x="645" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Version-controlled with the code</text>
<text x="645" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">devcontainer.json, Dockerfile</text>
<text x="645" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">lock files, feature references</text>
<text x="645" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">setup scripts</text>
<rect x="500" y="180" width="290" height="148" rx="6" fill="#ecfeff" stroke="#155e75" />
<text x="645" y="204" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Not captured by the image</text>
<text x="645" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Host kernel version and modules</text>
<text x="645" y="246" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">GPU driver on the host</text>
<text x="645" y="264" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">USB and serial device presence</text>
<text x="645" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">CPU architecture (amd64 vs arm64)</text>
</svg>

The editor is a thin client. The IDE's server component runs inside the container, so language servers, debuggers, and terminals all see the container's filesystem and toolchain.

### The devcontainer.json File

`devcontainer.json` is JSON with comments (JSONC). The tool searches these locations, in order:

1. `.devcontainer/devcontainer.json`
2. `.devcontainer.json`
3. `.devcontainer/<subfolder>/devcontainer.json` (one level of subfolders, for multiple named configurations)

#### Three Ways to Define the Environment

| Source | Key properties | Best for |
| --- | --- | --- |
| **Image** | `image` | Using a published image as is, plus Features |
| **Dockerfile** | `build.dockerfile`, `build.context`, `build.args`, `build.target` | Custom system dependencies and full control |
| **Docker Compose** | `dockerComposeFile`, `service`, `runServices` | Multi-container setups (simulator, database, message broker) |

#### Property Reference

| Property | Purpose |
| --- | --- |
| `name` | Display name |
| `image` | Image to use (mutually exclusive with `build` and Compose) |
| `build.dockerfile` / `build.context` | Dockerfile path and build context, relative to `devcontainer.json` |
| `build.args` / `build.target` / `build.cacheFrom` | Build arguments, multi-stage target, cache sources |
| `features` | Map of Feature references to option objects |
| `overrideFeatureInstallOrder` | Explicit Feature ordering |
| `workspaceFolder` | Path inside the container where the project opens |
| `workspaceMount` | How the project is mounted (default is a bind mount under `/workspaces`) |
| `mounts` | Extra mounts (bind, volume, tmpfs) |
| `containerEnv` | Environment variables set on the container |
| `remoteEnv` | Environment variables set for the tool's processes only |
| `remoteUser` / `containerUser` | User for tool processes / user for the container |
| `updateRemoteUserUID` | Adjust the container user's UID/GID to match the host user (default on Linux) |
| `runArgs` | Extra arguments for `docker run` (image/Dockerfile configurations) |
| `init` | Run a minimal init process as PID 1 |
| `privileged` / `capAdd` / `securityOpt` | Privilege configuration |
| `forwardPorts` / `portsAttributes` | Port forwarding and labels |
| `hostRequirements` | Minimum `cpus`, `memory`, `storage`, and optional `gpu` |
| `customizations` | Tool-specific settings (for example `customizations.vscode.extensions`) |
| `overrideCommand` | Replace the container command with a keep-alive process (default true for image and Dockerfile configurations) |
| `shutdownAction` | What to do when the tool disconnects (`none`, `stopContainer`, `stopCompose`) |
| `userEnvProbe` | How environment variables are probed from the user's shell |
| `initializeCommand` ... `postAttachCommand` | Lifecycle hooks |
| `waitFor` | Which lifecycle stage the tool waits for before connecting |

Not every tool supports every property, and `customizations` namespaces are tool specific.

#### Variables

| Variable | Meaning |
| --- | --- |
| `${localWorkspaceFolder}` | Host path of the opened folder |
| `${containerWorkspaceFolder}` | Path of the project inside the container |
| `${localWorkspaceFolderBasename}` | Folder name on the host |
| `${containerWorkspaceFolderBasename}` | Folder name inside the container |
| `${localEnv:NAME}` / `${localEnv:NAME:default}` | Host environment variable, with optional default |
| `${containerEnv:NAME}` | Environment variable of the running container |
| `${devcontainerId}` | Stable identifier for this dev container, useful in volume names |

#### Minimal Example

**Example**

```jsonc
// .devcontainer/devcontainer.json
{
  "name": "python-tools",
  "image": "mcr.microsoft.com/devcontainers/python:3.12-bookworm",
  "features": {
    "ghcr.io/devcontainers/features/git:1": {}
  },
  "customizations": {
    "vscode": {
      "extensions": ["ms-python.python", "charliermarsh.ruff"]
    }
  },
  "postCreateCommand": "pip install -r requirements.txt"
}
```

### Lifecycle

Lifecycle commands are hooks that run at defined points. Each may be a string (run in a shell), an array (run directly, no shell), or an object whose entries run in parallel.

| Hook | Runs where | When | Typical use |
| --- | --- | --- | --- |
| `initializeCommand` | Host | During initialization, before the container is created, and on subsequent starts | Create host directories, check prerequisites |
| `onCreateCommand` | Container | Once, after the container is first created | One-time setup independent of project content |
| `updateContentCommand` | Container | After creation and when content updates | Install workspace dependencies (prebuild-friendly) |
| `postCreateCommand` | Container | Once, after creation, after user assignment | `rosdep install`, `pre-commit install`, `git config` |
| `postStartCommand` | Container | Every time the container starts | Start background helpers |
| `postAttachCommand` | Container | Every time a tool attaches | Print a banner, open a service |

```mermaid
sequenceDiagram
    participant T as Tool / CLI
    participant H as Host
    participant E as Container Engine
    participant C as Container
    T->>H: initializeCommand
    T->>E: Build image (Dockerfile + Features) or pull
    E-->>T: Image ready
    T->>E: Create and start container
    E->>C: Start keep-alive process
    T->>C: onCreateCommand
    T->>C: updateContentCommand
    T->>C: postCreateCommand
    T->>C: postStartCommand
    T->>C: postAttachCommand
    Note over T,C: waitFor controls which stage must finish before the tool connects
```

Hooks run on first creation in the order shown. On later starts of an existing container, `postStartCommand` and `postAttachCommand` run again, and `initializeCommand` runs on the host. Prebuilds are designed around `onCreateCommand` and `updateContentCommand`, so keep expensive, content-dependent installs there and keep `postCreateCommand` light.

### Features

A **Feature** is a self-contained, shareable unit of installation logic packaged as an OCI artifact. Features add tools (a CLI, a language runtime, a debugger) to any base image without editing the Dockerfile.

```jsonc
{
  "image": "ubuntu:22.04",
  "features": {
    "ghcr.io/devcontainers/features/common-utils:2": {
      "installZsh": true,
      "username": "dev"
    },
    "ghcr.io/devcontainers/features/python:1": { "version": "3.11" },
    "ghcr.io/devcontainers/features/docker-in-docker:2": {}
  }
}
```

A Feature reference has the form `<registry>/<namespace>/<id>:<version>`. Pin the version tag (a major tag such as `:2` tracks the latest 2.x release, while a full version or digest is stricter).

#### Anatomy of a Custom Feature



```
src/
└── robot-tools/
    ├── devcontainer-feature.json
    └── install.sh
```

```json
{
  "id": "robot-tools",
  "version": "1.0.0",
  "name": "Robot CLI tools",
  "description": "Installs project-specific robot diagnostics tools",
  "options": {
    "toolVersion": {
      "type": "string",
      "default": "2.1.0",
      "description": "Version of robot-diag to install"
    }
  },
  "installsAfter": ["ghcr.io/devcontainers/features/common-utils"]
}
```

```bash
#!/usr/bin/env bash
# install.sh : runs as root during image build
set -euo pipefail

# Options arrive as upper-cased environment variables
TOOL_VERSION="${TOOLVERSION:-2.1.0}"

apt-get update
apt-get install -y --no-install-recommends curl ca-certificates
rm -rf /var/lib/apt/lists/*

curl -fsSLo /tmp/robot-diag.tar.gz \
  "https://example.com/robot-diag-${TOOL_VERSION}.tar.gz"
echo "<expected-sha256>  /tmp/robot-diag.tar.gz" | sha256sum -c -
tar -xzf /tmp/robot-diag.tar.gz -C /usr/local/bin
rm /tmp/robot-diag.tar.gz
```

Besides the options, the installer environment typically exposes variables such as `_REMOTE_USER`, `_CONTAINER_USER`, and `_REMOTE_USER_HOME`, so scripts can configure per-user files correctly.

Ordering between Features is governed by `installsAfter` (a soft preference), `dependsOn` (a hard dependency that also pulls in the other Feature), and `overrideFeatureInstallOrder` in the consuming configuration.

```bash
# Test Features locally and publish to an OCI registry
devcontainer features test -f robot-tools --base-image ubuntu:22.04 .
devcontainer features publish -n example/devcontainer-features src
```

**Templates** are the sibling concept: starter `.devcontainer` folders with options, applied with `devcontainer templates apply -t <template-reference>`.

### Dockerfile-Based Dev Containers for Robotics

**Example** (ROS 2 workspace with debugger tooling, non-root user, and caches)

```dockerfile
# .devcontainer/Dockerfile
# syntax=docker/dockerfile:1
ARG ROS_DISTRO=humble

FROM ros:${ROS_DISTRO}-ros-base AS dev
ARG ROS_DISTRO
ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000

SHELL ["/bin/bash", "-o", "pipefail", "-c"]
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        build-essential \
        ccache \
        clang-format \
        cmake \
        gdb \
        git \
        python3-colcon-common-extensions \
        python3-pip \
        python3-rosdep \
        ros-${ROS_DISTRO}-rqt \
        sudo \
 && rm -rf /var/lib/apt/lists/*

# Create the development user; passwordless sudo is a development-only convenience
RUN groupadd --gid ${USER_GID} ${USERNAME} \
 && useradd --uid ${USER_UID} --gid ${USER_GID} --create-home --shell /bin/bash ${USERNAME} \
 && echo "${USERNAME} ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
 && chmod 0440 /etc/sudoers.d/${USERNAME} \
 && echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /home/${USERNAME}/.bashrc \
 && echo 'export CCACHE_DIR=$HOME/.ccache' >> /home/${USERNAME}/.bashrc

USER ${USERNAME}
WORKDIR /workspaces
```

```jsonc
// .devcontainer/devcontainer.json
{
  "name": "robot-dev (ROS 2 Humble)",
  "build": {
    "dockerfile": "Dockerfile",
    "context": "..",
    "target": "dev",
    "args": { "ROS_DISTRO": "humble", "USERNAME": "dev" }
  },
  "remoteUser": "dev",
  "workspaceFolder": "/workspaces/${localWorkspaceFolderBasename}",
  "init": true,

  // DDS discovery and shared-memory transports work most simply with host networking and IPC
  "runArgs": [
    "--network=host",
    "--ipc=host",
    "--cap-add=SYS_PTRACE"
  ],

  "containerEnv": {
    "ROS_DOMAIN_ID": "42",
    "DISPLAY": "${localEnv:DISPLAY}"
  },

  "mounts": [
    "source=/tmp/.X11-unix,target=/tmp/.X11-unix,type=bind",
    "source=${localWorkspaceFolderBasename}-build,target=${containerWorkspaceFolder}/build,type=volume",
    "source=${localWorkspaceFolderBasename}-install,target=${containerWorkspaceFolder}/install,type=volume",
    "source=${localWorkspaceFolderBasename}-log,target=${containerWorkspaceFolder}/log,type=volume",
    "source=${localWorkspaceFolderBasename}-ccache,target=/home/dev/.ccache,type=volume"
  ],

  "hostRequirements": { "cpus": 4, "memory": "8gb" },

  "customizations": {
    "vscode": {
      "extensions": [
        "ms-vscode.cpptools",
        "ms-python.python",
        "ms-iot.vscode-ros",
        "redhat.vscode-yaml"
      ],
      "settings": {
        "C_Cpp.default.compileCommands": "${containerWorkspaceFolder}/build/compile_commands.json"
      }
    }
  },

  "postCreateCommand": "sudo chown -R dev:dev build install log /home/dev/.ccache && (rosdep update || true) && rosdep install --from-paths src --ignore-src -y --rosdistro humble"
}
```

Design notes:

- **Named volumes for `build/`, `install/`, `log/`, and the compiler cache** keep heavy, regenerated data off the host filesystem. On macOS and Windows this avoids slow bind-mount I/O. It also prevents host-built binaries from mixing with container-built ones.
- **Named volumes are initialized root-owned** unless the target path already exists in the image with different ownership, so the `chown` in `postCreateCommand` makes the setup portable.
- **`--network=host` and `--ipc=host`** simplify DDS multicast discovery and shared-memory transports. They reduce network and IPC isolation and are fully supported only on Linux hosts. On Docker Desktop for macOS and Windows, host networking refers to the Linux VM, not the physical host, so configure unicast discovery or published ports instead. Exact behavior depends on the DDS vendor and Docker version.
- **`SYS_PTRACE`** enables `gdb` to attach to processes. Grant it only to development containers.
- **`init: true`** runs a small init process as PID 1, which forwards signals and reaps orphaned child processes from launch trees.
- **`DISPLAY` and the X11 socket** enable GUI tools (RViz, rqt) on Linux X11 hosts. Access may also require permitting the container with `xhost`. WSLg on Windows and macOS XQuartz or VNC-based approaches need different wiring.

#### Devices and GPUs

```jsonc
{
  "runArgs": [
    "--device=/dev/ttyUSB0",
    "--group-add=20"            // numeric GID of the host's dialout group
  ],
  "hostRequirements": { "gpu": "optional" }
}
```

A `--device` flag for a node that does not exist on the host makes container creation fail. Mitigations are a per-developer override configuration, an `initializeCommand` that checks for the device, or a separate "hardware" configuration kept alongside a "software-only" one. GPU access on Docker typically needs the NVIDIA Container Toolkit installed on the host (`--gpus all` in `runArgs`). The `hostRequirements.gpu` field declares a requirement and is used by hosting services such as Codespaces to select machines. Whether a local tool enforces it varies by tool.

Prefer targeted `--device` and `--cap-add` options to `--privileged`, which removes most container isolation.

### Docker Compose-Based Dev Containers

Use Compose when development needs sibling services such as a simulator, message broker, or database.

```yaml
# .devcontainer/compose.yaml
services:
  dev:
    build:
      context: ..
      dockerfile: .devcontainer/Dockerfile
      target: dev
    command: sleep infinity          # keep-alive; Compose configurations do not override the command by default
    network_mode: host
    ipc: host
    volumes:
      - ..:/workspaces/robot:cached
    environment:
      ROS_DOMAIN_ID: "42"

  sim:
    image: ghcr.io/example/robot-sim:1.3.0
    network_mode: host
    ipc: host
    profiles: ["sim"]                # started only when requested
```

```jsonc
// .devcontainer/devcontainer.json
{
  "name": "robot-dev + simulator",
  "dockerComposeFile": ["compose.yaml"],
  "service": "dev",
  "runServices": ["dev", "sim"],
  "workspaceFolder": "/workspaces/robot",
  "shutdownAction": "stopCompose",
  "remoteUser": "dev"
}
```

In Compose configurations, the `command` is your responsibility: if the main process exits, the container stops and the editor cannot connect. The `profiles` feature interacts with `runServices` and tool versions, so test the combination you rely on.

### Prebuilt Images and Image Metadata

Building from a Dockerfile plus Features takes minutes. **Prebuilding** runs that work in CI, pushes the result to a registry, and lets developers pull a ready image.

```bash
npm install -g @devcontainers/cli

devcontainer build \
  --workspace-folder . \
  --image-name ghcr.io/example/robot-dev:1.4.0 \
  --push
```

When built with the CLI, the merged configuration (Feature-contributed settings, mounts, `remoteUser`, extensions) is stored in an image label (`devcontainer.metadata`). A consumer can then reference the image directly:

```jsonc
{
  "image": "ghcr.io/example/robot-dev@sha256:<digest>"
}
```

Because the metadata travels with the image, the consumer inherits the prebuilt configuration. Multi-platform prebuilds, cache export, and `--push` behavior depend on the CLI and buildx versions, so confirm against current CLI help (`devcontainer build --help`).

Onboarding time decomposes as:

$$T_{onboard} = T_{clone} + T_{pull\_or\_build} + T_{lifecycle}$$

Prebuilding replaces $T_{build}$ with the smaller $T_{pull}$, and moving dependency installation into prebuildable hooks (`onCreateCommand`, `updateContentCommand`) shrinks $T_{lifecycle}$ for each new developer.

### The devcontainer CLI

| Command | Purpose |
| --- | --- |
| `devcontainer up --workspace-folder .` | Build (if needed), create, and start the dev container |
| `devcontainer exec --workspace-folder . <cmd>` | Run a command inside the running dev container |
| `devcontainer build --workspace-folder .` | Build the image |
| `devcontainer read-configuration --workspace-folder .` | Print the resolved configuration (variables expanded, metadata merged) |
| `devcontainer run-user-commands --workspace-folder .` | Re-run lifecycle hooks |
| `devcontainer features test` / `features publish` | Test and publish Features |
| `devcontainer templates apply` / `templates publish` | Apply and publish Templates |
| `devcontainer outdated` / `upgrade` | Inspect Feature versions and update lock data (availability depends on CLI version) |

**Example** (run the same build and test commands as a developer, headlessly)

```bash
devcontainer up --workspace-folder .
devcontainer exec --workspace-folder . bash -lc \
  'source /opt/ros/humble/setup.bash && colcon build --merge-install && colcon test --merge-install && colcon test-result --verbose'
```

### Continuous Integration Using the Same Environment

Running CI inside the dev container removes the gap between "works in my editor" and "passes in CI."

```yaml
# .github/workflows/ci.yaml
name: ci
on: [push, pull_request]

jobs:
  build-test:
    runs-on: ubuntu-24.04
    permissions: { contents: read, packages: write }
    steps:
      - uses: actions/checkout@v4
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - uses: devcontainers/ci@v0.3          # confirm the current version
        with:
          imageName: ghcr.io/example/robot-dev
          cacheFrom: ghcr.io/example/robot-dev
          push: filter
          refFilterForPush: refs/heads/main
          runCmd: |
            source /opt/ros/humble/setup.bash
            colcon build --merge-install
            colcon test --merge-install
            colcon test-result --verbose
```

Pin third-party actions to full commit SHAs in production pipelines, and confirm option names against the action's current documentation.

### Dev/Prod Parity with Multi-Stage Dockerfiles

A **multi-stage build** is a Dockerfile with several `FROM` stages, where later stages copy artifacts from earlier ones and only the selected target becomes the shipped image. Teams commonly keep one Dockerfile with a `dev` target (compilers, debuggers, shell conveniences) and a `runtime` target (only what is needed on the robot), both derived from a shared `base` stage.

```dockerfile
FROM ros:humble-ros-base AS base
# shared environment variables, locale, certificates

FROM base AS dev
# build tools, gdb, linters, sudo, interactive conveniences

FROM base AS build
COPY src/ /ws/src/
# rosdep install + colcon build

FROM ros:humble-ros-core AS runtime
COPY --from=build /ws/install /ws/install
# minimal runtime dependencies, non-root user
```

`devcontainer.json` points at the `dev` target (`"build": {"target": "dev"}`), and the release pipeline builds `runtime`. Sharing `base` keeps OS and middleware versions aligned between the two. Parity is about the userland, so hardware, kernel, and real-time behavior on the robot still need validation on the robot itself.

| Aspect | Dev container (`dev`) | Deployed image (`runtime`) |
| --- | --- | --- |
| Purpose | Edit, build, debug | Run the robot software |
| User | Developer user with convenience sudo | Non-root, no sudo |
| Contents | Compilers, debuggers, linters, docs tools | Runtime libraries and built artifacts only |
| Filesystem | Writable workspace mounts | Read-only root with explicit writable paths |
| Capabilities | May add `SYS_PTRACE` | Dropped to the minimum |
| Source | Bind-mounted for live editing | Compiled artifacts copied in |

### Reproducibility Techniques

| Input | Technique | Notes |
| --- | --- | --- |
| Base image | Pin by digest: `FROM image:tag@sha256:<digest>` | Update digests on a reviewed cadence |
| System packages | Snapshot mirrors, or pin versions you can maintain | Distribution snapshot services exist for some distributions; for ROS, check whether a snapshot repository exists for your distribution |
| Python | Hash-locked requirements (`pip-compile --generate-hashes`, `uv lock`) | Install with hash checking |
| Node.js | `package-lock.json` with `npm ci` |  |
| Rust, Go | `Cargo.lock`, `go.sum` |  |
| ROS dependencies | Pin source repositories with `vcs` import files at specific commits or tags | `rosdep` resolves system packages but does not lock versions |
| Features | Pin version tags or digests |  |
| Feature resolution | Lock file (`devcontainer-lock.json`) | [Unverified] Support and flags (for example experimental lockfile options) depend on CLI version; verify against current documentation |
| Downloads | Verify SHA-256 checksums in scripts |  |
| Host-dependent state | Declare required devices, kernel features, and architecture in documentation and checks | The image cannot capture these |
| Updates | Automated dependency-update tooling for Dockerfile, Feature, and lock-file changes | Review changes like code |

Validate reproducibility empirically: build twice (on different machines if possible) and compare image digests, or compare outputs of `dpkg -l`, `pip freeze`, and tool `--version` commands.

```bash
# Capture an environment fingerprint inside the dev container
{
  echo "## os";     cat /etc/os-release
  echo "## dpkg";   dpkg-query -W -f='${Package} ${Version}\n' | sort
  echo "## pip";    python3 -m pip freeze | sort
  echo "## tools";  gcc --version | head -1; cmake --version | head -1
} > env-fingerprint.txt
sha256sum env-fingerprint.txt
```

### Alternatives and Complements

| Approach | Strength | Trade-off |
| --- | --- | --- |
| **Dev containers** | Broad editor support, familiar Docker tooling, declarative | Needs a container engine; hardware and GUI access need configuration |
| **Nix flakes / devShell** | Content-addressed, strongly reproducible, no container needed | Steeper learning curve; fewer prebuilt robotics packages |
| **Devbox, mise, asdf** | Lightweight per-project tool versions | Weaker isolation of system libraries |
| **Bazel / hermetic toolchains** | Hermetic builds with remote caching | High adoption and maintenance cost |
| **Vagrant / full VMs** | Strong isolation, own kernel | Heavier, slower, larger |
| **Remote environments** (Codespaces, Coder, DevPod on cloud) | Powerful shared compute, centralized prebuilds | Latency, cost, limited local hardware access |
| **Dev container + Nix inside** | Hermetic toolchain within a standard container shell | Two layers of tooling |

### Robotics-Specific Considerations

| Concern | Guidance |
| --- | --- |
| **Hardware access** | Pass specific devices with `--device` and numeric groups; use stable udev symlinks on the host; keep a hardware-free configuration for CI and laptops without the robot |
| **Display and GUI** | X11 socket mounting on Linux; WSLg on Windows; VNC or web-based viewers when sockets are unavailable |
| **GPU and simulation** | NVIDIA Container Toolkit on the host; large simulator images are good prebuild candidates; use a separate Compose service for the simulator |
| **DDS networking** | Host networking for multicast discovery on Linux; unicast peers or a discovery server where host networking is unavailable; consistent `ROS_DOMAIN_ID` |
| **Shared memory transports** | Share IPC (`--ipc=host`) when processes in different containers use shared-memory transports; exact behavior depends on the DDS vendor |
| **Real-time behavior** | Containers do not provide real-time guarantees by themselves; real-time scheduling needs host kernel support (for example PREEMPT_RT), capabilities such as `SYS_NICE`, and CPU pinning |
| **Architecture** | Apple silicon and arm64 hosts run arm64 images natively; amd64-only binaries run under emulation, which is slower and can behave differently |
| **Build performance** | Keep `build/`, `install/`, `log/`, and compiler caches in named volumes; use `ccache` |
| **Large datasets and bags** | Keep them out of the image and the repository; mount them from a data volume or object storage |
| **Cross-compilation for the robot** | Offer a build stage or Feature with the cross toolchain and sysroot, matching the target image |
| **Safety-relevant tooling** | Pin and record versions of compilers and analyzers whose output is used as verification evidence |

### Performance Considerations

- **Bind mounts on Docker Desktop (macOS, Windows)** cross a VM boundary and can be much slower than native Linux file access, especially for many small files. Mitigations are named volumes for generated directories, cloning the repository into a container volume, or on Windows keeping the project inside the WSL 2 filesystem.
- **File watching and indexing** over bind mounts can generate load. Exclude `build/`, `install/`, and `log/` from editor file watchers.
- **Layer ordering** in the Dockerfile follows ordinary cache rules: put rarely changing steps first.
- **Container resources**: Docker Desktop's VM has its own CPU and memory limits, which can throttle large C++ builds regardless of host capacity.

### Security

A repository's `.devcontainer` folder is executable configuration. Opening an untrusted project in a dev container can run arbitrary commands.

| Risk | Detail | Mitigation |
| --- | --- | --- |
| **`initializeCommand` runs on the host** | A malicious repository can execute code on the developer's machine outside the container | Review `devcontainer.json` before opening unfamiliar repositories; honor the editor's workspace trust prompts |
| **Lifecycle hooks and Features run code** | `postCreateCommand`, Feature `install.sh` scripts, and Dockerfile `RUN` steps are arbitrary code | Use Features and base images from trusted publishers; pin versions and digests |
| **Docker socket mounts** | Mounting the engine socket gives the container effective root on the host | Avoid; prefer rootless engines or `docker-in-docker` where appropriate |
| **`privileged` containers** | Disables most isolation | Use targeted `--device` and `--cap-add` |
| **Credential forwarding** | Editors may forward Git credentials and the SSH agent into the container | Understand what is forwarded; avoid running untrusted code in containers that hold forwarded credentials |
| **Secrets in configuration** | Values in `devcontainer.json`, `containerEnv`, or image layers can be extracted | Use host-side secret stores, Codespaces secrets, or runtime injection; never bake secrets into images |
| **Passwordless sudo** | Convenient for development, a privilege path if compromised | Keep it in the `dev` target only |
| **Supply chain** | Floating tags and unpinned Features change silently | Pin by digest; scan images (Trivy, Grype) and generate SBOMs (Syft) in CI |

Rootless Podman can serve as the engine for dev containers in many setups (tool-specific configuration is required, for example pointing the editor's Docker path setting at Podman). A common rootless adjustment is `"runArgs": ["--userns=keep-id"]` so files created in the container keep the host user's ownership. Verify behavior against the tool and Podman versions in use.

### Dotfiles and Personalization

Personal preferences (shell aliases, editor keybindings, Git identity) should stay out of the shared `devcontainer.json`. Editors and hosting services support a **dotfiles repository** setting that clones and installs a user's own dotfiles into every dev container, so personalization is layered on top of the team environment without altering it.

### Troubleshooting

| Symptom | Likely cause | Check or fix |
| --- | --- | --- |
| Container fails to start with a device error | `--device` path missing on the host | Verify the device node; use a hardware-specific configuration or conditional host check |
| Files created in the workspace are owned by root | Container user differs from host user UID | Set `remoteUser`; rely on `updateRemoteUserUID` (Linux); for rootless Podman use `--userns=keep-id` |
| `permission denied` writing `build/` or `install/` | Named volume is root-owned | `chown` in `postCreateCommand`, or pre-create directories with correct ownership in the image |
| Very slow builds on macOS or Windows | Bind mount I/O across the VM boundary | Use named volumes for generated directories or a container-volume clone |
| ROS nodes in separate containers do not discover each other | Multicast blocked on bridge network, domain ID mismatch | Use host networking on Linux, unicast discovery, matching `ROS_DOMAIN_ID` |
| GUI apps cannot open a display | Missing `DISPLAY`, socket mount, or X permissions | Mount `/tmp/.X11-unix`, pass `DISPLAY`, allow access with `xhost` |
| Container exits immediately (Compose) | Main process ends; no keep-alive | Set `command: sleep infinity` on the dev service |
| Changes to `devcontainer.json` have no effect | Existing container reused | Rebuild the container (editor command or `devcontainer up --remove-existing-container`) |
| `exec format error` | Image architecture differs from host | Pin the platform or build and pull the right architecture |
| Feature install fails or is non-reproducible | Floating Feature version or network dependency | Pin the version; verify downloads with checksums |
| Extensions missing after rebuild | Not declared in `customizations` | Add them to `customizations.vscode.extensions` |
| `rosdep` errors on first create | `rosdep update` needs network or was skipped | Re-run `postCreateCommand` via `devcontainer run-user-commands`; check proxies |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Floating base tags and unpinned Features | Environment drifts between builds | Pin by digest and version; update deliberately |
| Putting heavy installs in `postCreateCommand` | Slow start for every new container | Move to the Dockerfile or prebuildable hooks |
| Treating the dev container as the production image | Debuggers, compilers, and sudo ship to the robot | Use a separate `runtime` target |
| Committing host-built `build/` or `install/` directories | Mixed host and container binaries | Use `.gitignore`, `.dockerignore`, and named volumes |
| Assuming the container captures hardware behavior | Works in the container, fails on the robot | Keep a hardware-in-the-loop validation step |
| No CI use of the dev container | Developer and CI environments diverge | Run CI through the same image or Dockerfile |
| Secrets in `containerEnv` or `build.args` | Credentials visible in the container or image history | Use secret stores and BuildKit secret mounts |
| One monolithic configuration for every need | Hardware-less users cannot start it | Provide multiple named configurations (`.devcontainer/<name>/devcontainer.json`) |
| Ignoring `.devcontainer` as an attack surface | Untrusted repos run host commands | Review before opening; use workspace trust |
| Never rebuilding | Stale tools and security patches | Schedule periodic rebuilds and dependency updates |

### Verification Checklist

1. A fresh clone followed by `devcontainer up` produces a working environment with no manual steps.
2. `devcontainer exec` runs the project's build and test commands successfully.
3. The base image and Features are pinned (digest or exact version), and language dependencies are lock-file based.
4. CI builds and tests inside the same image or Dockerfile developers use.
5. The `dev` and `runtime` targets share a common base stage, and the runtime image contains no compilers or sudo.
6. Hardware-dependent settings (devices, GPU, display) live in documented, optional configurations.
7. No secrets appear in `devcontainer.json`, build arguments, or image layers.
8. An environment fingerprint taken on two machines matches.
9. `devcontainer.json` changes are reviewed like code, and the `initializeCommand` is minimal or absent.

### Key Points

- A **dev container** is a container used as a complete development environment, defined declaratively by `devcontainer.json` under the Development Containers Specification, and consumed by editors, hosting services, and the `devcontainer` CLI.
- Define the environment from an **image**, a **Dockerfile**, or **Docker Compose**. Add tooling with **Features** (OCI-packaged installers) and shape runtime behavior with mounts, environment, users, ports, and `runArgs`.
- **Lifecycle hooks** run at defined points. Keep `initializeCommand` (host-side) minimal, push content-dependent installs into prebuildable hooks, and keep per-start hooks light.
- Reproducibility comes from **pinning every input**: image digests, Feature versions, language lock files with hashes, verified downloads, and optionally Level 4 tools such as Nix or Bazel inside the container.
- **Prebuild** images in CI and publish them with metadata so onboarding becomes a pull instead of a build.
- Use a **multi-stage Dockerfile** with shared `base`, `dev`, and `runtime` stages to keep development and deployment aligned on userland while keeping debuggers and sudo out of production.
- Robotics adds **hardware, GUI, GPU, DDS networking, architecture, and real-time** concerns that the image alone does not capture, so isolate them in optional configurations and validate on target hardware.
- A repository's `.devcontainer` folder is **executable configuration**. Review it, use workspace trust, avoid privileged mode and socket mounts, and never bake in secrets.
- Tool support and flag behavior (lock files, multi-platform prebuilds, Compose profiles, Podman integration) vary by version, so verify against the documentation for the versions you use.

**Related Topics**

- Development Containers Specification internals: metadata merging, Feature dependency resolution, lock files
- Authoring and publishing Features and Templates to OCI registries
- Prebuild pipelines and cache strategies for large C++ and ROS 2 workspaces
- Nix flakes, direnv, and hermetic development shells
- Bazel and remote caching for reproducible robotics builds
- Rootless Podman and dev containers on Linux workstations
- Remote development platforms (GitHub Codespaces, Coder, DevPod)
- Cross-compilation toolchains and sysroot management for arm64 targets
- Simulation environments as Compose services (Gazebo, Isaac Sim)
- Hardware-in-the-loop CI and device passthrough strategies
- Dev container security: workspace trust, supply chain scanning, SBOMs
- Dotfiles, personalization, and team-wide editor configuration management