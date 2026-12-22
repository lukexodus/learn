## Containerization at the Edge


Containerization at the edge is the practice of packaging industrial software (protocol connectors, brokers, data pipelines, analytics, dashboards, and machine learning inference) into standardized, isolated containers. These containers run on compute hardware placed near machines, lines, and Programmable Logic Controllers (PLCs). A PLC is a ruggedized controller that executes control logic in a deterministic scan cycle. A container is a process (or group of processes) that the host operating system isolates with kernel features, so the process sees its own filesystem, network, and resource limits while sharing the host kernel.

The container model gives edge deployments reproducible packaging, fast rollout and rollback, workload isolation, and a common operational toolchain across thousands of sites. It also introduces constraints specific to industrial environments: limited resources, intermittent connectivity, long equipment lifecycles, strict network segmentation, and the requirement that control and safety never depend on a container platform.

### Purpose and Scope

Containers are typically used for the **non-deterministic, data-centric** workloads that sit beside the PLC, not for the control logic itself.

| Concern | Role of Containers |
| --- | --- |
| Connectivity | Run OPC UA clients, Modbus/EtherNet/IP/S7 drivers, and MQTT clients as isolated services |
| Data handling | Filter, contextualize, buffer, and forward PLC data to a broker or cloud |
| Local storage | Run time-series databases or historians for local trending and buffering |
| Analytics and ML | Package inference models with their exact runtime dependencies |
| Visualization | Serve local dashboards when the WAN is down |
| Fleet operations | Update, roll back, and monitor applications across many sites from a central point |

**Key Points**

- Containers share the host kernel, so they are lighter than virtual machines but offer weaker isolation than hardware virtualization.
- The PLC remains the authority for control and safety. Container platforms should not be a dependency for either.
- Immutable images, pull-based updates, and declarative configuration are the core operational advantages.
- Edge deployments must assume intermittent connectivity, limited disk and memory, and no on-site IT staff.
- Security depends on image provenance, least privilege, network segmentation, and a patching process.

### Container Fundamentals

#### Kernel Mechanisms

| Mechanism | Function |
| --- | --- |
| Namespaces | Isolate what a process can see: process IDs, network interfaces, mounts, hostnames, users, IPC |
| Control groups (cgroups) | Limit and account for CPU, memory, I/O, and process counts |
| Union/overlay filesystems | Stack read-only image layers with a writable layer on top |
| Capabilities and seccomp | Restrict privileged operations and system calls available to the process |

#### Images and Runtimes

An **image** is an immutable, layered package containing a filesystem and metadata. The Open Container Initiative (OCI) defines open specifications for image format and runtime behavior, which lets different tools interoperate. A **registry** stores and distributes images.

| Component | Examples | Role |
| --- | --- | --- |
| Image builder | Docker Buildx, Buildah, Kaniko | Produce OCI images |
| High-level runtime | containerd, CRI-O, Docker Engine, Podman | Pull images, manage container lifecycle |
| Low-level runtime | runc, crun | Create the isolated process |
| Registry | Docker Hub, Amazon ECR, Azure Container Registry, Harbor, local mirrors | Store and distribute images |

#### Containers Versus Virtual Machines

| Aspect | Containers | Virtual Machines |
| --- | --- | --- |
| Isolation | Process-level, shared kernel | Hardware-level, separate kernel |
| Startup time | Typically seconds or less | Typically tens of seconds or more |
| Overhead | Low | Higher (guest OS per VM) |
| Density | High | Lower |
| Kernel flexibility | Must match host kernel | Any guest OS |
| Security boundary | Weaker (kernel attack surface shared) | Stronger |

Many industrial deployments combine both: a hypervisor hosts a few VMs for separation (for example, a Windows HMI and a Linux edge runtime), and containers run inside the Linux VM.

### Edge Constraints and Requirements

| Constraint | Implication |
| --- | --- |
| Limited CPU, RAM, and storage | Small images, resource limits, lightweight orchestration |
| Intermittent or slow WAN | Local registry mirrors, offline-capable updates, store-and-forward |
| Remote and unattended | Self-healing (restart policies, health checks), automatic rollback, remote observability |
| Heterogeneous hardware | Multi-architecture images (x86_64 and arm64) |
| Long lifecycles (many years) | Long-term support OS and component versions, planned security updates |
| OT security and segmentation | Outbound-only connections, no inbound ports, strict network zoning |
| Direct hardware access | Serial ports, USB, GPUs, fieldbus cards mapped into containers |
| Determinism | Bounded latency for time-sensitive workloads needs explicit engineering |
| Change management | Updates scheduled in maintenance windows and traceable to approved releases |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 545" width="100%" role="img" aria-label="Edge node container architecture (svg_diagram)">
<title>Edge Node Container Architecture (svg_diagram)</title>
<rect x="10" y="10" width="940" height="40" rx="6" fill="#1f3a5f" />
<text x="480" y="36" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#ffffff">Edge Node Container Architecture (svg_diagram)</text>
<rect x="20" y="90" width="150" height="380" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="95" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f3a5f">OT Network</text>
<rect x="35" y="130" width="120" height="50" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="95" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">PLCs</text>
<text x="95" y="168" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Control and safety</text>
<rect x="35" y="200" width="120" height="50" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="95" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Drives / Robots</text>
<text x="95" y="238" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Fieldbus devices</text>
<rect x="35" y="270" width="120" height="50" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="95" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Sensors / I/O</text>
<text x="95" y="308" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Smart instruments</text>
<rect x="35" y="340" width="120" height="50" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="95" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">SCADA / HMI</text>
<text x="95" y="378" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Local operator view</text>
<rect x="200" y="70" width="560" height="425" rx="10" fill="#f4f4f4" stroke="#1f3a5f" stroke-width="2" />
<text x="480" y="92" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f3a5f">Industrial Edge Node</text>
<rect x="215" y="102" width="530" height="150" rx="8" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="480" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#2f6b3f">Containerized workloads</text>
<rect x="225" y="130" width="95" height="70" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="272" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Protocol</text>
<text x="272" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Connectors</text>
<text x="272" y="188" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333333">OPC UA, Modbus</text>
<rect x="330" y="130" width="95" height="70" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="377" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">MQTT</text>
<text x="377" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Broker</text>
<text x="377" y="188" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333333">Local hub</text>
<rect x="435" y="130" width="95" height="70" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="482" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DataOps</text>
<text x="482" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Pipeline</text>
<text x="482" y="188" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333333">Context, filter</text>
<rect x="540" y="130" width="95" height="70" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="587" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Historian</text>
<text x="587" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Buffer</text>
<text x="587" y="188" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333333">Store and forward</text>
<rect x="645" y="130" width="95" height="70" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="692" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ML</text>
<text x="692" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Inference</text>
<text x="692" y="188" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333333">Models, anomaly</text>
<text x="480" y="228" text-anchor="middle" font-family="sans-serif" font-size="10" font-style="italic" fill="#333333">Namespaces and cgroups isolate each container; resource limits per service</text>
<rect x="215" y="262" width="530" height="50" rx="6" fill="#fff7e0" stroke="#b7791f" />
<text x="480" y="283" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Orchestration agent: Compose, K3s, or vendor edge agent</text>
<text x="480" y="302" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Desired-state reconciliation, health checks, restart policy, rollback</text>
<rect x="215" y="322" width="530" height="44" rx="6" fill="#f1ecfa" stroke="#5b3f99" />
<text x="480" y="349" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Container runtime: containerd, Docker Engine, or Podman (OCI)</text>
<rect x="215" y="376" width="530" height="44" rx="6" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="480" y="403" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Host OS: hardened Linux, firewall, time sync, secure boot</text>
<rect x="215" y="430" width="530" height="50" rx="6" fill="#ececec" stroke="#555555" />
<text x="480" y="452" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Hardware: industrial PC (x86_64 or arm64)</text>
<text x="480" y="469" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">SSD storage, TPM, separate OT and uplink network interfaces</text>
<rect x="790" y="90" width="150" height="380" rx="8" fill="#f1ecfa" stroke="#5b3f99" />
<text x="865" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#5b3f99">Cloud / Data Center</text>
<rect x="805" y="130" width="120" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="865" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Image Registry</text>
<text x="865" y="168" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Signed images</text>
<rect x="805" y="200" width="120" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="865" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Git / Fleet Mgmt</text>
<text x="865" y="238" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Desired state</text>
<rect x="805" y="270" width="120" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="865" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Cloud Services</text>
<text x="865" y="308" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Analytics, storage</text>
<rect x="805" y="340" width="120" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="865" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Monitoring</text>
<text x="865" y="378" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Fleet health</text>
<line x1="170" y1="165" x2="200" y2="165" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrE)" />
<line x1="760" y1="290" x2="790" y2="290" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrE)" />
<line x1="790" y1="410" x2="760" y2="410" stroke="#b7791f" stroke-width="2.5" stroke-dasharray="7 4" marker-end="url(#arrF)" />
<rect x="200" y="503" width="560" height="30" rx="6" fill="#fff7e0" stroke="#b7791f" />
<text x="480" y="523" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Solid: data flow. Dashed: images and desired state, pulled by the edge over outbound connections.</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility |
| --- | --- |
| Hardware | Compute, storage, network interfaces, TPM; sized for the workload plus headroom |
| Host OS | Hardened Linux (often immutable or image-based), firewall, time synchronization, secure boot |
| Container runtime | Image pull, container lifecycle, resource enforcement |
| Orchestration agent | Desired-state reconciliation, health checks, restarts, rollbacks |
| Workloads | Connectors, brokers, pipelines, historians, inference, dashboards |
| Management plane | Registry, Git repository, fleet console, monitoring (off-node) |

### Typical Edge Workloads in a PLC Environment

| Workload | Purpose | Examples |
| --- | --- | --- |
| Protocol connectors | Read PLC data over OPC UA, Modbus TCP, EtherNet/IP, Siemens S7 | Custom gateways, vendor connectors, open-source drivers |
| MQTT broker | Local publish/subscribe hub for the site | Eclipse Mosquitto, EMQX, HiveMQ |
| DataOps and flow tools | Contextualize, transform, route | Node-RED, Telegraf, vendor DataOps tools |
| Time-series storage | Local history and buffer | InfluxDB, TimescaleDB, VictoriaMetrics |
| Visualization | Local dashboards | Grafana, SCADA edge editions |
| ML inference | Anomaly detection, quality prediction, visual inspection | ONNX Runtime, TensorFlow Lite, NVIDIA Triton (GPU nodes) |
| Remote access and tunnels | Outbound-only remote support | Vendor agents, reverse tunnels |
| Virtualized control (soft PLC) | Run an IEC 61131-3 runtime in a container or VM | Vendor-specific [Inference: suitability depends on determinism requirements and vendor support; safety functions are generally kept on certified hardware] |

### Orchestration Options

| Option | Best Fit | Considerations |
| --- | --- | --- |
| Docker Compose | Single node, a handful of services | Simple; no built-in multi-node scheduling or fleet management |
| Podman with systemd (Quadlet) | Single node, rootless, systemd-native operations | Integrates with host service management |
| K3s (lightweight Kubernetes) | Small clusters, GitOps, standard Kubernetes APIs | Higher baseline resource use than Compose |
| MicroShift, KubeEdge | Specialized edge Kubernetes distributions | Check vendor documentation for fit and support terms |
| Vendor edge platforms | Fleet-managed, vendor-supported app catalogs | Tied to vendor hardware and tooling |
| Cloud-managed edge | Central cloud-driven deployment and policy | Needs reliable enough connectivity for management |

#### Platform-Specific Notes

**K3s**

- K3s ships as a single binary and includes or deploys packaged components such as containerd, Flannel, CoreDNS, and Traefik. [oneuptime](https://oneuptime.com/blog/post/2026-01-07-ubuntu-k3s-edge-kubernetes/markdown)
- Documented minimums are 2 cores and 2 GB RAM for a server node, and 1 core and 512 MB RAM for an agent node. These figures cover K3s and its packaged components but not the resources the workloads consume. [k3s](https://docs.k3s.io/installation/requirements?os=rhel)[suse](https://documentation.suse.com/cloudnative/k3s/latest/en/installation/requirements.html)
- K3s performance depends on datastore performance, so SSDs are recommended. On ARM devices an external SSD is advised because etcd is write-intensive and SD cards and eMMC cannot handle the I/O. [k3s](https://docs.k3s.io/installation/requirements)
- K3s agents make outbound connections to the server over a reverse tunnel, which suits networks that block inbound connections. [k3s](https://docs.k3s.io/installation/requirements)
- K3s is available for x86_64, armhf, and arm64. [k3s](https://docs.k3s.io/installation/requirements?os=pi)

**AWS IoT Greengrass**

- Components can run Docker containers, but Docker must be installed on the core device before such components are deployed. [amazon](https://docs.aws.amazon.com/greengrass/v2/developerguide/run-docker-container.html)
- The Docker application manager component downloads images from public registries and from private Amazon ECR repositories. [amazon](https://docs.aws.amazon.com/greengrass/v2/developerguide/docker-application-manager-component.html)
- A component can also use a Docker Compose file as an artifact. [amazon](https://docs.aws.amazon.com/greengrass/v2/developerguide/run-docker-container.html)

**Azure IoT Operations**

- It consists of data services (an MQTT broker, connectors, and data flows) running on Azure Arc-enabled Kubernetes clusters at the edge. [microsoft](https://learn.microsoft.com/azure/iot-operations/overview-iot-operations)
- Microsoft documents K3s on Ubuntu 24.04 (K3s 1.31.1 minimum) as a generally available environment, and a maximum supported offline period of 72 hours. [microsoft](https://learn.microsoft.com/en-us/azure/iot-operations/overview-iot-operations)

**Siemens Industrial Edge**

- Siemens describes it as a Docker-based platform with a decoupled architecture that separates the control plane from the data plane. [siemens](https://www.siemens.com/en-us/products/industrial-edge/edge-computing-architecture/)
- The edge runtime is described as running on SIMATIC IPCs, other Siemens devices, certified third-party hardware, and as a virtual edge device, with management options that include a Kubernetes-based edition. [siemens](https://www.siemens.com/lv-lv/products/industrial-edge/edge-computing-architecture/)

#### Orchestrator Selection

```mermaid
flowchart TD
    A[Edge workload requirements] --> B{Single node and few containers?}
    B -- Yes --> C{Remote fleet management needed?}
    C -- No --> D[Docker Compose or Podman with systemd]
    C -- Yes --> E[Vendor edge platform, Greengrass, or fleet agent]
    B -- No --> F{Multi-node or high availability needed?}
    F -- Yes --> G[K3s or other lightweight Kubernetes with GitOps]
    F -- No --> H{Cloud-managed edge required?}
    H -- Yes --> I[Arc-enabled Kubernetes or cloud vendor edge service]
    H -- No --> G
```

### Image Engineering

#### Principles

- **Small and minimal**: use slim or distroless bases, multi-stage builds, and remove build tools from the final image.
- **Immutable and pinned**: reference images by digest in production, and pin dependency versions.
- **Non-root**: run as an unprivileged user with a fixed UID.
- **Single concern**: one primary process per container.
- **Configuration outside the image**: pass settings through environment variables, mounted files, or secrets.
- **Multi-architecture**: build for both `linux/amd64` and `linux/arm64` when the fleet is mixed.
- **Supply-chain evidence**: generate a Software Bill of Materials (SBOM), scan for vulnerabilities, and sign images.

#### Example Dockerfile (Python Gateway)

```dockerfile
# syntax=docker/dockerfile:1
FROM python:3.12-slim AS build
WORKDIR /app
COPY requirements.txt .
# requirements.txt: pin exact versions of asyncua and paho-mqtt
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim
RUN useradd --uid 10001 --no-create-home --shell /usr/sbin/nologin gw
WORKDIR /app
COPY --from=build /install /usr/local
COPY gateway.py .
USER 10001
# The application touches /tmp/heartbeat on every successful publish cycle
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD python -c "import os,sys,time; sys.exit(0 if time.time()-os.path.getmtime('/tmp/heartbeat')<60 else 1)"
ENTRYPOINT ["python", "gateway.py"]
```

#### Build, Scan, and Sign

```bash
# Multi-architecture build and push
docker buildx build --platform linux/amd64,linux/arm64 \
  -t registry.example.com/edge/gateway:1.4.0 --push .

# Vulnerability scan
trivy image registry.example.com/edge/gateway:1.4.0

# Sign by digest (replace with the real digest)
cosign sign --key cosign.key registry.example.com/edge/gateway@sha256:<digest>
```

Tool names and flags change over time. Verify against current documentation.

### Hands-On Example: Docker Compose Edge Stack

This stack runs a gateway that reads a PLC and publishes to a local MQTT broker, with a collector writing to a local time-series database. The gateway attaches to the OT network through a macvlan network and the other services stay on an internal network.

#### Step 1: Create the OT Network

```bash
docker network create -d macvlan \
  --subnet=192.168.10.0/24 --gateway=192.168.10.1 \
  -o parent=eth1 ot_net
```

#### Step 2: Compose File

```yaml
name: edge-line1

services:
  mosquitto:
    image: eclipse-mosquitto:2
    restart: unless-stopped
    volumes:
      - ./mosquitto/mosquitto.conf:/mosquitto/config/mosquitto.conf:ro
      - ./mosquitto/passwd:/mosquitto/config/passwd:ro
      - mosquitto-data:/mosquitto/data
    healthcheck:
      test: ["CMD-SHELL", "nc -z localhost 1883 || exit 1"]
      interval: 15s
      timeout: 3s
      retries: 3
    networks: [data_net, uplink_net]
    mem_limit: 256m
    cpus: 0.5

  gateway:
    image: registry.example.com/edge/gateway:1.4.0
    restart: unless-stopped
    user: "10001:10001"
    read_only: true
    tmpfs: [/tmp]
    cap_drop: [ALL]
    security_opt: ["no-new-privileges:true"]
    environment:
      OPC_URL: opc.tcp://192.168.10.20:4840
      MQTT_HOST: mosquitto
    depends_on:
      mosquitto:
        condition: service_healthy
    networks:
      ot_net:
        ipv4_address: 192.168.10.50
      data_net: {}
    mem_limit: 256m
    cpus: 0.5
    logging:
      driver: json-file
      options: {max-size: "10m", max-file: "3"}

  influxdb:
    image: influxdb:2
    restart: unless-stopped
    environment:
      DOCKER_INFLUXDB_INIT_MODE: setup
      DOCKER_INFLUXDB_INIT_USERNAME: admin
      DOCKER_INFLUXDB_INIT_PASSWORD_FILE: /run/secrets/influx_password
      DOCKER_INFLUXDB_INIT_ORG: acme
      DOCKER_INFLUXDB_INIT_BUCKET: plant
      DOCKER_INFLUXDB_INIT_ADMIN_TOKEN_FILE: /run/secrets/influx_token
    secrets: [influx_password, influx_token]
    volumes:
      - influx-data:/var/lib/influxdb2
    networks: [data_net]
    mem_limit: 1g
    cpus: 1.0

  telegraf:
    image: telegraf:1.30
    restart: unless-stopped
    volumes:
      - ./telegraf/telegraf.conf:/etc/telegraf/telegraf.conf:ro
    environment:
      INFLUX_TOKEN_FILE: /run/secrets/influx_token
    secrets: [influx_token]
    depends_on: [mosquitto, influxdb]
    networks: [data_net]
    mem_limit: 256m

networks:
  ot_net:
    external: true
  data_net:
    driver: bridge
    internal: true
  uplink_net:
    driver: bridge

volumes:
  mosquitto-data:
  influx-data:

secrets:
  influx_password:
    file: ./secrets/influx_password.txt
  influx_token:
    file: ./secrets/influx_token.txt
```

Image tags shown are examples. Pin to the versions you have tested, and prefer digests in production. Reading a secret from a file requires that the image supports the `_FILE` convention. The InfluxDB image does for the variables shown. For Telegraf, mount the token and reference it in your configuration according to its documentation, or use an environment file with strict permissions.

#### Step 3: Telegraf Configuration

```toml
[[inputs.mqtt_consumer]]
  servers = ["tcp://mosquitto:1883"]
  topics = ["acme/baguio01/#"]
  username = "telegraf"
  password = "${MQTT_PASSWORD}"
  name_override = "telemetry"
  data_format = "json"
  tag_keys = ["unit", "q"]
  json_time_key = "ts"
  json_time_format = "unix_ms"

[[outputs.influxdb_v2]]
  urls = ["http://influxdb:8086"]
  token = "${INFLUX_TOKEN}"
  organization = "acme"
  bucket = "plant"
```

#### Step 4: Start and Verify

```bash
docker compose up -d
docker compose ps
docker compose logs -f gateway
```

**Output** (illustrative):

```text
NAME                     STATUS
edge-line1-mosquitto-1   Up 2 minutes (healthy)
edge-line1-gateway-1     Up 2 minutes (healthy)
edge-line1-influxdb-1    Up 2 minutes
edge-line1-telegraf-1    Up 2 minutes
```

### Kubernetes at the Edge

When multiple nodes, high availability, or GitOps tooling are required, a lightweight Kubernetes distribution is common.

#### Install K3s

```bash
# Server node
curl -sfL https://get.k3s.io | sh -

# Agent node (token from the server)
curl -sfL https://get.k3s.io | K3S_URL=https://server.example:6443 K3S_TOKEN=<token> sh -
```

#### Example Deployment

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: opcua-gateway
  namespace: edge
spec:
  replicas: 1
  strategy:
    type: Recreate          # avoid two subscribers publishing duplicates during updates
  selector:
    matchLabels: {app: opcua-gateway}
  template:
    metadata:
      labels: {app: opcua-gateway}
    spec:
      nodeSelector:
        site: baguio01
      containers:
        - name: gateway
          image: registry.example.com/edge/gateway@sha256:<digest>
          imagePullPolicy: IfNotPresent
          env:
            - name: OPC_URL
              value: opc.tcp://192.168.10.20:4840
            - name: MQTT_HOST
              value: mosquitto.edge.svc
          resources:
            requests: {cpu: 100m, memory: 128Mi}
            limits:   {cpu: 500m, memory: 256Mi}
          securityContext:
            runAsNonRoot: true
            runAsUser: 10001
            readOnlyRootFilesystem: true
            allowPrivilegeEscalation: false
            capabilities: {drop: ["ALL"]}
          livenessProbe:
            exec:
              command: ["python", "-c", "import os,sys,time; sys.exit(0 if time.time()-os.path.getmtime('/tmp/heartbeat')<60 else 1)"]
            initialDelaySeconds: 30
            periodSeconds: 30
          volumeMounts:
            - name: tmp
              mountPath: /tmp
      volumes:
        - name: tmp
          emptyDir: {}
```

Pods usually reach OT devices through the node's network routes. When pods must attach directly to an OT VLAN, a secondary-network mechanism (for example Multus with a macvlan or ipvlan attachment) or host networking is used [Inference: the right choice depends on the CNI, security policy, and OT network design].

#### GitOps Delivery

In **GitOps**, the desired state of the cluster lives in a Git repository, and an agent on the edge (such as Flux, Argo CD, or Rancher Fleet) pulls changes and reconciles. Pull-based delivery suits edge sites because the connection is outbound-only and the agent keeps converging when connectivity returns.

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant CI as CI Pipeline
    participant Reg as Registry
    participant Git as Git Repository
    participant Agent as Edge Agent
    participant Node as Edge Node
    Dev->>CI: Commit code
    CI->>CI: Build, test, scan, generate SBOM
    CI->>Reg: Push signed multi-arch image
    CI->>Git: Update image digest in manifests
    Agent->>Git: Poll for desired state
    Agent->>Reg: Pull image by digest and verify signature
    Agent->>Node: Start new container
    Node-->>Agent: Health check result
    alt Healthy
        Agent->>Git: Report success
    else Unhealthy
        Agent->>Node: Roll back to previous digest
    end
```

### Networking

| Option | Description | Use |
| --- | --- | --- |
| Bridge (default) | Containers on a private virtual network with NAT | Most internal services |
| Internal bridge | Bridge network with no external routing | Isolate data services from uplink |
| Macvlan / ipvlan | Container gets its own address on a physical network | Reach PLCs on an OT VLAN with a distinct IP |
| Host networking | Container shares the host network stack | Protocol discovery or performance needs; weaker isolation |
| Overlay / CNI plug-ins | Multi-node networking in Kubernetes | Cluster pod communication |

Design guidance:

- Use two network interfaces where possible: one in the OT zone, one for uplink, with the edge node as the controlled conduit between them.
- Allow only outbound connections to the cloud or data center, and publish no inbound ports.
- Apply network policies (or equivalent firewall rules) so that only the gateway can reach PLC addresses.
- Synchronize time (NTP or PTP) on the host, because containers use the host clock and timestamps feed data quality.
- Do not expose the container runtime's remote API (for example a Docker TCP socket) on any network.

### Storage and State

- **Volumes** persist data beyond container lifetimes. Use named volumes or dedicated paths on SSD storage.
- **Write endurance**: databases and buffers write continuously, so use industrial-grade SSDs and limit log verbosity. Documentation for K3s warns that SD cards and eMMC cannot handle the I/O load of etcd on ARM devices. [k3s](https://docs.k3s.io/installation/requirements)
- **Log rotation**: bound container log size (for example `max-size` and `max-file`) so logs cannot fill the disk.
- **Backups**: back up configuration and state that cannot be recreated from Git. Treat images and manifests as reproducible.
- **Store-and-forward buffers**: size them for the longest credible outage.

### Sizing and Reliability Calculations

#### Resource Budget

Allocatable capacity on a node is its capacity minus what the OS and platform reserve:

$$A = C - R_{sys} - R_{platform}$$

The sum of workload requests should not exceed $A$:

$$\sum_i r_i \le A$$

**Example**: a 4-core, 8 GB node reserves 0.5 cores and 1 GB for the OS and K3s, giving $A = 3.5$ cores and 7 GB. Requests of 0.1, 0.2, 0.5, 1.0, and 1.5 cores (total 3.3) and about 0.13, 0.25, 0.5, 2.0, and 3.0 GB (total about 5.9 GB) fit within $A$ with headroom.

#### Image Pull Time

For image size $S$ in megabytes and link bandwidth $BW$ in megabits per second:

$$T_{pull} = \frac{8 S}{BW}$$

**Example**: a 500 MB image over a 2 Mbit/s link takes $\frac{8 \times 500}{2} = 2000$ s (about 33 minutes). If only a 40 MB layer changes, a layered pull takes about 160 s. Small, well-structured layers and local registry mirrors matter on slow links.

#### Fleet Rollout Duration

With $N$ nodes updated in waves of $W$, where each wave takes $T_{wave}$ including health validation:

$$T_{rollout} = \left\lceil \frac{N}{W} \right\rceil \cdot T_{wave}$$

**Example**: $N = 200$, $W = 20$, $T_{wave} = 40$ minutes gives 10 waves, or about 400 minutes (6.7 hours).

#### Store-and-Forward Buffer Size

For sample rate $R$ (samples per second), size $S_{sample}$ (bytes), and outage duration $T_{out}$ (seconds):

$$B = R \cdot S_{sample} \cdot T_{out}$$

**Example**: $R = 5000$, $S_{sample} = 60$, $T_{out} = 7200$ gives $B = 2.16 \times 10^{9}$ bytes (2.16 GB) for a two-hour outage.

#### Availability and Self-Healing

Service availability from mean time between failures and mean time to repair:

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example**: with $MTBF = 720$ h, an automatic restart that recovers in 3 minutes ($MTTR = 0.05$ h) gives $A \approx 0.99993$. A manual recovery that takes 4 hours gives $A \approx 0.99448$. Restart policies, health checks, and automatic rollback reduce $MTTR$ at remote sites.

### Resource Management and Real-Time Behavior

- **CPU and memory limits** are enforced through cgroups. A container that exceeds its memory limit can be terminated by the kernel, so set limits from measured peaks plus margin.
- **CPU pinning** (for example cpuset) and isolating cores from the general scheduler reduce interference for latency-sensitive services.
- **Real-time kernels** (such as PREEMPT_RT) and careful tuning can bound latency for time-sensitive workloads. Containers do not provide determinism by themselves. Latency behavior should be measured on the target hardware under load [Inference: results vary by hardware, kernel, and workload].
- **Hard real-time and safety functions** should remain on the PLC or dedicated safety hardware.
- **Hardware access**: map devices explicitly (for example serial adapters with `--device`), and use GPU runtime toolkits for inference nodes. Avoid `--privileged`.

### Security

Containers increase the number of software components at the edge, so a security process is required.

| Area | Practice |
| --- | --- |
| Supply chain | Build in CI, generate an SBOM, scan for vulnerabilities, sign images, and verify signatures before running |
| Least privilege | Run as non-root, drop all capabilities and add back only what is needed, use read-only root filesystems, set `no-new-privileges`, keep the default seccomp profile |
| Isolation | Avoid privileged containers and host namespace sharing unless required. Consider rootless runtimes where supported |
| Secrets | Use runtime secrets or a secret manager. Do not bake credentials into images or Git |
| Network | Outbound-only connections, network policies, internal networks, and no exposed management APIs |
| Host hardening | Minimal, patched OS, secure boot, disk encryption, TPM-backed identity where available |
| Registry | Authenticated access, private mirrors, and scanning in the registry |
| Updates | Signed, staged rollouts with rollback and an audit trail |
| Governance | Align with IEC 62443 practices and any applicable regulation (for example the EU Cyber Resilience Act); verify obligations for your product and region |

Containers share the host kernel, so a kernel vulnerability can affect all workloads on the node. Patch the host OS on a defined schedule and consider additional isolation (such as VM boundaries) for untrusted or high-risk workloads.

### Observability and Operations

- **Health checks and restart policies** provide basic self-healing. Use liveness checks that reflect real function (for example "published within the last 60 seconds") rather than only "process is running."
- **Logs**: rotate locally, and forward selected logs when connectivity allows.
- **Metrics**: collect node and container metrics (CPU, memory, disk, restarts) with tools such as Prometheus exporters or OpenTelemetry collectors, and forward summaries centrally.
- **Heartbeats**: each node reports its version, uptime, and last update status so the fleet console can flag silent nodes.
- **Remote access**: prefer outbound tunnels or management agents over opening inbound ports.
- **Inventory**: track which image digest and configuration version runs at each site.

### Lifecycle, Updates, and Offline Operation

| Practice | Description |
| --- | --- |
| Versioning | Semantic versions for images and manifests. Deploy by digest |
| Rings and waves | Update a pilot site first, then progressively larger groups, with soak time between |
| Rollback | Keep the previous version available. Roll back automatically on failed health checks |
| OS updates | Use image-based or A/B partition updates where possible so a failed update reverts |
| Maintenance windows | Schedule disruptive updates around production, with approval under the site's management-of-change process |
| Offline updates | Support bundles (for example `docker save` archives or OCI layouts) delivered by removable media or a local registry |
| Local registry mirror | Cache images at the site so restarts and rescheduling do not depend on the WAN |
| Pre-pulled images | Use `IfNotPresent` pull policies and pre-stage images before cutover |
| Validation | In regulated industries, document verification and retain evidence for each release |

Disconnected operation should be a design requirement. Platforms differ in how long they tolerate disconnection. For example, Azure IoT Operations documents a maximum supported offline period of 72 hours, so longer outages need extra local retention and procedures. [microsoft](https://learn.microsoft.com/en-us/azure/iot-operations/overview-iot-operations)

### Design Patterns

| Pattern | Description |
| --- | --- |
| Protocol adapter (sidecar or dedicated container) | Isolate each protocol driver so failures and updates do not affect others |
| Store-and-forward | A local broker or queue persists data during WAN loss and replays on reconnect |
| Edge gateway with data plane and control plane separation | Keep data flows independent from management traffic |
| Blue/green or canary at the edge | Run the new version beside the old one and switch after health validation |
| Local registry mirror | Reduce WAN dependence for image pulls |
| GitOps pull | Edge agent converges to Git state over outbound connections |
| Offline-first | Every site-critical service works without cloud access |
| Immutable infrastructure | Replace rather than modify running containers and hosts |

### Alternatives and Complements

| Approach | Strength | Limitation |
| --- | --- | --- |
| Bare-metal services | Minimal overhead | Dependency conflicts, harder rollback, drift |
| Virtual machines | Strong isolation, supports mixed OSs | Higher resource use, slower updates |
| Containers | Reproducible, fast updates, dense | Shared kernel, requires image and registry practices |
| WebAssembly runtimes | Small footprint and sandboxing | Ecosystem is still developing for industrial protocols [Inference] |
| PLC-native runtimes | Deterministic, certified for control | Not meant for general analytics or third-party workloads |

### Common Pitfalls and Best Practices

**Pitfalls**

- Running containers as root or with `--privileged` for convenience.
- Using `latest` tags, so nodes at different sites run different code.
- Ignoring disk wear, with unbounded logs filling SSDs.
- Deploying a full Kubernetes distribution on hardware that cannot support it.
- Assuming constant connectivity for image pulls and configuration.
- Putting safety or hard real-time control logic on a container platform.
- Exposing the runtime API or management ports on the OT network.
- Skipping health checks, so a crashed or hung service stays down unnoticed.
- Updating all sites at once without a rollback path.
- Embedding secrets in images or Git repositories.

**Best Practices**

- Choose the simplest orchestrator that meets the fleet and availability needs.
- Build minimal, signed, multi-architecture images and deploy them by digest.
- Define resource requests and limits for every workload, and monitor actual usage.
- Isolate OT and uplink networks, and use outbound-only connectivity.
- Design for offline operation with local registries and store-and-forward buffering.
- Stage rollouts in waves with automatic health validation and rollback.
- Keep a patch process for the host OS, runtime, and base images.
- Document the node baseline (hardware, OS, runtime, versions) and review it regularly.

Behavior of runtimes, orchestrators, and vendor platforms varies by version and configuration. Validate designs on representative hardware in a non-production environment before deployment.

**Conclusion**

Containerization brings repeatable packaging, isolation, and fleet-scale operations to edge computing next to PLCs. It works best for connectivity, data processing, local storage, visualization, and analytics workloads that complement, rather than replace, deterministic control. A sound design pairs a right-sized orchestrator (Compose, K3s, or a vendor platform) with minimal signed images, hardened and segmented hosts, health-checked services, offline-capable updates, and staged rollouts with rollback. The container platform should be treated as part of the plant's operational technology, with the same attention to lifecycle, security, and change management as any other production system.

**Related Topics**

- OCI image and runtime specifications
- Lightweight Kubernetes distributions for edge (K3s, MicroShift, KubeEdge)
- GitOps tooling (Flux, Argo CD, Rancher Fleet)
- Immutable and image-based edge operating systems
- Software supply chain security (SBOM, image signing, SLSA)
- IEC 62443 requirements for edge devices and components
- Real-time Linux and CPU isolation
- GPU and accelerator access in containers for edge inference
- Vendor edge platforms (Siemens Industrial Edge, AWS IoT Greengrass, Azure IoT Operations)
- Virtualized PLCs and software-defined automation
- Fleet management and zero-touch provisioning
- Observability for distributed edge fleets

**Next Steps**

1. Define the node baseline: hardware, OS, runtime, and network layout for the target site.
2. Containerize one connector and one broker, and deploy them with Compose on a pilot node.
3. Add health checks, resource limits, log rotation, and a store-and-forward test with a simulated WAN outage.
4. Introduce a CI pipeline with scanning, SBOM generation, and signing, then pilot wave-based rollouts with rollback.