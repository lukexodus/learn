## Docker Containerization for ROS2


### Overview

Docker containerization packages ROS 2 applications along with their dependencies (system libraries, ROS distribution, third-party packages) into a portable, reproducible image. This addresses common ROS 2 deployment problems: dependency conflicts between projects, "works on my machine" inconsistencies, and difficulty reproducing exact build environments across development, CI, and production robot hardware. Containerization is widely used across the ROS 2 ecosystem, from official OSRF-provided images to project-specific Dockerfiles.

### Why Containerize ROS 2

- **Dependency isolation**: Different ROS 2 packages or projects may require conflicting versions of system libraries (e.g., OpenCV, PCL) or even different ROS 2 distributions on the same host.
- **Reproducibility**: A Dockerfile plus a pinned base image produces a deterministic build environment, reducing "it built on my machine" failures in CI and across team members' machines.
- **Deployment consistency**: The same image validated in simulation/CI can be deployed to physical robot hardware (assuming compatible CPU architecture), reducing drift between test and production environments.
- **Multi-version coexistence**: Running nodes from different ROS 2 distributions (e.g., a legacy Humble-based subsystem alongside a Jazzy-based one) on the same physical host is straightforward with separate containers, which would otherwise require complex environment management.

### Official Base Images

OSRF publishes official ROS 2 Docker images on Docker Hub, tagged by distribution and variant:

```bash
docker pull ros:jazzy-ros-base
docker pull ros:jazzy-desktop
docker pull ros:jazzy-ros-core
```

- `ros-core`: Minimal install (communication libraries only, no CLI tools).
- `ros-base`: Adds common build/CLI tooling (`colcon`, `ament`, standard client libraries) without GUI-dependent packages.
- `desktop`: Full install including RViz, rqt, and other GUI tools — larger image, generally unsuitable for headless robot deployment but useful for development containers.

### Basic Dockerfile Structure

```dockerfile
FROM ros:jazzy-ros-base

# Install additional system dependencies
RUN apt-get update && apt-get install -y \
    ros-jazzy-nav2-bringup \
    python3-colcon-common-extensions \
    && rm -rf /var/lib/apt/lists/*

# Create workspace
WORKDIR /ros2_ws
COPY src/ src/

# Install package dependencies via rosdep
RUN apt-get update && rosdep install --from-paths src --ignore-src -r -y \
    && rm -rf /var/lib/apt/lists/*

# Build the workspace
RUN . /opt/ros/jazzy/setup.sh && \
    colcon build --symlink-install

# Source workspace on container start
RUN echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc && \
    echo "source /ros2_ws/install/setup.bash" >> ~/.bashrc

ENTRYPOINT ["/ros2_ws/entrypoint.sh"]
CMD ["ros2", "launch", "my_package", "my_launch.py"]
```

An accompanying `entrypoint.sh` typically sources the ROS 2 environment before executing the container's main command:

```bash
#!/bin/bash
set -e
source /opt/ros/jazzy/setup.bash
source /ros2_ws/install/setup.bash
exec "$@"
```

### Networking: DDS Across Container Boundaries

DDS discovery relies on multicast UDP by default, which does not traverse Docker's default bridge network cleanly without additional configuration. Common approaches:

- **Host networking** (`--network host`): Simplest option for single-host deployments; the container shares the host's network namespace, so DDS multicast discovery works exactly as it would outside a container. Not usable for multi-host container orchestration without care, and not available on Docker Desktop for macOS/Windows in the same way as native Linux.
- **`ROS_DISCOVERY_SERVER`**: Replaces default peer-to-peer multicast discovery with a centralized discovery server, avoiding the multicast traversal problem entirely — well suited to container/orchestrator environments (Kubernetes, Docker Compose across hosts) where multicast is often blocked or unsupported.
- **Explicit port mapping with unicast DDS configuration**: Possible but generally more complex to configure correctly than the two options above, since DDS negotiates a range of ports dynamically during discovery.

```mermaid
flowchart TD
    A[Multiple ROS 2 Containers] --> B{Network Mode}
    B -->|host networking| C[Native multicast discovery<br/>works as on bare metal]
    B -->|bridge networking| D[Multicast blocked by default]
    D --> E[Use ROS_DISCOVERY_SERVER<br/>or custom DDS unicast config]
```

### Docker Compose for Multi-Node Systems

Docker Compose orchestrates multiple ROS 2 containers (e.g., a perception node, a planning node, and a simulation environment) as a single deployable unit:

```yaml
services:
  perception:
    build: ./perception
    network_mode: host
    environment:
      - ROS_DOMAIN_ID=5
    volumes:
      - ./data:/data

  planner:
    build: ./planner
    network_mode: host
    environment:
      - ROS_DOMAIN_ID=5
    depends_on:
      - perception
```

Using a consistent `ROS_DOMAIN_ID` across services ensures they participate in the same DDS domain and can discover each other.

### GUI Tools in Containers (RViz, rqt)

Running GUI applications (RViz2, rqt) from within a container onto the host's display requires X11 forwarding:

```bash
xhost +local:docker
docker run -it --rm \
    --network host \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    ros:jazzy-desktop \
    rviz2
```

[Unverified: exact X11/display forwarding steps vary by host OS — Linux, macOS via XQuartz, and Windows via WSL2 each require different configuration, and this snippet assumes a Linux host.]

### GPU Access for Simulation and Perception

Containers running Gazebo, Isaac Sim, or GPU-accelerated perception (CUDA-based inference) require explicit GPU passthrough:

```bash
docker run --gpus all \
    --network host \
    -e NVIDIA_VISIBLE_DEVICES=all \
    -e NVIDIA_DRIVER_CAPABILITIES=all \
    my_gpu_ros_image
```

This requires the NVIDIA Container Toolkit installed on the host and a compatible driver; without it, `--gpus all` fails or the container falls back to CPU-only rendering/compute.

### Multi-Stage Builds for Smaller Images

Separating build-time dependencies (compilers, build tools) from runtime dependencies reduces final image size and attack surface:

```dockerfile
FROM ros:jazzy-ros-base AS builder
WORKDIR /ros2_ws
COPY src/ src/
RUN apt-get update && rosdep install --from-paths src --ignore-src -r -y
RUN . /opt/ros/jazzy/setup.sh && colcon build

FROM ros:jazzy-ros-core AS runtime
COPY --from=builder /ros2_ws/install /ros2_ws/install
COPY --from=builder /opt/ros/jazzy /opt/ros/jazzy
ENTRYPOINT ["/ros2_ws/entrypoint.sh"]
```

### Volume Mounts for Development Workflows

During active development, bind-mounting the workspace source directory avoids rebuilding the image on every code change:

```bash
docker run -it --rm \
    --network host \
    -v $(pwd)/src:/ros2_ws/src \
    ros:jazzy-ros-base \
    bash
```

Combined with `colcon build --symlink-install`, edits to Python files can take effect without a rebuild, while C++ changes still require recompilation inside the running container.

### Cross-Platform and Multi-Architecture Builds

Robots frequently run on ARM-based single-board computers (e.g., NVIDIA Jetson, Raspberry Pi) while development happens on x86_64 workstations. `docker buildx` supports building multi-architecture images:

```bash
docker buildx build --platform linux/amd64,linux/arm64 \
    -t myorg/ros2_app:latest --push .
```

### Common Pitfalls

- Using default bridge networking without `ROS_DISCOVERY_SERVER` or host networking, resulting in nodes that build successfully but never discover each other.
- Baking large, unnecessary `desktop`-variant images into production robot deployments, inflating image size and startup time unnecessarily.
- Forgetting to source both the underlying ROS 2 installation (`/opt/ros/<distro>/setup.bash`) and the workspace overlay (`install/setup.bash`) in the entrypoint, causing "package not found" errors despite a successful build.
- Running containers as root without consideration, which can complicate file permissions on bind-mounted volumes and is generally discouraged for production images.
- Mismatched `ROS_DOMAIN_ID` values across containers intended to communicate, silently isolating them into separate DDS domains.

**Related Topics**

- ROS_DISCOVERY_SERVER and Multi-Host Discovery
- Multi-Stage Docker Builds and Image Optimization
- Kubernetes Orchestration for ROS 2 Fleets
- GPU-Accelerated Simulation in Containers (Gazebo, Isaac Sim)
- CI/CD Pipelines for ROS 2 Packages
- `rosdep` Dependency Management
- Cross-Compilation for ARM-Based Robot Hardware