## Containers and Docker on Edge Devices


### Overview

A **container** is an isolated, resource-controlled process (or process tree) that runs on a shared host kernel. It is packaged with its own filesystem view, libraries, and configuration. **Docker** is the most widely used toolchain for building, distributing, and running containers. Its engine is built on **containerd** (a high-level container runtime) and **runc** (the reference low-level runtime implementing the OCI Runtime Specification). The **Open Container Initiative (OCI)** defines the image format, distribution protocol, and runtime specification that make images portable between Docker, Podman, containerd, CRI-O, and Kubernetes-family runtimes.

In Cyber-Physical Systems (CPS) and Industry 4.0, containers on edge devices (industrial PCs, gateways, single-board computers, GPU modules, smart cameras) address recurring problems:

- **Heterogeneity:** one application artifact can run across x86-64, ARM64, and ARMv7 hardware with differing OS distributions.
- **Dependency isolation:** conflicting library versions of co-located applications (protocol drivers, ML runtimes, historians) no longer collide.
- **Repeatable deployment and rollback:** immutable, versioned images support over-the-air (OTA) updates and rapid rollback.
- **Multi-tenancy and consolidation:** several workloads from different vendors share one device with enforced resource boundaries.
- **Separation of platform and application lifecycles:** the host OS can be minimal and rarely changed, while application containers update frequently.

A concise refresher on the **Edge–Fog–Cloud continuum**: it is a layered compute hierarchy in which devices and gateways (edge), plant or site micro data centers (fog), and hyperscale data centers (cloud) offer progressively more capacity and higher latency from the data source. Containers are the common packaging unit across all three layers, which is the main reason they underpin workload placement and migration.

### Containers vs. Virtual Machines vs. Bare Metal

| Attribute | Bare metal | Virtual machine | Container |
| --- | --- | --- | --- |
| Kernel | Host | Separate guest kernel per VM | Shared host kernel |
| Isolation strength | None between apps | Strong (hypervisor boundary) | Moderate (kernel namespaces, cgroups, seccomp) |
| Startup time | N/A | Seconds to minutes | Milliseconds to seconds |
| Memory/disk overhead | None | High (full guest OS) | Low (shared kernel, layered images) |
| Hardware access | Direct | Passthrough (VT-d/SR-IOV) or emulated | Direct via device nodes, with permissions |
| Real-time suitability | Best | Possible with partitioning hypervisors | Depends on host kernel and configuration |
| Portability | Low | Medium | High (across the same CPU architecture) |
| Typical edge use | Hard real-time controllers | Mixed-criticality consolidation | Application packaging and OTA delivery |

Containers do not virtualize hardware or the kernel. A container compiled for ARM64 cannot run on x86-64 without emulation, and a container needing a kernel feature (a specific module, a real-time scheduler class) depends on the host kernel providing it.

### Linux Isolation Primitives

Containers are assembled from kernel features rather than being a single kernel object:

- **Namespaces:** give a process its own view of system resources: `pid` (process IDs), `net` (network stack), `mnt` (mount table), `uts` (hostname), `ipc` (System V IPC/POSIX queues), `user` (UID/GID mapping), `cgroup`, and `time`.
- **Control groups (cgroups):** limit and account for CPU, memory, I/O, and process count. cgroups v2 (unified hierarchy) is the modern default on current distributions. On some Raspberry Pi and embedded images, the memory controller must be enabled through kernel command-line parameters [version-dependent; verify for the target OS image].
- **Union/overlay filesystems (overlayfs):** stack read-only image layers beneath a thin writable layer.
- **Capabilities:** split root privileges into discrete units (for example `NET_ADMIN`, `SYS_TIME`) so containers can drop most of them.
- **seccomp-bpf:** filters system calls; Docker applies a default profile that blocks a set of dangerous calls.
- **LSMs (AppArmor, SELinux):** mandatory access control layered on top.

### Docker Architecture

The Docker Engine is a client–daemon system. The CLI talks to `dockerd`, which delegates container lifecycle to `containerd`, which spawns containers via a per-container shim and `runc`.

```mermaid
flowchart TD
    CLI[docker CLI / Compose] -->|REST API over unix socket| D[dockerd]
    D --> IMG[Image store and build backend]
    D --> NET[Networking: bridge, host, macvlan]
    D --> VOL[Volumes]
    D -->|gRPC| C[containerd]
    C --> SHIM1[containerd-shim 1]
    C --> SHIM2[containerd-shim 2]
    SHIM1 --> R1[runc]
    SHIM2 --> R2[runc]
    R1 --> P1[Container 1 process tree]
    R2 --> P2[Container 2 process tree]
    REG[(Registry: Docker Hub / private / local mirror)] -->|pull layers| C
    K[Linux kernel: namespaces, cgroups, overlayfs, seccomp] --- P1
    K --- P2
```

**Key Points:**

- Because each container is supervised by a shim, containers can keep running while `dockerd` restarts. The `live-restore` daemon option extends this to daemon upgrades and crashes (it is incompatible with Swarm mode).
- Images are content-addressed stacks of layers; unchanged layers are shared between images and are not re-downloaded on update. This is the basis of efficient edge OTA delivery.
- The Docker socket (`/var/run/docker.sock`) is effectively root-equivalent access to the host; it should not be mounted into application containers.

### Edge Device Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="100%" role="img" aria-label="Container stack on an edge device">
<title>Container Stack on an Edge Device (svg_diagram)</title>
\<style\>
.box { stroke: #444; stroke-width: 1.4; rx: 8; }
.t { font-family: sans-serif; font-size: 13px; fill: #111; }
.s { font-family: sans-serif; font-size: 11px; fill: #333; }
.h { font-family: sans-serif; font-size: 16px; font-weight: bold; fill: #111; }
.a { stroke: #666; stroke-width: 1.5; fill: none; marker-end: url(#arw); }
\</style\>
<text x="380" y="24" text-anchor="middle" class="h">Container Stack on an Edge Device (svg_diagram)</text>
<rect class="box" x="40" y="45" width="680" height="120" fill="#e0e7ff" />
<text x="55" y="68" class="t" font-weight="bold">Application containers (isolated, resource-limited)</text>
<rect class="box" x="60" y="82" width="190" height="70" fill="#ffffff" />
<text x="75" y="104" class="t" font-weight="bold">Protocol gateway</text>
<text x="75" y="122" class="s">Modbus / OPC UA to MQTT</text>
<text x="75" y="138" class="s">USB-serial, NIC access</text>
<rect class="box" x="285" y="82" width="190" height="70" fill="#ffffff" />
<text x="300" y="104" class="t" font-weight="bold">Message broker</text>
<text x="300" y="122" class="s">MQTT, store-and-forward</text>
<text x="300" y="138" class="s">Persistent volume</text>
<rect class="box" x="510" y="82" width="190" height="70" fill="#ffffff" />
<text x="525" y="104" class="t" font-weight="bold">Inference service</text>
<text x="525" y="122" class="s">ONNX / TensorRT runtime</text>
<text x="525" y="138" class="s">GPU / NPU device access</text>
<rect class="box" x="40" y="190" width="680" height="70" fill="#dcfce7" />
<text x="55" y="213" class="t" font-weight="bold">Container engine</text>
<text x="55" y="232" class="s">dockerd or containerd · runc · image store · networks · volumes · log driver</text>
<text x="55" y="248" class="s">Local registry mirror · health checks · restart policy</text>
<rect class="box" x="40" y="285" width="680" height="70" fill="#fef9c3" />
<text x="55" y="308" class="t" font-weight="bold">Host OS and kernel</text>
<text x="55" y="327" class="s">Minimal or immutable OS (Yocto, balenaOS, Ubuntu Core, Debian) · namespaces · cgroups v2</text>
<text x="55" y="343" class="s">PREEMPT_RT option · SocketCAN · secure boot · A/B root partitions</text>
<rect class="box" x="40" y="380" width="680" height="95" fill="#fee2e2" />
<text x="55" y="403" class="t" font-weight="bold">Hardware</text>
<text x="55" y="422" class="s">SoC / CPU (ARM64, x86-64) · eMMC / SSD · NICs (TSN-capable optional) · GPU / NPU</text>
<text x="55" y="438" class="s">Serial, CAN, GPIO, USB · TPM / secure element · watchdog timer</text>
<text x="55" y="454" class="s">Field side: sensors, PLCs, drives, cameras</text>
<path class="a" d="M380,165 L380,188" />
<path class="a" d="M380,260 L380,283" />
<path class="a" d="M380,355 L380,378" />
</svg>

### Runtime and Platform Options for Edge

| Option | Characteristics | Typical edge fit |
| --- | --- | --- |
| **Docker Engine** | Full-featured, large ecosystem, Compose, BuildKit | Industrial PCs, gateways with ≥ 1 GB RAM |
| **containerd (+ nerdctl)** | Core runtime without Docker daemon; lower footprint | Resource-constrained gateways; Kubernetes nodes |
| **Podman** | Daemonless, rootless by default, systemd integration (Quadlet) | Security-focused or systemd-centric deployments |
| **balenaEngine** | Docker-compatible fork designed for embedded Linux, with delta image updates | Large IoT fleets managed via balena tooling |
| **CRI-O** | Kubernetes-specific minimal runtime | Kubernetes/OpenShift edge nodes |
| **K3s / MicroK8s / KubeEdge** | Lightweight Kubernetes distributions embedding containerd | Multi-node plant-floor clusters |
| **WebAssembly runtimes (WasmEdge, wasmtime, via runwasi)** | Sandboxed modules with very small footprint | Emerging option for tiny edge nodes [Inference: maturity and ecosystem support vary] |

Cloud-managed offerings (Azure IoT Edge, AWS IoT Greengrass, Eclipse ioFog) build on OCI containers or containerized components and add device identity, deployment manifests, and offline operation.

### Multi-Architecture Images

Edge fleets commonly mix `linux/amd64`, `linux/arm64`, and `linux/arm/v7`. An OCI image index (a "manifest list") maps a single tag to per-architecture images, and the client pulls the variant matching its platform.

```bash
# One-time: create a builder capable of multi-platform builds
docker buildx create --name edge-builder --use

# Build and push a multi-arch image
docker buildx build \
  --platform linux/amd64,linux/arm64,linux/arm/v7 \
  -t registry.local/modbus-gateway:1.0.0 \
  --push .

# Inspect the resulting manifest list
docker buildx imagetools inspect registry.local/modbus-gateway:1.0.0
```

**Key Points:**

- Building non-native architectures through QEMU user-mode emulation works but is slow, especially for compiled dependencies. Native builders (an ARM64 runner), or cross-compilation in a build stage, are faster.
- Pure-Python and pure-Go/Rust (statically linked) applications are the easiest to ship multi-arch. Native extensions require wheels or toolchains for each target architecture.
- Pin base images by digest in production builds to keep rebuilds reproducible.

### Image Design for Constrained Devices

Small images reduce pull time, flash consumption, attack surface, and update bandwidth.

| Base image type | Approximate size class | Trade-offs |
| --- | --- | --- |
| `scratch` | Only the binary | Needs static binaries; no shell, no debugging tools |
| Distroless | Few to tens of MB | No shell or package manager; excellent attack-surface reduction |
| Alpine (musl libc) | Roughly 5–10 MB base | Small, but musl differs from glibc; some prebuilt wheels and binaries are incompatible |
| Debian/Ubuntu `-slim` | Tens to ~100+ MB | Broad compatibility, familiar tooling |
| Vendor ML bases (for example GPU-enabled L4T/CUDA images) | Hundreds of MB to GB | Required for accelerator runtimes; version must match host driver stack |

Sizes are approximate and change with releases.

**Best practices:**

1. Use **multi-stage builds** so compilers and build tools never reach the runtime image.
2. Order Dockerfile instructions from least to most frequently changing so layer caching remains effective.
3. Combine package installation and cleanup in one `RUN` to avoid carrying deleted files in lower layers.
4. Use `.dockerignore` to keep the build context small.
5. Run as a non-root user and declare a `HEALTHCHECK`.
6. Prefer small, frequently changing application layers on top of large, rarely changing dependency layers, so OTA updates transfer only the application layer.

**Example: Multi-stage Dockerfile for a Modbus-to-MQTT gateway**

```dockerfile
# syntax=docker/dockerfile:1

FROM python:3.12-slim AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim
RUN useradd --system --uid 10001 --no-create-home gateway
COPY --from=builder /install /usr/local
WORKDIR /app
COPY gateway.py .
USER 10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD python -c "import os,sys,time; sys.exit(0 if time.time()-os.path.getmtime('/tmp/heartbeat')<30 else 1)"

ENTRYPOINT ["python", "-u", "gateway.py"]
```

**Example: `requirements.txt` (pinned)**

```text
pymodbus==3.6.9
paho-mqtt==2.1.0
```

Library APIs differ between versions (for example the `paho-mqtt` 2.x constructor and `pymodbus` request parameters), so pin versions and verify the code against them.

**Example: `gateway.py`**

```python
import json
import os
import pathlib
import struct
import time

import paho.mqtt.client as mqtt
from pymodbus.client import ModbusTcpClient

PLC_HOST = os.environ.get("PLC_HOST", "192.168.10.20")
BROKER = os.environ.get("MQTT_BROKER", "mosquitto")
TOPIC = os.environ.get("MQTT_TOPIC", "plant1/lineA/cell1/plc/telemetry/temperature")
POLL_S = float(os.environ.get("POLL_INTERVAL_S", "1.0"))
HEARTBEAT = pathlib.Path("/tmp/heartbeat")

mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
mqttc.connect(BROKER, 1883, keepalive=30)
mqttc.loop_start()

modbus = ModbusTcpClient(PLC_HOST, port=502, timeout=2)

while True:
    try:
        if not modbus.connected:
            modbus.connect()
        rr = modbus.read_holding_registers(0, count=2)   # two 16-bit registers = float32
        if not rr.isError():
            value = struct.unpack(">f", struct.pack(">HH", *rr.registers))[0]
            payload = json.dumps({"ts": time.time(), "value": value})
            mqttc.publish(TOPIC, payload, qos=1)
        HEARTBEAT.touch()
    except Exception as exc:
        print(f"poll error: {exc}", flush=True)
        modbus.close()
    time.sleep(POLL_S)
```

### Accessing Hardware from Containers

Containers reach hardware through the host's device nodes and network interfaces, subject to permissions.

| Resource | Typical technique | Notes |
| --- | --- | --- |
| USB-serial (RS-232/485 adapters) | `--device /dev/ttyUSB0` plus `--group-add dialout` | Device names can change between reboots; use stable udev symlinks such as `/dev/serial/by-id/...` |
| GPIO / I2C / SPI | `--device /dev/gpiochip0`, `/dev/i2c-1`, `/dev/spidev0.0` | Avoid `--privileged`; grant only specific nodes |
| CAN (SocketCAN) | `--network host` with `--cap-add NET_ADMIN`, or moving the CAN interface into the container's network namespace | CAN interfaces are network devices, not character devices |
| NVIDIA Jetson / discrete GPU | NVIDIA container runtime (`--runtime nvidia` or `--gpus all`) | Container CUDA/TensorRT libraries must be compatible with the host driver or JetPack version |
| Intel iGPU / VPU (OpenVINO) | `--device /dev/dri` | Requires matching userspace drivers inside the image |
| USB accelerators (for example Edge TPU) | `--device /dev/bus/usb` with udev rules | Broad USB access should be scoped carefully |
| Industrial Ethernet with multicast discovery | `--network host` or macvlan/ipvlan | Bridge NAT breaks L2 broadcast/multicast protocols |

**Example: Granting narrowly scoped hardware access**

```bash
docker run -d --name rs485-reader \
  --device /dev/serial/by-id/usb-FTDI_FT232R_A50285BI-if00-port0:/dev/ttyUSB0 \
  --group-add dialout \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --read-only --tmpfs /tmp \
  registry.local/rs485-reader:1.2.0
```

`--privileged` disables most isolation mechanisms and grants access to all host devices; it should be treated as a last resort, not a default.

### Networking Modes for Industrial Use

| Mode | Behavior | Industrial relevance |
| --- | --- | --- |
| `bridge` (default) | NAT through a virtual bridge; port publishing | Fine for MQTT, HTTP, OPC UA client/server on known ports |
| `host` | Shares the host network stack | Needed for L2 protocols, SocketCAN, discovery, lowest overhead; no network isolation |
| `macvlan` | Container gets its own MAC and IP on the physical network | Appears as a separate device on the OT network; host-to-container traffic on the same parent interface is blocked by default |
| `ipvlan` | Shares the host MAC, separate IPs | Useful when switches limit MAC counts |
| `none` | No network | Offline processing, strict isolation |

```bash
# Container with its own address on the OT network (macvlan)
docker network create -d macvlan \
  --subnet=192.168.10.0/24 --gateway=192.168.10.1 \
  -o parent=eth1 ot_net

docker run -d --network ot_net --ip 192.168.10.50 registry.local/opcua-client:2.0.1
```

**Deterministic networking caveat:** TSN (IEEE 802.1 Time-Sensitive Networking) schedules and PTP hardware timestamping are configured on the physical NIC and host kernel. Virtual bridges, veth pairs, and NAT add latency and jitter. Time-critical traffic generally needs host networking or direct NIC assignment, and containerized TSN support depends on driver and kernel capabilities [Inference; validate per platform].

### Resource Management

Edge devices have fixed capacity, so every container should carry explicit limits. A simple admission budget for a node with total memory $M_{total}$ is:

$$\sum_{i=1}^{n} m_i + M_{os} + M_{engine} \le M_{total}$$

where $m_i$ is the memory limit of container $i$, $M_{os}$ is host OS memory, and $M_{engine}$ is the memory used by the container engine. For CPU, with $C$ cores and a target maximum utilization $u_{max}$:

$$\sum_{i=1}^{n} c_i \le C \cdot u_{max}$$

where $c_i$ is the CPU quota (in cores) of container $i$. Memory limits are hard (the kernel's OOM killer terminates the offender), whereas CPU limits throttle.

| Control | Docker option | Purpose |
| --- | --- | --- |
| Memory limit | `--memory 256m` (`--memory-swap` to control swap) | Prevent one service from starving others |
| CPU quota | `--cpus 1.5` | Cap CPU time |
| CPU affinity | `--cpuset-cpus 2,3` | Pin containers to dedicated cores |
| CPU weight | `--cpu-shares` | Relative priority under contention |
| Process limit | `--pids-limit 200` | Fork-bomb protection |
| I/O weight/limits | `--blkio-weight`, `--device-write-bps` | Protect flash from write storms |
| Restart policy | `--restart unless-stopped` | Recovery after crashes or power cycles |

**Real-time considerations:** containers share the host kernel scheduler, so a container cannot provide stronger timing guarantees than the host provides. Common measures are a `PREEMPT_RT` host kernel, `isolcpus`/`cpuset` core isolation, `SCHED_FIFO` priorities (requires `--cap-add SYS_NICE` and suitable `--ulimit rtprio`), memory locking, and disabling frequency scaling on isolated cores. Container-level real-time group scheduling depends on kernel configuration (`CONFIG_RT_GROUP_SCHED`) and its use is version-dependent. Hard real-time loops (for example sub-millisecond motion control) generally remain on a PLC, drive, or dedicated real-time partition. Containers are better suited to soft real-time and supervisory workloads.

### Storage, Persistence, and Flash Endurance

- **Image layers and the container writable layer** live under `/var/lib/docker` (overlay2 driver, backed by ext4 or xfs). The writable layer is ephemeral: data written there is lost when the container is removed.
- **Volumes** (managed by Docker) and **bind mounts** (host paths) hold persistent state such as broker queues, local time-series data, and configuration.
- **tmpfs mounts** keep high-churn data in RAM.
- **Log rotation** is mandatory: the default `json-file` driver grows without bound unless limited.

Flash media (eMMC, SD, industrial SSD) has finite write endurance. An estimate of service life in days:

$$L = \frac{E_{TBW}}{W_{daily} \cdot A_{w}}$$

where $E_{TBW}$ is rated endurance (terabytes written), $W_{daily}$ is host data written per day (TB), and $A_{w}$ is the write amplification factor. For illustration, a device rated at 20 TBW that writes 2 GB/day with $A_w = 5$ has an effective load of 10 GB/day, giving $L \approx 2000$ days (about 5.5 years). With $A_w = 1$ it would be about 27 years. These values are illustrative; real amplification depends on controller and workload.

**Example: `/etc/docker/daemon.json` for an edge node**

```json
{
  "storage-driver": "overlay2",
  "log-driver": "local",
  "log-opts": { "max-size": "10m", "max-file": "3" },
  "live-restore": true,
  "registry-mirrors": ["http://registry-mirror.site.local:5000"],
  "default-ulimits": { "nofile": { "Name": "nofile", "Hard": 65536, "Soft": 65536 } }
}
```

### Composing a Multi-Container Edge Stack

Docker Compose describes a multi-service application declaratively, which makes a single-node deployment reproducible and auditable.

**Example: `compose.yaml`**

```yaml
services:
  mosquitto:
    image: eclipse-mosquitto:2
    restart: unless-stopped
    ports:
      - "1883:1883"
    volumes:
      - ./mosquitto.conf:/mosquitto/config/mosquitto.conf:ro
      - mosquitto_data:/mosquitto/data
    mem_limit: 64m
    cpus: 0.5
    pids_limit: 100
    logging:
      driver: local
      options: { max-size: "5m", max-file: "3" }

  gateway:
    image: registry.local/modbus-gateway:1.0.0
    restart: unless-stopped
    depends_on:
      - mosquitto
    environment:
      PLC_HOST: "192.168.10.20"
      MQTT_BROKER: "mosquitto"
      POLL_INTERVAL_S: "1.0"
    read_only: true
    tmpfs:
      - /tmp
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    mem_limit: 128m
    cpus: 0.5
    pids_limit: 100

volumes:
  mosquitto_data:
```

```bash
docker compose up -d
docker compose ps
docker inspect --format '{{.State.Health.Status}}' $(docker compose ps -q gateway)
```

**Output (representative):**

```text
NAME                  IMAGE                                   STATUS                    PORTS
edge-mosquitto-1      eclipse-mosquitto:2                     Up 2 minutes              0.0.0.0:1883->1883/tcp
edge-gateway-1        registry.local/modbus-gateway:1.0.0     Up 2 minutes (healthy)
healthy
```

### Security Hardening

Edge devices are physically exposed, often unattended, and connected to operational technology (OT) networks. The container boundary is weaker than a hypervisor boundary because all containers share one kernel, so defense in depth matters.

| Control | Implementation |
| --- | --- |
| **Least privilege** | Non-root `USER`; `--cap-drop ALL` then add only needed capabilities; `no-new-privileges` |
| **Immutable runtime** | `--read-only` root filesystem; explicit writable tmpfs or volumes |
| **Syscall and MAC filtering** | Default seccomp profile (or a tighter custom one); AppArmor/SELinux profiles |
| **Rootless / user namespaces** | Rootless Docker or Podman, or `userns-remap`, so container root maps to an unprivileged host UID |
| **No Docker socket exposure** | Never mount `/var/run/docker.sock` into workloads |
| **Image provenance** | Sign images (Sigstore cosign or Docker Content Trust) and verify at deploy time; pin by digest |
| **Vulnerability and SBOM management** | Scan with tools such as Trivy or Grype; generate SBOMs (Syft); rebuild on base image updates |
| **Secrets** | Inject at runtime (Docker/Compose secrets, TPM-sealed credentials, vault agents); never bake into layers or environment files in images |
| **Network segmentation** | Per-service networks; firewall rules at host level; align with IEC 62443 zones and conduits |
| **Secure boot and attestation** | Verified boot chain, measured boot with TPM, signed OS updates |
| **Remote management hardening** | Mutual TLS to registries and orchestrators; short-lived credentials |
| **Auditability** | Centralized logging of container events and authentication |

**Rootless caveats:** binding ports below 1024 requires adjusting `net.ipv4.ip_unprivileged_port_start`; some device access and macvlan networking are restricted; resource limits require cgroup v2 delegation; user-space networking adds overhead. Evaluate these against the workload's needs.

The relevant standards include IEC 62443-4-1 (secure product development lifecycle) and IEC 62443-4-2 (component security requirements). Container controls support, but do not by themselves demonstrate, conformance.

### Lifecycle Management and OTA Updates

#### Update Delivery

An update transfers only new layers. Per-device update time and fleet-wide traffic are approximated by:

$$T_{update} = \frac{S_{\Delta}}{r_{eff}} + T_{extract} + T_{restart}$$



$$B_{fleet} = N \cdot S_{\Delta}$$

where $S_{\Delta}$ is the compressed size of changed layers, $r_{eff}$ is effective downlink throughput, $T_{extract}$ is decompression and unpacking time (often significant on slow CPUs and flash), $T_{restart}$ is service restart time, and $N$ is the number of devices. Placing a **local registry mirror** (pull-through cache) at each site reduces WAN traffic from $\sum_s N_s S_{\Delta}$ to roughly $M \cdot S_{\Delta}$ for $M$ sites, because each site pulls layers once and serves its devices locally.

```mermaid
sequenceDiagram
    participant CI as CI/CD Pipeline
    participant REG as Central Registry
    participant MIR as Site Mirror Registry
    participant DEV as Edge Device Agent
    participant ENG as Container Engine
    CI->>REG: Push signed multi-arch image and update manifest
    DEV->>REG: Poll or receive desired state (version, digest)
    DEV->>MIR: Pull changed layers via site mirror
    MIR->>REG: Fetch missing layers (first request only)
    DEV->>DEV: Verify signature and digest
    DEV->>ENG: Start new container version alongside old
    ENG-->>DEV: Health check result
    alt Healthy
        DEV->>ENG: Stop and remove old container
        DEV->>REG: Report success and new state
    else Unhealthy or timeout
        DEV->>ENG: Roll back to previous image
        DEV->>REG: Report failure and rollback
    end
```

#### Management Patterns

- **Staged (canary/ring) rollouts:** update a small group of devices, observe health metrics, then widen.
- **Pull-based, declarative reconciliation:** devices converge on a desired state (GitOps with Argo CD or Flux in Kubernetes setups; agent-based desired state in balena, Azure IoT Edge, Greengrass, ioFog).
- **A/B (dual-slot) host OS updates** with automatic rollback, using immutable OS approaches such as Yocto-based images, balenaOS, Ubuntu Core, Torizon, or ostree-based systems. The host OS and containers then update independently.
- **Offline and air-gapped sites:** transfer images by `docker save`/`docker load` or an OCI layout on removable media, and run a local registry.
- **Automatic updaters** (for example Watchtower-style tools) are simple but typically lack staged rollout and health-gated rollback, and their maintenance status should be checked before adoption [Unverified].
- **Management UIs** such as Portainer provide remote visibility across devices, with their own security considerations.

```bash
# Air-gapped transfer
docker save registry.local/modbus-gateway:1.0.0 | gzip > modbus-gateway-1.0.0.tar.gz
# ... carry to site ...
gunzip -c modbus-gateway-1.0.0.tar.gz | docker load

# Reclaim space after updates
docker image prune --all --filter "until=168h"
docker system df
```

### Observability and Diagnostics

- **Health checks:** Dockerfile `HEALTHCHECK` or Compose `healthcheck`, combined with restart policies, supports local self-healing. An unhealthy status does not by itself restart a plain Docker container; supervisors or orchestrators act on it.
- **Metrics:** cAdvisor, `docker stats`, node exporter, and Prometheus-compatible agents. On very small devices, push metrics through a lightweight collector (for example an OpenTelemetry Collector or Telegraf).
- **Logs:** use the `local` or `journald` driver with size limits; forward upstream through a collector with buffering for intermittent links.
- **Remote debugging:** keep production images shell-less, but allow ephemeral debug containers attached to the target's namespaces when troubleshooting.

```bash
docker stats --no-stream
docker logs --tail 100 --timestamps gateway
docker events --since 10m --filter type=container
docker inspect --format '{{.State.OOMKilled}} {{.RestartCount}}' gateway
journalctl -u docker --since "1 hour ago"
```

### Orchestration Beyond a Single Node

| Approach | Description | Fit |
| --- | --- | --- |
| Docker Compose + systemd | Declarative single-node stacks started at boot | Most gateways and single industrial PCs |
| Docker Swarm | Built-in clustering | Still functional, but less commonly chosen for new edge fleets [Inference] |
| K3s | Lightweight, single-binary Kubernetes with embedded containerd | Small plant-floor clusters, multi-node fog tiers |
| KubeEdge / OpenYurt | Kubernetes extensions tolerating intermittent cloud–edge connectivity, with edge autonomy | Large, geographically distributed fleets |
| Cloud-managed edge runtimes | Azure IoT Edge, AWS IoT Greengrass, Eclipse ioFog | Fleets already integrated with a cloud IoT platform |

### Performance Characteristics

- **CPU:** container CPU overhead is typically close to native because processes run directly on the host kernel [Inference: workload- and configuration-dependent].
- **Memory:** per-container overhead is small, but the engine itself (daemon, containerd, shims) consumes memory, typically tens of MB or more depending on version and number of containers. Measure on target hardware.
- **Storage I/O:** overlayfs adds overhead for writes to the container layer; volumes and bind mounts bypass it and are preferred for write-heavy paths.
- **Network:** the default bridge adds NAT and veth overhead; host networking removes it.
- **Startup:** cold start is dominated by image pull and extraction on first deployment, and by application initialization afterward.
- **Real-time jitter:** depends on host kernel configuration and isolation, not on the container runtime alone.

Behavior varies with hardware, kernel version, storage media, and configuration, so benchmark representative workloads on the actual device.

### Practical Example: Containerized Predictive-Maintenance Node

**Scenario:** An industrial PC (ARM64 or x86-64) at a production line reads vibration features from sensors via OPC UA, runs a local anomaly-detection model, buffers results when the WAN is down, and receives model updates over the air.

| Container | Role | Key settings |
| --- | --- | --- |
| `opcua-collector` | Subscribes to PLC/sensor OPC UA nodes, publishes to local MQTT | macvlan or host network on OT NIC; non-root; 128 MB limit |
| `mosquitto` | Local broker with persistence; bridges to site broker | Volume for queue persistence; bridge with automatic reconnect |
| `anomaly-infer` | ONNX Runtime inference service | `--cpuset-cpus` pinned cores or GPU runtime; model mounted read-only from a versioned volume |
| `otel-collector` | Forwards logs/metrics with local buffering | Memory-limited, file-backed queue |

**Operational flow:**

1. The collector publishes feature frames to the local broker.
2. The inference container consumes frames, scores them, and publishes alarms to the PLC gateway topic.
3. The broker bridge forwards compact results upstream; when the WAN fails, messages persist in the broker volume and drain on reconnection (store-and-forward).
4. A new model version is pushed as a signed image or artifact. The device agent pulls only changed layers via the site mirror, starts the new container, checks health, and either completes the swap or rolls back.

**Key Points:**

- Every service has CPU, memory, and PID limits, a restart policy, and bounded logs.
- Only the OT-facing container touches the OT network; the inference container needs no external network access.
- Hard real-time protection functions stay on the PLC; the container layer handles analytics and soft real-time supervisory logic.

### Challenges and Trade-offs

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Weaker isolation than VMs | Shared kernel increases blast radius of a kernel exploit | Rootless mode, seccomp/LSM, minimal capabilities, kernel patching, or lightweight VM-based runtimes (Kata Containers, Firecracker) where available |
| Architecture fragmentation | ARM/x86 variants, accelerator stacks | Multi-arch builds, CI on native runners, tested hardware matrix |
| Driver and kernel coupling | GPU/NPU libraries tied to host driver versions | Pin host OS and driver versions per hardware class; test image–host combinations |
| Flash wear and power loss | Frequent writes and abrupt power cuts corrupt storage | Log limits, tmpfs for churn, read-only root, journaling filesystems, UPS or supercapacitors |
| Intermittent connectivity | Large pulls fail on poor links | Layer-based deltas, resumable pulls, local mirrors, offline bundles |
| Real-time determinism | Shared scheduler and virtual networking add jitter | PREEMPT_RT host, CPU isolation, host networking, keep hard real-time off containers |
| Fleet-scale operations | Thousands of heterogeneous nodes | Declarative desired state, staged rollouts, health-gated rollback, inventory and observability |
| Supply-chain risk | Compromised base images or dependencies | Signed images, pinned digests, SBOMs, private registries, scanning |
| Resource overhead on tiny devices | Docker Engine may be too heavy for MCU-class or very low-RAM devices | containerd/Podman, balenaEngine, Wasm runtimes, or no container layer |

### Design Guidelines

1. **Right-size the runtime:** use Docker Engine on capable gateways, and lighter runtimes (containerd, Podman, balenaEngine) on constrained ones.
2. **Treat containers as immutable:** configuration and state live in volumes, environment, or a managed config service, never in a mutated container.
3. **Declare limits and health for every service,** and define the restart and rollback behavior explicitly.
4. **Minimize images** and separate stable dependency layers from volatile application layers to shrink OTA transfers.
5. **Grant the least hardware access necessary:** specific devices and capabilities instead of `--privileged`.
6. **Protect the supply chain end to end:** signed builds, verified pulls, scanned and pinned images.
7. **Design for offline operation:** local registries, store-and-forward messaging, and cached artifacts.
8. **Keep hard real-time and safety functions outside general-purpose containers,** or run them on certified, partitioned platforms.
9. **Validate on target hardware** under representative load, including update, power-loss, and network-failure scenarios.

**Conclusion**

Containers and Docker supply a standard packaging, isolation, and delivery mechanism for edge workloads in Industry 4.0 systems. They make heterogeneous devices manageable through immutable, versioned, multi-architecture images, declarative deployment, and OTA updates with health-gated rollback. Their effectiveness depends on disciplined engineering: minimal images, explicit resource limits, narrowly scoped hardware access, hardened and signed supply chains, flash-aware storage design, and a clear boundary between deterministic control functions and containerized analytics and integration services. Quantitative behavior (overhead, jitter, update times, endurance) depends on the specific hardware, kernel, and configuration, and should be measured in the target deployment.

**Next Steps**

- Lightweight Kubernetes (K3s, KubeEdge) cluster design for plant-floor nodes
- Rootless containers and Podman/Quadlet with systemd for edge hosts
- Image signing and verification workflows (Sigstore cosign, Notary) with admission policies
- Immutable and A/B-updated host operating systems (Yocto, Ubuntu Core, balenaOS, ostree)
- Real-time containers: PREEMPT_RT, CPU isolation, and latency measurement (cyclictest)
- Accelerated inference containers (NVIDIA Jetson/L4T, OpenVINO, TensorRT)
- Sandboxed runtimes (Kata Containers, gVisor, Firecracker, WebAssembly) for stronger isolation
- Fleet management and staged rollout strategies at scale
- SBOM generation, vulnerability management, and IEC 62443-4-1 aligned build pipelines
- Virtual PLC (vPLC) deployment in containers and VMs

**Related Topics**

- Fog Computing and Hierarchical Processing
- Computation Offloading and Workload Placement
- Edge Intelligence and TinyML
- Cloud-Edge Continuum Orchestration
- Deterministic Networking and TSN
- Zero-Trust Security for OT Networks
- Industrial Data Pipelines and Time-Series Databases