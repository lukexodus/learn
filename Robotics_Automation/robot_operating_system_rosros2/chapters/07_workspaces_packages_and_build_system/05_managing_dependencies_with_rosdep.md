## Managing Dependencies With rosdep

### Overview

`rosdep` is the dependency resolution tool that bridges ROS-level package dependency names (as declared in `package.xml`) to system package manager names (`apt`, `pip`, `brew`, `dnf`, etc.). It does not build packages or manage the ROS workspace itself — its sole job is to answer the question "what system packages does this workspace need installed before it can build?" and then invoke the appropriate installer.

### Why rosdep Exists

A ROS2 package's `<depend>rclcpp</depend>` declaration is an abstract key, not a system package name. On Ubuntu that key resolves to `ros-humble-rclcpp`; on a different distro or OS, the underlying package name may differ entirely. `rosdep` decouples the *declaration* of a dependency (portable across platforms) from its *resolution* (platform-specific), using a centrally maintained YAML index called the `rosdistro`.

```mermaid
flowchart LR
    A["package.xml: <depend>rclcpp</depend>"] --> B[rosdep resolution]
    B --> C{Platform?}
    C -->|Ubuntu/apt| D[ros-humble-rclcpp]
    C -->|macOS/brew| E[ros-humble-rclcpp via robostack]
    C -->|pip key| F[python3-yaml -> PyYAML]
```

### Initialization

Before first use, `rosdep` must be initialized and updated. This pulls down the `rosdistro` index files that map dependency keys to system packages:

```bash
sudo rosdep init
rosdep update
```

- `rosdep init` — writes source-list files under `/etc/ros/rosdep/sources.list.d/`, pointing to the default `rosdistro` GitHub-hosted index. This is a one-time, machine-wide setup step (requires `sudo` since it writes outside the user's home).
- `rosdep update` — downloads and caches the actual YAML dependency mappings into `~/.ros/rosdep/`. Run this any time the dependency index may be stale, e.g. after a new package is added upstream.

### Core Command: rosdep install

The primary day-to-day command scans every `package.xml` in a workspace's source tree and installs whatever the platform is missing:

```bash
cd ~/ros2_ws
rosdep install --from-paths src --ignore-src -r -y
```

Flag breakdown:

- `--from-paths src` — recursively scan this directory for `package.xml` files
- `--ignore-src` — skip dependencies that are themselves present as source packages within the scanned paths (they'll be built from source, not installed as system packages)
- `-r` (`--rosdep-yes` behavior varies by flag combination; commonly paired with `--r` to continue past unresolvable keys rather than aborting the whole run — some versions interpret `-r` as "reinstall"; the safer explicit form is `--skip-keys` for known-unresolvable entries)
- `-y` — assume yes to all system package manager prompts (non-interactive)

A more explicit, commonly recommended invocation:

```bash
rosdep install --from-paths src --ignore-src --rosdistro humble -y
```

### Dependency Key Resolution Structure

`rosdep`'s YAML index maps a single dependency key to platform-specific installer instructions. A simplified example of what the underlying index entry looks like conceptually:

```yaml
rclcpp:
  ubuntu:
    apt:
      packages: [ros-humble-rclcpp]
  osx:
    homebrew:
      packages: [ros-humble-rclcpp]
```

For non-ROS Python dependencies, keys often map directly to `pip`:

```yaml
some-python-lib:
  ubuntu:
    pip:
      packages: [some-python-lib]
```

### Handling Unresolvable Keys

When a `package.xml` dependency has no corresponding entry in the `rosdistro` index — common for internal/private packages or very new libraries — `rosdep install` reports:



```
ERROR: the following packages/stacks could not have their rosdep key resolved:
my_internal_lib: No definition of [my_internal_lib] for OS version [ubuntu]
```

Two resolutions:

1. **It's a workspace source package** — ensure it is actually present under one of the `--from-paths` directories; `--ignore-src` will then correctly skip it rather than error, since `colcon` (not `rosdep`) is responsible for building it.
2. **It's a genuinely external, unindexed dependency** — add a custom local `rosdep` source list pointing to a private YAML file:

```bash
# /etc/ros/rosdep/sources.list.d/20-custom.list
yaml file:///home/user/my_rosdep_rules.yaml
```

```yaml
# my_rosdep_rules.yaml
my_internal_lib:
  ubuntu:
    apt:
      packages: [my-internal-lib-deb]
```

Then re-run `rosdep update` to pick up the new source before installing again.

### Checking Without Installing

```bash
rosdep check --from-paths src --ignore-src
```

Reports missing dependencies without modifying the system — useful in CI pipelines to fail fast before attempting an actual install step, or to audit what a fresh container image would need.

### rosdep in CI/Containerized Workflows

A typical Dockerfile pattern separates dependency installation from source copying to maximize Docker layer caching:

```dockerfile
FROM ros:humble-ros-base

# Copy only manifests first for cache efficiency
COPY src/*/package.xml /tmp/pkgs_tmp/
RUN rosdep update && \
    rosdep install --from-paths /tmp/pkgs_tmp --ignore-src -r -y

# Now copy full source and build
COPY src/ /ros2_ws/src/
RUN colcon build
```

This pattern avoids re-resolving dependencies on every source code change, since the `package.xml` files (which rarely change) are copied and processed in an earlier, more cacheable layer.

### rosdep Workflow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">rosdep Resolution Flow (svg_diagram)</text>
<rect x="20" y="40" width="200" height="35" class="box" />
<text x="30" y="63" class="txt">sudo rosdep init</text>
<rect x="240" y="40" width="200" height="35" class="box" />
<text x="250" y="63" class="txt">rosdep update</text>
<rect x="460" y="40" width="160" height="35" class="box" />
<text x="470" y="63" class="txt">~/.ros/rosdep cache</text>
<line x1="220" y1="57" x2="240" y2="57" stroke="#38bdf8" />
<line x1="440" y1="57" x2="460" y2="57" stroke="#38bdf8" />
<rect x="20" y="110" width="600" height="35" class="box" />
<text x="30" y="133" class="txt">rosdep install --from-paths src --ignore-src -r -y</text>
<rect x="20" y="160" width="180" height="35" class="box" />
<text x="30" y="183" class="txt">Scan package.xml files</text>
<rect x="230" y="160" width="180" height="35" class="box" />
<text x="240" y="183" class="txt">Resolve keys via YAML</text>
<rect x="440" y="160" width="180" height="35" class="box" />
<text x="450" y="183" class="txt">apt/pip/brew install</text>
<line x1="320" y1="145" x2="110" y2="160" stroke="#38bdf8" />
<line x1="320" y1="145" x2="320" y2="160" stroke="#38bdf8" />
<line x1="320" y1="145" x2="530" y2="160" stroke="#38bdf8" />
<rect x="150" y="220" width="340" height="35" class="box" />
<text x="160" y="243" class="txt">Unresolvable? -&gt; custom local YAML source</text>
<line x1="320" y1="195" x2="320" y2="220" stroke="#38bdf8" />
</svg>

### Common Pitfalls

- Forgetting `rosdep update` after `rosdep init`, resulting in an empty or stale local cache and every key failing to resolve
- Omitting `--ignore-src`, causing `rosdep` to attempt (and fail) to install system packages for dependencies that are actually present as source in the same workspace
- Assuming `rosdep` resolves *ROS distro compatibility* — it resolves *OS package availability*; a key can resolve successfully to a package built for the wrong ROS distro if `--rosdistro` is not pinned explicitly in mixed-environment setups
- Running `rosdep install` without `sudo` when the underlying package manager (`apt`) requires elevated privileges, causing partial installs that appear to succeed for `pip`-resolved keys but silently fail for `apt`-resolved ones
- Adding custom YAML rosdep sources without re-running `rosdep update`, so the new rules are never actually loaded into the resolution cache

[Inference] The specific format and location of `rosdep` source list files, along with default index URLs, are subject to change between ROS2 distributions and infrastructure migrations (e.g., past shifts in the hosting of the default `rosdistro` index), so environment-specific paths should be verified against the currently targeted distribution's documentation.

**Related Topics**

- `rosdistro` Index Structure and Governance
- Custom rosdep Rule Files for Private/Internal Packages
- Containerized ROS2 Build Pipelines and Layer Caching
- `colcon` Dependency Graph vs. rosdep System Dependencies
- Cross-Platform ROS2 Deployment (Ubuntu vs. RoboStack/conda)