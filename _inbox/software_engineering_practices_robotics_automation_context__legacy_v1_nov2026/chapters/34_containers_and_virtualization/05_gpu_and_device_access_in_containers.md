## GPU and Device Access in Containers


### Overview

Containers share the host kernel. They do not virtualize hardware, so anything a container needs from physical hardware (a GPU, camera, LiDAR, serial adapter, GPIO controller) must be exposed through the host kernel's interfaces. In robotics and automation, this is the central practical challenge of containerized deployments: perception stacks need GPU compute, drivers need USB/serial/CAN peripherals, and simulators need GPU-accelerated rendering.

**Key Points**

- The host owns the kernel drivers. A container never loads a driver. It receives access to the **device nodes** (files under `/dev`) and, for GPUs, the matching **user-space libraries**.
- Access is controlled by four mechanisms:
  1. whether the device node exists inside the container's mount namespace;
  2. the **cgroup device controller** allowlist;
  3. Unix file permissions and group membership;
  4. Linux capabilities and Linux Security Modules (seccomp, AppArmor, SELinux).
- GPU access adds a fifth concern, **driver/library version coherence** between the host kernel module and the user-space libraries inside the container.
- Granting more access than needed (for example `--privileged`) is the most common security shortcut in robotics containers. It should be replaced with explicit, least-privilege device grants.
- Behavior described here varies across Docker, Podman, containerd, Kubernetes, kernel, and driver versions. Verify against your installed versions.

### Linux Device Model Fundamentals

**Device nodes.** In Linux, hardware is exposed as special files. A **character device** (type `c`) provides stream-style access (serial ports, cameras, GPUs). A **block device** (type `b`) provides block-addressed access (disks). Each node is identified by a **major:minor** number pair, which the kernel maps to a driver and a specific instance.

```bash
$ ls -l /dev/ttyUSB0 /dev/video0 /dev/nvidia0 /dev/nvidiactl /dev/gpiochip0
crw-rw---- 1 root dialout 188,  0 Oct  6 09:12 /dev/ttyUSB0
crw-rw----+ 1 root video   81,  0 Oct  6 09:12 /dev/video0
crw-rw-rw- 1 root root    195,  0 Oct  6 09:10 /dev/nvidia0
crw-rw-rw- 1 root root    195,255 Oct  6 09:10 /dev/nvidiactl
crw-rw---- 1 root gpio    254,  0 Oct  6 09:10 /dev/gpiochip0
```

The output above is illustrative. Major numbers for dynamically allocated devices (for example `nvidia-uvm`, `hidraw`, `gpiochip`) differ between boots and hosts, so always inspect `ls -l` on your target machine.

**Related interfaces robotics software commonly uses**

| Interface | Typical path | Used for |
| --- | --- | --- |
| NVIDIA GPU | `/dev/nvidia0`, `/dev/nvidiactl`, `/dev/nvidia-uvm`, `/dev/nvidia-modeset` | CUDA, TensorRT, OpenGL/Vulkan |
| DRM render nodes | `/dev/dri/card0`, `/dev/dri/renderD128` | AMD/Intel GPUs, GL/Vulkan, VA-API |
| AMD ROCm compute | `/dev/kfd` plus `/dev/dri` | HIP/ROCm workloads |
| V4L2 video | `/dev/video*` | USB/MIPI cameras |
| Serial | `/dev/ttyUSB*`, `/dev/ttyACM*`, `/dev/ttyTHS*` | Motor controllers, GNSS, microcontrollers |
| GPIO / I2C / SPI | `/dev/gpiochip*`, `/dev/i2c-*`, `/dev/spidev*` | Single-board computer peripherals |
| Raw USB | `/dev/bus/usb/*/*` | LiDAR, depth cameras, vendor SDKs (libusb) |
| HID | `/dev/hidraw*`, `/dev/input/*` | Joysticks, gamepads, teleop devices |
| CAN (SocketCAN) | Network interface `can0` (not a device node) | Motor drives, industrial buses |

**udev.** The host's `udev` daemon creates and removes device nodes on hotplug, sets ownership and mode, and creates stable symlinks. Containers do not run `udev` by default, so the container's `/dev` is a static snapshot unless special measures are taken.

### How Container Isolation Affects Devices

A container started by an OCI runtime (`runc`, `crun`) receives:

1. A minimal `/dev` (a `tmpfs` with `null`, `zero`, `full`, `random`, `urandom`, `tty`, `pts`, `shm`, `mqueue`).
2. A **device cgroup allowlist** denying all other devices. Under cgroup v1 this is the `devices` controller. Under cgroup v2 it is implemented by `BPF_CGROUP_DEVICE` eBPF programs attached by the runtime.
3. A restricted capability set (without `CAP_MKNOD`, so the container cannot create arbitrary device nodes).
4. A default seccomp profile and, where the host uses them, AppArmor or SELinux confinement.

To use a device, three conditions must hold simultaneously:

- **Existence:** the node is present in the container's mount namespace (via `--device`, a bind mount, or runtime injection).
- **Cgroup permission:** the device's major:minor is on the allowlist with the right access bits (`r` read, `w` write, `m` mknod).
- **File permission:** the container process's UID/GIDs satisfy the node's mode bits.

Failing any one yields `No such file or directory` or `Operation not permitted`/`Permission denied`.

![](#)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Host-to-Container Device Exposure Layers (svg_diagram)</text>
<rect x="40" y="44" width="680" height="110" rx="8" fill="#e8f4fd" stroke="#1f6fb2" stroke-width="2" />
<text x="56" y="66" font-weight="bold" fill="#111111">Container (own mount, PID, net, IPC namespaces)</text>
<rect x="58" y="80" width="130" height="58" rx="6" fill="#ffffff" stroke="#1f6fb2" />
<text x="123" y="106" text-anchor="middle" fill="#111111">ROS 2 nodes</text>
<text x="123" y="124" text-anchor="middle" fill="#111111">+ app code</text>
<rect x="204" y="80" width="200" height="58" rx="6" fill="#ffffff" stroke="#1f6fb2" />
<text x="304" y="106" text-anchor="middle" fill="#111111">CUDA / cuDNN / TensorRT</text>
<text x="304" y="124" text-anchor="middle" fill="#111111">(from image)</text>
<rect x="420" y="80" width="284" height="58" rx="6" fill="#ffffff" stroke="#1f6fb2" />
<text x="562" y="106" text-anchor="middle" fill="#111111">Injected driver libs (libcuda.so,</text>
<text x="562" y="124" text-anchor="middle" fill="#111111">libnvidia-ml.so) from the host</text>
<line x1="380" y1="176" x2="380" y2="156" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="178" width="680" height="76" rx="8" fill="#fff4e0" stroke="#c77700" stroke-width="2" />
<text x="56" y="200" font-weight="bold" fill="#111111">OCI Runtime (runc / crun) + NVIDIA hook or CDI</text>
<text x="56" y="222" fill="#111111">Creates mounts and device nodes, sets cgroup device allowlist,</text>
<text x="56" y="240" fill="#111111">injects env vars and supplementary groups, bind-mounts libraries</text>
<line x1="380" y1="276" x2="380" y2="256" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="278" width="680" height="62" rx="8" fill="#eef7ee" stroke="#2e7d32" stroke-width="2" />
<text x="56" y="300" font-weight="bold" fill="#111111">Host device nodes (managed by udev)</text>
<text x="56" y="322" fill="#111111">/dev/nvidia0 /dev/nvidiactl /dev/nvidia-uvm /dev/video0 /dev/ttyACM0 /dev/gpiochip0</text>
<line x1="380" y1="362" x2="380" y2="342" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="364" width="680" height="56" rx="8" fill="#f3e8fb" stroke="#6a1b9a" stroke-width="2" />
<text x="56" y="386" font-weight="bold" fill="#111111">Host Linux Kernel and Drivers</text>
<text x="56" y="406" fill="#111111">nvidia.ko, uvcvideo, cdc_acm, gpio, SocketCAN drivers</text>
<line x1="380" y1="442" x2="380" y2="422" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="40" y="444" width="680" height="28" rx="8" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="380" y="463" text-anchor="middle" fill="#111111">Hardware: GPU · Camera · LiDAR · IMU · Motor controller · CAN adapter</text>
</svg>

### Granting Access to Generic Devices

#### The `--device` flag

```bash
docker run --rm -it \
  --device=/dev/ttyUSB0:/dev/ttyUSB0:rw \
  --device=/dev/video0 \
  ros:humble-ros-base bash
```

The optional permission string is a combination of `r`, `w`, `m`. `--device` creates the node inside the container and adds a matching cgroup allowlist entry.

#### Supplementary groups

If the host node is `root:dialout 0660`, the container process needs GID `dialout`. Group names resolve against the container's `/etc/group`, which may assign a different GID than the host, so numeric GIDs are safer:

```bash
docker run --rm -it \
  --device=/dev/ttyUSB0 \
  --group-add "$(getent group dialout | cut -d: -f3)" \
  --group-add "$(getent group video | cut -d: -f3)" \
  myorg/robot-driver:1.0
```

#### `--device-cgroup-rule` for hotplug and ranges

A cgroup rule allows a whole class of devices (by major number) without naming each node:

```bash
# 189 = USB bus devices, 188 = ttyUSB, 166 = ttyACM, 81 = video4linux
docker run --rm -it \
  --device-cgroup-rule='c 188:* rw' \
  --device-cgroup-rule='c 166:* rw' \
  --device-cgroup-rule='c 81:* rw' \
  -v /dev:/dev \
  myorg/robot-driver:1.0
```

The cgroup rule only authorizes access. The node must also be visible. Bind-mounting host `/dev` makes later-appearing nodes visible, so hotplugged devices work after the container started. Note that this exposes all host device node *names* (not access) to the container. Major numbers of dynamically allocated devices can change, so verify them on the target host. Bind-mounting `/dev` can also have side effects with `/dev/pts` and `/dev/shm`; test your runtime version.

#### `--privileged`

`--privileged` grants all capabilities, all devices, and disables seccomp and the default AppArmor profile. It works, which is why it is widespread in robotics tutorials, but it effectively gives the container host-level control.

| Approach | Hotplug | Least privilege | Typical use |
| --- | --- | --- | --- |
| `--device` per node | No (static at start) | Strong | Fixed, known devices |
| `--device-cgroup-rule` + `-v /dev:/dev` | Yes | Moderate | Hot-pluggable USB sensors |
| Device plugin (Kubernetes) | Managed by plugin | Strong | Fleets, orchestrated clusters |
| `--privileged` | Yes | None | Local debugging only |

#### Stable naming with udev rules

USB enumeration order is not stable, so `/dev/ttyUSB0` may refer to different hardware after reboot. Create stable symlinks on the **host** keyed to vendor/product/serial:

```text
# /etc/udev/rules.d/99-robot-devices.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", ATTRS{serial}=="MC0001", \
  SYMLINK+="robot/motor_ctrl", GROUP="dialout", MODE="0660"
SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="7523", \
  SYMLINK+="robot/lidar", GROUP="dialout", MODE="0660"
SUBSYSTEM=="video4linux", ATTRS{idVendor}=="046d", ATTR{index}=="0", \
  SYMLINK+="robot/cam_front", GROUP="video", MODE="0660"
```

```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
docker run --device=/dev/robot/lidar:/dev/lidar --device=/dev/robot/motor_ctrl:/dev/motor_ctrl ...
```

Mapping the symlink to a fixed in-container path (`/dev/lidar`) lets application configuration stay constant across machines.

**Hotplug limitation.** A node passed with `--device` is created once at container start. If the device is unplugged and replugged, the host assigns a new node, and the container's copy is stale. Options include restarting the container from a host-side udev `RUN+=` hook or supervisor, using the cgroup-rule plus `/dev` bind-mount pattern, or running the hardware driver on the host and exposing data over the network or DDS.

### NVIDIA GPU Access

#### Architecture

The NVIDIA stack is split between kernel space and user space:

- **Kernel module** (`nvidia.ko`, `nvidia-uvm.ko`, `nvidia-modeset.ko`): installed on the host only.
- **User-space driver libraries** (`libcuda.so`, `libnvidia-ml.so`, `libnvidia-encode.so`, GL/Vulkan ICDs): must match the kernel module version exactly.
- **CUDA toolkit libraries** (cuBLAS, cuDNN, TensorRT, runtime): can live inside the image, because they require only a compatible minimum driver version.

The **NVIDIA Container Toolkit** bridges this by injecting the host's driver libraries and device nodes into the container at start time. This means images are portable across hosts with different driver versions, as long as the host driver satisfies the CUDA version in the image.

**Toolkit components**

| Component | Role |
| --- | --- |
| `libnvidia-container` / `nvidia-container-cli` | Discovers GPUs and driver libraries, prepares mounts |
| `nvidia-container-runtime` | OCI runtime wrapper that adds a prestart hook then delegates to `runc` |
| `nvidia-ctk` | CLI for runtime configuration and CDI spec generation |
| `nvidia-container-toolkit` | Legacy hook binary |

#### Installation and configuration (Docker, Ubuntu example)

```bash
# 1. Install the host driver (not in the container)
nvidia-smi    # must work on the host first

# 2. Install nvidia-container-toolkit from NVIDIA's apt repository (see NVIDIA docs for repo setup)
sudo apt-get install -y nvidia-container-toolkit

# 3. Register the runtime with Docker
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker

# 4. Verify
docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
```

Image tags are periodically deprecated. Check the current tags on the registry.

#### Selecting GPUs and capabilities

```bash
# All GPUs
docker run --rm --gpus all IMAGE

# Specific GPUs by index or UUID
docker run --rm --gpus '"device=0,1"' IMAGE
docker run --rm --gpus '"device=GPU-3b6c2d7a-..."' IMAGE

# Count-limited
docker run --rm --gpus 2 IMAGE

# Capabilities (what driver features are injected)
docker run --rm --gpus 'all,"capabilities=compute,utility,video"' IMAGE
```

Environment variable equivalents, usable with the `nvidia` runtime:

| Variable | Meaning |
| --- | --- |
| `NVIDIA_VISIBLE_DEVICES` | `all`, `none`, `void`, comma-separated indices, UUIDs, or MIG identifiers |
| `NVIDIA_DRIVER_CAPABILITIES` | Subset of `compute`, `utility`, `video`, `graphics`, `display`, `compat32`, or `all` (default `utility,compute`) |
| `NVIDIA_REQUIRE_CUDA` | Constraints like `cuda>=12.0`. The runtime refuses to start if unmet |

For robotics, capability selection matters:

- `compute`: CUDA, TensorRT inference.
- `video`: NVENC/NVDEC hardware video encode/decode (camera streaming, recording).
- `graphics` + `display`: OpenGL/Vulkan rendering for Gazebo, Isaac Sim, RViz.
- `utility`: `nvidia-smi` and NVML.

#### Docker Compose

```yaml
services:
  perception:
    image: myorg/robot-perception:1.0
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu, compute, utility, video]
    environment:
      - NVIDIA_DRIVER_CAPABILITIES=compute,utility,video
```

#### Driver and CUDA version compatibility

- The container's CUDA toolkit has a minimum required host driver version. Within a CUDA major version family, NVIDIA's *minor version compatibility* generally allows newer toolkits to run on older drivers within that family, with some feature limits. Consult NVIDIA's CUDA compatibility documentation for your versions.
- Do **not** install the NVIDIA driver (`nvidia-driver-*`) inside the image. This produces library mismatches against the host kernel module (`Failed to initialize NVML: Driver/library version mismatch`).
- The `cuda-compat` forward-compatibility package applies only to specific GPU classes (primarily data center GPUs). It is generally not applicable to GeForce or Jetson. Verify per NVIDIA documentation.

#### Sharing and partitioning a GPU

Multiple containers can use the same GPU simultaneously. By default there is no per-container GPU memory limit or isolation of performance.

| Mechanism | Isolation | Notes |
| --- | --- | --- |
| Default sharing | None (time-sliced by the driver) | Easiest. One container can exhaust VRAM |
| CUDA MPS (Multi-Process Service) | Weak | Improves concurrency for cooperating processes |
| Time-slicing (Kubernetes device plugin) | None | Oversubscribes a GPU as multiple logical resources |
| MIG (Multi-Instance GPU) | Hardware-partitioned memory and compute | Only on supported data center GPUs (e.g. A100/H100 class) |

### Container Device Interface (CDI)

**CDI** is a CNCF-hosted specification that describes how a runtime injects devices into containers using declarative JSON/YAML specs, instead of vendor-specific runtime hooks. A CDI spec lists device names and the *container edits* (device nodes, mounts, environment variables, hooks) applied when a device is requested.

Benefits for robotics fleets: runtime-agnostic (Docker, Podman, containerd, CRI-O), supports non-GPU devices (FPGAs, NPUs, cameras), and does not depend on a wrapper runtime.

```bash
# Generate a CDI spec for all NVIDIA GPUs
sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml

# List discovered CDI device names
nvidia-ctk cdi list
# nvidia.com/gpu=0
# nvidia.com/gpu=all

# Podman (native CDI support)
podman run --rm --device nvidia.com/gpu=all ubuntu nvidia-smi -L

# Docker (CDI support is version-dependent; may require enabling in daemon.json)
docker run --rm --device nvidia.com/gpu=all ubuntu nvidia-smi -L
```

For Docker versions where CDI is not enabled by default, enable it in `/etc/docker/daemon.json`:

```json
{
  "features": { "cdi": true },
  "cdi-spec-dirs": ["/etc/cdi", "/var/run/cdi"]
}
```

A hand-written CDI spec can expose arbitrary robot hardware by name:

```yaml
# /etc/cdi/robot.yaml
cdiVersion: "0.6.0"
kind: myorg.com/robot
devices:
  - name: lidar
    containerEdits:
      deviceNodes:
        - path: /dev/ttyUSB1
          hostPath: /dev/robot/lidar
          permissions: rw
  - name: front-camera
    containerEdits:
      deviceNodes:
        - path: /dev/video0
          hostPath: /dev/robot/cam_front
          permissions: rw
```

```bash
podman run --rm --device myorg.com/robot=lidar --device myorg.com/robot=front-camera IMAGE
```

CDI specs are generated at a point in time. After a driver upgrade or GPU configuration change, regenerate them (many installations do this via a systemd unit). Supported `cdiVersion` values depend on the runtime version.

### Jetson and Embedded Platforms

On NVIDIA Jetson (Tegra), the GPU is an **integrated GPU** exposed through different nodes (for example `/dev/nvhost-*`, `/dev/nvmap`) and L4T (Linux for Tegra) libraries rather than the desktop driver stack.

- The NVIDIA runtime on Jetson uses **CSV mount specification files** (under `/etc/nvidia-container-runtime/host-files-for-container.d/` in many releases) that list host files and devices to bind into the container.
- Typical launch: `docker run --runtime nvidia ...`. Newer toolkit and JetPack releases also support CDI generation for Tegra. Behavior is JetPack/L4T-version-dependent.
- Use base images matching the host L4T release (for example `nvcr.io/nvidia/l4t-base`, `l4t-jetpack`, or the community `jetson-containers` build system). Mismatched L4T major/minor versions are a frequent source of failures.
- Jetson-specific additions: `/dev/video*` via CSI/Argus (`/tmp/argus_socket` mount for camera pipelines), hardware encoders (`nvv4l2`), and `jetson_clocks`/power modes (set on the host).

```bash
docker run --rm -it --runtime nvidia --network host \
  -v /tmp/argus_socket:/tmp/argus_socket \
  --device /dev/video0 \
  myorg/jetson-perception:r36.3
```

### AMD ROCm and Intel GPUs

**AMD (ROCm)**

```bash
docker run --rm -it \
  --device=/dev/kfd --device=/dev/dri \
  --group-add video --group-add render \
  --security-opt seccomp=unconfined \
  rocm/pytorch:latest
```

`/dev/kfd` is the Kernel Fusion Driver compute interface. Whether `seccomp=unconfined` is still required depends on the ROCm and Docker versions. Prefer a narrower custom seccomp profile if your version allows it.

**Intel iGPU / Arc (VA-API, OpenVINO, oneAPI)**

```bash
docker run --rm -it --device=/dev/dri --group-add "$(getent group render | cut -d: -f3)" IMAGE
```

Using only `renderD*` nodes (not `card*`) is preferable for compute and video decode, because render nodes do not require display-master privileges.

### Graphical Applications (RViz, Gazebo, Simulators)

Simulation and visualization require display-server and GL access in addition to compute.

**X11**

```bash
xhost +si:localuser:root     # narrower than "xhost +local:docker" or "xhost +"
docker run --rm -it \
  --gpus all \
  -e DISPLAY="$DISPLAY" \
  -e NVIDIA_DRIVER_CAPABILITIES=graphics,utility,compute,display \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  osrf/ros:humble-desktop rviz2
```

Using an `XAUTHORITY` cookie file mounted into the container is more secure than relaxing `xhost`.

**Wayland**

```bash
docker run --rm -it \
  -e XDG_RUNTIME_DIR=/tmp \
  -e WAYLAND_DISPLAY="$WAYLAND_DISPLAY" \
  -v "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY:/tmp/$WAYLAND_DISPLAY" \
  --device=/dev/dri IMAGE
```

**Headless GPU rendering.** For CI or cloud simulation, use EGL offscreen rendering or a virtual framebuffer (`Xvfb`) with `NVIDIA_DRIVER_CAPABILITIES=graphics`, avoiding any host display dependency.

### Robotics-Specific Peripheral Patterns

**Cameras (V4L2).** Pass `/dev/video*` (note that one USB camera often creates two nodes: capture and metadata). Add the `video` group. Verify with `v4l2-ctl --list-devices`.

**Serial adapters (`ttyUSB*`, `ttyACM*`).** Add the `dialout` group (Debian/Ubuntu) and ensure ModemManager on the host does not grab the port.

**USB devices via libusb.** For vendor SDKs (depth cameras, LiDAR), the node is under `/dev/bus/usb/<bus>/<dev>`, which changes on re-enumeration. The standard pattern is `-v /dev/bus/usb:/dev/bus/usb --device-cgroup-rule='c 189:* rmw'`, plus host udev rules that set permissive modes for the vendor/product IDs.

**GPIO/I2C/SPI (Raspberry Pi, Jetson, industrial SBCs).** Prefer character-device interfaces (`/dev/gpiochip*`, `/dev/i2c-*`, `/dev/spidev*`) with `--device`. Avoid the legacy sysfs GPIO interface, which requires writable `/sys` access and weakens isolation.

**CAN bus (SocketCAN).** A CAN adapter appears as a **network interface** (`can0`), not a `/dev` node, so `--device` does not apply. Options:

```bash
# Option A: host networking (simplest; shares the host network namespace)
sudo ip link set can0 up type can bitrate 500000     # configure on host
docker run --rm --network host IMAGE candump can0

# Option B: move the interface into a container's network namespace
PID=$(docker inspect -f '{{.State.Pid}}' mycontainer)
sudo ip link set can0 netns "$PID"
```

Configuring interface parameters from inside a container requires `--cap-add NET_ADMIN`. Prefer configuring the bus on the host at boot.

**DDS shared memory and IPC.** Middleware such as Fast DDS or Cyclone DDS can use shared memory transports across processes. Containers need a shared IPC namespace (`--ipc host` or `--ipc container:<name>`) and a sufficient `/dev/shm` (`--shm-size`) for zero-copy paths between co-located nodes. Hardware-adjacent real-time workloads commonly add `--ulimit rtprio=99 --ulimit memlock=-1 --cap-add SYS_NICE`. Real-time guarantees depend on the host kernel configuration and are not provided by the container itself.

### Complete Example: GPU Perception Node with Sensors

**Example**

Dockerfile:

```dockerfile
FROM ros:humble-ros-base

ENV NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=compute,utility,video

RUN apt-get update && apt-get install -y --no-install-recommends \
        python3-pip v4l-utils ros-humble-v4l2-camera \
    && rm -rf /var/lib/apt/lists/*

# PyTorch wheels bundle the CUDA runtime libraries; the driver comes from the host
RUN pip3 install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cu121

COPY check_gpu.py /opt/check_gpu.py
```

`check_gpu.py`:

```python
import glob
import os
import torch

print("CUDA available:", torch.cuda.is_available())
if torch.cuda.is_available():
    print("Device:", torch.cuda.get_device_name(0))
    print("Compute capability:", torch.cuda.get_device_capability(0))
for pattern in ("/dev/video*", "/dev/ttyUSB*", "/dev/ttyACM*"):
    for node in sorted(glob.glob(pattern)):
        st = os.stat(node)
        print(node, "mode=%o" % (st.st_mode & 0o777), "gid=%d" % st.st_gid,
              "rw_ok=%s" % os.access(node, os.R_OK | os.W_OK))
print("Process groups:", os.getgroups())
```

`compose.yaml`:

```yaml
services:
  perception:
    image: myorg/robot-perception:1.0
    network_mode: host
    ipc: host
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu, compute, utility, video]
    devices:
      - /dev/robot/cam_front:/dev/video0:rw
      - /dev/robot/lidar:/dev/ttyUSB1:rw
    group_add:
      - "${VIDEO_GID}"
      - "${DIALOUT_GID}"
    command: python3 /opt/check_gpu.py
```

Launch:

```bash
export VIDEO_GID=$(getent group video | cut -d: -f3)
export DIALOUT_GID=$(getent group dialout | cut -d: -f3)
docker compose up --build
```

**Output**

```text
CUDA available: True
Device: NVIDIA RTX A2000
Compute capability: (8, 6)
/dev/video0 mode=660 gid=44 rw_ok=True
/dev/ttyUSB1 mode=660 gid=20 rw_ok=True
Process groups: [0, 44, 20]
```

This output is illustrative, and device names, GIDs, and modes vary per host.

### Request Flow: `docker run --gpus all`

```mermaid
sequenceDiagram
    participant U as User / Compose
    participant D as Docker Engine
    participant R as nvidia-container-runtime
    participant H as Prestart Hook (libnvidia-container)
    participant C as runc
    participant K as Host Kernel and Driver
    U->>D: docker run --gpus all IMAGE
    D->>R: Create container (OCI spec + GPU request)
    R->>R: Modify OCI spec, add prestart hook
    R->>C: Delegate container creation
    C->>H: Execute prestart hook in container namespaces
    H->>K: Query GPUs, driver version, library paths
    H->>C: Bind-mount libcuda.so, libnvidia-ml.so, device nodes
    H->>C: Update cgroup device allowlist
    C->>U: Start container process with GPU access
```

### Decision Flow: Choosing an Access Strategy

```mermaid
flowchart TD
    A[Need hardware in a container] --> B{Device type?}
    B -->|NVIDIA GPU| C{Runtime supports CDI?}
    C -->|Yes| D[Use CDI: --device nvidia.com/gpu=all]
    C -->|No| E[Use nvidia runtime: --gpus all]
    B -->|AMD / Intel GPU| F[--device /dev/dri plus /dev/kfd for ROCm, add render and video groups]
    B -->|Fixed USB or serial| G[udev symlink on host, then --device with --group-add]
    B -->|Hot-pluggable USB| H[--device-cgroup-rule plus bind-mount /dev, or restart on udev event]
    B -->|CAN / network-style| I[host network or move netns, NET_ADMIN only if configuring]
    B -->|GPIO / I2C / SPI| J[--device /dev/gpiochipN, /dev/i2c-N, /dev/spidevN.M]
    B -->|Many nodes / fleet| K[Kubernetes device plugin or CDI specs]
    D --> L[Verify, then apply least privilege]
    E --> L
    F --> L
    G --> L
    H --> L
    I --> L
    J --> L
    K --> L
```

### Kubernetes and Fleet Orchestration

In Kubernetes (including lightweight distributions such as k3s used on robots), devices are advertised to the scheduler through **device plugins**, a gRPC API that lets a node agent register extended resources (such as `nvidia.com/gpu`) and perform per-container device injection at allocation time.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: perception
spec:
  runtimeClassName: nvidia        # when the cluster uses a RuntimeClass for the NVIDIA runtime
  containers:
    - name: perception
      image: myorg/robot-perception:1.0
      resources:
        limits:
          nvidia.com/gpu: 1       # GPU resources are specified in limits
```

**Components**

| Component | Function |
| --- | --- |
| NVIDIA device plugin | Advertises `nvidia.com/gpu`; supports time-slicing and MIG strategies |
| GPU Feature Discovery | Labels nodes with GPU model, driver, CUDA, MIG info for scheduling |
| NVIDIA GPU Operator | Automates driver, toolkit, device plugin, and monitoring (DCGM exporter) deployment |
| Generic device plugins (e.g., smarter-device-manager) | Expose `/dev/ttyUSB*`, `/dev/video*` as schedulable resources |
| Dynamic Resource Allocation (DRA) | Newer API (`ResourceClaim`, `DeviceClass`) for richer device requests. Maturity and API version depend on the Kubernetes release |

Key practices:

- Kubernetes pod specs have no native `devices:` list. Without a device plugin, the fallback is `hostPath` plus `privileged: true`, which is discouraged.
- Use node labels and `nodeSelector`/affinity to bind workloads to the specific robot or edge node that physically has the sensor.
- With CDI-enabled runtimes (such as containerd and CRI-O in recent releases), pods can request devices through annotations or DRA. Support varies by version.
- Set the NVIDIA runtime as default for GPU nodes only if every container there should see GPUs. Otherwise, use a `RuntimeClass`.

### Containers Versus Virtual Machines for Device Access

| Aspect | Container | Virtual Machine |
| --- | --- | --- |
| Kernel | Shared with host | Separate guest kernel |
| GPU driver location | Host kernel + injected user-space libs | Guest installs full driver (PCI passthrough/VFIO or vGPU) |
| Device granularity | Individual device nodes | Whole PCI devices (VFIO), or mediated/virtual functions (SR-IOV, vGPU) |
| Isolation strength | Namespace and cgroup based | Hardware-assisted, stronger |
| Overhead | Minimal | Higher (boot time, memory) |
| Typical robotics use | Edge inference, ROS 2 deployment, simulation | Multi-tenant cloud simulation, strict isolation, mixed-OS testing |

**Hybrid options.** Sandboxed container runtimes such as Kata Containers run each container in a lightweight VM and can pass GPUs through using VFIO, trading density for stronger isolation. **VFIO passthrough** binds a PCI device to the `vfio-pci` driver so a guest owns the device exclusively. The host cannot use it concurrently.

### Security Considerations

- **Avoid `--privileged`** and `--cap-add SYS_ADMIN` for hardware access. Pass only the required nodes and groups.
- **Device nodes are attack surface.** GPU drivers expose large ioctl interfaces to any process with access, and a driver vulnerability can lead to host compromise. Treat GPU-enabled containers as less isolated than CPU-only ones. [Inference] The risk is highest in multi-tenant settings.
- **Restrict capabilities** (`--cap-drop ALL`, then add specifically), keep the default seccomp profile, and use `--security-opt no-new-privileges`.
- **Read-only modes.** Prefer `r` over `rw` where the application only reads (for example a camera). Avoid `m` (mknod) unless required.
- **SELinux/AppArmor.** On SELinux hosts, device access may require `--security-opt label=disable` or appropriate policy modules. Prefer writing a policy over disabling labeling for production.
- **Rootless containers.** Rootless Docker/Podman can only access devices that the invoking user can already open on the host. With Podman and `crun`, `--group-add keep-groups` preserves the user's supplementary groups. For NVIDIA in rootless mode, use CDI with Podman, or set `no-cgroups` in the toolkit configuration for rootless Docker (consult NVIDIA's rootless documentation for your version).
- **User namespaces.** With `userns-remap`, GIDs inside the container are shifted, so host group permissions on device nodes may not match. Adjust udev group assignments or use ACLs.
- **X11 hygiene.** Avoid `xhost +`. Use per-user authorization or Wayland socket forwarding.
- **Fleet policy.** Enforce device/capability allowlists using admission controllers (for example Pod Security Standards, OPA Gatekeeper, Kyverno) in Kubernetes deployments.

### Troubleshooting and Verification

**Verification checklist**

```bash
# 1. Host first
nvidia-smi
ls -l /dev/nvidia* /dev/video* /dev/ttyUSB* 2>/dev/null
udevadm info -a -n /dev/ttyUSB0 | head -40

# 2. Toolkit and runtime
nvidia-ctk --version
docker info | grep -i -A3 runtimes
nvidia-ctk cdi list

# 3. Inside the container
docker run --rm --gpus all IMAGE nvidia-smi
docker run --rm --device=/dev/ttyUSB0 IMAGE sh -c 'ls -l /dev/ttyUSB0; id; cat < /dev/ttyUSB0 | head -c 16'
cat /sys/fs/cgroup/devices/devices.list 2>/dev/null   # cgroup v1 view of allowed devices
```

**Common failures**

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| `could not select device driver "" with capabilities: [[gpu]]` | NVIDIA Container Toolkit missing or Docker runtime not configured | Install the toolkit, run `nvidia-ctk runtime configure`, restart Docker |
| `nvidia-container-cli: initialization error: load library failed: libnvidia-ml.so.1` | Host driver not installed or not loaded | Install and load driver on the host, verify `nvidia-smi` |
| `Driver/library version mismatch` | Driver installed in image, or host driver upgraded without reboot | Remove the driver from the image, reload modules or reboot the host |
| `CUDA error: forward compatibility was attempted on non supported HW` | Image's CUDA requires a newer driver than the host provides | Upgrade host driver or use an image with an older CUDA version |
| `Failed to initialize NVML: Unknown Error` appearing some time after start | A known interaction between the systemd cgroup driver and `systemctl daemon-reload` that can drop device access (version-dependent) | Use CDI, pass explicit `--device /dev/nvidia*` nodes, or follow NVIDIA's current guidance for your versions |
| `Permission denied` on `/dev/ttyUSB0` | Container process lacks the node's group | Add `--group-add <numeric GID>` |
| `No such file or directory` after replug | Static `--device` node is stale | Restart the container, or use the cgroup-rule plus `/dev` bind-mount pattern |
| `cannot open display` | Missing `DISPLAY`, X socket, or cookie | Mount `/tmp/.X11-unix`, set `DISPLAY`, authorize with `xhost` or `XAUTHORITY` |
| GL renders with software (llvmpipe) | `graphics` capability missing | Set `NVIDIA_DRIVER_CAPABILITIES` to include `graphics,display` |
| `can0: No such device` | CAN is a network interface, not a device node | Use `--network host` or move the interface into the netns |
| ROCm: `HSA_STATUS_ERROR_OUT_OF_RESOURCES` or no devices | Missing `/dev/kfd`, `render` group, or seccomp constraints | Add `/dev/kfd`, `/dev/dri`, and groups |

### Best Practices Summary

1. **Keep drivers on the host, toolkits in the image.** Never bake a kernel-matched driver into an image.
2. **Pin and document compatibility.** Record the minimum host driver, CUDA, and (for Jetson) L4T/JetPack versions in your image labels and release notes.
3. **Use stable device names.** Maintain udev rules on every robot and map symlinks to fixed in-container paths.
4. **Grant narrowly.** Prefer explicit `--device`, numeric `--group-add`, and dropped capabilities over `--privileged`.
5. **Prefer declarative specs.** Use Compose, CDI specs, or Kubernetes device plugins so the hardware contract is version-controlled.
6. **Plan for hotplug.** Decide whether the container restarts, uses cgroup rules, or whether the driver runs host-side and publishes data over the network.
7. **Test hardware access in CI and at boot.** Run a small health-check (like `check_gpu.py`) as a startup probe.
8. **Separate privileged hardware drivers from application logic.** A narrow hardware-interface container can hold the device grants, while perception and planning containers communicate over DDS/ROS 2 without direct device access.

**Conclusion**

Device access in containers is a composition of kernel device nodes, cgroup allowlists, file permissions, and (for GPUs) host-injected user-space libraries. Generic peripherals are handled with `--device`, group assignments, and udev-managed stable names, while GPUs are handled by the NVIDIA Container Toolkit or CDI. For fleets, Kubernetes device plugins and CDI make hardware requirements declarative and schedulable. The recurring engineering trade-off is convenience versus isolation, and a least-privilege, version-pinned, verifiable configuration serves robotics deployments best.

**Next Steps**

- Build a base image for your robot platform, with a startup health check that validates every required device node, group, and GPU capability.
- Write udev rules for all fixed sensors and actuators, and test hotplug behavior.
- Generate and version-control CDI specs for GPU and sensor devices, and test them on both Docker and Podman.
- Evaluate GPU partitioning (MIG, MPS, time-slicing) for workloads that share an edge GPU.

**Related Topics**

- NVIDIA Container Toolkit internals and `config.toml` tuning
- Container Device Interface (CDI) specification authoring
- Linux cgroup v2 device controller and eBPF device programs
- udev rules, `udevadm`, and persistent device naming
- Kubernetes device plugins, GPU Operator, and Dynamic Resource Allocation
- NVIDIA Jetson containers and L4T/JetPack version management
- ROS 2 in containers: DDS networking, shared memory, and IPC namespaces
- Rootless containers and user namespaces with hardware access
- GPU virtualization: VFIO passthrough, SR-IOV, vGPU, and Kata Containers
- Headless simulation with Gazebo/Isaac Sim, EGL, and Vulkan in containers
- Real-time containers: PREEMPT_RT hosts, CPU isolation, and scheduling policies
- Container security hardening: seccomp, AppArmor, SELinux, and capability profiles