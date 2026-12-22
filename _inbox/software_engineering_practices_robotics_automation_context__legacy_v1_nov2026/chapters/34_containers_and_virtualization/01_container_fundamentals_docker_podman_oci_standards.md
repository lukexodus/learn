## Container Fundamentals (Docker, Podman, OCI Standards)


### Overview

A **container** is an ordinary Linux process (or process tree) that the kernel runs with restricted visibility and restricted resources. The restrictions come from kernel features: **namespaces** limit what the process can see, **control groups (cgroups)** limit what it can consume, and **capabilities, seccomp filters, and mandatory access control** limit what it can do. Its filesystem is a layered root filesystem assembled from a packaged **image**.

A container is not a virtual machine. It shares the host kernel, so it starts in milliseconds and carries no guest OS kernel, but isolation is weaker than a hypervisor boundary. Behavior varies with kernel version, cgroup version, and distribution.

| Property | Container | Virtual machine |
| --- | --- | --- |
| Kernel | Shared with host | Separate guest kernel |
| Startup time | Typically milliseconds to seconds | Typically seconds to minutes |
| Image size | Tens to hundreds of MB typical | Often GBs |
| Isolation boundary | Kernel features (namespaces, cgroups, seccomp, LSM) | Hypervisor and hardware virtualization |
| Overhead | Near-native CPU and I/O | Virtualization overhead, device emulation |
| Host kernel exposure | Direct (syscalls reach host kernel) | Mediated by hypervisor |
| Typical use | Packaging and running services and tools reproducibly | Strong tenant isolation, different OS kernels |

In robotics and automation, containers are used for:

- **Reproducible toolchains**: the same compiler, ROS distribution, and libraries on every developer machine and CI runner.
- **Edge deployment**: packaging perception, planning, and driver stacks for x86-64 and arm64 targets (for example Jetson or Raspberry Pi class devices).
- **Fleet updates**: pulling an immutable, versioned image from a registry and rolling back by retagging.
- **Simulation and CI**: running headless simulators and test harnesses in disposable environments.

Three layers of technology make up the topic:

1. **OCI standards** define the interchange formats: how images are laid out, how registries speak, and how runtimes start a container.
2. **Container engines** (Docker Engine, Podman) provide the user-facing workflow of build, run, network, storage, and push/pull.
3. **Low-level runtimes** (runc, crun, and others) implement the OCI runtime specification by calling the kernel.

### Linux Isolation Primitives

#### Namespaces

A namespace gives a process its own view of one kind of global resource.

| Namespace | clone/unshare flag | Isolates |
| --- | --- | --- |
| mnt | `CLONE_NEWNS` | Mount points (the filesystem tree) |
| pid | `CLONE_NEWPID` | Process IDs (first process sees itself as PID 1) |
| net | `CLONE_NEWNET` | Network interfaces, routes, firewall rules, ports |
| ipc | `CLONE_NEWIPC` | System V IPC, POSIX message queues |
| uts | `CLONE_NEWUTS` | Hostname and domain name |
| user | `CLONE_NEWUSER` | UID/GID mappings (root inside ≠ root outside) |
| cgroup | `CLONE_NEWCGROUP` | View of the cgroup hierarchy |
| time | `CLONE_NEWTIME` | Boot and monotonic clock offsets (Linux 5.6 and later) |

**Example**

```bash
# Inspect the namespaces of the current shell
ls -l /proc/self/ns

# Create new PID, mount, and UTS namespaces with a fresh /proc
sudo unshare --fork --pid --mount-proc --uts bash

# Inside the new shell:
hostname isolated-demo      # affects only this UTS namespace
echo "my pid is $$"         # prints 1
ps -e                       # shows only processes in this PID namespace
```

**Output** (illustrative)



```
my pid is 1
    PID TTY          TIME CMD
      1 pts/0    00:00:00 bash
      8 pts/0    00:00:00 ps
```

#### Control Groups (cgroups)

cgroups meter and limit resource use (CPU, memory, I/O, process count). Modern distributions use the unified **cgroup v2** hierarchy, while older systems use v1 with separate hierarchies per controller. The relevant files differ between versions.

For CPU limits in v2, the `cpu.max` file holds a quota and period in microseconds:

$$\text{CPU limit (cores)} = \frac{\text{quota}}{\text{period}} = \frac{50000}{100000} = 0.5$$

**Example**

```bash
# cgroup2fs indicates the unified v2 hierarchy
stat -fc %T /sys/fs/cgroup

docker run --rm -d --name limited \
  --cpus 0.5 --memory 256m --pids-limit 100 \
  alpine:3.20 sleep 300

CID=$(docker inspect -f '{{.Id}}' limited)

# The path below assumes the systemd cgroup driver; it differs for the cgroupfs driver
cat /sys/fs/cgroup/system.slice/docker-${CID}.scope/cpu.max
cat /sys/fs/cgroup/system.slice/docker-${CID}.scope/memory.max
```

**Output** (illustrative)



```
cgroup2fs
50000 100000
268435456
```

A process that exceeds its memory limit is terminated by the kernel OOM killer. Engines report this as exit code 137 (128 + SIGKILL) with an `OOMKilled` flag in the container state.

#### Capabilities, seccomp, and Mandatory Access Control

| Mechanism | Purpose | Container-engine default behavior |
| --- | --- | --- |
| Linux capabilities | Split root's powers into units (`CAP_NET_ADMIN`, `CAP_SYS_TIME`, and so on) | Engines grant a reduced default set; the exact set varies by engine and version |
| seccomp-bpf | Filter which syscalls a process may call | Engines apply a default profile blocking a subset of syscalls |
| AppArmor / SELinux | Path- or label-based access policy | Applied on distributions where the LSM is enabled |
| `no_new_privs` | Prevents gaining privileges through setuid binaries | Opt-in (`--security-opt no-new-privileges`) |
| User namespaces | Map in-container root to an unprivileged host UID | Default for rootless engines; opt-in for rootful |

#### Union Filesystems and Copy-on-Write

Images are stacks of read-only layers. At run time, the engine mounts them with a union filesystem (typically **overlayfs**) and adds a thin writable layer on top. Reads fall through to the lowest layer holding the file. The first write to an existing file copies it into the writable layer (**copy-on-write**). When the container is removed, the writable layer is discarded.

```bash
# Conceptual overlayfs mount performed by the engine
mount -t overlay overlay \
  -o lowerdir=/layers/l3:/layers/l2:/layers/l1,upperdir=/c/upper,workdir=/c/work \
  /c/merged
```

### Architecture

```mermaid
flowchart LR
    subgraph Docker["Docker Engine model"]
        D1["docker CLI"] -->|"REST API over unix socket"| D2["dockerd"]
        D2 -->|"gRPC"| D3["containerd"]
        D3 --> D4["containerd-shim-runc-v2"]
        D4 --> D5["runc (OCI runtime)"]
        D5 --> D6["Container process"]
    end
    subgraph Podman["Podman model"]
        P1["podman CLI"] -->|"fork/exec, no central daemon"| P2["conmon (monitor)"]
        P2 --> P3["crun or runc (OCI runtime)"]
        P3 --> P4["Container process"]
    end
    K["Linux kernel: namespaces, cgroups, seccomp, LSM"]
    D6 --- K
    P4 --- K
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-labelledby="layers-title">
<title id="layers-title">Container Image Layers and Writable Layer (svg_diagram)</title>
<rect x="8" y="8" width="764" height="314" rx="10" fill="#f8f9fb" stroke="#444" stroke-width="1.5" />
<text x="390" y="32" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Container Image Layers and Writable Layer (svg_diagram)</text>
<rect x="40" y="52" width="380" height="42" rx="5" fill="#fee2e2" stroke="#991b1b" />
<text x="230" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Container writable layer (read-write, ephemeral)</text>
<rect x="40" y="100" width="380" height="42" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="230" y="126" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Layer 4: COPY install/ (application binaries)</text>
<rect x="40" y="148" width="380" height="42" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="230" y="174" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Layer 3: runtime dependencies (apt packages)</text>
<rect x="40" y="196" width="380" height="42" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="230" y="222" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Layer 2: ROS 2 core packages</text>
<rect x="40" y="244" width="380" height="42" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="230" y="270" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Layer 1: Ubuntu base userland</text>
<rect x="460" y="52" width="290" height="100" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="605" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Union mount (overlayfs)</text>
<text x="605" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">lowerdir = read-only image layers</text>
<text x="605" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">upperdir = container writable layer</text>
<text x="605" y="134" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">merged view = container rootfs</text>
<rect x="460" y="170" width="290" height="116" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="605" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Image layers are shared</text>
<text x="605" y="216" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Content-addressed by sha256 digest</text>
<text x="605" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Many containers reuse the same layers</text>
<text x="605" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Only each writable layer is per container</text>
</svg>

### OCI Standards

The **Open Container Initiative (OCI)**, hosted by the Linux Foundation, maintains vendor-neutral specifications. They are why an image built with one tool can be pushed to any compliant registry and run by any compliant runtime.

| Specification | Defines | Key artifacts |
| --- | --- | --- |
| **Runtime Specification** | How to run a filesystem bundle as a container | `config.json`, `rootfs/`, lifecycle operations (create, start, kill, delete, state) |
| **Image Specification** | The on-disk and wire format of container images | Image manifest, image config, image index, layer tarballs |
| **Distribution Specification** | The HTTP API registries implement for pushing and pulling content | `/v2/` endpoints, blobs, manifests, tags, referrers |

#### Image Specification

An OCI image consists of content-addressed blobs:

- **Layer blobs**: tar archives (usually gzip- or zstd-compressed) containing filesystem changesets, including whiteout entries for deletions.
- **Image config**: JSON with the target platform, default environment, entrypoint, command, working directory, user, exposed ports, labels, the list of layer `diff_ids`, and build history.
- **Image manifest**: JSON listing the config blob and the ordered layer blobs, each by media type, digest, and size.
- **Image index**: optional JSON pointing to multiple manifests, one per platform. This is how a single tag serves both `linux/amd64` and `linux/arm64`.

A blob's identifier is its digest:

$$d = \text{sha256}(\text{blob bytes})$$

This makes images **content-addressable and tamper-evident**: changing any byte changes the digest. Tags such as `1.0.0` are mutable pointers, while digests are immutable.

Layer stacking uses a chain identifier defined by the image specification:

$$\text{ChainID}_n = \text{SHA256}\left(\text{ChainID}_{n-1} + \text{" "} + \text{DiffID}_n\right)$$

where $\text{DiffID}_n$ is the digest of the uncompressed layer $n$, and $\text{ChainID}_0 = \text{DiffID}_0$. Engines use chain IDs to recognize identical layer stacks and share them on disk.

**Example** (OCI image layout on disk)



```
alpine-oci/
├── oci-layout                    # {"imageLayoutVersion": "1.0.0"}
├── index.json                    # entry point: lists manifests/indexes
└── blobs/
    └── sha256/
        ├── <manifest-digest>     # image manifest (JSON)
        ├── <config-digest>       # image config (JSON)
        └── <layer-digest>        # layer tarball
```

**Example** (image manifest, abbreviated)

```json
{
  "schemaVersion": 2,
  "mediaType": "application/vnd.oci.image.manifest.v1+json",
  "config": {
    "mediaType": "application/vnd.oci.image.config.v1+json",
    "digest": "sha256:<config-digest>",
    "size": 1470
  },
  "layers": [
    {
      "mediaType": "application/vnd.oci.image.layer.v1.tar+gzip",
      "digest": "sha256:<layer-digest>",
      "size": 3400000
    }
  ]
}
```

**Example** (image config, abbreviated)

```json
{
  "architecture": "arm64",
  "os": "linux",
  "config": {
    "User": "robot",
    "Env": ["ROS_DISTRO=humble"],
    "Entrypoint": ["/entrypoint.sh"],
    "Cmd": ["ros2", "launch", "robot_driver", "driver.launch.py"],
    "WorkingDir": "/ws"
  },
  "rootfs": {
    "type": "layers",
    "diff_ids": ["sha256:<diffid-1>", "sha256:<diffid-2>"]
  }
}
```

Inspect and copy images in OCI layout with Skopeo:

```bash
skopeo inspect docker://docker.io/library/alpine:3.20
skopeo copy docker://docker.io/library/alpine:3.20 oci:./alpine-oci:3.20
cat alpine-oci/index.json
```

Docker's older image format (Docker image manifest v2, schema 2) is closely related and still widely used. Most registries and tools accept both, and media types differ between the two.

#### Distribution Specification

Registries expose an HTTP API under `/v2/`. Version 1.1 of the specification added support for storing arbitrary artifacts with subject references (the *referrers* API), which supply-chain tools use to attach signatures and SBOMs to images.

| Endpoint | Purpose |
| --- | --- |
| `GET /v2/` | API version and authentication check |
| `GET /v2/<name>/manifests/<reference>` | Fetch a manifest by tag or digest |
| `PUT /v2/<name>/manifests/<reference>` | Push a manifest |
| `GET /v2/<name>/blobs/<digest>` | Download a blob (layer or config) |
| `POST /v2/<name>/blobs/uploads/` | Start a blob upload (followed by `PUT` or `PATCH` to complete) |
| `GET /v2/<name>/tags/list` | List tags for a repository |
| `GET /v2/<name>/referrers/<digest>` | List artifacts that refer to a digest (spec 1.1) |
| `DELETE /v2/<name>/manifests/<digest>` | Delete a manifest (support is registry-dependent) |

**Example**

```bash
# Run a local registry and push an image to it
docker run -d -p 5000:5000 --name registry registry:2
docker tag alpine:3.20 localhost:5000/demo/alpine:3.20
docker push localhost:5000/demo/alpine:3.20

# Talk to the API directly
curl -s http://localhost:5000/v2/_catalog
curl -s http://localhost:5000/v2/demo/alpine/tags/list
curl -s \
  -H 'Accept: application/vnd.oci.image.index.v1+json, application/vnd.oci.image.manifest.v1+json, application/vnd.docker.distribution.manifest.list.v2+json, application/vnd.docker.distribution.manifest.v2+json' \
  http://localhost:5000/v2/demo/alpine/manifests/3.20
```

**Output** (illustrative)



```
{"repositories":["demo/alpine"]}
{"name":"demo/alpine","tags":["3.20"]}
{ "schemaVersion": 2, "mediaType": "application/vnd.oci.image.index.v1+json", ... }
```

#### Runtime Specification

An OCI **bundle** is a directory with a `config.json` and a root filesystem directory (`rootfs/`, referenced by `root.path`). The runtime reads `config.json` and sets up namespaces, cgroups, mounts, capabilities, seccomp, and the process to execute.

Container lifecycle states defined by the specification: `creating` → `created` → `running` → `stopped`. Standard operations are `create`, `start`, `kill`, `delete`, and `state`. The specification also defines hooks that run at defined lifecycle points.

**Example** (abbreviated `config.json`; fields and `ociVersion` vary with the runtime version)

```json
{
  "ociVersion": "1.0.2",
  "process": {
    "terminal": false,
    "user": { "uid": 0, "gid": 0 },
    "args": ["sh", "-c", "echo hello from runc"],
    "env": ["PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"],
    "cwd": "/",
    "noNewPrivileges": true
  },
  "root": { "path": "rootfs", "readonly": true },
  "hostname": "runc-demo",
  "linux": {
    "namespaces": [
      { "type": "pid" }, { "type": "network" }, { "type": "ipc" },
      { "type": "uts" }, { "type": "mount" }
    ]
  }
}
```

**Example** (running a bundle directly with runc, bypassing any engine)

```bash
mkdir -p bundle/rootfs
docker export "$(docker create alpine:3.20)" | tar -C bundle/rootfs -xf -
cd bundle
runc spec                     # generates a default config.json
# Edit process.args and set process.terminal=false for a non-interactive run
sudo runc run demo
```

Common low-level runtimes that implement the runtime specification:

| Runtime | Language | Notes |
| --- | --- | --- |
| runc | Go | Reference implementation, default for Docker and containerd |
| crun | C | Small and fast; default in many Podman distributions |
| youki | Rust | OCI runtime written in Rust |
| gVisor (`runsc`) | Go | User-space kernel for stronger syscall isolation |
| Kata Containers | Various | Runs each container or pod in a lightweight VM |

### Docker

**Docker Engine** is a client-server system.

- **docker CLI**: sends API requests to the daemon, normally over `/var/run/docker.sock`.
- **dockerd**: manages images, networks, volumes, and builds, and delegates container lifecycle to containerd.
- **containerd**: a high-level runtime that manages image content, snapshots, and container execution.
- **containerd-shim**: a per-container process that keeps the container running independent of the daemon and relays I/O and exit status.
- **runc**: the OCI runtime that creates the container, then exits.
- **BuildKit**: the modern build backend behind `docker build` and `docker buildx`.
- **Docker Compose**: defines and runs multi-container applications from a YAML file.

On macOS and Windows, Docker Desktop runs the engine inside a lightweight Linux VM. Docker Desktop has its own licensing terms for some organizations, so check the current terms before standardizing on it.

Newer Docker Engine releases can use containerd's image store instead of the classic graph drivers. Which one is the default depends on the version and installation, so confirm with `docker info`.

```mermaid
sequenceDiagram
    participant U as User
    participant C as docker CLI
    participant E as dockerd
    participant R as Registry
    participant K as containerd
    participant X as runc
    U->>C: docker run alpine:3.20 echo hi
    C->>E: POST /containers/create
    E->>R: Pull manifest and layers if missing
    R-->>E: Blobs verified by digest
    E->>K: Create container with OCI spec
    C->>E: POST /containers/{id}/start
    E->>K: Start task
    K->>X: Create namespaces, cgroups, exec process
    X-->>K: Process running, runc exits
    K-->>E: Exit status when process ends
    E-->>C: Stream stdout and exit code
```

#### Daemon Configuration

```json
{
  "log-driver": "json-file",
  "log-opts": { "max-size": "10m", "max-file": "3" },
  "default-ulimits": { "nofile": { "Name": "nofile", "Hard": 65536, "Soft": 65536 } },
  "live-restore": true
}
```

Log rotation matters on robots with small flash storage, because the default `json-file` driver does not rotate logs unless configured.

Access to the Docker socket is equivalent to root access on the host. Membership in the `docker` group should be treated as root equivalent. **Rootless Docker** (`dockerd-rootless-setuptool.sh install`) runs the daemon without root privileges at the cost of some feature limits.

### Podman

**Podman** is a daemonless, OCI-compliant engine with a Docker-compatible CLI. Each `podman` command forks and execs the container directly, with a small monitor process (**conmon**) supervising it.

Defining characteristics:

- **Daemonless**: no long-running privileged service and no single point of failure. An optional API socket (`podman system service`) provides Docker-API compatibility for tools that need it.
- **Rootless by default**: unprivileged users can run containers, with storage in the home directory (`~/.local/share/containers/storage`) and UID/GID mapping from `/etc/subuid` and `/etc/subgid`.
- **Pods**: groups of containers sharing namespaces, modeled on Kubernetes pods. `podman generate kube` and `podman kube play` convert between running pods and Kubernetes YAML.
- **systemd integration**: **Quadlet** unit files (`.container`, `.pod`, `.volume`, `.network`) let systemd manage containers as services. Quadlet is available from Podman 4.4 onward.
- **Companion tools**: **Buildah** builds images without a daemon, and **Skopeo** inspects and copies images between registries and storage formats.
- **Rootless networking**: implemented by user-space helpers (pasta or slirp4netns depending on version) rather than kernel bridge setup, which can affect performance and features.

**Example** (user namespace mapping in rootless Podman, illustrative)

```bash
podman run --rm alpine:3.20 cat /proc/self/uid_map
```



```
         0       1000          1
         1     100000      65536
```

Root (UID 0) inside the container maps to the invoking user's UID (1000) on the host, so a container escape yields only that user's privileges.

**Example** (Quadlet unit that runs a container as a systemd user service)

```ini
# ~/.config/containers/systemd/robot-driver.container
[Unit]
Description=Robot driver container
After=network-online.target

[Container]
Image=ghcr.io/example/robot-driver:1.0.0
Network=host
AddDevice=/dev/ttyUSB0
Environment=ROS_DOMAIN_ID=42
DropCapability=ALL
NoNewPrivileges=true
ReadOnly=true
PodmanArgs=--group-add=keep-groups --ipc=host

[Service]
Restart=always

[Install]
WantedBy=default.target
```

```bash
systemctl --user daemon-reload
systemctl --user start robot-driver.service
journalctl --user -u robot-driver.service -f

# To keep user services running after logout (for headless robots)
loginctl enable-linger "$USER"
```

In rootless mode, device access depends on host group membership. `--group-add keep-groups` (with the crun runtime) preserves the user's supplementary groups inside the container.

Podman can emulate Docker's CLI (`alias docker=podman`, or a `podman-docker` package) and can serve the Docker API socket for tools such as Docker Compose clients. Compatibility is high but not complete.

#### Docker and Podman Compared

| Aspect | Docker Engine | Podman |
| --- | --- | --- |
| Architecture | Client plus central daemon (`dockerd`) | Daemonless, fork/exec per container |
| Default privilege model | Rootful daemon (rootless mode available) | Rootless-first |
| CLI | `docker` | `podman` (largely Docker-compatible) |
| Multi-container | Docker Compose (built in as plugin) | Compose via API socket or `podman-compose`; Quadlet and pods |
| Service supervision | Restart policies in daemon | systemd (Quadlet, generated units) |
| Build backend | BuildKit | Buildah (or BuildKit-based via compatibility) |
| Orchestration bridge | Swarm (separate) | `generate kube` / `kube play` |
| macOS / Windows | Docker Desktop (VM) | `podman machine` (VM) |
| Image/registry formats | OCI and Docker v2 | OCI and Docker v2 |

#### Related Engines and Tools

| Tool | Role |
| --- | --- |
| containerd + nerdctl | Docker-compatible CLI directly on containerd |
| CRI-O | Kubernetes-focused runtime implementing the Container Runtime Interface |
| Buildah | Scriptable, daemonless image builds |
| Skopeo | Inspect, copy, and sign images across registries |
| Kaniko, BuildKit (rootless) | Image builds inside containers without a privileged daemon |
| Trivy, Grype | Image vulnerability scanners |
| cosign | Image signing and verification |

### Images and Builds

#### Dockerfile Essentials

A Dockerfile (or `Containerfile` in Podman and Buildah terminology) is a recipe whose instructions create layers or metadata.

| Instruction | Effect |
| --- | --- |
| `FROM` | Sets the base image; starts a build stage |
| `ARG` | Build-time variable (not persisted in the image environment) |
| `ENV` | Environment variable persisted in the image config |
| `WORKDIR` | Sets the working directory |
| `COPY` / `ADD` | Copies files into the image (`COPY` preferred; `ADD` also fetches URLs and extracts archives) |
| `RUN` | Executes a command and commits the result as a layer |
| `USER` | Sets the user for subsequent instructions and the container process |
| `ENTRYPOINT` | The executable that always runs |
| `CMD` | Default arguments (or default command) |
| `EXPOSE` | Documents a listening port (does not publish it) |
| `HEALTHCHECK` | Defines a command the engine uses to assess health |
| `LABEL` | Adds metadata (for example OCI annotations such as `org.opencontainers.image.source`) |

**ENTRYPOINT and CMD interaction**

| Dockerfile | Command line | Effective command |
| --- | --- | --- |
| `ENTRYPOINT ["a"]`, `CMD ["b"]` | (none) | `a b` |
| `ENTRYPOINT ["a"]`, `CMD ["b"]` | `c` | `a c` |
| `CMD ["b"]` only | (none) | `b` |
| `CMD ["b"]` only | `c` | `c` |

Use the **exec form** (`["executable", "arg"]`) rather than the shell form (`CMD executable arg`). The shell form wraps the command in `/bin/sh -c`, so the shell becomes PID 1 and signals such as SIGTERM may not reach your process, which delays graceful shutdown.

PID 1 also has special kernel semantics: it does not receive default signal handlers and must reap orphaned children. Use `docker run --init` (or `podman run --init`) or an init such as `tini` for processes that spawn children, which is common in ROS launch trees.

#### Multi-Stage Build for a ROS 2 Workload

**Example**

```dockerfile
# syntax=docker/dockerfile:1
ARG ROS_DISTRO=humble

# ---------- build stage: compilers and build tools stay here ----------
FROM ros:${ROS_DISTRO}-ros-base AS builder
ARG ROS_DISTRO
SHELL ["/bin/bash", "-c"]
WORKDIR /ws

# In large workspaces, copy only package.xml files first so dependency
# resolution stays cached when source files change.
COPY src/ src/
RUN apt-get update \
 && rosdep install --from-paths src --ignore-src -y --rosdistro ${ROS_DISTRO} \
 && rm -rf /var/lib/apt/lists/*
RUN source /opt/ros/${ROS_DISTRO}/setup.bash \
 && colcon build --merge-install --cmake-args -DCMAKE_BUILD_TYPE=Release

# ---------- runtime stage: only what is needed to run ----------
FROM ros:${ROS_DISTRO}-ros-core AS runtime
ARG ROS_DISTRO
ENV ROS_DISTRO=${ROS_DISTRO}

# Install the execution dependencies of your packages here (example package name)
RUN apt-get update \
 && apt-get install -y --no-install-recommends ros-${ROS_DISTRO}-diagnostic-updater \
 && rm -rf /var/lib/apt/lists/*

# Colcon install scripts embed the install prefix, so keep the same path
COPY --from=builder /ws/install /ws/install
COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh && useradd --create-home --uid 1000 robot

USER robot
ENTRYPOINT ["/entrypoint.sh"]
CMD ["ros2", "launch", "robot_driver", "driver.launch.py"]
```

```bash
#!/usr/bin/env bash
# docker/entrypoint.sh
set -e
source "/opt/ros/${ROS_DISTRO}/setup.bash"
source /ws/install/setup.bash
exec "$@"          # exec so the target process becomes PID 1 and receives signals
```

```bash
docker build -t ghcr.io/example/robot-driver:1.0.0 .
```

The runtime stage omits compilers, headers, and source, which reduces image size and attack surface. Smaller images matter on edge devices with limited storage and slow links.

#### Build Cache and BuildKit Features

- **Layer cache**: each instruction's layer is reused if the instruction and its inputs are unchanged. Once one layer's cache is invalidated, all later layers rebuild, so order instructions from least to most frequently changed.
- **`.dockerignore`**: excludes files from the build context (`.git`, `build/`, `log/`, large datasets), which speeds up builds and prevents accidental inclusion of secrets.
- **Cache mounts**: persist a tool's cache across builds without storing it in a layer.
- **Secret mounts**: expose credentials to a single `RUN` step without writing them to any layer.

```dockerfile
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install -r requirements.txt

RUN --mount=type=secret,id=netrc,target=/root/.netrc \
    pip install -r requirements-private.txt
```

```bash
docker build --secret id=netrc,src=$HOME/.netrc -t robot-tools:dev .
```

Never pass secrets through `ARG` or `ENV`. Values persist in image metadata or history and can be extracted.

#### Tags, Digests, and Versioning

| Reference style | Example | Mutable? | Use |
| --- | --- | --- | --- |
| Floating tag | `robot-driver:latest` | Yes | Avoid for deployments |
| Version tag | `robot-driver:1.0.0` | By convention no, technically yes | Human-friendly release label |
| Commit tag | `robot-driver:git-3f2a9c1` | By convention no | Traceability to source |
| Digest | `robot-driver@sha256:<digest>` | No | Reproducible deployment and base-image pinning |

Pin base images by digest in production builds (`FROM ros:humble-ros-base@sha256:<digest>`) and update them on a controlled cadence so security fixes arrive deliberately.

#### Multi-Architecture Images

Robotics fleets often mix x86-64 development machines and arm64 targets. A single tag can reference an **image index** with one manifest per platform.

```bash
# One-time: register QEMU emulators for foreign architectures
docker run --privileged --rm tonistiiv/binfmt --install all

docker buildx create --name multi --use
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t ghcr.io/example/robot-driver:1.0.0 \
  --push .

docker buildx imagetools inspect ghcr.io/example/robot-driver:1.0.0
```

Emulated builds are much slower than native builds, so for heavy C++ workloads many teams use native arm64 builders or cross-compilation. Running an image built for the wrong architecture fails with `exec format error`.

#### Inspecting Images

```bash
docker history ghcr.io/example/robot-driver:1.0.0       # layers and creating commands
docker image inspect ghcr.io/example/robot-driver:1.0.0 # config, digests, platform
docker save -o driver.tar ghcr.io/example/robot-driver:1.0.0   # image to tar (with layers/history)
docker load -i driver.tar
docker export CONTAINER > rootfs.tar                    # container filesystem only, no history
docker system df                                        # disk usage by images, containers, volumes
```

`docker save`/`load` preserves image layers and metadata, which suits air-gapped robots. `docker export`/`import` flattens a container filesystem and discards metadata.

### Running Containers

#### Lifecycle Commands

| Task | Docker | Podman |
| --- | --- | --- |
| Run a container | `docker run` | `podman run` |
| List running / all | `docker ps` / `docker ps -a` | `podman ps` / `podman ps -a` |
| View logs | `docker logs -f NAME` | `podman logs -f NAME` |
| Exec into container | `docker exec -it NAME bash` | `podman exec -it NAME bash` |
| Stop / kill | `docker stop NAME` / `docker kill NAME` | `podman stop NAME` / `podman kill NAME` |
| Remove | `docker rm NAME` | `podman rm NAME` |
| List images | `docker images` | `podman images` |
| Build | `docker build -t TAG .` | `podman build -t TAG .` |
| Push / pull | `docker push` / `docker pull` | `podman push` / `podman pull` |
| Resource stats | `docker stats` | `podman stats` |
| Clean unused data | `docker system prune` | `podman system prune` |
| Compose | `docker compose up -d` | `podman compose up -d` (provider-dependent) |

`docker stop` sends SIGTERM, waits a grace period (10 seconds by default), then sends SIGKILL. Handle SIGTERM in your process to shut down actuators and flush logs cleanly.

#### Common Run Flags

| Flag | Purpose |
| --- | --- |
| `-d` / `-it` | Detached / interactive terminal |
| `--rm` | Remove the container on exit |
| `--name` | Assign a name |
| `-p HOST:CONTAINER` | Publish a port |
| `-v` / `--mount` | Mount a volume, bind mount, or tmpfs |
| `-e` / `--env-file` | Set environment variables |
| `--user UID:GID` | Run as a specific user |
| `--read-only` | Make the root filesystem read-only |
| `--cap-drop` / `--cap-add` | Remove or add capabilities |
| `--security-opt` | Set seccomp, AppArmor, SELinux, `no-new-privileges` |
| `--memory` / `--cpus` / `--pids-limit` | Resource limits |
| `--cpuset-cpus` | Pin to specific CPU cores |
| `--device` | Pass a host device node into the container |
| `--group-add` | Add supplementary groups |
| `--network` / `--ipc` / `--pid` | Select or share namespaces |
| `--restart` | Restart policy (`no`, `on-failure`, `always`, `unless-stopped`) |
| `--init` | Run a small init as PID 1 |
| `--health-cmd` | Health check command |

**Example** (a hardened driver container)

```bash
docker run -d --name driver \
  --init --restart unless-stopped \
  --user 1000:1000 \
  --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges:true \
  --pids-limit 256 --memory 512m --cpus 1.5 \
  --device /dev/ttyUSB0 --group-add "$(getent group dialout | cut -d: -f3)" \
  --network host --ipc host \
  -e ROS_DOMAIN_ID=42 \
  ghcr.io/example/robot-driver:1.0.0
```

The group is passed numerically because a group name only resolves if the group exists in the container's `/etc/group`. Device-node permissions are enforced against numeric IDs.

#### Restart Policies and Health Checks

Restart policies let the engine relaunch containers after crashes or reboots. Health checks add a status that supervisors can use.

```dockerfile
HEALTHCHECK --interval=15s --timeout=5s --retries=3 \
  CMD /ws/install/bin/driver_healthcheck || exit 1
```

A health check that starts a heavyweight process (for example `ros2 node list`, which performs DDS discovery) can itself consume noticeable CPU and take seconds. Prefer a lightweight probe such as a status file, a local socket, or a purpose-built check binary.

Docker marks containers `unhealthy` but does not restart them for that reason alone. Restarting on failed health requires an external supervisor or orchestrator. In Podman, `--restart` policies after a reboot rely on systemd integration (Quadlet, or the `podman-restart` service).

### Networking

| Mode | Behavior | Typical use |
| --- | --- | --- |
| `bridge` (default) | Private virtual network with NAT to the host | Isolated services; publish ports with `-p` |
| User-defined bridge | Bridge with automatic DNS by container name | Multi-container apps |
| `host` | Container shares the host network namespace | Low-latency, multicast discovery, no NAT |
| `none` | Loopback only | Fully isolated workloads |
| `macvlan` / `ipvlan` | Container gets its own address on the physical LAN | Containers that must appear as distinct network devices |
| `container:NAME` | Join another container's network namespace | Sidecars, debugging |

Port publishing (`-p 8080:80`) configures NAT rules on the host so traffic to the host port is forwarded to the container.

**Example**

```bash
docker network create --driver bridge --subnet 172.30.0.0/24 robotnet
docker run -d --network robotnet --name planner ghcr.io/example/planner:1.0.0
docker run --rm --network robotnet alpine:3.20 ping -c1 planner   # DNS by name
```

#### Networking Considerations for ROS 2 and DDS

- **Multicast discovery**: default DDS discovery uses UDP multicast, which bridge networks typically do not forward. Options are `--network host`, a configured unicast peer list, a Fast DDS Discovery Server, or a different middleware configuration.
- **Domain isolation**: set `ROS_DOMAIN_ID` consistently across containers that should communicate, and differently for those that should not.
- **Shared memory transports**: DDS implementations that use shared memory between processes generally require containers to share IPC (`--ipc host`) or a common `/dev/shm`. Without it, communication falls back to UDP, which may differ in latency. Exact behavior varies by DDS vendor and version.
- **Host networking trade-off**: it removes NAT and isolation, so port conflicts and wider exposure become your responsibility.

### Storage

| Type | Definition | Lifetime | Use |
| --- | --- | --- | --- |
| Volume | Engine-managed storage | Persists until explicitly removed | Databases, logs, recorded data |
| Bind mount | Host path mapped into container | Tied to host path | Config files, device sockets, source code in development |
| tmpfs | Memory-backed filesystem | Container lifetime | Scratch space, secrets, `/tmp` with a read-only root |
| Writable layer | Container's copy-on-write layer | Removed with the container | Ephemeral changes only |

**Example**

```bash
docker volume create bags
docker run --rm -v bags:/data alpine:3.20 sh -c 'echo test > /data/hello.txt'

# Read-only bind mount of configuration
docker run --rm \
  --mount type=bind,src=/opt/robot/config,dst=/etc/robot,readonly \
  alpine:3.20 ls /etc/robot
```

Ownership and labeling issues are the most common bind-mount problems:

- **UID mismatch**: files created by container UID 1000 appear on the host under the mapped UID. In rootless mode the mapping goes through the user namespace. In Podman, `:U` on a volume (`-v ./data:/data:U`) adjusts ownership to the container user.
- **SELinux**: on SELinux-enforcing hosts, bind mounts may need relabeling (`:z` for shared, `:Z` for private content). Use these labels only on directories dedicated to containers, since relabeling system directories can break the host.

For robots, keep the root filesystem read-only and write state, logs, and recordings to named volumes or dedicated mounts. Monitor volume growth, because high-rate sensor recordings can fill flash storage quickly.

### Security

Containers share the host kernel, so container security is defense in depth.

| Layer | Control |
| --- | --- |
| Image | Minimal base, no secrets, scanned and signed, pinned by digest |
| User | Non-root `USER`; rootless engine; user namespaces |
| Capabilities | `--cap-drop ALL`, then add only what is required |
| Filesystem | `--read-only` root with explicit writable mounts |
| Syscalls | Default seccomp profile, or a custom profile for tighter control |
| Privilege escalation | `--security-opt no-new-privileges:true` |
| Resources | Memory, CPU, and PID limits to contain runaway processes |
| Host access | Avoid `--privileged`, avoid mounting the engine socket, mount only needed devices |
| Supply chain | SBOMs, vulnerability scanning, signature verification before deployment |

`--privileged` disables most isolation and gives the container broad access to host devices. Prefer targeted `--device` and `--cap-add` options.

**Example** (supply-chain checks on an image)

```bash
syft ghcr.io/example/robot-driver:1.0.0 -o cyclonedx-json > sbom.cdx.json
grype sbom:sbom.cdx.json
cosign sign ghcr.io/example/robot-driver@sha256:<digest>
cosign verify ghcr.io/example/robot-driver@sha256:<digest> \
  --certificate-identity-regexp '<expected-identity-pattern>' \
  --certificate-oidc-issuer '<expected-issuer>'
```

**Example** (custom seccomp profile)

```bash
docker run --security-opt seccomp=./profile.json ghcr.io/example/robot-driver:1.0.0
```

A container escape through a kernel vulnerability is possible in any shared-kernel design. For untrusted workloads, consider sandboxed runtimes (gVisor, Kata Containers) or VMs.

### Robotics and Automation Considerations

| Concern | Guidance |
| --- | --- |
| **Device access** | Pass specific nodes with `--device` and the correct numeric group; create stable names with host udev rules. Avoid `--privileged`. |
| **GPU access** | Docker uses the NVIDIA Container Toolkit (`--gpus all`); Podman commonly uses CDI (`--device nvidia.com/gpu=all`). Jetson platforms may use different runtime configuration. Verify against your platform's current documentation. |
| **Real-time behavior** | Containers do not provide hard real-time guarantees by themselves. Real-time scheduling inside containers needs capabilities (`CAP_SYS_NICE`), ulimits (`rtprio`), CPU pinning (`--cpuset-cpus`), and a suitable host kernel (for example PREEMPT_RT). Behavior depends on kernel configuration and cgroup version. |
| **Time synchronization** | Containers use the host clock; run time-sync services (chrony, PTP) on the host, not in each container. |
| **GUI tools (RViz, simulators)** | Forward the display socket (`-e DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix`) and permit access with `xhost`, or use Wayland/VNC-based approaches. |
| **Edge storage** | Slim runtime images, log rotation, and volume quotas protect limited flash storage. |
| **Updates and rollback** | Deploy by immutable tag or digest; keep the previous image on the device so rollback is a retag and restart. |
| **Architecture** | Build multi-arch images and test on the real target architecture, not only under emulation. |
| **Safety-critical functions** | Keep hardware safety functions (emergency stop, torque limits) independent of the container stack and its supervisor. |

**Example** (Compose definition for a robot stack)

```yaml
# compose.yaml
services:
  driver:
    image: ghcr.io/example/robot-driver:1.0.0
    init: true
    restart: unless-stopped
    network_mode: host
    ipc: host
    devices:
      - /dev/ttyUSB0:/dev/ttyUSB0
    group_add:
      - "20"                      # numeric GID of dialout on this host
    environment:
      ROS_DOMAIN_ID: "42"
    read_only: true
    tmpfs:
      - /tmp
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    mem_limit: 512m
    healthcheck:
      test: ["CMD", "/ws/install/bin/driver_healthcheck"]
      interval: 15s
      timeout: 5s
      retries: 3

  recorder:
    image: ghcr.io/example/recorder:1.0.0
    network_mode: host
    ipc: host
    volumes:
      - bags:/data
    depends_on:
      - driver

volumes:
  bags:
```

```bash
docker compose up -d
docker compose logs -f driver
docker compose down
```

### Troubleshooting

| Symptom | Likely cause | Check or fix |
| --- | --- | --- |
| `permission denied` opening a device | Wrong group or device not passed | Pass `--device` and numeric `--group-add`; in rootless Podman try `--group-add keep-groups` |
| Container exits immediately | Main process finished or crashed | `docker logs NAME`; inspect `ENTRYPOINT`/`CMD`; run with `-it` and a shell |
| Exit code 137 | SIGKILL, often OOM | `docker inspect -f '{{.State.OOMKilled}}' NAME`; raise memory limit or reduce usage |
| `exec format error` | Image architecture differs from host | Check `docker image inspect` platform; build or pull the correct arch |
| ROS nodes do not discover each other | Multicast blocked on bridge, domain ID mismatch | Use host networking or unicast discovery; align `ROS_DOMAIN_ID` |
| Files on mount owned by wrong user | UID/GID mapping or SELinux labels | Match `--user`, use `:U` (Podman) or `:z`/`:Z`; check `uid_map` |
| `no space left on device` | Images, stopped containers, volumes, or logs | `docker system df`; prune unused data; configure log rotation |
| Slow arm64 builds | Running under QEMU emulation | Use native arm64 builders or cross-compilation |
| SIGTERM ignored, slow stops | Shell-form `CMD` or PID 1 signal semantics | Use exec form, `exec "$@"` in entrypoints, and `--init` |
| Image pull fails with rate-limit error | Registry anonymous pull limits | Authenticate, or mirror images into your own registry |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using `latest` tags in deployments | Unrepeatable deployments, surprise changes | Pin versions and digests |
| Running as root in the container | Larger blast radius if compromised | `USER` non-root; rootless engine |
| Secrets in `ENV`, `ARG`, or committed layers | Credentials recoverable from image | BuildKit secret mounts; runtime secret injection |
| Mounting the engine socket into a container | Container effectively has host root | Avoid; use scoped APIs or rootless alternatives |
| Cleanup in a separate `RUN` layer | Deleted files still occupy earlier layers | Combine install and cleanup in one `RUN`; use multi-stage builds |
| Treating containers as lightweight VMs | Stateful, hand-modified containers drift | Keep containers immutable; put state in volumes |
| Assuming `--privileged` is required for hardware | Unnecessary exposure | Pass specific devices and capabilities |
| No log rotation | Disk fills on edge devices | Configure log driver limits |
| Skipping multi-arch testing | Failures only on the target robot | Test on the real architecture in CI |
| Relying on health checks alone for recovery | Unhealthy containers keep running | Pair with supervisors or restart logic |

### Key Points

- A container is a process isolated by namespaces, limited by cgroups, and constrained by capabilities, seccomp, and LSM policy. It shares the host kernel and is not a VM.
- **OCI** standardizes three things: the **image format** (manifest, config, layers, index), the **distribution API** (`/v2/` registry protocol), and the **runtime bundle** (`config.json` plus `rootfs`). Digests make content immutable and verifiable.
- **Docker** uses a client–daemon architecture (dockerd → containerd → shim → runc). **Podman** is daemonless and rootless-first, integrating with systemd through Quadlet. Both produce and consume OCI images.
- Multi-stage builds, exec-form entrypoints, non-root users, read-only root filesystems, dropped capabilities, and digest-pinned base images are the core build and run practices.
- Robotics workloads add concerns that general web services rarely face: device passthrough, GPU access, DDS multicast and shared memory, real-time scheduling limits, mixed architectures, and constrained edge storage.
- Specific flags, defaults, and component behavior vary by engine version, kernel, cgroup version, and distribution, so verify against the documentation for the versions you deploy.

### Related Topics

**Related Topics**

- Dockerfile optimization and BuildKit internals (cache exporters, remote builders)
- OCI artifacts, referrers API, and storing SBOMs and signatures alongside images
- Container image signing and verification policies (cosign, Notation, admission policies)
- Rootless containers, user namespaces, and subuid/subgid management
- Quadlet and systemd-managed containers for headless robots
- Container networking internals (veth pairs, bridges, netfilter, CNI, netavark)
- Kubernetes and lightweight distributions (K3s, MicroK8s) for robot fleets
- GPU and accelerator enablement (NVIDIA Container Toolkit, CDI)
- Real-time Linux (PREEMPT_RT) and containerized control loops
- Sandboxed runtimes (gVisor, Kata Containers, Firecracker)
- Private registries, mirroring, and air-gapped image distribution
- OTA update strategies for containerized edge devices (A/B updates, rollback)