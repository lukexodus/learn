## Dockerfile Best Practices and Multi Stage Builds


### Overview

A **Dockerfile** (called a `Containerfile` by Podman and Buildah, which accept the same syntax) is a text recipe that a builder such as **BuildKit** executes to produce an **OCI image**. Each filesystem-changing instruction (`RUN`, `COPY`, `ADD`) produces a layer, which is a content-addressed tar changeset. Other instructions (`ENV`, `CMD`, `USER`, `LABEL`) record metadata in the image config.

A **multi-stage build** is a Dockerfile containing several `FROM` instructions. Each `FROM` starts a new **stage** with its own filesystem. Later stages can copy artifacts from earlier stages with `COPY --from=<stage>`, and only the final stage (or the one selected with `--target`) becomes the shipped image. Compilers, headers, test frameworks, and source code stay in earlier stages and never reach the runtime image.

Quality criteria for a good Dockerfile, in order of practical importance:

| Criterion | Why it matters in robotics and automation |
| --- | --- |
| **Reproducibility** | The same inputs produce the same toolchain on every developer machine, CI runner, and robot |
| **Small runtime image** | Edge devices have limited flash storage and slow or intermittent links |
| **Fast rebuilds** | Cache-friendly ordering shortens CI feedback loops for large C++ workspaces |
| **Security** | Non-root users, no embedded secrets, minimal attack surface, pinned and scanned bases |
| **Correct process semantics** | Exec-form entrypoints and signal handling enable graceful shutdown of actuators and loggers |
| **Maintainability** | Readable, linted, documented recipes that teams can change safely |

Image size is the sum of its layers:

$$S_{image} = \sum_{i=1}^{n} S_{layer_i}$$

Layers are additive. Deleting a file in a later layer hides it from the merged view but does not shrink the earlier layer that contains it, so $S_{image}$ does not decrease. This is the foundation of most size-related best practices.

### Instruction Reference

| Instruction | Effect | Creates layer? | Notes |
| --- | --- | --- | --- |
| `FROM` | Sets the base image and starts a stage | Base layers | `FROM scratch` starts empty; `FROM image AS name` names the stage |
| `ARG` | Build-time variable | No (metadata in build history) | Not persisted as environment; values may appear in history, so never pass secrets |
| `ENV` | Environment variable persisted in image config | No | Visible to every later stage instruction and to the running container |
| `WORKDIR` | Sets the working directory, creating it if absent | No (may create directory) | Prefer over `RUN cd` |
| `COPY` | Copies files from context or another stage | Yes | Preferred over `ADD` |
| `ADD` | Like `COPY`, also extracts local tar archives and fetches URLs | Yes | Use only when extraction is needed |
| `RUN` | Executes a command and commits the result | Yes | Supports mounts for cache and secrets |
| `USER` | Sets the user for later instructions and for the container process | No | Use numeric IDs for policy compatibility |
| `ENTRYPOINT` | Executable that always runs | No | Exec form recommended |
| `CMD` | Default arguments or default command | No | Overridable on the command line |
| `EXPOSE` | Documents a listening port | No | Does not publish the port |
| `HEALTHCHECK` | Probe command for health status | No | Engines mark `unhealthy`; they do not restart on that alone |
| `LABEL` | Metadata | No | Use OCI annotation keys (`org.opencontainers.image.*`) |
| `SHELL` | Changes the default shell for shell-form instructions | No | Useful for `bash` with `pipefail` |
| `STOPSIGNAL` | Signal sent by `stop` | No | Set when the application expects a signal other than SIGTERM |
| `VOLUME` | Declares a mount point | No | Often unnecessary and can create anonymous volumes; prefer explicit mounts at run time |
| `ONBUILD` | Registers a trigger for child builds | No | Rarely advisable |

#### ENTRYPOINT and CMD Interaction

| Dockerfile | Command line | Effective command |
| --- | --- | --- |
| `ENTRYPOINT ["a"]`, `CMD ["b"]` | (none) | `a b` |
| `ENTRYPOINT ["a"]`, `CMD ["b"]` | `c` | `a c` |
| `CMD ["b"]` only | (none) | `b` |
| `CMD ["b"]` only | `c` | `c` |

#### COPY versus ADD

```dockerfile
# Preferred: explicit and predictable
COPY config/robot.yaml /etc/robot/robot.yaml

# ADD is justified only for local archive extraction
ADD vendor/toolchain.tar.xz /opt/toolchain/

# For remote files, prefer a RUN step that verifies a checksum
RUN curl -fsSLo /tmp/tool.tar.gz https://example.com/tool-1.2.3.tar.gz \
 && echo "<expected-sha256>  /tmp/tool.tar.gz" | sha256sum -c - \
 && tar -xzf /tmp/tool.tar.gz -C /opt \
 && rm /tmp/tool.tar.gz
```

### Architecture of a Multi-Stage Build

```mermaid
flowchart LR
    A["Stage: base (pinned OS + common tools)"] --> B["Stage: deps (install build dependencies)"]
    B --> C["Stage: build (compile sources)"]
    C --> D["Stage: test (run unit tests, optional)"]
    C --> E["Stage: runtime (minimal image)"]
    A --> E
    C -->|"COPY --from=build install artifacts"| E
    A --> F["Stage: dev (adds debuggers, shells)"]
    C --> F
    E --> G["Final shipped image"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-labelledby="ms-title">
<title id="ms-title">Multi-Stage Build Artifact Flow (svg_diagram)</title>
<rect x="8" y="8" width="784" height="284" rx="10" fill="#f8f9fb" stroke="#444" stroke-width="1.5" />
<text x="400" y="32" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Multi-Stage Build Artifact Flow (svg_diagram)</text>
<rect x="30" y="60" width="320" height="200" rx="8" fill="#fee2e2" stroke="#991b1b" stroke-dasharray="6 4" />
<text x="190" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Build stage (discarded)</text>
<rect x="50" y="95" width="280" height="30" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="190" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Compilers, headers, build tools</text>
<rect x="50" y="133" width="280" height="30" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="190" y="153" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Source code, test frameworks</text>
<rect x="50" y="171" width="280" height="30" rx="4" fill="#fecaca" stroke="#991b1b" />
<text x="190" y="191" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Package caches, intermediate objects</text>
<rect x="50" y="213" width="280" height="35" rx="4" fill="#fde68a" stroke="#854d0e" />
<text x="190" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111">/ws/install (built artifacts)</text>
<rect x="450" y="60" width="320" height="200" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="610" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Runtime stage (shipped)</text>
<rect x="470" y="95" width="280" height="30" rx="4" fill="#bbf7d0" stroke="#166534" />
<text x="610" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Minimal base image</text>
<rect x="470" y="133" width="280" height="30" rx="4" fill="#bbf7d0" stroke="#166534" />
<text x="610" y="153" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Runtime shared libraries only</text>
<rect x="470" y="213" width="280" height="35" rx="4" fill="#fde68a" stroke="#854d0e" />
<text x="610" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111">/ws/install (copied artifacts)</text>
<line x1="332" y1="230" x2="468" y2="230" stroke="#1e40af" stroke-width="2.5" marker-end="url(#arrow)" />
<text x="400" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e40af">COPY --from</text>
</svg>

### Core Best Practices

#### 1. Start from an Appropriate, Pinned Base Image

Choose the smallest base that meets your runtime needs and pin it.

| Base type | Typical size class | Libc | Trade-offs |
| --- | --- | --- | --- |
| Full distribution (`ubuntu`, `debian`) | Tens to hundreds of MB | glibc | Familiar tooling, broad package availability |
| Slim variants (`debian:bookworm-slim`, `python:3.12-slim`) | Smaller than full | glibc | Fewer preinstalled tools |
| Alpine | Very small | musl | Smaller, but musl differences can break prebuilt glibc binaries and some Python wheels |
| Distroless | Small, no shell or package manager | glibc (typical) | Reduced attack surface, harder to debug interactively |
| `scratch` | Empty | None | Only for fully static binaries |

```dockerfile
# Tag for readability plus digest for immutability
FROM debian:bookworm-slim@sha256:<digest> AS base
```

A tag such as `bookworm-slim` is a mutable pointer, while a digest is immutable. Pin by digest for production builds, and update digests on a deliberate cadence (for example with an automated dependency-update tool) so that security fixes arrive through reviewed changes. Robotics ecosystems often constrain the base: ROS 2 distributions target specific Ubuntu releases, so the choice of base image is usually dictated by the middleware distribution.

#### 2. Order Instructions for Cache Efficiency

BuildKit reuses a layer when the instruction and its inputs are unchanged. Once one layer is invalidated, every later layer rebuilds. Order instructions from least frequently changed to most frequently changed.

**Anti-pattern**

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY . .                              # any source edit invalidates the next line
RUN pip install -r requirements.txt   # dependencies reinstall on every code change
```

**Preferred**

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .               # changes rarely
RUN pip install --no-cache-dir -r requirements.txt
COPY src/ ./src/                      # changes often, placed last
```

The expected rebuild cost with $p_i$ the probability that layer $i$'s inputs change and $c_j$ the cost of layer $j$ is:

$$E[\text{rebuild}] = \sum_{i=1}^{n} p_i \sum_{j=i}^{n} c_j$$

Placing expensive, rarely changing steps early (small $p_i$ on large $c_j$) minimizes this expectation.

#### 3. Combine Related Commands and Clean Up in the Same Layer

Because layers are additive, cleanup must happen in the same `RUN` that created the files.

**Anti-pattern**

```dockerfile
RUN apt-get update
RUN apt-get install -y build-essential
RUN rm -rf /var/lib/apt/lists/*       # too late: earlier layers still hold the data
```

**Preferred**

```dockerfile
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
 && rm -rf /var/lib/apt/lists/*
```

Rules for package installation:

- Run `apt-get update` and `apt-get install` in the same `RUN`, otherwise a cached stale package index can cause install failures.
- Use `--no-install-recommends` to avoid pulling optional packages.
- Sort package names alphabetically to simplify review and reduce duplicates.
- Pin package versions only when you need strict reproducibility and can maintain the pins, since pinned versions disappear from mirrors over time. Pinning the base image digest plus a snapshot mirror is an alternative.

#### 4. Use a `.dockerignore` File

The **build context** is the set of files sent to the builder. A `.dockerignore` file excludes files from it, which speeds builds and prevents accidental inclusion of secrets or large data.



```
# .dockerignore
.git
.gitignore
**/__pycache__
**/*.pyc
build/
install/
log/
*.bag
*.mcap
datasets/
.env
*.pem
Dockerfile*
docker-compose*.yaml
```

For ROS 2 workspaces, excluding `build/`, `install/`, and `log/` is important: copying host-built artifacts into an image can silently mix host-compiled binaries with image-compiled ones.

#### 5. Prefer Multi-Stage Builds to Separate Build and Runtime

```dockerfile
# syntax=docker/dockerfile:1

# ---------- build stage ----------
FROM golang:1.22 AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -o /out/robot-gateway ./cmd/gateway

# ---------- runtime stage ----------
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/robot-gateway /robot-gateway
USER nonroot:nonroot
ENTRYPOINT ["/robot-gateway"]
```

**Output** (illustrative, sizes vary)



```
golang:1.22 build image        ~ 800+ MB   (discarded)
final runtime image            ~ 10-20 MB
```

#### 6. Run as a Non-Root User

```dockerfile
RUN groupadd --gid 1000 robot \
 && useradd --uid 1000 --gid 1000 --create-home --shell /usr/sbin/nologin robot
COPY --chown=1000:1000 --from=build /ws/install /ws/install
USER 1000:1000
```

Use numeric IDs in `USER` so that Kubernetes `runAsNonRoot` checks can verify them without resolving names. Use `COPY --chown` instead of a separate `RUN chown`, which duplicates the files into a new layer.

#### 7. Use Exec Form and Handle Signals Correctly

The **exec form** (`["executable", "arg"]`) runs the executable directly as PID 1. The **shell form** (`CMD executable arg`) wraps it in `/bin/sh -c`, so the shell becomes PID 1 and may not forward signals, delaying or preventing graceful shutdown.

```dockerfile
# Good: process receives SIGTERM directly
ENTRYPOINT ["/entrypoint.sh"]
CMD ["ros2", "launch", "robot_driver", "driver.launch.py"]
```

```bash
#!/usr/bin/env bash
# entrypoint.sh
set -e
source "/opt/ros/${ROS_DISTRO}/setup.bash"
source /ws/install/setup.bash
exec "$@"        # replace the shell so the target process becomes PID 1
```

PID 1 has special semantics in Linux: it has no default signal handlers and is responsible for reaping orphaned child processes. Applications that spawn children (such as launch trees) can leave zombie processes. Run with `docker run --init` (or `podman run --init`), or include a minimal init such as `tini`:

```dockerfile
RUN apt-get update && apt-get install -y --no-install-recommends tini \
 && rm -rf /var/lib/apt/lists/*
ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]
```

If the application expects a signal other than SIGTERM for graceful stop (for example SIGINT), set `STOPSIGNAL SIGINT`.

#### 8. Handle Secrets Safely

Never place secrets in `ARG`, `ENV`, or `COPY`ed files. Values persist in image metadata, build history, or layers, and can be extracted even if deleted later.

```dockerfile
# Secret exists only during this RUN and is not written to any layer
RUN --mount=type=secret,id=netrc,target=/root/.netrc \
    pip install -r requirements-private.txt

# SSH agent forwarding for private Git dependencies
RUN --mount=type=ssh \
    git clone git@github.com:example/private-lib.git /src/private-lib
```

```bash
docker build --secret id=netrc,src=$HOME/.netrc -t robot-tools:dev .
docker build --ssh default -t robot-tools:dev .
```

Inject runtime secrets at run time (orchestrator secrets, mounted files, or environment variables supplied by the deployment system), not at build time.

#### 9. Use Cache Mounts for Package Managers and Compilers

Cache mounts persist a directory between builds without committing it to a layer.

```dockerfile
# apt caches (keep downloaded packages between builds)
RUN rm -f /etc/apt/apt.conf.d/docker-clean \
 && echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";' \
      > /etc/apt/apt.conf.d/keep-cache
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update && apt-get install -y --no-install-recommends cmake

# pip
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install -r requirements.txt

# ccache for C++ builds
RUN --mount=type=cache,target=/root/.ccache \
    CCACHE_DIR=/root/.ccache colcon build --cmake-args -DCMAKE_CXX_COMPILER_LAUNCHER=ccache
```

Cache mounts are local to the builder. On ephemeral CI runners, export the cache with `--cache-to` and `--cache-from` (registry or GitHub Actions cache backends) to reuse it across runs.

#### 10. Label Images with Standard Metadata

```dockerfile
ARG VCS_REF
ARG BUILD_DATE
LABEL org.opencontainers.image.title="robot-driver" \
      org.opencontainers.image.source="https://github.com/example/robot-driver" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="Apache-2.0"
```

Note that embedding a timestamp changes the image config on every build and therefore its digest, which conflicts with bit-for-bit reproducibility. Teams that need reproducible digests often derive the date from the commit timestamp instead (`SOURCE_DATE_EPOCH`).

#### 11. One Primary Process per Container

Design each container around a single concern (driver, planner, recorder). This enables independent scaling, restarts, resource limits, and log streams. Multiple cooperating processes (such as a launch tree inside one ROS 2 container) are acceptable when they form a single logical unit, and an init process should supervise them.

#### 12. Keep Containers Immutable and Stateless

Write state, logs, and recordings to volumes or mounted paths, and run with `--read-only` plus explicit `tmpfs` or volume mounts. Do not modify a running container and commit it as an image, because the result is unreproducible.

#### 13. Set `SHELL` with `pipefail` When Using Pipes

A `RUN` with a pipe returns the exit status of the last command only, which can mask failures.

```dockerfile
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN curl -fsSL https://example.com/install.sh | bash
```

#### 14. Make Builds Fail Loudly

```dockerfile
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates; \
    rm -rf /var/lib/apt/lists/*
```

In a `;`-separated script, `set -e` aborts on the first error. In `&&` chains, any failure aborts the chain. Use `curl -f` so HTTP error responses fail instead of saving an error page as a file.

#### 15. Use Heredocs for Readable Multi-Line Scripts

BuildKit with `# syntax=docker/dockerfile:1` supports heredocs, which are cleaner than long `&&` chains.

```dockerfile
# syntax=docker/dockerfile:1
RUN <<EOF
set -eux
apt-get update
apt-get install -y --no-install-recommends ca-certificates curl
rm -rf /var/lib/apt/lists/*
EOF

COPY <<EOF /etc/robot/defaults.env
ROS_DOMAIN_ID=42
RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
EOF
```

### Multi-Stage Build Patterns

#### Pattern 1: Builder and Runtime (Compiled Languages)

```dockerfile
# syntax=docker/dockerfile:1
FROM debian:bookworm-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential cmake ninja-build \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY CMakeLists.txt ./
COPY src/ src/
RUN cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
 && cmake --build build \
 && cmake --install build --prefix /opt/app

FROM debian:bookworm-slim AS runtime
# Runtime shared libraries only (determine with ldd on the built binary)
RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 \
 && rm -rf /var/lib/apt/lists/*
COPY --from=build /opt/app /opt/app
USER 1000:1000
ENTRYPOINT ["/opt/app/bin/controller"]
```

To discover missing runtime libraries, inspect the binary in the build stage:

```bash
ldd /opt/app/bin/controller
```

#### Pattern 2: Dependency, Test, and Release Stages

Named stages let one Dockerfile serve CI testing and production while sharing cached layers.

```dockerfile
# syntax=docker/dockerfile:1
FROM python:3.12-slim AS base
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

FROM base AS deps
COPY requirements.txt .
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install --prefix=/install -r requirements.txt

FROM deps AS test
COPY requirements-dev.txt .
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install --prefix=/install -r requirements-dev.txt
ENV PYTHONPATH=/install/lib/python3.12/site-packages
COPY src/ src/
COPY tests/ tests/
RUN python -m pytest -q tests/

FROM base AS runtime
COPY --from=deps /install /usr/local
COPY src/ src/
RUN useradd --uid 1000 --create-home robot
USER 1000:1000
ENTRYPOINT ["python", "-m", "robot_app"]
```

```bash
# Run only up to the test stage (fails the build if tests fail)
docker build --target test .

# Build the production image
docker build --target runtime -t ghcr.io/example/robot-app:1.0.0 .
```

With BuildKit, stages that the target does not depend on are skipped entirely. The `runtime` stage does not depend on `test`, so a plain `docker build --target runtime` does not run the tests. To make tests a mandatory gate, add a dependency (for example `COPY --from=test /app/.test-passed /dev/null`), or run the `test` target as a separate CI step before building the runtime target. Legacy builders (classic, non-BuildKit) execute stages sequentially up to the target, so behavior differs.

#### Pattern 3: Build Artifacts Exported Without an Image

Use `--output` to extract build results (binaries, test reports, coverage) to the host filesystem.

```dockerfile
FROM scratch AS artifacts
COPY --from=build /out/ /
```

```bash
docker build --target artifacts --output type=local,dest=./out .
```

This is useful in CI for exporting JUnit XML and coverage reports from containerized tests.

#### Pattern 4: Dev, Debug, and Production Variants from One File

```dockerfile
FROM runtime AS debug
USER root
RUN apt-get update && apt-get install -y --no-install-recommends gdb strace \
 && rm -rf /var/lib/apt/lists/*
USER 1000:1000
```

```bash
docker build --target debug -t robot-driver:debug .
```

Shipping a separate, clearly labeled debug image keeps debuggers out of production images. Debuggers like `gdb` also need extra privileges (`SYS_PTRACE`) at run time, so grant them only to debug containers.

#### Pattern 5: Parameterizing Stages with ARG

`ARG` declared before the first `FROM` is available in `FROM` lines. To use it inside a stage, redeclare it after that stage's `FROM`.

```dockerfile
ARG BASE_IMAGE=debian:bookworm-slim
ARG APP_VERSION=0.0.0

FROM ${BASE_IMAGE} AS runtime
ARG APP_VERSION
LABEL org.opencontainers.image.version="${APP_VERSION}"
```

```bash
docker build --build-arg BASE_IMAGE=ubuntu:22.04 --build-arg APP_VERSION=1.4.0 .
```

#### Pattern 6: Using an External Image as a Stage Source

`COPY --from` accepts any image reference, not only named stages.

```dockerfile
COPY --from=ghcr.io/example/tools:2.1.0 /usr/local/bin/healthcheck /usr/local/bin/healthcheck
COPY --from=busybox:1.36-musl /bin/busybox /bin/busybox
```

#### Pattern 7: Parallel Independent Stages

BuildKit builds independent stages concurrently, based on the dependency graph. Splitting unrelated work (for example firmware tooling and a web UI) into separate stages that meet in the final stage shortens wall-clock time.

```dockerfile
FROM node:20-slim AS ui
WORKDIR /ui
COPY ui/package*.json ./
RUN npm ci
COPY ui/ .
RUN npm run build

FROM golang:1.22 AS server
WORKDIR /src
COPY server/ .
RUN CGO_ENABLED=0 go build -o /out/server ./cmd/server

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=server /out/server /server
COPY --from=ui /ui/dist /www
ENTRYPOINT ["/server"]
```

### Multi-Stage Build for a ROS 2 Workspace

**Example**

```dockerfile
# syntax=docker/dockerfile:1
ARG ROS_DISTRO=humble

# ---------- base: shared settings ----------
FROM ros:${ROS_DISTRO}-ros-base AS base
ARG ROS_DISTRO
ENV ROS_DISTRO=${ROS_DISTRO} \
    DEBIAN_FRONTEND=noninteractive
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
WORKDIR /ws

# ---------- deps: resolve and install dependencies ----------
FROM base AS deps
# Copy only package manifests so this layer is cached until dependencies change
COPY src/robot_driver/package.xml src/robot_driver/package.xml
COPY src/robot_msgs/package.xml   src/robot_msgs/package.xml
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update \
 && rosdep install --from-paths src --ignore-src -y --rosdistro ${ROS_DISTRO}

# ---------- build: compile ----------
FROM deps AS build
COPY src/ src/
RUN --mount=type=cache,target=/root/.ccache \
    source /opt/ros/${ROS_DISTRO}/setup.bash \
 && colcon build --merge-install \
      --cmake-args -DCMAKE_BUILD_TYPE=Release \
                   -DCMAKE_CXX_COMPILER_LAUNCHER=ccache

# ---------- test: optional gate, run via --target test ----------
FROM build AS test
RUN source /opt/ros/${ROS_DISTRO}/setup.bash \
 && source install/setup.bash \
 && colcon test --merge-install \
 && colcon test-result --verbose

# ---------- runtime: minimal, non-root ----------
FROM ros:${ROS_DISTRO}-ros-core AS runtime
ARG ROS_DISTRO
ENV ROS_DISTRO=${ROS_DISTRO}
# Add the execution dependencies of your own packages here (example package)
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        ros-${ROS_DISTRO}-diagnostic-updater \
        tini \
 && rm -rf /var/lib/apt/lists/*
# Colcon install scripts embed the install prefix, so keep the same path
COPY --from=build --chown=1000:1000 /ws/install /ws/install
COPY --chmod=0755 docker/entrypoint.sh /entrypoint.sh
RUN useradd --create-home --uid 1000 robot
USER 1000:1000
ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]
CMD ["ros2", "launch", "robot_driver", "driver.launch.py"]
```

Design notes:

- The `deps` stage uses `rosdep install` against copied `package.xml` files. This installs both build and execution dependencies in the build image, which is acceptable because that stage is discarded.
- The runtime image is based on `ros-core`, with only execution dependencies installed explicitly. Determine them from each package's `<exec_depend>` entries or with `ldd` and `rosdep keys`.
- Using `--merge-install` places all packages under a single `install/` prefix, which simplifies the `COPY --from`.
- Forgetting a runtime dependency produces errors such as `error while loading shared libraries` at launch, so test the runtime image, not just the build stage.

### Image Size Optimization

| Technique | Effect | Caveat |
| --- | --- | --- |
| Multi-stage builds | Removes compilers, headers, source | Must copy all runtime needs explicitly |
| Slim or distroless base | Removes unneeded OS content | Less convenient debugging |
| `--no-install-recommends` | Avoids optional packages | Verify runtime still works |
| Clean package lists in same layer | Removes index data | Must be in the same `RUN` |
| `.dockerignore` | Shrinks build context | Does not shrink image unless files would be copied |
| Strip binaries (`strip`) | Removes symbols | Loses debug symbols; keep a separate debug-symbol artifact |
| Avoid `chown -R` and `chmod -R` in `RUN` | Prevents duplicating files into a new layer | Use `COPY --chown` and `COPY --chmod` |
| Compress with zstd (`--output type=image,compression=zstd`) | Smaller or faster-to-pull layers | Requires runtime and registry support |
| Squash (`--squash`, experimental or tool-dependent) | Merges layers | Loses layer sharing and cache reuse; rarely worthwhile |

Inspect where size comes from:

```bash
docker history --no-trunc robot-driver:1.0.0
docker image inspect robot-driver:1.0.0 --format '{{.Size}}'

# Third-party analyzers can show per-layer file contents
dive robot-driver:1.0.0
```

### Reproducible Builds

| Source of non-determinism | Mitigation |
| --- | --- |
| Mutable base tags | Pin by digest |
| Unpinned system packages | Snapshot mirrors, or pin versions you can maintain |
| Unpinned language dependencies | Lock files (`requirements.lock`, `package-lock.json`, `Cargo.lock`, `go.sum`) with hash checking |
| Build timestamps in files and metadata | `SOURCE_DATE_EPOCH`, `--output rewrite-timestamp=true` (BuildKit) |
| Network downloads without verification | Checksum verification, vendored sources |
| Embedded build date labels | Derive from commit time, or omit |
| Non-deterministic compilation (parallelism, paths) | `-trimpath`, `-ffile-prefix-map`, fixed build paths |

```bash
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
docker buildx build \
  --build-arg SOURCE_DATE_EPOCH \
  --output type=image,name=ghcr.io/example/robot-driver:1.0.0,rewrite-timestamp=true,push=true .
```

[Inference] Bit-for-bit identical digests across machines are achievable only when all of these sources are controlled, and some toolchains remain non-deterministic regardless. Verify empirically by building twice and comparing digests.

### Linting, Scanning, and CI Integration

| Tool | Purpose |
| --- | --- |
| **hadolint** | Dockerfile linter (checks against best-practice rules, embeds ShellCheck for `RUN` scripts) |
| **`docker build --check`** | Built-in BuildKit build checks (available in recent Docker releases) |
| **Trivy, Grype** | Vulnerability scanning of images and SBOMs |
| **Syft** | SBOM generation |
| **cosign** | Image signing and verification |
| **dive** | Layer and size inspection |
| **container-structure-test** | Assertions about image contents and metadata |

```bash
hadolint Dockerfile
docker build --check .
trivy image --severity HIGH,CRITICAL --exit-code 1 ghcr.io/example/robot-driver:1.0.0
```

**Example** (container-structure-test assertions)

```yaml
schemaVersion: "2.0.0"
commandTests:
  - name: "driver binary present"
    command: "test"
    args: ["-x", "/ws/install/bin/robot_driver"]
metadataTest:
  user: "1000:1000"
  entrypoint: ["/usr/bin/tini", "--", "/entrypoint.sh"]
fileExistenceTests:
  - name: "no compiler in runtime image"
    path: "/usr/bin/gcc"
    shouldExist: false
```

```bash
container-structure-test test --image robot-driver:1.0.0 --config structure-test.yaml
```

**Example** (CI build with remote cache, GitHub Actions)

```yaml
name: image
on: { push: { branches: [main] } }
jobs:
  build:
    runs-on: ubuntu-24.04
    permissions: { contents: read, packages: write }
    steps:
      - uses: actions/checkout@v4
      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - uses: docker/build-push-action@v6
        with:
          context: .
          target: runtime
          platforms: linux/amd64,linux/arm64
          push: true
          tags: ghcr.io/example/robot-driver:${{ github.sha }}
          cache-from: type=gha
          cache-to: type=gha,mode=max
```

Action versions and options change over time, so confirm against current documentation. Pin third-party actions to a full commit SHA in production pipelines.

### Multi-Architecture Builds

Robotics fleets commonly combine x86-64 development machines and arm64 targets. One tag can reference an image index with one manifest per platform.

```dockerfile
# BUILDPLATFORM: where the build runs; TARGETPLATFORM / TARGETARCH: what the image is for
FROM --platform=$BUILDPLATFORM golang:1.22 AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY . .
RUN GOOS=$TARGETOS GOARCH=$TARGETARCH CGO_ENABLED=0 go build -o /out/gateway ./cmd/gateway

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/gateway /gateway
ENTRYPOINT ["/gateway"]
```

```bash
docker buildx build --platform linux/amd64,linux/arm64 -t ghcr.io/example/gateway:1.0.0 --push .
docker buildx imagetools inspect ghcr.io/example/gateway:1.0.0
```

Pinning the build stage to `$BUILDPLATFORM` and cross-compiling avoids slow QEMU emulation of the compiler. This works well for Go and Rust and with a cross toolchain for C++. For workloads that cannot cross-compile easily, use native arm64 builders. Running an image of the wrong architecture fails with `exec format error`.

### Common Anti-Patterns

| Anti-pattern | Problem | Fix |
| --- | --- | --- |
| `FROM image:latest` | Unrepeatable builds | Pin version and digest |
| `COPY . .` before dependency install | Cache busted by every edit | Copy manifests first, install, then copy source |
| Separate `RUN apt-get update` | Stale cached index | Combine update and install in one `RUN` |
| Cleanup in a later layer | No size reduction | Clean in the same `RUN`, or use multi-stage |
| `RUN chown -R` on large trees | Duplicates files in a new layer | `COPY --chown` |
| Shell-form `CMD` / `ENTRYPOINT` | Signals not delivered, slow stop | Exec form plus `exec "$@"` |
| Running as root | Larger blast radius | Numeric non-root `USER` |
| Secrets in `ENV`, `ARG`, or files | Recoverable from image | BuildKit `--mount=type=secret` |
| `ADD` from a URL | Unverified, uncacheable download | `RUN curl` with checksum verification |
| `curl | sh` with no verification | Executes unverified remote code | Download, verify checksum, then run |
| Installing editors, debuggers, compilers in runtime | Larger attack surface and size | Separate `debug` target |
| `VOLUME` in Dockerfile for state | Creates anonymous volumes, surprising behavior | Declare mounts at run time |
| Using `sudo` inside images | Unneeded privilege path | Set `USER` appropriately per stage |
| Relying on `latest` tag in `COPY --from` images | Non-reproducible artifacts | Pin external stage images |
| Copying host `build/` or `install/` dirs | Mixed host and image binaries | `.dockerignore` them |
| One giant stage doing everything | No cache granularity, big image | Split into deps, build, test, runtime stages |

### Verification Checklist

1. Lint: `hadolint Dockerfile` and `docker build --check .` report no unaddressed findings.
2. The runtime image contains no compilers or package-manager caches (`docker run --rm IMAGE which gcc` fails as expected).
3. `docker image inspect` shows a non-root `User`, the intended `Entrypoint`, and expected labels.
4. A rebuild after a one-line source change reuses dependency layers (cache hits in build output).
5. `docker stop` completes within the grace period and the application logs a clean shutdown.
6. The image scans clean for critical vulnerabilities, or exceptions are documented.
7. The container runs with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, adding only what is required.
8. The image runs on the real target architecture, not only under emulation.
9. Base images and external stage sources are pinned by digest.

### Key Points

- Layers are additive. Cleanup in a later layer never shrinks an earlier one, so combine install and cleanup in one `RUN`, or leave the files behind in a discarded stage.
- **Multi-stage builds** separate build-time tools from the shipped runtime. Copy only the needed artifacts with `COPY --from`, and select targets with `--target`.
- Order instructions from least to most frequently changing, copying dependency manifests before source, so the layer cache absorbs routine edits.
- Use BuildKit features: cache mounts for package managers and compilers, secret and SSH mounts for credentials, heredocs for readable scripts, and parallel stage execution.
- Run as a numeric non-root user with exec-form entrypoints, an init process, and correct signal handling, so containers shut down cleanly and expose a smaller attack surface.
- Pin bases and external sources by digest, lint with hadolint, scan with Trivy or Grype, and test the final image, not only the build stage.
- Robotics workloads add constraints: multi-architecture targets, limited edge storage, device access, and middleware-specific runtime dependencies that must be installed explicitly in the runtime stage.
- Defaults and available flags vary by Docker, BuildKit, and Podman version, so verify behavior against the versions you deploy.

### Related Topics

**Related Topics**

- BuildKit internals: LLB graph, frontends, and remote cache exporters
- Reproducible and hermetic container builds (SOURCE_DATE_EPOCH, Nix, Bazel `rules_oci`)
- Daemonless builds with Buildah, Kaniko, and rootless BuildKit
- Distroless, Chainguard, and minimal base image strategies
- Container image signing, SBOM attestations, and admission policies
- Cross-compilation toolchains for C++ and ROS 2 on arm64
- Layer analysis and image slimming tools (dive, docker-slim)
- Docker Compose build configuration and multi-service development workflows
- Dev Containers and reproducible robotics development environments
- Vulnerability management and base-image update automation
- Registry caching, mirroring, and air-gapped image distribution
- Image testing frameworks (container-structure-test, Testcontainers)