## Software Defined Robots and Application Packaging


### Overview

A **software-defined robot (SDR)** is a robot whose behavior, capabilities, and configuration are determined primarily by software that can be changed after the hardware ships. The term borrows from software-defined networking and software-defined vehicles. It has no single formal standard definition, so the characteristics below are a working synthesis [Inference].

| Characteristic | Meaning |
| --- | --- |
| **Hardware abstraction** | Applications talk to capabilities (a 2D lidar, a differential drive base) and not to specific devices |
| **Modularity** | Functions are separate, versioned components (navigation, perception, manipulation) that can be added, removed, or replaced |
| **Remote updatability** | Operating system, applications, models, and configuration can be updated safely in the field |
| **Declarative fleet management** | A backend stores the desired software state per robot, and an on-robot agent reconciles toward it |
| **Hardware variants from one codebase** | Product lines are expressed through configuration and capability matching, not forks |
| **Simulation parity** | The same packaged artifacts run in simulation, hardware-in-the-loop (HIL) tests, and production |
| **Observability and feedback** | Telemetry and logs feed back into development |

**Application packaging** is the discipline of turning source code, dependencies, configuration, models, and metadata into versioned, verifiable, installable artifacts. Packaging is the mechanism that makes a robot software-defined. Without reliable packaging there is nothing safe to deliver, roll back, or reproduce.

**Key Points**

- A robot software stack has at least three update domains with different cadences and risks: the host OS and firmware, the application software, and data (maps, calibration, models, configuration). Each should have its own packaging and update mechanism.
- No single package format fits every layer. Debian packages, container images, snaps, Nix closures, and Yocto images each trade off differently on reproducibility, size, isolation, and update atomicity.
- Hardware independence needs an explicit abstraction layer (for example `ros2_control` hardware interfaces) and an explicit capability model that decides which applications may run on which robots.
- Reproducibility comes from pinning: source commits, dependency versions, base-image digests, and build environments.
- A fleet is almost never in a single version state. Rollouts create mixed-version fleets, so interfaces must tolerate version skew, and updates need staged rollout, health gating, and automatic rollback.
- Every artifact that reaches a robot should be signed and accompanied by a software bill of materials (SBOM). The robot must verify before installing.
- Robots perform physical actions, so update logic must check safety conditions (idle, docked, adequate battery) and must never leave the robot unable to stop safely.

### Layered Architecture of a Software-Defined Robot

(svg_diagram) Software-Defined Robot Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="(svg_diagram) Software-defined robot layers">
<title>(svg_diagram) Software-Defined Robot Layers</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Software-Defined Robot Layers</text>
<rect x="20" y="40" width="560" height="42" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="300" y="66" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Robot applications (skills): picking, patrol, docking, inspection</text>
<rect x="20" y="90" width="560" height="42" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="300" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Robot services: navigation, perception, manipulation, orchestration</text>
<rect x="20" y="140" width="560" height="42" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="300" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Middleware: ROS 2, DDS or Zenoh, lifecycle, parameters</text>
<rect x="20" y="190" width="560" height="42" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="300" y="216" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Hardware abstraction: ros2_control, driver plugins, robot description</text>
<rect x="20" y="240" width="560" height="42" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="300" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Packaging and runtime: debs, OCI containers, snaps</text>
<rect x="20" y="290" width="560" height="42" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="300" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Host OS and BSP: Linux, bootloader, A/B slots, update agent</text>
<rect x="20" y="340" width="560" height="42" rx="8" fill="#eeeeee" stroke="#616161" />
<text x="300" y="366" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Hardware: compute, sensors, actuators, microcontrollers</text>
<rect x="640" y="40" width="240" height="342" rx="10" fill="#fffde7" stroke="#f9a825" />
<text x="760" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Fleet backend</text>
<rect x="660" y="84" width="200" height="50" rx="8" fill="#ffffff" stroke="#f9a825" />
<text x="760" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Artifact registry (signed)</text>
<rect x="660" y="148" width="200" height="50" rx="8" fill="#ffffff" stroke="#f9a825" />
<text x="760" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Release manager (rings)</text>
<rect x="660" y="212" width="200" height="50" rx="8" fill="#ffffff" stroke="#f9a825" />
<text x="760" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Desired state per robot</text>
<rect x="660" y="276" width="200" height="50" rx="8" fill="#ffffff" stroke="#f9a825" />
<text x="760" y="306" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Telemetry and reported state</text>
<path d="M640,255 H582" stroke="#444" stroke-width="2" fill="none" marker-end="url(#sdrarrow)" />
<text x="611" y="248" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444">pull</text>
<path d="M582,300 H640" stroke="#444" stroke-width="2" fill="none" marker-end="url(#sdrarrow)" />
<text x="611" y="294" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444">report</text>
</svg>

The upper layers should depend only on the interfaces of the layer beneath. In practice that means:

- Applications use ROS 2 interfaces and capability names, never device paths.
- Hardware abstraction hides drivers and electrical details behind uniform interfaces.
- The packaging layer deals only with artifacts, never with how robots are physically assembled.
- The update agent, bootloader, and a minimal safety function sit below the application stack, so they keep working when applications fail.

### Decoupling Software from Hardware

#### Robot Description and Hardware Abstraction

The **robot description** (URDF, often generated from xacro macros) states the robot's kinematic and geometric structure. The `ros2_control` framework adds a **hardware interface** layer. Its `<ros2_control>` tag in the description names a hardware plugin and the command and state interfaces for each joint, so controllers are written once and run against real hardware, simulation, or mocks.

**Example**

```xml
<ros2_control name="DiffBase" type="system">
  <hardware>
    <plugin>acme_hw/DiffBaseSystem</plugin>
    <param name="serial_port">/dev/ttyACM0</param>
    <param name="baud_rate">115200</param>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

Swapping the `plugin` for a simulation plugin (or a mock-hardware plugin provided by the framework) lets the same controllers and navigation stack run unchanged. Tag names, plugin names, and available mock components vary between ROS 2 distributions, so check the documentation for the distribution in use.

#### Plugins and Composition

| Mechanism | Role |
| --- | --- |
| **pluginlib** (ROS plugin loading) | Load alternative implementations (planners, controllers, drivers) by name at runtime |
| **Lifecycle nodes** | Standard states (unconfigured, inactive, active, finalized) let a manager bring components up and down in order and recover them individually |
| **Component composition** | Several nodes in one process for lower latency, or separate processes for fault isolation |
| **Behavior trees** | Task logic loaded from configuration files, so behavior changes without recompiling |
| **Parameters** | Typed, runtime-reconfigurable settings loaded from YAML |

#### Capability Model

Applications should declare what they need, and robots should declare what they offer. Matching the two decides where software may run.

A robot $r$ offers a capability set $\text{Cap}(r)$. An application $a$ requires $\text{Req}(a)$ and tolerates a platform version range $\text{Range}(a)$. Deployment is allowed when

$$\text{deployable}(a, r) \iff \text{Req}(a) \subseteq \text{Cap}(r) \ \wedge\ \text{platform}(r) \in \text{Range}(a)$$

**Example**

A robot offers $\{\text{lidar-2d}, \text{depth-camera}, \text{diff-drive}\}$ at platform version 5.2.0. A patrol application requires $\{\text{lidar-2d}, \text{diff-drive}\}$ with a range of 5.0.0 to 5.x, so it is deployable. A picking application requires $\{\text{lidar-2d}, \text{arm-6dof}\}$ and is not.

Capabilities can be published as node labels (in Kubernetes-style systems, node-feature-discovery tooling can detect hardware features and label nodes automatically), as device-twin properties, or as a machine-readable manifest generated at provisioning time.

### Packaging Formats for Robot Software

#### Landscape

| Format | What it packages | Strengths | Limitations | Typical robot use |
| --- | --- | --- | --- | --- |
| **colcon workspace** (source) | Source packages built together | Fast development iteration | Not a delivery format; the target needs a toolchain | Development |
| **Debian packages** (`.deb`) | Binaries installed into the host filesystem | Native dependency resolution; small updates; works with apt repositories | Dependency conflicts between applications; changes the host OS in place; hard to roll back | Base platform libraries, ROS distribution packages, system services |
| **OCI container images** | Application and user-space dependencies in layers | Isolated dependencies; multi-architecture; layer reuse; large tooling ecosystem | Shares the host kernel; device access needs explicit configuration; image size | Robot applications, simulation, CI |
| **Snaps** | Application, dependencies, and confinement metadata | Transactional refresh with automatic rollback; channels; strict confinement | Ecosystem tied to snapd; interface connection management; device access via interfaces | Ubuntu Core and Ubuntu-based robots |
| **Nix or Guix closures** | Complete dependency graph by content hash | Strong reproducibility; atomic generations and rollbacks | Learning curve; smaller ROS packaging ecosystem (community overlays) | Reproducible builds, research platforms |
| **Yocto or OpenEmbedded images** | Complete OS image including applications | Minimal, purpose-built images; SBOM and license tooling; long-term control | Long builds; per-image updates unless combined with another layer | Production embedded robots |
| **Conda environments** (including community ROS distributions) | Python and native packages | Cross-platform; no root needed | Different dependency model from the OS | Development, data tooling |
| **Firmware images** | Microcontroller binaries (signed) | Small, deterministic | Separate toolchain and update path | Motor controllers, sensor boards |

Support levels, project status, and ecosystem coverage change over time, so verify the current state of each project before committing.

#### Choosing by Layer

```mermaid
flowchart TD
    A{"What is being delivered?"}
    A -- "Bootloader, kernel, host OS" --> B["Whole-image A/B update (RAUC, Mender, SWUpdate) or OSTree"]
    A -- "Microcontroller firmware" --> C["Signed firmware image with a bootloader such as MCUboot"]
    A -- "Robot application stack" --> D{"Which runtime fits the platform?"}
    D -- "Container runtime available" --> E["OCI images pinned by digest"]
    D -- "Ubuntu Core or snapd-based host" --> F["Snaps with strict confinement"]
    D -- "Tightly controlled, minimal image" --> G["Packages baked into the Yocto or Nix image"]
    A -- "Maps, calibration, ML models" --> H["Versioned data packages (for example OCI artifacts)"]
    A -- "Per-robot configuration" --> I["Layered configuration with schema validation"]
```

### Source-Level Packaging with ROS 2

#### Package Manifest

Each ROS 2 package declares its metadata and dependencies in `package.xml`. Dependency tags (`depend`, `build_depend`, `exec_depend`, `test_depend`) refer to **rosdep keys** that are resolved to the correct system package for each operating system.

**Example**

```xml
<?xml version="1.0"?>
<package format="3">
  <name>acme_nav_bringup</name>
  <version>2.4.1</version>
  <description>Bringup launch files and configuration for the Acme AMR navigation stack</description>
  <maintainer email="robotics@example.com">Acme Robotics</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>

  <exec_depend>nav2_bringup</exec_depend>
  <exec_depend>ros2_control</exec_depend>
  <exec_depend>acme_msgs</exec_depend>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>launch_testing_ament_cmake</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### Reproducible Workspaces

A **repos file** pins the exact source of every third-party package. Use full commit hashes for reproducible builds. Branch names and floating tags can move.

```yaml
# robot.repos  (consumed by: vcs import src < robot.repos)
repositories:
  acme/acme_msgs:
    type: git
    url: https://git.example.com/acme/acme_msgs.git
    version: 3f9a2c1d5b7e8a40c6f1e2d3b4a59687c0d1e2f3
  thirdparty/vision_lib:
    type: git
    url: https://github.com/example/vision_lib.git
    version: a1b2c3d4e5f60718293a4b5c6d7e8f9012345678
```

```bash
vcs import src < robot.repos
rosdep update
rosdep install --from-paths src --ignore-src -y
colcon build --merge-install --cmake-args -DCMAKE_BUILD_TYPE=Release
colcon test && colcon test-result --verbose
```

The hashes shown are placeholders.

Pin other inputs as well: Python dependencies with lock files and hashes, apt package versions (or a dated snapshot mirror), base images by digest, and compiler and toolchain versions.

#### Debian Packaging with Bloom

**Bloom** generates Debian packaging metadata from `package.xml`, and downstream build infrastructure produces binary packages for each target distribution and architecture.

**Example**

```bash
cd src/acme_nav_bringup
bloom-generate rosdebian --os-name ubuntu --os-version jammy --ros-distro humble
fakeroot debian/rules binary          # produces a .deb one directory up
```

Publish the resulting packages to a private apt repository (for example with aptly, reprepro, or a commercial artifact manager), and add a custom rosdep source file so that internal package names resolve for your team. Command options and generated file layouts vary between bloom versions.

Practical points for fleet packaging with debs:

- Install under a dedicated prefix or use the ROS prefix consistently, and never overwrite files owned by other packages.
- Declare the minimum dependency versions that your code needs, since apt chooses the newest available otherwise.
- Use apt pinning or a snapshot repository so that `apt upgrade` on a robot cannot pull an untested combination.
- Treat maintainer scripts (`postinst`) carefully, because they run as root. Avoid starting hardware motion or modifying device configuration from them.

### Container-Based Packaging

An **OCI container image** is a layered filesystem plus metadata that a container runtime (such as containerd or Podman) runs as an isolated process using Linux namespaces and cgroups. Containers share the host kernel, so kernel modules, drivers, and real-time kernel configuration remain a host concern.

**Example** (multi-stage image for a ROS 2 application)

```dockerfile
# syntax=docker/dockerfile:1
FROM ros:humble-ros-base@sha256:<base-digest> AS build
WORKDIR /ws
COPY src ./src
RUN apt-get update \
 && rosdep update \
 && rosdep install --from-paths src --ignore-src -y \
 && . /opt/ros/humble/setup.sh \
 && colcon build --merge-install --cmake-args -DCMAKE_BUILD_TYPE=Release \
 && rm -rf /var/lib/apt/lists/*

FROM ros:humble-ros-core@sha256:<base-digest> AS runtime
LABEL org.opencontainers.image.title="acme-nav" \
      org.opencontainers.image.version="2.4.1" \
      org.opencontainers.image.source="https://git.example.com/acme/robot-platform" \
      org.opencontainers.image.revision="3f9a2c1"
RUN apt-get update \
 && apt-get install -y --no-install-recommends ros-humble-nav2-bringup \
 && rm -rf /var/lib/apt/lists/*
RUN useradd --create-home --uid 10001 robot
COPY --from=build --chown=robot:robot /ws/install /opt/acme
COPY --chown=robot:robot entrypoint.sh /entrypoint.sh
USER robot
ENTRYPOINT ["/entrypoint.sh"]
CMD ["ros2", "launch", "acme_nav_bringup", "bringup.launch.py"]
```

Design guidelines:

| Guideline | Reason |
| --- | --- |
| Multi-stage builds | Keep compilers and build caches out of the runtime image |
| Order layers from least to most frequently changing | Updates download only the changed layers |
| Pin base images by digest | Reproducible builds; update the digest deliberately |
| Publish multi-architecture indexes (`linux/amd64`, `linux/arm64`) | One tag serves development machines and robot hardware |
| Run as a non-root user and drop capabilities | Limits the damage from a compromised process |
| Grant device access narrowly (specific device nodes or device plugins) | Avoid `privileged` containers on production robots |
| Store configuration, calibration, and maps outside the image | The image stays identical across robots; data varies per robot |
| Add OCI labels and generate an SBOM | Traceability from a running robot to a source revision |
| Sign by digest and verify before running | The registry guarantees bytes match a digest, not that your pipeline produced them |

**Update size and time.** For a layered image, the data a robot downloads is the sum of the layers it lacks. With changed-layer size $S_\Delta$ and effective link bandwidth $B$, the transfer time is approximately

$$t \approx \frac{8\,S_\Delta}{B}$$

with $S_\Delta$ in bytes and $B$ in bits per second (ignoring protocol overhead and retries).

**Example**

An image of $1.2\ \text{GB}$ over a $5\ \text{Mbit/s}$ cellular link takes about $\frac{8 \times 1.2\times10^{9}}{5\times10^{6}} = 1920\ \text{s}$ (32 minutes) if fully downloaded. If only a $45\ \text{MB}$ application layer changed, the transfer takes about $\frac{8 \times 45\times10^{6}}{5\times10^{6}} = 72\ \text{s}$. Layer ordering therefore decides whether an update is a minor event or a long, failure-prone one.

#### Non-Image Payloads as OCI Artifacts

OCI registries can also store non-image content (configuration bundles, ML models, maps) as typed artifacts, using tools such as ORAS. This gives data packages the same content addressing, signing, replication, and access control as images. Tool options and media-type conventions evolve, so check the current documentation.

```bash
oras push registry.example.com/robotics/maps/warehouse-a:2026-10-06 \
  map.pgm:application/x-pgm map.yaml:application/yaml
```

### Snap-Based Packaging

A **snap** is a self-contained, compressed, read-only filesystem image plus a `snap.yaml` metadata file, managed by the `snapd` service. Snaps update transactionally: a refresh installs a new revision alongside the old one and can roll back automatically if the new revision fails to start. **Ubuntu Core** is a minimal Ubuntu variant in which the kernel, base, and applications are all snaps.

**Example**

```yaml
name: acme-nav
base: core22
version: '2.4.1'
summary: Acme AMR navigation stack
description: Navigation, localization, and base control for Acme AMRs.
grade: stable
confinement: strict

parts:
  acme-nav:
    plugin: colcon
    source: .
    stage-packages:
      - ros-humble-nav2-bringup

apps:
  nav:
    command: opt/ros/humble/bin/ros2 launch acme_nav_bringup bringup.launch.py
    extensions: [ros2-humble]
    daemon: simple
    restart-condition: always
    plugs:
      - network
      - network-bind
      - serial-port
      - hardware-observe
```

Command paths, extension names, and the install prefix depend on the base, ROS distribution, and snapcraft version. Check the snapcraft ROS 2 documentation for your combination.

Key concepts:

| Concept | Meaning |
| --- | --- |
| **Confinement** (`strict`, `classic`, `devmode`) | `strict` sandboxes the application using AppArmor, seccomp, and cgroups. Access to hardware and system services requires **interfaces** (plugs connected to slots) |
| **Interfaces** | Named permissions such as `network` and `serial-port`. A gadget snap or an administrator connects them; auto-connection depends on store policy and gadget configuration |
| **Channels and tracks** | Release streams (for example `stable`, `candidate`, `beta`, `edge`) that robots follow, which map naturally onto release rings |
| **Refresh control** | Refresh timers, holds, and device-management controls let a fleet manager decide when updates apply |
| **Brand stores and private stores** | Organizations can run controlled stores for their own devices |

Snaps are a good fit when the host is Ubuntu Core or Ubuntu with snapd and the team wants built-in rollback and confinement. Containers are a better fit when the team already operates a container-based fleet toolchain, or when applications need a runtime that snaps do not suit.

### Image-Based Packaging (Yocto and Nix)

#### Yocto and OpenEmbedded

The **Yocto Project** builds a complete, customized Linux distribution image from recipes. A robot image typically contains the kernel, device tree, bootloader, system services, a container runtime or ROS 2 packages (from layers such as `meta-ros`), and the application. Benefits include a minimal attack surface, license compliance tooling, SBOM generation, and full control of the kernel (including real-time patches). The cost is long build times and the need to update the whole image, usually through an A/B mechanism.

#### Nix and Guix

Nix describes software as pure functions of their inputs and stores each result under a path that includes a hash of all its dependencies. Multiple versions coexist, and switching versions (a "generation") is atomic and reversible. Community-maintained overlays provide ROS packages. Strong reproducibility is the main attraction, and the tradeoff is a steeper learning curve and a smaller ROS-specific ecosystem than the Debian-based route.

### The Robot Application Manifest

A fleet needs a machine-readable description of what an application is, what it needs, and what it is allowed to do. This pattern is not a published standard. It is an illustrative design that appears in various forms across vendor platforms [Inference].

**Example**

```yaml
apiVersion: robotapp.example.com/v1alpha1     # hypothetical schema
kind: RobotApplication
metadata:
  name: warehouse-patrol
  version: 3.1.0
spec:
  requires:
    platform:
      minVersion: 5.0.0
      maxVersion: 5.99.99
    hardware:
      - capability: lidar-2d
      - capability: diff-drive
      - capability: arm-6dof
        optional: true
    compute:
      arch: [arm64]
      memoryMiB: 2048
  artifacts:
    - type: oci-image
      ref: registry.example.com/apps/patrol@sha256:<digest>
    - type: oci-artifact
      ref: registry.example.com/robotics/models/obstacle-net@sha256:<digest>
  permissions:
    - device.lidar.read
    - network.outbound.https
  config:
    schema: config.schema.json
    defaults: config.defaults.yaml
  health:
    startupTimeoutSeconds: 60
    readiness: ros2-lifecycle-active
  updatePolicy:
    requireRobotState: [idle, docked]
    minBatteryPercent: 30
```

Manifest fields and their purposes:

| Field | Purpose |
| --- | --- |
| `requires` | Input to the capability match, evaluated by the backend and again by the on-robot agent |
| `artifacts` | Immutable references (digests) to what will be installed |
| `permissions` | Least-privilege grant, translated into container capabilities, snap interfaces, or network policy |
| `config.schema` | Validates per-robot and per-site configuration before it reaches the robot |
| `health` | Defines what "the update worked" means, so the agent can commit or roll back |
| `updatePolicy` | Safety conditions under which the update may apply |

### Configuration Management

Configuration varies by product variant, site, and robot, and must change independently of the code. Treat configuration as versioned, validated, layered data.

#### Layered Precedence

| Layer (low to high precedence) | Example content | Owner |
| --- | --- | --- |
| **Defaults** | Parameter defaults shipped in the package | Developers |
| **Product variant** | Wheel geometry, sensor set, payload limits | Product engineering |
| **Site** | Network settings, map selection, speed zones | Deployment engineers |
| **Robot** | Calibration, serial numbers, device paths | Provisioning and service |
| **Runtime override** | Temporary operator or remote changes | Operators, with audit |

ROS 2 parameter files support this layering directly, because later files passed to a node override earlier ones. The `/**` wildcard applies parameters to every node name.

**Example**

```yaml
# config/defaults.yaml
/**:
  ros__parameters:
    max_linear_speed: 1.0
    max_angular_speed: 1.5
    obstacle_stop_distance: 0.5
```

```python
# launch/bringup.launch.py (excerpt)
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument('variant_config'),
        DeclareLaunchArgument('site_config'),
        DeclareLaunchArgument('robot_config'),
        DeclareLaunchArgument('use_arm', default_value='false'),
        Node(
            package='acme_hw',
            executable='base_driver',
            parameters=[
                '/opt/acme/share/acme_nav_bringup/config/defaults.yaml',
                LaunchConfiguration('variant_config'),
                LaunchConfiguration('site_config'),
                LaunchConfiguration('robot_config'),   # last file wins
            ],
        ),
        Node(
            package='acme_arm',
            executable='arm_driver',
            condition=IfCondition(LaunchConfiguration('use_arm')),
        ),
    ])
```

Launch API details differ between ROS 2 distributions.

#### Configuration Practices

1. **Validate against a schema** (for example JSON Schema) in CI and again on the robot before applying, with ranges for safety-relevant values such as speed limits.
2. **Version configuration** in source control, and tag the configuration revision a robot runs in its reported state.
3. **Separate secrets** from configuration, and deliver them through a secret manager or a hardware-backed store (see the security section), never through plain files in images.
4. **Make safety parameters hard to override remotely.** Limits for speed, force, and protective stops should come from signed, reviewed configuration and not from ad hoc runtime changes.
5. **Treat calibration as data with its own lifecycle.** Calibration belongs to a specific physical robot and must survive software updates and reimaging.

### Data Packages: Maps, Models, and Calibration

| Data | Changes with | Packaging notes |
| --- | --- | --- |
| **Maps** | Site changes | Version per site; keep previous versions for rollback |
| **ML model weights** | Training cycles | Package separately from application code; record training data version and metrics |
| **Compiled inference engines** | Hardware and runtime version | Engines built by some accelerator runtimes (for example TensorRT) are generally tied to the GPU architecture and library version, so build on matching hardware or ship the portable model plus a build step [behavior depends on runtime version] |
| **Calibration** | Individual robot | Store on persistent per-robot storage, back up to the fleet backend |
| **Behavior definitions** (behavior-tree XML, state machines) | Task design | Version with the application or as a separate artifact with a compatibility range |

Declare compatibility between data and code explicitly, for example "model 7 requires inference runtime 2.3 or newer and input resolution 640x480".

### Interface Compatibility and Version Skew

During a rollout, some robots run the old version and some the new. Services in the backend, tools on operator laptops, and multiple components on one robot may also be at different versions. Interfaces must therefore tolerate skew.

| Interface | Compatibility practice |
| --- | --- |
| **ROS 2 messages, services, actions** | Add fields at the end; do not reorder or retype existing fields; create a new message type for breaking changes and run both during a transition. Newer ROS 2 distributions add type descriptions and hashes that detect mismatches [verify against the distribution's documentation] |
| **Parameters** | Provide defaults for new parameters so old configuration files still load |
| **Cloud APIs** | Version endpoints; support at least the current and previous robot software release |
| **Persistent data formats** | Include format versions and migration steps; make migrations idempotent |
| **Inter-package ABI** | Use semantic versioning; rebuild dependents when ABI changes (C++ ABI is not stable across arbitrary compiler or library changes) |

Semantic versioning (`MAJOR.MINOR.PATCH`) communicates compatibility intent: a MAJOR increment signals a breaking change, MINOR adds backward-compatible functionality, and PATCH makes backward-compatible fixes. A common fleet rule is to support skew of one MINOR version in both directions (N and N-1), and to test that skew explicitly in CI.

### Delivery and Over-the-Air Updates

#### Three Update Domains

| Domain | Mechanism | Typical cadence | Atomicity |
| --- | --- | --- | --- |
| **Firmware** (microcontrollers) | Signed images with a bootloader that supports swap or dual-bank (for example MCUboot) | Months | Bootloader-level, with rollback on failed confirmation |
| **Host OS** | A/B root filesystems (RAUC, Mender, SWUpdate), OSTree, or Ubuntu Core | Weeks to months | Whole-image switch at reboot; rollback by switching slots |
| **Applications and data** | Containers, snaps, or packages pulled by a device agent | Days to weeks | Per-application, transactional where the runtime supports it |

A/B updates work as follows: the update is written to the inactive slot while the robot continues running, the bootloader is told to try the new slot once, the system boots into it, a self-test runs, and the update is committed only if the self-test passes. If the boot fails or the self-test does not confirm in time (a hardware watchdog helps), the bootloader reverts to the previous slot. **Anti-rollback counters** prevent an attacker from installing an older, vulnerable version, and they must be coordinated with your rollback strategy so legitimate rollbacks are not blocked.

#### Update Agent State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Downloading: desired state differs from installed
    Downloading --> Verifying: artifacts fetched (resumable)
    Verifying --> Idle: signature or digest check fails (report, discard)
    Verifying --> WaitingForSafeWindow: verified
    WaitingForSafeWindow --> Installing: robot idle, docked, battery sufficient
    Installing --> SelfTest: staged and started
    SelfTest --> Committed: health checks pass within deadline
    SelfTest --> RollingBack: checks fail or deadline exceeded
    RollingBack --> Idle: previous version restored (report failure)
    Committed --> Idle: report new installed state
```

Key properties of a robust agent:

1. **Pull-based and resumable.** The robot initiates connections, requires no inbound ports, and resumes interrupted downloads.
2. **Verify before install.** Check digests and signatures against a trust root held on the robot, not only transport security.
3. **Safe window.** Apply updates only when the robot is idle or docked, battery is above a threshold, and no safety-relevant operation is running. Never stop a robot mid-motion to update it.
4. **Health-gated commit.** The new version must demonstrate health (lifecycle nodes active, key topics publishing, self-test passed) before the old version is discarded.
5. **Automatic rollback** on failure, with the failure reported to the backend.
6. **Idempotent and restart-safe.** A power loss at any state must leave the robot in a bootable, known version.
7. **Report state.** The agent reports installed versions, pending updates, and failures so the backend always has an accurate inventory.

#### A Minimal Reconciliation Loop

**Example** (illustrative pseudocode in Python; a production agent needs persistence, retries, authentication, and thorough error handling)

```python
import time

def reconcile_once(desired, installed, robot, runtime):
    """desired/installed map app name -> artifact digest."""
    for name, digest in desired.items():
        if installed.get(name) == digest:
            continue
        if not robot.update_window_open():          # idle, docked, battery ok
            return "waiting"
        artifact = runtime.fetch(name, digest)       # resumable download
        if not runtime.verify_signature(artifact):
            return f"rejected:{name}"
        previous = installed.get(name)
        runtime.stage_and_start(name, artifact)
        if runtime.health_check(name, timeout_s=120):
            runtime.commit(name, digest)
            installed[name] = digest
        else:
            runtime.rollback(name, previous)
            return f"rolled-back:{name}"
    return "converged"

def run(agent):
    while True:
        desired = agent.backend.get_desired_state()
        result = reconcile_once(desired, agent.installed, agent.robot, agent.runtime)
        agent.backend.report(agent.installed, result)
        time.sleep(60)
```

#### Staged Rollouts

A **release ring** structure limits the blast radius of a bad release.

| Ring | Population | Gate to proceed |
| --- | --- | --- |
| 0 | Simulation and HIL rigs | Automated test suites pass |
| 1 | Internal lab robots | Soak test period with no regressions |
| 2 | Canary (small share of production) | Health metrics within thresholds for a defined time |
| 3 | Larger share of the fleet | Same metrics, plus support-ticket review |
| 4 | Entire fleet | Complete |

Canary size can be reasoned about statistically. If a defect affects a fraction $f$ of robots independently, the probability that a canary group of $n$ robots shows at least one failure is

$$P(\text{detect}) = 1 - (1 - f)^{n}$$

**Example**

For $f = 0.02$ (2% of robots affected): with $n = 50$, $P = 1 - 0.98^{50} \approx 0.64$. With $n = 150$, $P = 1 - 0.98^{150} \approx 0.95$. A small canary can miss rare defects, and the formula assumes independent failures, which real fleets violate (a site-specific condition may affect only some robots). Choose canary robots to cover hardware variants, sites, and workload types, not only to reach a size.

Automatic halt conditions should be defined in advance, for example "halt the rollout if the crash-loop rate in the canary ring exceeds a threshold, or if any safety-relevant fault event is reported".

### Supply Chain Integrity

| Control | Purpose |
| --- | --- |
| **Signed artifacts** (for example Sigstore Cosign or Notation for images; GPG or repository signing for debs; store signing for snaps) | Prove an artifact came from your pipeline |
| **SBOM** (SPDX or CycloneDX) per release | Know what is inside each artifact when a vulnerability is announced |
| **Provenance attestations** (for example SLSA provenance, in-toto) | Record how, where, and from what source an artifact was built |
| **Update metadata signing and key separation** (The Update Framework, TUF; Uptane, a TUF-derived design from automotive) | Limit the damage from a compromised server or key; defend against rollback, freeze, and mix-and-match attacks |
| **Verified boot** (secure boot, measured boot with a TPM) | Ensure the host OS and bootloader are trusted before applications run |
| **Per-device identity** (X.509 certificates or TPM-resident keys) | Authenticate each robot individually and revoke one without affecting the rest |
| **Vulnerability scanning and scheduled rebuilds** | Patch known flaws in base images and dependencies |
| **Reproducible builds** | Allow independent confirmation that a binary matches its source |

Scope, tooling, and compliance mapping vary by project and by region, so involve security and compliance staff in selecting controls.

At the robot, enforce the policy: verify signatures at install time, run applications with least privilege (non-root, dropped capabilities, confinement or narrowly scoped device access), and secure ROS 2 communication where required (SROS2 enables DDS-Security with per-node identities and permissions).

### Provisioning and Fleet Identity

1. **Factory provisioning.** Flash the base image, generate or inject the per-device identity (preferably in a TPM or secure element so the private key never leaves hardware), and record the device in the fleet inventory with its hardware revision and capability set.
2. **Enrollment.** On first boot the robot authenticates to the backend using its identity (or a one-time claim token), receives its initial desired state, and installs it.
3. **Variants.** The hardware revision and detected peripherals determine the capability set that the backend uses for matching. Where possible, discover capabilities at boot (probe the bus) and report them, so the inventory cannot silently drift from the physical robot.
4. **Decommissioning and replacement.** Revoke credentials, wipe persistent secrets, and archive calibration and logs.

### Fleet Management Platforms

Several categories of tooling implement some or all of the above. The list gives examples and is not an endorsement. Capabilities and pricing change, so verify current features.

| Category | Examples | Notes |
| --- | --- | --- |
| **Kubernetes-based** (K3s, KubeEdge, GitOps controllers) | K3s with Flux or Argo CD | Reuses the cloud-native toolchain; robots pull desired state |
| **Device-fleet platforms** | balena, Mender, Memfault-style device platforms, Ubuntu Core with a brand store | Provide device agents, OS images, and release management |
| **Cloud IoT edge runtimes** | AWS IoT Greengrass components and similar vendor runtimes | Integrated with a specific cloud provider's services |
| **Robot-specific fleet and data platforms** | Commercial robotics cloud products | Often add teleoperation, data capture, and analytics |
| **In-house agents** | Custom reconcile loops | Maximum control and maximum maintenance burden |

### Build and Test Pipeline

```mermaid
flowchart LR
    A["Commit to main or release branch"] --> B["Build in pinned environment (multi-arch)"]
    B --> C["Unit tests and linters"]
    C --> D["Integration tests: launch_testing, simulation"]
    D --> E["Package: deb, image, snap, data artifacts"]
    E --> F["Scan, generate SBOM, sign, attest"]
    F --> G["Publish to staging channel"]
    G --> H["Hardware-in-the-loop tests"]
    H --> I{"Gates pass?"}
    I -- "No" --> J["Block release and open ticket"]
    I -- "Yes" --> K["Promote same digests through release rings"]
```

| Test layer | Tools and scope |
| --- | --- |
| **Unit** | `gtest`, `pytest`; package-level logic |
| **Integration** | `launch_testing`; nodes interacting over real middleware |
| **Simulation** | Gazebo or other simulators running the packaged artifacts |
| **Skew and upgrade tests** | Install version N-1, upgrade to N, verify data migration; run N and N-1 components together |
| **Hardware-in-the-loop** | Real compute and I/O with simulated or rigged environments |
| **Field canary** | Small production group under monitoring |

The principle **build once, promote the same artifact** matters here: the digest that passed tests is the digest that ships. Rebuilding at each stage invalidates the test evidence.

### Observability and Feedback

| Signal | Purpose | Considerations |
| --- | --- | --- |
| **Installed-version inventory** | Know exactly what runs where | Reported by the agent, not inferred |
| **Health and crash telemetry** | Gate rollouts and detect regressions | Include software version, configuration revision, and hardware variant as dimensions |
| **Logs** | Debugging | Buffer on disk with size limits for offline periods |
| **Recorded data** (rosbag2, commonly with the MCAP storage format) | Reproduce failures in simulation | Trigger-based capture with privacy and bandwidth limits |
| **Update outcomes** | Rollout success rates and rollback reasons | Feed the halt conditions |

### Robotics-Specific Constraints

| Constraint | Practice |
| --- | --- |
| **Intermittent connectivity** | Resumable, delta-friendly downloads; site-local mirrors; agent that tolerates long offline periods |
| **Limited bandwidth and storage** | Layer ordering, compression, retention policy for old versions (keep one rollback target), cleanup of unused images |
| **Safety** | Safe update windows; separation of the safety function from the updatable application stack; re-validation requirements after changes to safety-related software |
| **Heterogeneous hardware** | Multi-architecture builds, capability matching, per-variant tests |
| **Real-time behavior** | Updates do not run heavy I/O or CPU work during missions; real-time containers or processes are pinned and isolated |
| **Long lifetimes** | Plan OS and distribution end-of-life; keep a path to upgrade the base platform |
| **Physical access** | Assume robots can be stolen or tampered with: disk encryption, secure boot, per-device revocable credentials |
| **Regulatory and certification** | Keep records linking each released digest to test evidence and configuration; some standards require change-impact analysis [requirements depend on the product and jurisdiction] |
| **Customer-owned or third-party applications** | Sandboxing, a permissions model, API stability promises, and an approval process |

### Common Pitfalls

1. Building one monolithic image that bundles the OS, applications, models, and configuration, so every small change forces a large, risky update.
2. Deploying by mutable tag (such as `latest`), so identical tags refer to different content on different robots.
3. Shipping per-robot calibration or secrets inside images.
4. No rollback plan, or a rollback that depends on connectivity the robot may not have.
5. Committing an update before the new version proves it is healthy.
6. Updating a robot while it is moving or carrying a load.
7. Ignoring version skew: rolling out a message change that breaks the previous release still running on half the fleet.
8. Relying on `apt upgrade` on production robots without pinned repositories.
9. Using `privileged` containers or unconfined packages to avoid designing device access.
10. Treating the capability model as documentation, so applications are installed on robots that lack the required hardware.
11. Rebuilding artifacts separately for each environment, so what was tested is not what ships.
12. Letting an unsigned or unverified artifact reach the robot because verification happens only in the pipeline.
13. Forgetting the anti-rollback counter interaction when planning emergency rollbacks.
14. Never testing the upgrade path from old versions, only fresh installs.
15. Over-trusting reproducibility claims without actually pinning every input (base images, apt state, language packages, compilers).

### Hands-On Lab

Goal: package one ROS 2 application three ways, deploy it with a small reconciliation agent, and exercise a failed update and rollback.

1. **Create the application.** Make a colcon workspace with a package containing a publisher node, a parameter YAML file, and a launch file. Write the `package.xml` with accurate dependencies.
2. **Pin the build.** Add a `.repos` file for any external source, and run the build twice on a clean machine to confirm the result is the same.
3. **Package as a deb.** Run bloom for your ROS distribution, build the `.deb`, install it in a clean VM or container, and launch the node. Remove it and confirm what remains.
4. **Package as a container.** Write the multi-stage Dockerfile from this chapter, build a multi-architecture image if you have an arm64 target (or at least `linux/amd64`), push it to a local registry, and record the digest.
5. **Optionally package as a snap.** Write a `snapcraft.yaml` using the ROS 2 extension. Observe which interfaces the confined application needs, and connect them.
6. **Write a manifest.** Create a RobotApplication manifest (as above) for the application, with required capabilities, a digest reference, a health definition, and a config schema. Validate a sample configuration file against the schema.
7. **Build the agent.** Implement the reconcile loop: read a desired-state file, compare it with installed state, pull the image by digest, run it, perform a health check (for example, confirm that a topic publishes within a deadline), and commit or roll back.
8. **Exercise failure.** Publish a version 2 image that fails its health check (for example, it exits immediately). Confirm that the agent rolls back to version 1 and reports the failure. Then interrupt the agent during a download and confirm it resumes.
9. **Measure update size.** Rebuild with a one-line source change and compare the transferred bytes against the full image size. Reorder the Dockerfile layers and repeat.
10. **Test version skew.** Add a field to a custom message in version 2. Run a version 1 subscriber against a version 2 publisher (and the reverse) and record what happens, then adopt a compatible change pattern.
11. **Add verification.** Sign the image by digest, and extend the agent to refuse an unsigned or mismatched artifact.

**Conclusion**

A software-defined robot is the product of disciplined engineering: hardware abstraction that decouples applications from devices, a capability model that decides what can run where, and packaging that turns source into versioned, signed, reproducible artifacts. Different layers need different tools. Firmware and host OS updates are image-based and bootloader-driven, applications are delivered as containers, snaps, or packages, and data and configuration follow their own lifecycles. The delivery system matters as much as the code: pull-based agents, safe update windows, health-gated commits, automatic rollback, staged rings, and tolerance for version skew are what keep a fleet that changes constantly from becoming a fleet that fails constantly. Treat each released digest, with its SBOM, signature, test evidence, and configuration, as the unit of trust from the CI pipeline to the robot in the field.

**Related Topics**

- ROS 2 `ros2_control`, lifecycle nodes, and component composition in depth
- Bloom, rosdep, and ROS build farm workflows
- Snapcraft, Ubuntu Core, and brand stores
- Yocto layers for robotics (`meta-ros`) and SBOM generation
- Nix and reproducible robotics development environments
- RAUC, Mender, SWUpdate, and OSTree for A/B updates
- MCUboot and secure firmware update for microcontrollers
- TUF and Uptane update security models
- Sigstore, SLSA, and in-toto for artifact provenance
- SROS2 and DDS-Security for communication hardening
- Node feature discovery and capability-based scheduling
- GitOps and progressive delivery for robot fleets
- Digital twins and simulation-based release validation
- Safety standards and change management for updatable robots