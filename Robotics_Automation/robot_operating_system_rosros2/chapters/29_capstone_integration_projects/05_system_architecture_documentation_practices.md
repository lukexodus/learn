## System Architecture Documentation Practices


### Overview

System architecture documentation for a ROS 2 robotics project captures the design decisions, node/topic structure, data flow, and operational procedures needed for a system to be understood, maintained, and extended by people other than its original authors — including, in a capstone context, evaluators, teammates, or future contributors. Robotics systems present specific documentation challenges beyond typical software projects: physical hardware dependencies, real-time/timing constraints, multi-node distributed architecture, and safety-relevant behavior all need clear, discoverable documentation rather than being left implicit in code.

### Why Documentation Matters More for Robotics Systems

- **Distributed, multi-node architecture**: A ROS 2 system's behavior emerges from many independently-running nodes communicating over topics/services/actions; understanding the system requires understanding this graph structure, which is not obvious from reading any single node's source code in isolation.
- **Hardware dependencies**: Unlike pure software systems, robotics documentation must capture physical setup (sensor mounting, calibration procedures, wiring) that has no direct code representation but is essential for reproducing the system's operation.
- **Safety-relevant behavior**: Failure modes, safety interlocks, and emergency procedures need explicit documentation, since undocumented safety behavior is a genuine operational risk, not merely an inconvenience.
- **Onboarding and evaluation**: In a capstone or team context, documentation quality directly affects how effectively others (teammates, evaluators, future maintainers) can understand, run, and extend the system without requiring the original author's direct involvement.

### Core Documentation Artifacts

```mermaid
flowchart TD
    A[System Architecture Documentation] --> B[Node/Topic Graph Diagram]
    A --> C[README / Setup Guide]
    A --> D[Package-Level API Documentation]
    A --> E[Launch Configuration Reference]
    A --> F[Hardware Setup Documentation]
    A --> G[Operational Runbook]
    A --> H[Design Decision Records]
```

- **Node/topic graph diagram**: A visual representation of the system's ROS 2 graph — nodes, the topics/services/actions connecting them, and key message types — giving readers a structural overview before diving into individual package details.
- **README/setup guide**: Step-by-step instructions to build, configure, and run the system from a clean environment, ideally validated by someone other than the original author actually following it.
- **Package-level documentation**: Per-package README or docstring-level documentation covering each package's purpose, key nodes, parameters, and topics — following ROS 2 community conventions (each package typically includes its own README).
- **Launch configuration reference**: Documentation of launch file arguments, default values, and common launch configurations (simulation vs. hardware, single-robot vs. fleet), particularly important given how much of a ROS 2 system's runtime behavior is determined by launch-time configuration rather than code.
- **Hardware setup documentation**: Physical assembly, sensor mounting/calibration procedures, wiring diagrams, and required hardware revisions — content with no natural home in code but essential for reproducing the physical system.
- **Operational runbook**: Startup/shutdown procedures, common troubleshooting steps, and emergency stop procedures — particularly relevant for any system involving physical actuation.
- **Design decision records**: Brief records of significant architecture choices and their rationale (why this planner over an alternative, why this QoS profile), valuable for future maintainers who would otherwise have to reverse-engineer the reasoning from code alone.

### Documenting the Node/Topic Graph

A system architecture diagram, whether generated via `rqt_graph` or hand-drawn, should convey the high-level data flow without necessarily including every internal topic:

```mermaid
flowchart TD
    A[Sensor Drivers] -->|/camera/image_raw, /scan| B[Perception Nodes]
    A -->|/imu/data| C[Localization]
    B -->|/detections| D[Costmap Layers]
    C -->|/odom| E[Nav2 Stack]
    D --> E
    E -->|/cmd_vel| F[Control / ros2_control]
    G[Mission Layer / BT] -->|Nav2 Actions| E
    F --> H[Hardware]
```

- **Abstraction level matters**: A useful architecture diagram groups related nodes and highlights the significant data flows, rather than reproducing every topic `rqt_graph` would show — full auto-generated graphs are valuable as a live debugging tool but often too dense for onboarding documentation.
- **Include message types on key interfaces**: Documenting the message type alongside each major topic/action in the diagram (or in accompanying text) helps readers understand the data contract between subsystems without needing to grep through `.msg` files.
- **Keep diagrams current**: An architecture diagram that has drifted from the actual system (nodes renamed, topics restructured) actively misleads readers; treating the diagram as something updated alongside significant architecture changes, not only at project completion, avoids this.

### README and Setup Guide Conventions

A ROS 2 project README, following common community and package conventions, typically includes:

```markdown
## Prerequisites
- ROS 2 Jazzy
- Ubuntu 24.04
- Dependencies: `rosdep install --from-paths src --ignore-src -r -y`

## Build
```bash
colcon build --symlink-install
source install/setup.bash
```

## Run (Simulation)
```bash
ros2 launch my_robot_bringup simulation.launch.py
```

## Run (Hardware)
```bash
ros2 launch my_robot_bringup hardware.launch.py
```

## Architecture Overview
[Link to architecture diagram/document]

## Troubleshooting
[Common issues and resolutions]
```

Setup instructions should be validated by actually following them on a clean environment rather than assumed correct from memory, since undocumented implicit dependencies (a manually-installed package, an environment variable set once and forgotten) are a common source of "works on my machine" onboarding failures.

### Package-Level Documentation

Each ROS 2 package benefits from documentation covering its specific role within the larger system:

```markdown
# my_package

## Purpose
Handles obstacle detection from LiDAR and publishes costmap-compatible obstacle data.

## Nodes
- `obstacle_detector`: Subscribes to `/scan`, publishes `/detected_obstacles`

## Parameters
| Parameter | Type | Default | Description |
|---|---|---|---|
| `detection_range` | double | 5.0 | Maximum detection range in meters |
| `min_cluster_size` | int | 3 | Minimum points to register an obstacle cluster |

## Topics
| Topic | Type | Direction | Description |
|---|---|---|---|
| `/scan` | sensor_msgs/msg/LaserScan | Subscribed | Raw LiDAR data |
| `/detected_obstacles` | visualization_msgs/msg/MarkerArray | Published | Detected obstacle markers |
```

Documenting parameters and topics in a structured table format (as above) is generally more useful for quick reference than prose description alone, particularly for readers trying to understand or reconfigure a specific node's behavior without reading its full source.

### Documenting Design Decisions

Brief design decision records capture the "why" behind significant architecture choices that would otherwise require reverse-engineering from code or, worse, be lost entirely as team members change:

```markdown
## Decision: BEST_EFFORT QoS for LiDAR Topic

**Context**: LiDAR data is published at 10Hz; occasional message loss is
acceptable given the next scan arrives shortly after.

**Decision**: Use BEST_EFFORT reliability with KEEP_LAST depth=1 for the
/scan topic.

**Rationale**: RELIABLE QoS introduced observable latency spikes under
network load during testing; since stale scans are not useful for
real-time obstacle avoidance, dropping occasional messages is preferable
to queuing and delivering stale ones.

**Alternatives considered**: RELIABLE with KEEP_LAST depth=5 — rejected
due to increased worst-case latency without a corresponding benefit for
this use case.
```

This kind of record is lightweight to produce at decision time but disproportionately valuable later, particularly for capstone projects handed off to evaluators or subsequent teams who were not present for the original discussion.

### Hardware and Operational Documentation

- **Wiring and sensor mounting**: Photos or diagrams of physical sensor placement, wiring connections, and any calibration fixtures used, since this information has no natural representation in source code but is essential for anyone reproducing or repairing the physical system.
- **Calibration procedures**: Step-by-step instructions for any required calibration (camera intrinsics, LiDAR-to-base transform, IMU bias calibration), including expected tools/commands (`camera_calibration` package usage, static transform publisher configuration).
- **Startup/shutdown and emergency procedures**: Clear, prominent documentation of how to safely start, stop, and emergency-stop the system — particularly important for any project involving physical actuation where an unclear shutdown procedure carries real safety or equipment-damage risk.

### Tooling for Architecture Documentation

- **`rqt_graph`**: Generates a live, auto-updating visualization of the currently running ROS 2 node/topic graph — valuable as a debugging and verification tool, and as a starting point for hand-refining a cleaner onboarding diagram, though generally too detailed to use unedited as final documentation.
- **Mermaid diagrams in Markdown**: Text-based diagram definitions (as used throughout this reference material) that render in most modern documentation platforms (GitHub, GitLab, many wikis), offering version-controllable diagrams that stay alongside code rather than living as external image files that easily go stale.
- **Sphinx/`rosdoc2`**: For more extensive API-level documentation (particularly C++ packages), ROS 2's documentation tooling can generate structured API references from code comments, appropriate for larger or longer-lived projects beyond what a capstone-scale README typically requires.

### Common Pitfalls

- Writing setup documentation once at the start of a project and never validating it against a clean environment as the project evolves, resulting in instructions that no longer actually work by project completion.
- Documenting only the "happy path" architecture without any coverage of failure modes, safety behavior, or troubleshooting — leaving readers unable to diagnose or safely operate the system when something goes wrong.
- Over-relying on auto-generated diagrams (`rqt_graph` output) as final documentation without curation, producing visually overwhelming diagrams that convey less useful structural understanding than a deliberately simplified hand-refined version.
- Treating documentation as a final deliverable written only at project completion rather than incrementally alongside development, leading to rushed, lower-quality documentation and design decisions that were never recorded because they happened too early to "count" as documentation-worthy at the time.
- Omitting parameter and topic reference tables in favor of prose-only descriptions, making it harder for readers to quickly locate the specific configuration surface they need without reading an entire document.

**Related Topics**

- Designing an Autonomous Mobile Robot
- CI/CD Pipelines for Robotics Software
- Fleet Monitoring and Remote Operations
- QoS Policies in ROS 2
- ROS1 to ROS2 Migration Strategies
- `launch_testing` and Integration Testing Patterns
- Docker Containerization for ROS2