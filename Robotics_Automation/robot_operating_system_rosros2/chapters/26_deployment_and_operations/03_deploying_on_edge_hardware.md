## Deploying on Edge Hardware


### Overview

Deploying ROS 2 systems on edge hardware means running the full robotic software stack on the physical compute platform embedded in the robot — commonly single-board computers (SBCs) like NVIDIA Jetson, Raspberry Pi, or industrial-grade compute modules — rather than a development workstation. Edge deployment introduces constraints not present in desktop development: limited compute/thermal headroom, fixed storage, field-update requirements, and the need for the system to boot and run reliably without a developer present. This item covers the practical concerns of getting a ROS 2 workspace running reliably on such hardware in production.

### Common Edge Hardware Classes for ROS 2

| Platform Class | Examples | Typical Use Case |
| --- | --- | --- |
| ARM SBCs (CPU-only) | Raspberry Pi 4/5, Rockchip-based boards | Lightweight sensor processing, low-compute control |
| ARM SBCs with GPU/accelerator | NVIDIA Jetson (Orin, Xavier, Nano) | Perception, GPU-accelerated inference (CUDA/TensorRT) |
| x86_64 embedded compute | Intel NUC-class, industrial PCs | Compute-heavy stacks needing x86 software compatibility |
| Microcontrollers | STM32, ESP32 | Not full ROS 2 hosts; addressed via micro-ROS instead |

The choice of platform strongly influences the deployment path: Jetson-class devices typically run a full Linux ROS 2 install with GPU acceleration, while microcontroller-class devices fall outside this item's scope and are addressed by the micro-ROS approach.

### Base OS and Image Considerations

- **OS choice**: Most SBC deployments use a Debian/Ubuntu-derivative Linux distribution matching what upstream ROS 2 targets (Ubuntu 22.04/24.04 for recent distributions), though vendor-specific images (NVIDIA JetPack/L4T for Jetson) layer their own base image with GPU driver integration.
- **Minimal vs. full images**: Production edge images typically strip unnecessary packages (desktop environments, unused locales, development tools) to reduce boot time, storage footprint, and attack surface.
- **Golden image / immutable deployment**: A common pattern builds a single validated disk image (via tools like `packer`, custom `dd`-flashable images, or container-based deployment) that is flashed identically to every unit, rather than configuring each device individually — improving fleet consistency and simplifying rollback.

### Deployment Approaches

```mermaid
flowchart TD
    A[Deployment Strategy] --> B[Native Install]
    A --> C[Containerized Deployment]
    A --> D[Immutable Image Flashing]
    B --> E[Simple, but environment drift risk]
    C --> F[Reproducible, requires container runtime overhead]
    D --> G[Highest consistency, more complex update process]
```

- **Native install**: ROS 2 and the application workspace installed directly on the device's OS via `apt`/`rosdep`/`colcon build`. Simple to set up but prone to configuration drift across a fleet over time as devices are updated inconsistently.
- **Containerized deployment**: The application ships as a Docker (or Podman) image, providing the reproducibility benefits described under container-based ROS 2 deployment, at the cost of container runtime overhead and additional GPU passthrough configuration on accelerator-equipped boards.
- **Immutable image flashing**: The entire OS + application stack is baked into a disk image flashed to the device's storage, offering the strongest consistency guarantees and straightforward "reflash to known-good" recovery, at the cost of larger update payloads and less granular incremental updates.

### Startup and Process Management

Production edge deployments need the ROS 2 stack to start automatically on boot and recover from crashes without manual intervention — a requirement absent from typical interactive development sessions.

- **systemd services**: The most common approach on Linux-based SBCs; a unit file launches the ROS 2 launch file or entrypoint script on boot and can be configured to restart on failure.

```ini
[Unit]
Description=ROS 2 Robot Application
After=network.target

[Service]
Type=simple
ExecStart=/opt/robot/entrypoint.sh
Restart=on-failure
RestartSec=5
User=robot

[Install]
WantedBy=multi-user.target
```

- **Container orchestration on-device**: `docker compose` with `restart: unless-stopped` policies, or lightweight orchestrators for edge fleets, provide similar automatic-restart semantics for containerized deployments.
- **Watchdog processes**: Beyond simple process restart, some deployments add a supervisory watchdog that monitors ROS 2 node health (via heartbeat topics or `ros2 node list` checks) and triggers a full device reboot if the software stack becomes unresponsive at a level process restart alone cannot fix.

### Resource Management on Edge Devices

- **Thermal throttling**: SBCs, especially GPU-equipped boards under sustained inference load, can thermally throttle CPU/GPU clocks, degrading real-time performance; passive or active cooling (heatsinks, fans) should be validated under realistic sustained workloads, not just short benchmark runs.
- **Power modes**: Platforms like NVIDIA Jetson expose multiple power/performance profiles (e.g., `nvpmodel` modes trading peak clock speed for power draw); selecting the appropriate mode is a deployment-time decision balancing performance needs against power/thermal budget.
- **Storage wear**: Repeated writes to eMMC/SD storage (logs, rosbag recordings) can degrade flash storage lifespan over time in long-running deployments; mitigations include writing high-volume logs to external/removable storage, using tmpfs for ephemeral data, and periodic log rotation.
- **Swap configuration**: Memory-constrained SBCs sometimes rely on swap to avoid OOM (out-of-memory) kills during peak load, though excessive swap use degrades real-time responsiveness and should be treated as a safety margin rather than a primary memory strategy.

### GPU-Accelerated Deployment (Jetson-class)

For boards with GPU acceleration used for perception or inference:

- Applications built against CUDA/TensorRT must match the exact driver and library versions provided by the device's flashed JetPack/L4T version; version mismatches are a common source of runtime failures after container or workspace migration.
- Container deployments on Jetson typically use NVIDIA's `l4t-base` or `l4t-jetpack` container images as the base layer to ensure driver/library compatibility, paired with the NVIDIA Container Runtime for GPU passthrough.
- [Unverified: specific JetPack/L4T version compatibility windows change over time with new hardware and software releases; consult NVIDIA's current documentation for the target Jetson model before finalizing a deployment image.]

### Remote Access and Field Debugging

- **SSH access**: Standard for headless debugging; production images should have SSH properly secured (key-based auth, disabled password login) rather than left with default/development credentials.
- **Remote log aggregation**: Since field devices are not typically attached to a developer's terminal, forwarding logs (`ros2 bag`, application logs, `journalctl` output) to a central collection point aids post-incident diagnosis without requiring physical device access.
- **Over-the-air (OTA) updates**: Mechanisms like `balena`, Mender, or custom rsync/container-pull-based update scripts allow fleet-wide software updates without physically accessing each unit — a near-necessity for any fleet beyond a handful of devices.

### Fleet Considerations

```mermaid
flowchart LR
    A[Central Deployment Server] -->|OTA Update Push| B[Edge Device 1]
    A -->|OTA Update Push| C[Edge Device 2]
    A -->|OTA Update Push| D[Edge Device N]
    B --> E[Log/Telemetry Upload]
    C --> E
    D --> E
    E --> A
```

- **Staged rollouts**: Pushing updates to a small subset of the fleet before full deployment reduces the blast radius of a faulty update.
- **Version pinning and rollback**: Maintaining the ability to revert a device to its previous known-good image/container version is critical when field updates cannot be immediately validated in the same way lab testing allows.
- **Configuration management**: Device-specific parameters (calibration values, unique IDs, network settings) should be separated from the shared application image/container, typically via a per-device configuration file or parameter store, so the same base image can serve an entire fleet.

### Common Pitfalls

- Deploying a development-configured image (with debug logging, open SSH, unnecessary GUI tools) directly to field hardware without a production hardening pass.
- Assuming lab-validated thermal/performance behavior transfers directly to field deployment enclosures, which often have different airflow and ambient temperature conditions than a benchtop test setup.
- No automatic restart/watchdog mechanism, leaving a crashed process unrecovered until manual intervention — a significant reliability gap for unattended field devices.
- Baking device-specific configuration (calibration, network credentials) into a shared image intended for fleet-wide reuse, complicating both updates and troubleshooting.
- Underestimating flash storage wear from continuous rosbag/log writes over a multi-month deployment lifetime.

**Related Topics**

- Docker Containerization for ROS2
- Cross Compilation for Embedded Targets
- systemd Service Management for Robotics Applications
- Over-the-Air Update Strategies for Robot Fleets
- GPU-Accelerated Inference on NVIDIA Jetson
- Remote Monitoring and Log Aggregation for Field Robots
- Power and Thermal Management for Embedded Compute