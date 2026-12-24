## Docker Compose for Multi Service Robot Stacks


### Overview

A robot's software stack is a set of cooperating processes: hardware drivers, perception, localization, planning, control, visualization bridges, data recorders, telemetry uplinks, and supporting services such as an MQTT broker or database. **Docker Compose** describes that set as one declarative project: which containers run, how they connect, what hardware and storage they receive, and in what order they start.

Terms used throughout:

- An **image** is the read-only filesystem template for a container.
- A **container** is an isolated process group that shares the host kernel.
- A Compose **service** is the definition of how to run containers from an image.
- A Compose **project** is a named collection of services, networks, volumes, configs, and secrets managed together.

Compose targets a **single Docker host**: one robot computer, a simulation workstation, or a CI runner. Examples here use ROS 2 Humble, but the patterns apply to other ROS 2 distributions and non-ROS stacks.

**Key Points**

- Compose implements the open **Compose Specification**. The current CLI is the `docker compose` plugin (v2). The older standalone `docker-compose` (v1) is end-of-life. The top-level `version:` key is obsolete.
- Compose is **declarative and convergent**: `docker compose up -d` creates, recreates, or leaves alone each container so that reality matches the file.
- Compose is **not a scheduler**. It does not place workloads across machines, and its update model is "recreate changed services", not a managed rolling update.
- Docker marks a container **unhealthy** but does not restart it. Self-healing needs the application to exit on fault (so the restart policy fires), a watchdog, or an orchestrator.
- Compose manages **containers**. ROS 2 launch files still manage the **node graph inside a container**. The two are complementary.
- Hardware access (devices, GPU), networking mode (host vs bridge), and IPC sharing are the robotics-specific decisions that most affect whether a Compose stack works.
- Compose and Docker Engine behavior varies by version. Run `docker compose version` and validate with `docker compose config` on the target machine.

### Where Compose Fits

| Tool | Scope | Strengths | Limits |
| --- | --- | --- | --- |
| Docker Compose | One host | Simple, declarative, same file for dev, sim, CI, and robot | No multi-node scheduling, no managed rollouts |
| ROS 2 launch files | Processes inside a container | Node parameters, composition, lifecycle events | No container isolation or resource limits |
| systemd units | One host | Boot integration, watchdogs, ordering | Per-service units are verbose, and there is no built-in container networking model |
| Kubernetes / k3s | Cluster or fleet | Scheduling, rolling updates, device plugins, admission control | Higher resource footprint and operational complexity |
| Podman with a Compose-compatible tool | One host | Daemonless and rootless options | Not every Compose attribute is supported. For example, GPU reservations may need CDI-style `devices` entries instead of `deploy.resources.reservations.devices`. Verify per version. |

A common pattern is Compose on each robot for local orchestration, with a registry plus provisioning tooling (not Compose itself) distributing versions across the fleet.

### Anatomy of a Robot Stack

The topology below is the reference stack built later in this document. Hardware-facing drivers, a GPU perception service, and navigation services share one DDS bus. Non-ROS infrastructure sits on a separate bridge network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 540" width="820" height="540" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="540" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Robot Compose Stack Topology (svg_diagram)</text>
<rect x="20" y="38" width="780" height="490" rx="10" fill="#fafafa" stroke="#555555" stroke-width="2" />
<text x="36" y="58" font-weight="bold" fill="#111111">Robot computer: Docker Engine and Compose project "amr"</text>

<line x1="110" y1="450" x2="110" y2="316" stroke="#616161" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="260" y1="450" x2="260" y2="316" stroke="#616161" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="710" y1="450" x2="710" y2="316" stroke="#616161" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="410" y1="450" x2="410" y2="408" stroke="#616161" stroke-width="1.5" stroke-dasharray="5,4" />

<rect x="40" y="70" width="170" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="125" y="89" text-anchor="middle" font-weight="bold" fill="#111111">Motor controller</text>
<text x="125" y="104" text-anchor="middle" font-size="10" fill="#111111">serial, udev symlink</text>
<rect x="230" y="70" width="170" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="315" y="89" text-anchor="middle" font-weight="bold" fill="#111111">LiDAR</text>
<text x="315" y="104" text-anchor="middle" font-size="10" fill="#111111">Ethernet UDP</text>
<rect x="420" y="70" width="170" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="505" y="89" text-anchor="middle" font-weight="bold" fill="#111111">Camera</text>
<text x="505" y="104" text-anchor="middle" font-size="10" fill="#111111">/dev/video0</text>
<rect x="610" y="70" width="170" height="44" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="695" y="89" text-anchor="middle" font-weight="bold" fill="#111111">GPU</text>
<text x="695" y="104" text-anchor="middle" font-size="10" fill="#111111">NVIDIA runtime</text>
<line x1="125" y1="114" x2="125" y2="146" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="315" y1="114" x2="315" y2="146" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="505" y1="114" x2="505" y2="146" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="695" y1="114" x2="695" y2="146" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />

<rect x="40" y="148" width="170" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="125" y="170" text-anchor="middle" font-weight="bold" fill="#111111">motor-bridge</text>
<text x="125" y="186" text-anchor="middle" font-size="10" fill="#111111">devices + group_add</text>
<rect x="230" y="148" width="170" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="315" y="170" text-anchor="middle" font-weight="bold" fill="#111111">lidar</text>
<text x="315" y="186" text-anchor="middle" font-size="10" fill="#111111">host network</text>
<rect x="420" y="148" width="170" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="505" y="170" text-anchor="middle" font-weight="bold" fill="#111111">camera</text>
<text x="505" y="186" text-anchor="middle" font-size="10" fill="#111111">devices + group_add</text>
<rect x="610" y="148" width="170" height="52" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="695" y="170" text-anchor="middle" font-weight="bold" fill="#111111">perception</text>
<text x="695" y="186" text-anchor="middle" font-size="10" fill="#111111">GPU reservation</text>

<line x1="125" y1="200" x2="125" y2="220" stroke="#5e35b1" stroke-width="2" />
<line x1="315" y1="200" x2="315" y2="220" stroke="#5e35b1" stroke-width="2" />
<line x1="505" y1="200" x2="505" y2="220" stroke="#5e35b1" stroke-width="2" />
<line x1="695" y1="200" x2="695" y2="220" stroke="#5e35b1" stroke-width="2" />
<rect x="40" y="220" width="740" height="24" rx="4" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="410" y="236" text-anchor="middle" font-weight="bold" fill="#111111">ROS 2 DDS bus: network_mode host, ipc host, shared ROS_DOMAIN_ID</text>
<line x1="110" y1="244" x2="110" y2="264" stroke="#5e35b1" stroke-width="2" />
<line x1="260" y1="244" x2="260" y2="264" stroke="#5e35b1" stroke-width="2" />
<line x1="410" y1="244" x2="410" y2="264" stroke="#5e35b1" stroke-width="2" />
<line x1="560" y1="244" x2="560" y2="264" stroke="#5e35b1" stroke-width="2" />
<line x1="710" y1="244" x2="710" y2="264" stroke="#5e35b1" stroke-width="2" />

<rect x="40" y="264" width="140" height="52" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="110" y="286" text-anchor="middle" font-weight="bold" fill="#111111">localization</text>
<text x="110" y="302" text-anchor="middle" font-size="10" fill="#111111">healthcheck gate</text>
<rect x="190" y="264" width="140" height="52" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="260" y="286" text-anchor="middle" font-weight="bold" fill="#111111">navigation</text>
<text x="260" y="302" text-anchor="middle" font-size="10" fill="#111111">config mount</text>
<rect x="340" y="264" width="140" height="52" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="410" y="286" text-anchor="middle" font-weight="bold" fill="#111111">telemetry</text>
<text x="410" y="302" text-anchor="middle" font-size="10" fill="#111111">secret + MQTT client</text>
<rect x="490" y="264" width="140" height="52" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="286" text-anchor="middle" font-weight="bold" fill="#111111">foxglove</text>
<text x="560" y="302" text-anchor="middle" font-size="10" fill="#111111">profile: viz</text>
<rect x="640" y="264" width="140" height="52" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" stroke-dasharray="6,4" />
<text x="710" y="286" text-anchor="middle" font-weight="bold" fill="#111111">recorder</text>
<text x="710" y="302" text-anchor="middle" font-size="10" fill="#111111">profile: record</text>

<line x1="410" y1="316" x2="410" y2="362" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="418" y="334" font-size="10" fill="#111111">localhost:1883</text>
<rect x="300" y="340" width="220" height="84" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="308" y="356" font-size="11" fill="#111111">backend bridge</text>
<rect x="340" y="364" width="140" height="44" rx="6" fill="#ffffff" stroke="#ad1457" stroke-width="2" />
<text x="410" y="383" text-anchor="middle" font-weight="bold" fill="#111111">mqtt</text>
<text x="410" y="398" text-anchor="middle" font-size="10" fill="#111111">eclipse-mosquitto</text>

<rect x="40" y="450" width="140" height="44" rx="6" fill="#f5f5f5" stroke="#616161" stroke-width="2" />
<text x="110" y="469" text-anchor="middle" font-weight="bold" fill="#111111">params</text>
<text x="110" y="484" text-anchor="middle" font-size="10" fill="#111111">named volume</text>
<rect x="190" y="450" width="140" height="44" rx="6" fill="#f5f5f5" stroke="#616161" stroke-width="2" />
<text x="260" y="469" text-anchor="middle" font-weight="bold" fill="#111111">maps</text>
<text x="260" y="484" text-anchor="middle" font-size="10" fill="#111111">named volume</text>
<rect x="340" y="450" width="140" height="44" rx="6" fill="#f5f5f5" stroke="#616161" stroke-width="2" />
<text x="410" y="469" text-anchor="middle" font-weight="bold" fill="#111111">mqtt-data</text>
<text x="410" y="484" text-anchor="middle" font-size="10" fill="#111111">named volume</text>
<rect x="490" y="450" width="140" height="44" rx="6" fill="#f5f5f5" stroke="#616161" stroke-width="2" />
<text x="560" y="469" text-anchor="middle" font-weight="bold" fill="#111111">configs, secrets</text>
<text x="560" y="484" text-anchor="middle" font-size="10" fill="#111111">file-backed</text>
<rect x="640" y="450" width="140" height="44" rx="6" fill="#f5f5f5" stroke="#616161" stroke-width="2" />
<text x="710" y="469" text-anchor="middle" font-weight="bold" fill="#111111">bags</text>
<text x="710" y="484" text-anchor="middle" font-size="10" fill="#111111">host bind mount</text>

<text x="410" y="516" text-anchor="middle" font-size="10" fill="`#111111`">Solid lines: runtime data flow. Dashed lines: storage mounts. Dashed boxes: optional profiles.</text>

</svg>

#### Container Granularity

How finely to split the stack is the first design decision.

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| One container per subsystem (recommended) | Drivers, perception, localization, navigation each get a service | Independent restart, update, and resource limits. Faults are contained. | Messages cross process boundaries, so DDS serialization and transport costs apply |
| One container per ROS node | Maximum granularity | Finest isolation | Many images and startup edges. High overhead on small computers. |
| Single monolithic container | Everything in one image | Simple to start | One failure restarts everything, updates are all-or-nothing, and GPU and device grants are shared |
| Component containers per subsystem | Several nodes loaded into one process | Lower latency through intra-process message passing | Shared fate inside the process |

A **component container** is a ROS 2 process that loads multiple nodes as shared libraries so messages can pass by pointer. This is a common hybrid: one Compose service per subsystem, with composable nodes inside each.

### Compose File Fundamentals

#### File Names, Project Name, and Discovery

- Preferred file name: `compose.yaml`. Also recognized: `compose.yml`, `docker-compose.yaml`, `docker-compose.yml`.
- `compose.override.yaml` next to `compose.yaml` is merged automatically. This is convenient for development but risky on production robots, so deploy with explicit `-f` flags or the `COMPOSE_FILE` variable.
- The **project name** prefixes container, network, and volume names. Precedence: `-p` flag, then `COMPOSE_PROJECT_NAME`, then the top-level `name:` key, then the project directory name. Setting `name:` explicitly keeps names stable across machines.
- Relative paths resolve against the project directory (the directory of the first Compose file, or `--project-directory`).
- Avoid `container_name`. It prevents recreation side-by-side and hard-codes global names.

#### Top-Level Elements

| Element | Purpose | Robotics example |
| --- | --- | --- |
| `name` | Project name | `amr` |
| `services` | Containers to run | Drivers, perception, navigation |
| `networks` | Virtual networks | `backend` bridge for the broker |
| `volumes` | Named volumes | `params`, `maps` |
| `configs` | Read-only config files mounted into containers | Nav2 parameter file |
| `secrets` | Sensitive files mounted under `/run/secrets` | Broker password |
| `include` | Import other Compose files as modules | One file per subsystem |
| `x-*` | Extension fields, ignored by Compose, used with YAML anchors | Shared service defaults |

#### Service Attributes That Matter for Robots

| Group | Attributes | Why it matters |
| --- | --- | --- |
| Image and build | `image`, `build` (`context`, `dockerfile`, `target`, `args`, `platforms`), `platform`, `pull_policy` | Mixed amd64 workstations and arm64 robots (Jetson, Raspberry Pi) |
| Process control | `command`, `entrypoint`, `user`, `working_dir`, `init`, `stop_signal`, `stop_grace_period` | Clean ROS 2 shutdown, signal delivery |
| Hardware | `devices`, `device_cgroup_rules`, `group_add`, `deploy.resources.reservations.devices`, `runtime` | Sensors, actuators, GPUs |
| Namespaces | `network_mode`, `networks`, `ipc`, `pid`, `extra_hosts` | DDS discovery, shared-memory transports |
| Ordering and health | `depends_on`, `healthcheck`, `restart` | Startup gating, crash recovery |
| Resources | `deploy.resources.limits`, `cpus`, `cpuset`, `pids_limit`, `ulimits`, `shm_size` | Isolation of heavy workloads, real-time tuning |
| Security | `cap_drop`, `cap_add`, `security_opt`, `read_only`, `tmpfs`, `privileged` | Least privilege |
| Configuration | `environment`, `env_file`, `configs`, `secrets`, `volumes` | Parameters, credentials, persistence |
| Selection | `profiles` | Real vs simulation vs debug modes |
| Logging | `logging` | Log rotation on small disks |
| Development | `develop.watch` | Live sync and rebuild |

### Reference Stack: A Mobile Robot

This reference stack has hardware drivers (serial motor controller, Ethernet LiDAR, V4L2 camera), a GPU perception service, localization and navigation, optional visualization and recording, and an MQTT telemetry path. Image names such as `amr-drivers` are illustrative, and the ROS packages and launch files they reference are placeholders.

#### Project Layout

```text
amr-stack/
├── compose.yaml              # base stack (real hardware by default)
├── compose.sim.yaml          # simulation additions
├── compose.dev.yaml          # developer conveniences (watch, GUI)
├── .env                      # versions and defaults (committed, no secrets)
├── .env.host                 # generated per machine: GIDs, UID
├── .env.sim                  # simulation variable set
├── config/
│   ├── nav2_params.yaml
│   └── mosquitto.conf
├── secrets/
│   └── mqtt_password.txt     # not committed
├── docker/
│   ├── Dockerfile
│   └── entrypoint.sh
├── scripts/
│   └── gen-env-host.sh
└── src/                      # ROS 2 workspace sources
```

#### Environment Defaults

```bash
# .env
REGISTRY=ghcr.io/myorg
STACK_TAG=1.4.0
ROS_DISTRO=humble
ROS_DOMAIN_ID=42
ROBOT_NIC=eth0
LIDAR_IP=192.168.1.201
COMPOSE_PROFILES=real
```

```bash
#!/usr/bin/env bash
# scripts/gen-env-host.sh : host-specific values that differ per machine
cat > .env.host <<EOF
VIDEO_GID=$(getent group video | cut -d: -f3)
DIALOUT_GID=$(getent group dialout | cut -d: -f3)
HOST_UID=$(id -u)
HOST_GID=$(id -g)
EOF
```

Group IDs differ between hosts, and the container process needs the numeric GID that owns the device node on the host. Generating them per machine keeps the Compose file portable.

#### Image Build Pattern

```dockerfile
# docker/Dockerfile
# syntax=docker/dockerfile:1
ARG ROS_DISTRO=humble

FROM ros:${ROS_DISTRO}-ros-base AS base
ARG ROS_DISTRO
ENV ROS_DISTRO=${ROS_DISTRO}
RUN apt-get update && apt-get install -y --no-install-recommends \
        ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
    && rm -rf /var/lib/apt/lists/*

FROM base AS build
WORKDIR /ws
COPY src/ src/
RUN apt-get update \
 && rosdep install --from-paths src --ignore-src -y --rosdistro ${ROS_DISTRO} \
 && rm -rf /var/lib/apt/lists/*
RUN . /opt/ros/${ROS_DISTRO}/setup.sh \
 && colcon build --merge-install --install-base /opt/amr \
      --cmake-args -DCMAKE_BUILD_TYPE=Release

FROM base AS runtime
# Install runtime (exec) dependencies here, e.g. via rosdep with
# --dependency-types=exec, so the final image has no compilers or build tools.
COPY --from=build /opt/amr /opt/amr
COPY docker/entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
```

```bash
#!/usr/bin/env bash
# docker/entrypoint.sh
set -e
source "/opt/ros/${ROS_DISTRO}/setup.bash"
if [ -f /opt/amr/setup.bash ]; then source /opt/amr/setup.bash; fi
exec "$@"      # exec makes the command PID 1's child target for signals, not a bash child
```

Per-subsystem targets (`drivers`, `perception`, `nav`, `tools`) extend `runtime` with the packages each needs. The ROS-facing entrypoint ends with `exec "$@"` so signals reach the actual process.

#### The Compose File

```yaml
# compose.yaml
name: amr

# ---------- shared fragments (YAML anchors; ignored by Compose itself) ----------
x-ros-env: &ros-env
  ROS_DOMAIN_ID: ${ROS_DOMAIN_ID:-42}
  RMW_IMPLEMENTATION: rmw_cyclonedds_cpp
  CYCLONEDDS_URI: "<CycloneDDS><Domain><General><Interfaces><NetworkInterface name='${ROBOT_NIC:-eth0}'/></Interfaces></General></Domain></CycloneDDS>"

x-ros-service: &ros-service
  restart: unless-stopped
  init: true
  network_mode: host
  ipc: host
  stop_signal: SIGINT
  stop_grace_period: 20s
  cap_drop: [ALL]
  security_opt:
    - no-new-privileges:true
  logging:
    driver: local
    options:
      max-size: 20m
      max-file: "5"

# Healthy while the application has touched its heartbeat file within 5 seconds.
# "$$" is Compose's escape for a literal "$".
x-heartbeat: &heartbeat
  test: ["CMD-SHELL", "test $$(( $$(date +%s) - $$(stat -c %Y /tmp/heartbeat) )) -lt 5"]
  interval: 5s
  timeout: 2s
  retries: 3
  start_period: 30s

# ---------- services ----------
services:
  # One-shot job: seed the parameter volume, then exit.
  param-init:
    image: ${REGISTRY}/amr-config:${STACK_TAG}
    restart: "no"
    command: ["sh", "-c", "cp -rn /defaults/. /params/"]
    volumes:
      - params:/params

  motor-bridge:
    <<: *ros-service
    profiles: [real]
    image: ${REGISTRY}/amr-drivers:${STACK_TAG}
    command: ros2 launch amr_bringup motor_bridge.launch.py
    environment:
      <<: *ros-env
    devices:
      - /dev/robot/motor_ctrl:/dev/motor_ctrl:rw
    group_add:
      - "${DIALOUT_GID:?DIALOUT_GID is required (run scripts/gen-env-host.sh)}"
    healthcheck: *heartbeat

  lidar:
    <<: *ros-service
    profiles: [real]
    image: ${REGISTRY}/amr-drivers:${STACK_TAG}
    command: ros2 launch amr_bringup lidar.launch.py sensor_ip:=${LIDAR_IP:-192.168.1.201}
    environment:
      <<: *ros-env
    healthcheck: *heartbeat

  camera:
    <<: *ros-service
    profiles: [real]
    image: ${REGISTRY}/amr-drivers:${STACK_TAG}
    command: ros2 launch amr_bringup camera.launch.py video_device:=/dev/video0
    environment:
      <<: *ros-env
    devices:
      - /dev/robot/cam_front:/dev/video0:rw
    group_add:
      - "${VIDEO_GID:?VIDEO_GID is required (run scripts/gen-env-host.sh)}"
    healthcheck: *heartbeat

  perception:
    <<: *ros-service
    image: ${REGISTRY}/amr-perception:${STACK_TAG}
    command: ros2 launch amr_perception detector.launch.py
    environment:
      <<: *ros-env
      NVIDIA_DRIVER_CAPABILITIES: compute,utility
    deploy:
      resources:
        limits:
          memory: 6g
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu]
    depends_on:
      camera:
        condition: service_healthy
        required: false      # camera is absent when the "real" profile is inactive
    healthcheck: *heartbeat

  localization:
    <<: *ros-service
    image: ${REGISTRY}/amr-nav:${STACK_TAG}
    command: ros2 launch amr_localization ekf_amcl.launch.py use_sim_time:=${USE_SIM_TIME:-false}
    environment:
      <<: *ros-env
    volumes:
      - maps:/maps:ro
      - params:/params:ro
    depends_on:
      param-init:
        condition: service_completed_successfully
      motor-bridge:
        condition: service_healthy
        required: false
      lidar:
        condition: service_healthy
        required: false
    healthcheck: *heartbeat

  navigation:
    <<: *ros-service
    image: ${REGISTRY}/amr-nav:${STACK_TAG}
    command: >
      ros2 launch amr_navigation nav2.launch.py
      params_file:=/etc/amr/nav2_params.yaml
      use_sim_time:=${USE_SIM_TIME:-false}
    environment:
      <<: *ros-env
    configs:
      - source: nav2_params
        target: /etc/amr/nav2_params.yaml
    volumes:
      - maps:/maps:ro
    depends_on:
      localization:
        condition: service_healthy
        restart: true        # restart navigation if Compose restarts localization
      perception:
        condition: service_healthy
        required: false
    healthcheck: *heartbeat

  telemetry:
    <<: *ros-service
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    command: >
      ros2 run amr_telemetry mqtt_publisher --ros-args
      -p broker_host:=127.0.0.1 -p broker_port:=1883
      -p password_file:=/run/secrets/mqtt_password
    environment:
      <<: *ros-env
      ROBOT_ID: ${ROBOT_ID:?ROBOT_ID is required}
    secrets:
      - mqtt_password
    depends_on:
      mqtt:
        condition: service_healthy
    healthcheck: *heartbeat

  foxglove:
    <<: *ros-service
    profiles: [viz]
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    command: ros2 launch foxglove_bridge foxglove_bridge_launch.xml port:=8765
    environment:
      <<: *ros-env

  recorder:
    <<: *ros-service
    profiles: [record]
    restart: "no"
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    user: "${HOST_UID:-1000}:${HOST_GID:-1000}"
    stop_grace_period: 30s
    command: >
      sh -c 'exec ros2 bag record -a
      -o /bags/run_$$(date +%Y%m%d_%H%M%S)
      --max-bag-duration 300'
    environment:
      <<: *ros-env
      ROS_LOG_DIR: /tmp/ros_log
    volumes:
      - /var/lib/amr/bags:/bags

  # Non-ROS infrastructure lives on a normal bridge network.
  mqtt:
    image: eclipse-mosquitto:2
    restart: unless-stopped
    networks: [backend]
    ports:
      - "127.0.0.1:1883:1883"     # host-network services reach it at localhost
    volumes:
      - ./config/mosquitto.conf:/mosquitto/config/mosquitto.conf:ro
      - mqtt-data:/mosquitto/data
    healthcheck:
      test: ["CMD", "mosquitto_sub", "-t", "$$SYS/#", "-C", "1", "-W", "3"]
      interval: 10s
      timeout: 5s
      retries: 3

networks:
  backend:
    driver: bridge

volumes:
  params:
  maps:
  mqtt-data:

configs:
  nav2_params:
    file: ./config/nav2_params.yaml

secrets:
  mqtt_password:
    file: ./secrets/mqtt_password.txt
```

#### Design Decisions in the Reference File

- **Extension fields and anchors.** `x-ros-service` and `x-ros-env` remove repetition. YAML merge (`<<`) is **shallow**. A service that defines its own `environment:` replaces the whole key from the anchor, which is why each service merges `*ros-env` explicitly inside its own `environment`.
- **Host network and host IPC for ROS services.** This gives the simplest DDS behavior (discovery with LAN peers, shared-memory transports), at the cost of port isolation and service-name DNS. Details are in the Networking section.
- **Non-ROS services on a bridge network.** The broker is published only on `127.0.0.1`, so host-network services reach it via localhost without exposing it to the LAN.
- **`cap_drop: [ALL]` plus `no-new-privileges`.** Device access depends on cgroup permission and file permission, not capabilities, so dropping all capabilities usually works. Services that need specific capabilities (for example `SYS_NICE`) add exactly those.
- **`required: false` on hardware dependencies.** When the `real` profile is inactive (simulation), hardware services do not exist. `required: false` lets dependents start anyway. Behavior when a dependency sits in an inactive profile varies by Compose version, so verify with `docker compose config` and `docker compose up --dry-run`.
- **One-shot initialization.** `param-init` exits after seeding data. Dependents use `service_completed_successfully`.
- **`stop_signal: SIGINT`.** `ros2 launch` conventionally shuts down gracefully on SIGINT. Verify signal handling for your distribution.

### Running and Inspecting the Stack

**Example**

```bash
# Generate host-specific variables once per machine
./scripts/gen-env-host.sh

# Validate and render the fully interpolated configuration
docker compose --env-file .env --env-file .env.host config --quiet && echo "valid"

# Start everything in the active profile and wait for health
docker compose --env-file .env --env-file .env.host up -d --wait --wait-timeout 180

# Status, including exited one-shot jobs
docker compose --env-file .env --env-file .env.host ps -a --format 'table {{.Service}}\t{{.Status}}'

# Add the recorder on demand (explicitly targeting a service activates its profile)
docker compose --env-file .env --env-file .env.host up -d recorder

# One-off task: save the current map into the maps volume
docker compose --env-file .env --env-file .env.host run --rm --no-deps navigation \
  ros2 run nav2_map_server map_saver_cli -f /maps/site_a
```

**Output**

```text
valid
SERVICE        STATUS
camera         Up 2 minutes (healthy)
lidar          Up 2 minutes (healthy)
localization   Up 2 minutes (healthy)
motor-bridge   Up 2 minutes (healthy)
mqtt           Up 2 minutes (healthy)
navigation     Up 2 minutes (healthy)
param-init     Exited (0) 2 minutes ago
perception     Up 2 minutes (healthy)
telemetry      Up 2 minutes (healthy)
```

This output is illustrative. Names, timings, and formatting vary by Compose version.

To avoid repeating `--env-file` flags, set `COMPOSE_ENV_FILES=.env,.env.host` (supported in recent Compose v2 releases) or have the provisioning script append the values to `.env`.

### Startup Ordering and Health

#### What Ordering Does and Does Not Solve

ROS 2 nodes discover each other dynamically through DDS, so many nodes tolerate arbitrary start order. Ordering still matters for:

- hardware that must be initialized before consumers use it,
- one-shot preparation (seeding parameters, running migrations, calibrating),
- non-ROS dependencies such as a broker or database,
- lifecycle-managed components that require upstream data to be present.

`depends_on` controls **container** start order. It only reflects **application** readiness if a `healthcheck` truthfully represents readiness.

| `condition` | Meaning |
| --- | --- |
| `service_started` | Dependency container has started (default). Says nothing about readiness. |
| `service_healthy` | Dependency's healthcheck reports healthy |
| `service_completed_successfully` | Dependency ran to completion with exit code 0 (one-shot jobs) |

Additional long-syntax options include `restart: true` (restart this service when Compose restarts the dependency) and `required: false` (tolerate a missing or disabled dependency). Both are available in recent Compose v2 releases only. Check your version.

```mermaid
flowchart TD
    PI[param-init one-shot] -->|service_completed_successfully| LOC[localization]
    MB[motor-bridge] -->|service_healthy optional| LOC
    LD[lidar] -->|service_healthy optional| LOC
    CAM[camera] -->|service_healthy optional| PER[perception]
    LOC -->|service_healthy and restart true| NAV[navigation]
    PER -->|service_healthy optional| NAV
    MQ[mqtt] -->|service_healthy| TEL[telemetry]
```

Compose starts independent branches in parallel and stops services in reverse dependency order. Readiness time for a service follows its critical path:

$$T_{ready}(s) = \max_{d \in deps(s)} T_{ready}(d) + T_{start}(s) + T_{healthy}(s)$$

where $T_{start}$ is container creation and start time and $T_{healthy}$ is the time until the first successful probe, and the maximum over an empty set is $0$.

#### Designing Meaningful Healthchecks

A healthcheck that only proves "the process exists" is nearly useless, since Docker already tracks that. Prefer checks that reflect **data flow**:

- **Heartbeat file** (cheap): the application touches a file when it successfully handles data, and the probe checks the file's age. This avoids launching a ROS 2 CLI process every few seconds. The CLI can be slow to start and consume noticeable CPU on small computers.
- **Topic-rate probe** (heavier): a small script subscribes briefly and verifies messages arrive. Use longer intervals.
- **Protocol probe** (for non-ROS services): `mosquitto_sub`, `pg_isready`, or an HTTP request.

```python
# Inside a driver node: touch the heartbeat only when real data is processed
import time
from pathlib import Path

HEARTBEAT = Path("/tmp/heartbeat")
_last_touch = 0.0

def on_scan(msg):
    global _last_touch
    now = time.monotonic()
    if now - _last_touch >= 1.0:          # throttle filesystem writes to 1 Hz
        HEARTBEAT.touch()
        _last_touch = now
    # ... process the scan ...
```

Healthcheck fields and defaults (Docker Engine): `interval` 30 s, `timeout` 30 s, `retries` 3, `start_period` 0 s. Failures during `start_period` do not count toward `retries`. Compose also supports `start_interval` (probe frequency during the start period) on engines that implement it. Time from the first failed probe until the container is marked unhealthy is approximately

$$T_{detect} \approx N_{retries} \times (T_{interval} + T_{timeout})$$

For `interval: 5s`, `timeout: 2s`, and `retries: 3`, this is roughly 15 to 21 seconds, plus up to one more interval before the first failing probe runs.

#### Who Restarts an Unhealthy Container?

Docker Engine outside Swarm only reports the unhealthy state. Options for self-healing:

1. **Let the process exit on fault.** The application (or a wrapper) exits non-zero when it detects an unrecoverable condition, and `restart: unless-stopped` or `on-failure` recreates the process.
2. **Host-side watchdog.** A systemd timer or script polls `docker compose ps --format json` and runs `docker compose restart <service>` for unhealthy services.
3. **Community auto-heal containers.** These typically require mounting the Docker socket, which grants root-equivalent control of the host. Weigh that risk.
4. **An orchestrator.** Kubernetes liveness probes restart containers natively.

#### Restart Policies

| Policy | Behavior |
| --- | --- |
| `no` | Never restart (use for one-shot jobs and recorders) |
| `on-failure[:N]` | Restart on non-zero exit, optionally limited to N attempts |
| `always` | Always restart, including after a daemon restart, even if manually stopped before |
| `unless-stopped` | Like `always`, but not if the container was explicitly stopped |

Docker applies a restart policy only after the container has run successfully for a short period, and it backs off between attempts. Verify exact timing for your Engine version.

### Networking and DDS

#### Choosing a Network Mode

```mermaid
flowchart TD
    A[Service needs ROS 2 DDS traffic] --> B{Peers off this machine or on the LAN?}
    B -->|Yes| C[network_mode host plus ipc host]
    B -->|No, all peers are containers| D{Need port isolation or DNS names?}
    D -->|No| C
    D -->|Yes| E[User-defined bridge plus Discovery Server or verified multicast]
    C --> F{Non-ROS service such as broker or database?}
    E --> F
    F -->|Yes| G[Bridge network and publish ports on 127.0.0.1]
    F -->|No| H[Done]
    G --> H
```

| Mode | DDS discovery with LAN peers | Service-name DNS | Port isolation | Notes |
| --- | --- | --- | --- | --- |
| `host` | Works (shares host interfaces) | No, use `localhost` | None. `ports:` is ignored. | Simplest and most common for ROS 2 on robots |
| User-defined bridge | Not to LAN peers. Between containers on the same bridge, multicast generally works, but verify per host. | Yes | Yes, via `ports:` | Needs unicast peers or a discovery server for off-robot nodes |
| `macvlan` / `ipvlan` | Containers get LAN addresses | By IP | L2 exposure | The host usually cannot reach its own macvlan children without extra setup |
| `network_mode: service:<name>` | Shares another container's network namespace | n/a | Shared | Sidecar patterns |

A **network namespace** is the kernel's isolated view of interfaces, addresses, and ports. `network_mode: host` removes that isolation for the service.

#### DDS Settings Every Container Must Agree On

- **`ROS_DOMAIN_ID`**: nodes in different domains do not see each other.
- **`RMW_IMPLEMENTATION`**: keep one RMW (ROS middleware) across the stack. Cross-vendor communication is possible in principle but is a common source of subtle issues.
- **ROS distribution**: keep all ROS containers on the same distribution. Mixing distributions is not guaranteed to interoperate.
- **Discovery range**: newer distributions use `ROS_AUTOMATIC_DISCOVERY_RANGE` (with `ROS_LOCALHOST_ONLY` retained on older ones). Check your distribution's documentation.
- **Network interface**: with multiple NICs (Ethernet plus Wi-Fi plus a LiDAR subnet), pin DDS to one interface. The reference file does this for CycloneDDS via `CYCLONEDDS_URI`. Element names in the CycloneDDS XML have changed across versions, so verify against your installed version.

#### Shared Memory and IPC

DDS implementations can use **shared-memory transports** between processes on the same host. Container behavior to be aware of:

- Containers that share the host network but **not** the IPC namespace can mistakenly believe they are co-located and attempt shared memory that cannot work, producing "discovered but no data" symptoms. This is a widely reported Fast DDS pattern whose exact behavior depends on version. Fix it with `ipc: host` (as in the reference file), a shared IPC namespace (`ipc: shareable` on one service, `ipc: service:<name>` on others), or by disabling the shared-memory transport in the RMW configuration.
- Different UIDs across containers can prevent access to each other's shared-memory segments. Keep UIDs consistent.
- Zero-copy transports based on a shared-memory daemon (such as Iceoryx-based setups) require a shared `/dev/shm` and IPC namespace for every participant, including the daemon.
- `shm_size` applies to a container's private `/dev/shm`. It has no effect with `ipc: host`, which uses the host's.

#### Discovery Server on a Bridge Network

When containers cannot rely on multicast (bridge networks, Wi-Fi, VPNs), Fast DDS offers a **Discovery Server**: a unicast rendezvous point that reduces discovery traffic.

```yaml
services:
  discovery:
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    command: fastdds discovery --server-id 0 --port 11811
    networks:
      ros:
        ipv4_address: 172.28.0.10

  navigation:
    image: ${REGISTRY}/amr-nav:${STACK_TAG}
    environment:
      RMW_IMPLEMENTATION: rmw_fastrtps_cpp
      ROS_DISCOVERY_SERVER: 172.28.0.10:11811
    networks: [ros]

networks:
  ros:
    ipam:
      config:
        - subnet: 172.28.0.0/24
```

Using a static IP avoids depending on hostname resolution inside `ROS_DISCOVERY_SERVER`, whose support [Unverified] varies by Fast DDS version.

### Hardware Access from Compose

A **device node** is a special file under `/dev` through which user space reaches a kernel driver. Containers receive only the nodes explicitly granted, filtered by the cgroup device allowlist and by ordinary file permissions. Access therefore needs three things at once: the node exists in the container, the cgroup allows it, and the process's UID/GIDs satisfy the file mode.

| Need | Compose pattern |
| --- | --- |
| Serial or V4L2 device | `devices: ["/dev/robot/lidar:/dev/ttyUSB1:rw"]` plus `group_add: ["<numeric GID>"]` |
| Hot-pluggable USB class | `device_cgroup_rules: ["c 188:* rw"]` plus a bind mount of `/dev` (or `/dev/bus/usb`) |
| NVIDIA GPU | `deploy.resources.reservations.devices` with `driver: nvidia`, or `runtime: nvidia` (Jetson and older setups). Newer Compose releases also accept a `gpus:` shorthand. Check your version. |
| SocketCAN (`can0`) | It is a network interface, not a device node. Use `network_mode: host`, with the bus configured on the host. |
| GPIO, I2C, SPI | `devices:` entries for `/dev/gpiochip*`, `/dev/i2c-*`, `/dev/spidev*` |

Guidance specific to Compose:

- **Stable names.** USB enumeration order is not stable. Create udev symlinks on the host (`/dev/robot/lidar`) and map them to fixed in-container paths (`/dev/lidar`) so application config never changes.
- **Missing devices at start.** A `devices:` entry whose host path does not exist makes container creation fail. There is no portable "optional device" flag. Options: generate a per-robot override file from the devices actually present, or use the cgroup-rule plus `/dev` bind-mount pattern.
- **Replug staleness.** A node passed via `devices:` is created once. After unplug and replug, the container holds a stale node until restarted.
- **Numeric GIDs.** Group names resolve against the container's `/etc/group`, which may assign different numbers than the host. Pass numeric IDs generated per host.
- **Avoid `privileged: true`** as a shortcut. It grants all devices and capabilities and disables most confinement.
- **NVIDIA prerequisites.** The host needs the NVIDIA driver and the NVIDIA Container Toolkit configured for Docker. Drivers must not be installed inside the image. Select `NVIDIA_DRIVER_CAPABILITIES` to match the workload (`compute`, `video`, `graphics`, `display`, `utility`).

### Configuration, Secrets, and Composition

#### Variable Interpolation

| Syntax | Meaning |
| --- | --- |
| `${VAR}` | Value of `VAR`, empty string with a warning if unset |
| `${VAR:-default}` | `default` if `VAR` is unset or empty |
| `${VAR-default}` | `default` only if `VAR` is unset |
| `${VAR:?message}` | Fail with `message` if `VAR` is unset or empty |
| `${VAR:+value}` | `value` if `VAR` is set and non-empty |
| `$$` | Literal `$` (needed in healthchecks and shell commands) |

Interpolation sources, from highest to lowest precedence: shell environment, then `--env-file` files (later files override earlier ones), then the project `.env`. Required variables (`:?`) make misconfiguration fail fast.

#### Container Environment Precedence

For values that reach the container's environment, highest first: `docker compose run -e`, then the service's `environment:`, then `env_file:`, then the image's `ENV`. Do not put secrets in `environment:`. Values are visible through `docker inspect`.

#### Configs and Secrets

- **configs**: read-only files mounted at a chosen target path. They suit parameter files that should be versioned with the stack but not baked into images.
- **secrets**: files mounted under `/run/secrets/<name>`. Applications read the file rather than an environment variable.
- Both are file-backed (`file:`) in a plain Compose deployment. Newer releases also support other sources such as inline content or environment variables. Check availability for your version.

#### Reuse Mechanisms Compared

| Mechanism | Level | Merge behavior | Crosses files? |
| --- | --- | --- | --- |
| YAML anchors and `<<` | YAML syntax, resolved before Compose sees the file | Shallow. A key defined locally replaces the merged key entirely. | No |
| `extends` | Compose | Compose merge semantics | Yes (`file:` plus `service:`) |
| Multiple `-f` files | Compose | Later files override and extend earlier ones | Yes |
| `include` | Compose (newer releases) | Imports a complete sub-project. Relative paths resolve against the included file. | Yes |

Compose merge rules (version-dependent; verify with `docker compose config`):

- Scalars: the later file wins.
- Mappings (such as `environment`, `labels`): merged by key.
- Most sequences: concatenated. `command`, `entrypoint`, and `healthcheck.test` are replaced.
- Some sequences (`volumes`, `devices`, `ports`, `configs`, `secrets`) merge by a key such as the target path.
- Recent releases add `!reset` and `!override` YAML tags to clear or replace inherited values.

```yaml
# compose.yaml (modular layout)
include:
  - path: ./stacks/drivers.yaml
  - path: ./stacks/perception.yaml
    env_file: ./stacks/perception.env
```

Use `docker compose config` to see the **effective** merged result. It is the most reliable way to debug override behavior.

### Storage

| Type | Syntax | Best for | Cautions |
| --- | --- | --- | --- |
| Named volume | `maps:/maps` | Maps, parameters, databases, data that outlives containers | Removed by `docker compose down -v` |
| Bind mount | `/var/lib/amr/bags:/bags` | Bag files and logs you want on a specific disk or partition | Host path must exist and have correct ownership |
| `tmpfs` | `tmpfs: [/tmp]` | Scratch space, heartbeat files, ROS logs | Contents vanish on stop and consume RAM |
| Read-only root | `read_only: true` | Immutable runtime images | Needs `tmpfs` for writable paths |

```yaml
    read_only: true
    tmpfs:
      - /tmp
    environment:
      ROS_LOG_DIR: /tmp/ros_log
```

Practical points:

- **Ownership.** Bag files written by a root container are root-owned on the host. Run recorders with `user: "${HOST_UID}:${HOST_GID}"` and pre-create the host directory.
- **Disk safety.** Unbounded bags and logs are a classic cause of robot outages. Bound recordings (`--max-bag-duration`, `--max-bag-size`), rotate container logs (`logging.options`), and run a retention job on the host.
- **Mount modes.** Use `:ro` for anything a service only reads (maps for localization, parameter volumes).
- **Separate partitions.** Put high-write paths (bags, database) on a different filesystem from the root disk so a full recording disk does not stop the system.

### Profiles and Environments

**Profiles** make some services optional. A service without `profiles` always runs, and a service with `profiles` runs only when one of them is active. Activate profiles with `--profile`, `COMPOSE_PROFILES`, or by explicitly targeting a profiled service (for example `docker compose up recorder`).

| Mode | Purpose | Invocation |
| --- | --- | --- |
| Real hardware | Drivers plus full stack | `docker compose up -d` (with `COMPOSE_PROFILES=real` in `.env`) |
| Simulation | Simulator replaces drivers | `docker compose --env-file .env.sim -f compose.yaml -f compose.sim.yaml up -d` |
| Visualization | Remote viewer bridge | `docker compose up -d foxglove` |
| Recording | Bag capture | `docker compose up -d recorder` |
| Test | Smoke tests in CI | `docker compose --profile test up --abort-on-container-exit --exit-code-from smoke-test` |

```bash
# .env.sim
COMPOSE_PROFILES=sim
USE_SIM_TIME=true
ROBOT_ID=sim-01
```

```yaml
# compose.sim.yaml
services:
  simulator:
    profiles: [sim]
    image: ${REGISTRY}/amr-sim:${STACK_TAG}
    command: ros2 launch amr_sim warehouse.launch.py headless:=true
    init: true
    network_mode: host
    ipc: host
    environment:
      ROS_DOMAIN_ID: ${ROS_DOMAIN_ID:-42}
      RMW_IMPLEMENTATION: rmw_cyclonedds_cpp
      NVIDIA_DRIVER_CAPABILITIES: graphics,compute,utility
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu]
```

Anchors do not cross files, so the simulation file restates the common settings (or uses `extends`). Passing `use_sim_time` consistently to every ROS node is essential in simulation, because mixing wall time and simulated time breaks TF lookups and timers.

### Development Workflow

#### Fast Iteration

- **Bind-mount sources** into a development container and rebuild with `colcon build --symlink-install`, so Python and launch-file edits take effect without rebuilding the image.
- **Compose Watch** (`develop.watch`, `docker compose watch` or `up --watch`) can sync files into a running container, rebuild an image, or sync and restart. Available actions depend on the Compose version.

```yaml
# compose.dev.yaml
services:
  navigation:
    build:
      context: .
      dockerfile: docker/Dockerfile
      target: nav
      args:
        ROS_DISTRO: ${ROS_DISTRO:-humble}
    develop:
      watch:
        - action: sync
          path: ./config/nav2_params.yaml
          target: /etc/amr/nav2_params.yaml
        - action: rebuild
          path: ./src/amr_navigation/package.xml

  rviz:
    profiles: [gui]
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    command: rviz2
    network_mode: host
    ipc: host
    environment:
      DISPLAY: ${DISPLAY}
      ROS_DOMAIN_ID: ${ROS_DOMAIN_ID:-42}
      NVIDIA_DRIVER_CAPABILITIES: graphics,display,utility
    volumes:
      - /tmp/.X11-unix:/tmp/.X11-unix:rw
```

For GUI tools, prefer a per-user X authorization cookie or Wayland socket forwarding over `xhost +`, which opens the display to every local client.

#### Build Performance and Multi-Architecture Images

- Use multi-stage Dockerfiles and BuildKit cache mounts (for example for `apt` and `ccache`) to keep rebuilds fast.
- Robots are often arm64 while workstations are amd64. Set `platform:` per service when needed, and build multi-architecture images with Buildx:

```bash
docker buildx bake -f compose.yaml \
  --set '*.platform=linux/amd64,linux/arm64' --push
```

- Cross-building arm64 under CPU emulation is slow for C++ workspaces. Native arm64 builders are usually faster. [Inference]

### Real-Time and Resource Control

Compose exposes the knobs, but guarantees come from the host.

```yaml
  control:
    <<: *ros-service
    image: ${REGISTRY}/amr-control:${STACK_TAG}
    command: ros2 launch amr_control controller.launch.py
    environment:
      <<: *ros-env
    cap_add: [SYS_NICE]        # allow setting real-time scheduling priority
    ulimits:
      rtprio: 90               # maximum real-time priority
      memlock: -1              # unlimited locked memory (avoid page faults)
    cpuset: "2,3"              # pin to specific CPU cores
    deploy:
      resources:
        limits:
          memory: 2g
    pids_limit: 512
```

- **Capabilities and limits.** Real-time scheduling needs `SYS_NICE` plus an `rtprio` ulimit. Locked memory needs a `memlock` ulimit. The application must request the policy (for example with `sched_setscheduler`) and lock memory itself.
- **Host configuration decides determinism.** A `PREEMPT_RT` kernel, isolated cores (`isolcpus`, `nohz_full`), interrupt affinity, and power-management settings are host concerns. A container does not make a non-real-time host real-time.
- **Cgroup interactions.** Whether real-time tasks may run inside container cgroups depends on kernel configuration and cgroup version (for example `CONFIG_RT_GROUP_SCHED`). [Inference] Test on the target kernel.
- **Memory limits.** Exceeding a memory limit invokes the kernel OOM killer on the container's processes. Size limits using measured peak usage, and combine them with `restart` policies and health reporting.
- **Noisy neighbors.** Use `cpus`, `cpuset`, and limits to keep a heavy perception container from starving control loops. Containers share the same kernel scheduler and memory bandwidth.

### Lifecycle, Updates, and Fleet Operations

#### Boot Behavior

Containers with `restart: unless-stopped` come back after a reboot if the Docker daemon is enabled. A systemd unit running Compose additionally converges the stack to the declared state, waits for dependencies, and re-applies changed configuration:

```ini
# /etc/systemd/system/amr-stack.service
[Unit]
Description=AMR robot stack
Requires=docker.service
After=docker.service network-online.target
Wants=network-online.target

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/opt/amr-stack
ExecStart=/usr/bin/docker compose --env-file .env --env-file .env.host up -d --wait --remove-orphans
ExecStop=/usr/bin/docker compose down
TimeoutStartSec=300

[Install]
WantedBy=multi-user.target
```

#### Update and Rollback Procedure

1. Edit `STACK_TAG` (or digests) in `.env` through your provisioning tool.
2. `docker compose pull` while the robot is running, so the download does not extend downtime.
3. `docker compose config --quiet` to validate.
4. At a **safe time** (robot stationary, docked, or e-stopped), run `docker compose up -d --remove-orphans --wait`. Compose recreates only services whose configuration or image changed, plus dependents flagged with `restart: true`.
5. Verify health. On failure, restore the previous `STACK_TAG` and re-run `up -d`.

Operational practices:

- **Pin images** by exact tag or, better, digest (`image: repo/name@sha256:...`). `docker compose config --resolve-image-digests` shows the digests for current tags.
- **Keep the previous version's images** locally until the new version is proven. Aggressive `docker image prune` removes rollback targets.
- **Per-robot configuration** (robot ID, sensor IP addresses, device GIDs) belongs in generated env files, not in forked Compose files.
- **Remote administration.** `docker context` or `DOCKER_HOST=ssh://user@robot` lets you run Compose against a robot from a laptop. Restrict SSH access, since Docker access is effectively root access.
- `docker compose down` removes containers and networks but keeps named volumes. Add `-v` only when you intend to delete data.

### Observability

| Goal | Tooling |
| --- | --- |
| Container state and health | `docker compose ps -a`, `docker compose events --json` |
| Logs | `docker compose logs -f --since 10m navigation` |
| Per-container CPU and memory | `docker stats`, `docker compose top` |
| Log retention | `logging.driver: local` with `max-size` and `max-file`, or `journald` for host-level aggregation |
| Resource dashboards | cAdvisor or node-exporter with Prometheus (as additional Compose services) |
| Robot-level health | ROS 2 diagnostics (`/diagnostics`) rather than container metrics |

Container health proves a process is alive and, with a good probe, that it is processing data. It does not prove the robot is behaving correctly. Keep application-level diagnostics (localization covariance, planner status, sensor rates) in the ROS graph and export them through the telemetry path.

### Security and Safety

**Security**

- Prefer explicit `devices:` and numeric `group_add` over `privileged: true`.
- Use `cap_drop: [ALL]` and add back only what a service needs. Keep `no-new-privileges`.
- Never mount `/var/run/docker.sock` into a container unless unavoidable. It grants root-equivalent control of the host. Membership in the `docker` group has the same effect for host users.
- Use `secrets:` for credentials. Keep `secrets/` and `.env.host` out of version control.
- Publish ports on `127.0.0.1` unless remote access is required. With `network_mode: host`, every listening port is on the LAN interfaces, so restrict exposure of tools such as visualization bridges with a firewall or VPN.
- Prefer `read_only: true` roots with explicit `tmpfs` and volumes.
- GPU and USB drivers expose large kernel interfaces to any process granted access, so treat device-enabled containers as less isolated than CPU-only ones. [Inference]

**Safety**

Compose and Docker are not a functional-safety mechanism. Emergency stops, motor enable lines, watchdog timers, and speed or torque limits must live in hardware or in independent safety controllers that fail safe if the computer, a container, or the network stops responding. Container restarts, updates, and `docker compose down` all interrupt software control, so the actuators must remain safe regardless.

### Testing and CI

```yaml
# compose.test.yaml
services:
  smoke-test:
    profiles: [test]
    image: ${REGISTRY}/amr-tools:${STACK_TAG}
    network_mode: host
    ipc: host
    environment:
      ROS_DOMAIN_ID: ${ROS_DOMAIN_ID:-42}
      RMW_IMPLEMENTATION: rmw_cyclonedds_cpp
    command: ["python3", "-m", "pytest", "/opt/amr/tests/smoke", "-q"]
    depends_on:
      navigation:
        condition: service_healthy
```

```bash
# Headless simulation smoke test in CI
docker compose --env-file .env.sim \
  -f compose.yaml -f compose.sim.yaml -f compose.test.yaml \
  --profile test up --build --abort-on-container-exit --exit-code-from smoke-test

docker compose --env-file .env.sim -f compose.yaml -f compose.sim.yaml down -v
```

- `--abort-on-container-exit` stops the stack when the test service finishes, and `--exit-code-from` makes the CI step fail if the test failed.
- `docker compose config` and `docker compose up --dry-run` catch YAML, interpolation, and dependency errors without starting containers.
- Run a hardware-presence check as a startup probe on real robots (device nodes, GIDs, GPU visibility), separate from simulation tests.
- Pin the CI runner's Compose and Engine versions to match the robot's, because attribute support varies.

### CLI Reference

| Command | Purpose |
| --- | --- |
| `docker compose config` | Validate and print the effective, interpolated configuration |
| `docker compose up -d --wait` | Create or update and start services, waiting for running or healthy state |
| `docker compose up --build` | Rebuild images before starting |
| `docker compose --profile X up` | Activate a profile |
| `docker compose ps -a` | List services, including exited one-shot jobs |
| `docker compose logs -f --since 10m SERVICE` | Follow recent logs |
| `docker compose exec SERVICE CMD` | Run a command in a running container |
| `docker compose run --rm SERVICE CMD` | Run a one-off container (add `--no-deps` to skip dependencies) |
| `docker compose restart SERVICE` | Restart a service |
| `docker compose pull` / `build --pull` | Fetch or rebuild images |
| `docker compose watch` | Live sync and rebuild per `develop.watch` |
| `docker compose events --json` | Stream lifecycle and health events |
| `docker compose cp` | Copy files between host and container |
| `docker compose down [-v]` | Remove containers and networks (`-v` also removes named volumes) |
| `docker compose ls` | List projects on the host |
| `docker compose --dry-run ...` | Show intended actions without performing them |

### Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| `depends on undefined service` | Typo, service in an inactive profile, or missing `include` | Fix the name. Add `required: false` or activate the profile. |
| `error gathering device information while adding custom device ...: no such file or directory` | Host device node missing at container creation | Check udev rules and the device. Generate an override listing only present devices, or use the cgroup-rule pattern. |
| Container shows `unhealthy` but keeps running | Docker does not act on health status | Fix the application, make it exit on fatal faults, or add a watchdog |
| Nodes in different containers do not see each other | Different `ROS_DOMAIN_ID` or RMW, multicast blocked on a bridge, shared-memory transport without shared IPC, or wrong NIC | Align the environment, use `network_mode: host` with `ipc: host`, pin the interface, or use a discovery server |
| `ports:` entries have no effect | Service uses `network_mode: host` | Remove `ports:`. The service listens directly on host interfaces. |
| `Permission denied` opening `/dev/ttyUSB*` or `/dev/video*` | Container process lacks the node's group | Add numeric `group_add` generated on the host |
| Bag files owned by root | Container runs as root | Set `user:` to the host UID and GID and pre-create the directory |
| Variable "is not set" warning or empty values | Missing `.env` entry | Define it, or use `${VAR:?message}` to fail fast |
| `$` characters mangled in commands | Compose interpolation | Escape as `$$` |
| Service lost its shared environment variables | YAML merge (`<<`) is shallow and the local `environment:` replaced the anchor's | Merge `*ros-env` inside each service's `environment:` |
| Config change not applied | Compose recreates only when configuration or image changes | Verify with `docker compose config`. Use `up -d --force-recreate SERVICE` if needed. |
| `up --wait` fails when a one-shot job exits | Behavior with exited-successfully services varies by Compose version | Upgrade Compose, or wait on specific services instead of the whole project |
| `could not select device driver "" with capabilities: [[gpu]]` | NVIDIA Container Toolkit not configured for Docker | Install and configure the toolkit, then restart the Docker daemon |
| Container is killed after 10 seconds on stop | Process ignores the stop signal or is not PID 1's child | Use `init: true`, `exec` in the entrypoint, an appropriate `stop_signal`, and a longer `stop_grace_period` |
| Disk fills up | Unbounded logs or bags | Configure log rotation and bag limits, and add a retention job |
| TF lookups fail in simulation | Mixed wall and simulated time | Set `use_sim_time:=true` for every node in the simulated stack |

### Best Practices

1. **Split by subsystem, not by node.** One service per functional subsystem balances isolation against overhead.
2. **Make every setting explicit and versioned.** Image tags or digests, ROS distribution, RMW, and domain ID belong in version-controlled files.
3. **Use the same Compose file everywhere.** Vary behavior through profiles, env files, and small override files, not forks.
4. **Write meaningful healthchecks.** Probe data flow with cheap checks, and design for what happens when a check fails.
5. **Gate only what needs gating.** Use `depends_on` for hardware, one-shot setup, and non-ROS infrastructure. Let DDS discovery handle the rest.
6. **Grant narrowly.** Explicit devices, numeric groups, dropped capabilities, read-only mounts, and no `privileged`.
7. **Keep secrets out of images, env files, and Git.**
8. **Bound every resource that can fill up or starve.** Logs, bags, memory, and CPU.
9. **Stop cleanly.** Use `init: true`, `exec` entrypoints, a correct `stop_signal`, and a realistic `stop_grace_period`.
10. **Validate before deploying.** Run `docker compose config` and `--dry-run`, and keep CI on the same Compose and Engine versions as the robot.
11. **Plan updates and rollbacks.** Pull ahead of time, update only at safe moments, and keep the previous images.
12. **Keep safety outside the stack.** Hardware and independent controllers must fail safe without the software.

**Conclusion**

Docker Compose gives a robot's multi-process software a single, reviewable definition of containers, networks, storage, hardware grants, and startup order. The robotics-specific work is in a few decisions. They are host networking and IPC for DDS, explicit device and GPU grants, healthchecks that reflect real data flow, profiles that switch between hardware and simulation, and update procedures that respect a machine that must stay safe while software restarts. Compose does not provide scheduling, self-healing, or safety guarantees, so it works best as the on-robot layer inside a broader fleet, monitoring, and safety architecture.

**Next Steps**

- Build the reference stack for your own platform, then replace placeholder images and launch files with real packages.
- Write per-robot env generation (GIDs, sensor IPs, robot ID) into your provisioning process.
- Add a host-side watchdog that restarts unhealthy services, and test it by deliberately stalling a driver.
- Create a simulation profile that runs headless in CI with an automated navigation smoke test.
- Practice an update and rollback cycle using pinned digests on a spare robot.

**Related Topics**

- Compose Specification reference and Compose v2 release notes
- Dockerfile design for ROS 2 workspaces (multi-stage builds, rosdep, BuildKit caches)
- NVIDIA Container Toolkit and CDI for GPU and device injection
- DDS tuning: Cyclone DDS and Fast DDS configuration, Discovery Server, shared-memory and zero-copy transports
- udev rules and stable device naming
- Kubernetes and k3s for fleet orchestration, and Dynamic Resource Allocation for devices
- Podman, Quadlet, and systemd-managed containers
- Real-time Linux (`PREEMPT_RT`, CPU isolation) and container scheduling
- Container security hardening (seccomp, AppArmor, SELinux, rootless containers)
- OTA update systems and image distribution for robot fleets
- Observability for robots (ROS 2 diagnostics, Prometheus, log aggregation)
- Functional safety architecture for software-controlled machines