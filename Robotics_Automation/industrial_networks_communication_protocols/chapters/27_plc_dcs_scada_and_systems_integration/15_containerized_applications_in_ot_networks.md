## Containerized Applications in OT Networks


### Overview

Containerization packages an application and its user-space dependencies (libraries, runtimes, configuration) into a portable, immutable image that runs in an isolated process environment on a shared operating system kernel. In IT, containers are standard for microservices. In operational technology (OT) they are increasingly used for edge computing, protocol gateways, data collection, analytics, HMI/SCADA web components, and, in early deployments, virtualized controllers.

OT environments impose constraints that general IT practice does not account for:

- **Determinism:** control loops may need bounded latency and jitter, from milliseconds down to microseconds.
- **Longevity:** plants run for 15 to 30 years, and software must stay supportable and reproducible for that long.
- **Safety and availability:** an outage can mean production loss, equipment damage, or physical harm.
- **Segmentation:** networks are partitioned by the Purdue Model and the IEC 62443 zone/conduit model, with limited or no internet access.
- **Protocol diversity:** many industrial protocols are Layer 2 or multicast based, and they conflict with default container networking.
- **Change management:** software changes need validation, rollback plans, and sometimes regulatory approval.

**Key Points**

- Containers share the host kernel. They provide process isolation, not the hardware-level isolation of a virtual machine.
- Default container networking (NAT bridges) is often wrong for OT. Choose network drivers (macvlan, ipvlan, host, SR-IOV, Multus) deliberately.
- Containers fit Purdue Levels 2 to 3.5 well. Placement at Levels 0 to 1 (controllers) is limited, specialized, and vendor-dependent.
- Image supply-chain integrity, minimal images, and non-root execution are baseline requirements.
- Real-time workloads need a tuned host (PREEMPT_RT kernel, CPU isolation, pinned cores), not just a container.

### Container Fundamentals Refresher

A container is a Linux process (or process group) isolated by kernel features:

| Kernel feature | Role |
| --- | --- |
| **Namespaces** (pid, net, mnt, uts, ipc, user, cgroup) | Give each container its own view of processes, network stack, filesystem mounts, hostname, IPC, and user IDs |
| **cgroups** (v1/v2) | Limit and account for CPU, memory, I/O, and PIDs |
| **Capabilities** | Split root privileges into fine-grained units that can be dropped |
| **seccomp** | Filters the system calls a process may invoke |
| **LSMs** (AppArmor, SELinux) | Mandatory access control profiles |
| **Union/overlay filesystems** | Layer a read-only image with a thin writable layer |

Key terms used throughout this reference:

- **OCI image:** a layered, content-addressed (SHA-256 digest) filesystem bundle plus metadata, defined by the Open Container Initiative specification.
- **Container runtime:** the component that creates and runs containers (containerd, CRI-O, runc, crun, Podman).
- **Orchestrator:** software that schedules and manages containers across nodes (Kubernetes, K3s, MicroShift, Docker Swarm, Nomad). Single-node deployments often use Docker Compose or Podman with systemd (Quadlet).
- **Registry:** a server that stores and distributes images (Harbor, Quay, a self-hosted `registry:2`, or a vendor registry).

### Where Containers Fit in the Purdue Model

The **Purdue Model** (ISA-95 / Purdue Enterprise Reference Architecture) arranges industrial systems in hierarchical levels. Level 0 is the physical process, Level 1 basic control (PLCs, DCS controllers), Level 2 supervisory control (HMI, SCADA), Level 3 site operations (historians, MES), Level 3.5 the industrial demilitarized zone (IDMZ), and Levels 4 and 5 the enterprise and cloud. The **IEC 62443** standards define *zones* (groups of assets with common security requirements) and *conduits* (controlled communication paths between zones).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-labelledby="purdueTitle">
<title id="purdueTitle">Container Placement Across the Purdue Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Container Placement Across the Purdue Model (svg_diagram)</text>
<rect x="20" y="45" width="720" height="62" fill="#e8f0fe" stroke="#3367d6" />
<text x="32" y="66" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 4/5: Enterprise and Cloud</text>
<text x="32" y="86" font-family="Arial, sans-serif" font-size="12" fill="#222222">CI/CD pipeline, master registry, SBOM and vulnerability scanning, fleet management</text>
<text x="32" y="101" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: common (build and distribution side)</text>
<rect x="20" y="115" width="720" height="62" fill="#fff4e5" stroke="#e08a00" />
<text x="32" y="136" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ (IDMZ)</text>
<text x="32" y="156" font-family="Arial, sans-serif" font-size="12" fill="#222222">Registry mirror/proxy, update broker, brokered remote access, data diode or relay</text>
<text x="32" y="171" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: common (no direct Level 4 to Level 3 and below paths)</text>
<rect x="20" y="185" width="720" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="32" y="206" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="32" y="226" font-family="Arial, sans-serif" font-size="12" fill="#222222">Orchestrator control plane, historian, MES, analytics, local registry, monitoring stack</text>
<text x="32" y="241" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: very common (data center style clusters)</text>
<rect x="20" y="255" width="720" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="32" y="276" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: Supervisory Control</text>
<text x="32" y="296" font-family="Arial, sans-serif" font-size="12" fill="#222222">SCADA/HMI servers, web HMI, OPC UA aggregation, alarm services, edge gateways</text>
<text x="32" y="311" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: common and growing (industrial edge devices)</text>
<rect x="20" y="325" width="720" height="62" fill="#fce8e6" stroke="#d93025" />
<text x="32" y="346" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="32" y="366" font-family="Arial, sans-serif" font-size="12" fill="#222222">PLCs, DCS controllers, safety controllers; virtual PLC runtimes on real-time hosts</text>
<text x="32" y="381" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: limited, vendor-specific, requires real-time tuning; never for safety functions</text>
<rect x="20" y="395" width="720" height="62" fill="#f1f3f4" stroke="#5f6368" />
<text x="32" y="416" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0: Physical Process</text>
<text x="32" y="436" font-family="Arial, sans-serif" font-size="12" fill="#222222">Sensors, actuators, drives, I/O</text>
<text x="32" y="451" font-family="Arial, sans-serif" font-size="12" fill="#222222">Containers: not applicable (embedded firmware)</text>
</svg>

### Reference Architecture

A typical containerized OT deployment separates the **build and distribution path** (top-down, through the IDMZ) from the **runtime data path** (bottom-up, from devices to applications).

```mermaid
flowchart TD
    subgraph L45["Level 4/5 Enterprise and Cloud"]
        CI["CI/CD Pipeline"]
        MR["Master Registry"]
        CI --> MR
    end
    subgraph L35["Level 3.5 IDMZ"]
        RP["Registry Mirror / Proxy"]
        MR -->|"signed images"| RP
    end
    subgraph L3["Level 3 Site Operations"]
        LR["Local Registry"]
        OR["Orchestrator Control Plane"]
        HI["Historian / Analytics"]
        RP --> LR
        LR --> OR
    end
    subgraph L2["Level 2 Supervisory"]
        EN1["Edge Node A"]
        EN2["Edge Node B"]
        OR --> EN1
        OR --> EN2
        EN1 --> C1["OPC UA Gateway Container"]
        EN1 --> C2["MQTT Broker Container"]
        EN2 --> C3["Protocol Converter Container"]
        C2 --> HI
    end
    subgraph L1["Level 1 Control"]
        PLC1["PLC 1"]
        PLC2["DCS Controller"]
    end
    C1 -->|"OPC UA / S7 / EtherNet/IP"| PLC1
    C3 -->|"Modbus TCP"| PLC2
```

**Design principles**

1. **Pull, never push, across the IDMZ.** Edge nodes pull images from a local registry that mirrors approved, signed content.
2. **Immutable infrastructure.** Containers are replaced, never patched in place.
3. **Declarative configuration.** Desired state lives in version control (GitOps), and every change is traceable.
4. **Local autonomy.** The plant must keep running if the link to Level 4 or the orchestrator control plane fails.

### Host Platforms and Operating Systems

| Platform class | Examples | Typical use |
| --- | --- | --- |
| **Industrial edge devices** | Vendor edge boxes (Siemens Industrial Edge, Rockwell, Moxa, Advantech, Cisco IOx-capable switches and routers) | Gateways, data collection, local analytics |
| **Industrial PCs** | Fanless x86/ARM IPCs with Linux | Containerized SCADA, protocol gateways, vPLC hosts |
| **Rack/blade servers** | Level 3 virtualization clusters | Orchestrator, historian, MES, registries |
| **Embedded Linux** | Yocto-based, balenaOS, Ubuntu Core, Red Hat Device Edge | Appliance style deployments with atomic updates |
| **Hypervisor guests** | VMs running Docker or K3s | Combining VM isolation with container agility |

**Host OS choices.** Minimal, image-based or immutable distributions (for example Flatcar, Fedora CoreOS, RHEL for Edge, Ubuntu Core) reduce attack surface and make host updates atomic with rollback. General-purpose distributions work but need hardening and a disciplined patch process.

[Inference] Many plants run a hybrid. Stateful, certified applications stay in VMs, while newer edge workloads move to containers. Hypervisor-plus-container nesting is common, but the right ratio depends on the organization's validation processes.

### Container Networking for OT

Networking is the most common source of failed OT container projects. Default Docker behavior places containers on a private NAT bridge, which breaks many industrial patterns.

#### Network Driver Comparison

| Driver / approach | Behavior | OT suitability |
| --- | --- | --- |
| **bridge (NAT)** | Private subnet, published ports via DNAT | Fine for internal services (broker, database). Poor for devices that must reach the container by its own IP, and for multicast/broadcast protocols |
| **host** | Container shares host network stack | Simple, no NAT overhead, works for multicast/L2 discovery. Loses network isolation and risks port conflicts |
| **macvlan** | Container gets its own MAC and IP on the physical network or a VLAN sub-interface | Good fit: container appears as a distinct node on the OT subnet. The host cannot reach its own macvlan containers without an extra shim interface |
| **ipvlan (L2/L3)** | Containers share the parent MAC, with separate IPs | Useful when switches limit MAC addresses per port (port security) |
| **SR-IOV / DPDK** | Virtual functions passed directly to a container | Lowest latency and jitter. Needs NIC support and orchestrator plugins |
| **Multus (Kubernetes)** | Attaches multiple network interfaces to a Pod | Separates the cluster network from OT-facing interfaces, with VLANs per interface |
| **overlay (VXLAN)** | Encapsulated multi-host network | Usually unsuitable for OT data paths because of encapsulation overhead. Acceptable for cluster-internal control traffic |

#### Protocol-Specific Considerations

| Protocol | Transport characteristics | Container networking implication |
| --- | --- | --- |
| Modbus TCP | TCP 502, client-initiated | Works on bridge with egress allowed. A macvlan IP simplifies firewall rules |
| OPC UA | TCP 4840 (default), client/server and PubSub | Server needs a stable, resolvable endpoint (certificate hostnames must match). PubSub over UDP multicast needs host or macvlan networking |
| MQTT / Sparkplug B | TCP 1883 / 8883 (TLS) | Broker-friendly on bridge. Publish with a fixed port or ingress |
| EtherNet/IP | TCP 44818 explicit, UDP 2222 implicit (I/O), multicast | Implicit I/O and multicast need L2 adjacency: macvlan or host |
| PROFINET | Layer 2 (EtherType 0x8892), DCP discovery | Cannot be routed or NATed. Needs a direct L2 attachment (macvlan on a VLAN, or passing a NIC through) |
| S7comm / S7comm-plus | TCP 102 | Standard TCP, works through NAT |
| BACnet/IP | UDP 47808, broadcast | Broadcast discovery needs L2 adjacency or a BBMD |

**Key Points**

- Anything that depends on Layer 2 frames, broadcasts, or multicast needs L2 access (macvlan, ipvlan L2, host networking, or NIC passthrough).
- VLAN tagging is handled with sub-interfaces (for example `eth1.20`) used as the macvlan parent.
- Document the IP plan so container addresses fit existing OT addressing and firewall rules.

#### Example: Macvlan on an OT VLAN

```bash
# Create a VLAN sub-interface on the OT-facing NIC (VLAN 20)
sudo ip link add link eth1 name eth1.20 type vlan id 20
sudo ip link set eth1.20 up

# Create a Docker macvlan network attached to the VLAN sub-interface
docker network create -d macvlan \
  --subnet=192.168.20.0/24 \
  --gateway=192.168.20.1 \
  --ip-range=192.168.20.192/27 \
  -o parent=eth1.20 \
  ot_vlan20

# Host-to-container reachability shim (host cannot reach macvlan containers directly)
sudo ip link add macvlan-shim link eth1.20 type macvlan mode bridge
sudo ip addr add 192.168.20.190/32 dev macvlan-shim
sudo ip link set macvlan-shim up
sudo ip route add 192.168.20.192/27 dev macvlan-shim
```

**Output (illustrative)**

```text
$ docker network inspect ot_vlan20 --format '{{.Driver}} {{(index .IPAM.Config 0).Subnet}}'
macvlan 192.168.20.0/24
```

[Unverified] Some managed switches and virtualized hosts restrict promiscuous mode or multiple MAC addresses per port. Validate macvlan behavior on the specific hardware, and consider ipvlan if port security blocks it.

### Example: Containerized Edge Gateway Stack

The following Docker Compose file deploys a protocol gateway, an MQTT broker, and a telemetry forwarder with hardened runtime settings. Image names are placeholders.

```yaml
name: ot-edge-gateway

networks:
  ot_vlan20:            # OT-facing: reaches PLCs
    external: true
  data_internal:        # Internal-only: service to service
    driver: bridge
    internal: true

volumes:
  broker_data:
  gw_state:

services:
  opcua-gateway:
    image: registry.plant.local/ot/opcua-gateway:1.4.2@sha256:<digest>
    user: "10001:10001"
    read_only: true
    cap_drop: [ALL]
    security_opt:
      - no-new-privileges:true
    pids_limit: 200
    mem_limit: 512m
    cpus: 1.0
    tmpfs:
      - /tmp:size=32m,noexec,nosuid
    volumes:
      - gw_state:/var/lib/gateway
      - ./config/gateway.yaml:/etc/gateway/gateway.yaml:ro
      - ./pki:/etc/gateway/pki:ro
    networks:
      ot_vlan20:
        ipv4_address: 192.168.20.200
      data_internal: {}
    healthcheck:
      test: ["CMD", "/usr/local/bin/healthcheck"]
      interval: 15s
      timeout: 3s
      retries: 3
    restart: unless-stopped
    logging:
      driver: local
      options: { max-size: "10m", max-file: "5" }

  mqtt-broker:
    image: registry.plant.local/ot/mosquitto:2.0.18@sha256:<digest>
    user: "1883:1883"
    read_only: true
    cap_drop: [ALL]
    security_opt:
      - no-new-privileges:true
    mem_limit: 256m
    volumes:
      - broker_data:/mosquitto/data
      - ./config/mosquitto.conf:/mosquitto/config/mosquitto.conf:ro
    networks:
      - data_internal
    restart: unless-stopped

  telemetry-forwarder:
    image: registry.plant.local/ot/forwarder:0.9.7@sha256:<digest>
    user: "10002:10002"
    read_only: true
    cap_drop: [ALL]
    security_opt:
      - no-new-privileges:true
    mem_limit: 256m
    depends_on:
      - mqtt-broker
    networks:
      - data_internal
    restart: unless-stopped
```

**Notes on this design**

- The gateway is the only container with a leg on the OT VLAN, so the attack surface toward Level 1 is a single, well-defined service.
- The broker and forwarder sit on an `internal: true` network with no external routing. Egress toward Level 3 needs an explicit design (a second interface, or a published port on a dedicated bridge).
- Images are pinned by digest. A tag alone can be re-pointed to different content.
- Resource limits protect neighbors from a runaway container.

### A Minimal Hardened Image

```dockerfile
# Build stage
FROM golang:1.22-bookworm AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/gateway ./cmd/gateway

# Runtime stage: distroless, non-root, no shell or package manager
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/gateway /usr/local/bin/gateway
USER nonroot:nonroot
EXPOSE 4840
ENTRYPOINT ["/usr/local/bin/gateway"]
```

**Key Points**

- Multi-stage builds keep compilers and build tools out of the production image.
- Distroless or minimal base images shrink the vulnerability surface and the Software Bill of Materials (SBOM).
- Fixed UIDs make volume permissions and audits predictable.

### Orchestration at the Edge: Kubernetes Patterns

Full Kubernetes is heavy for small edge nodes. Lightweight distributions (K3s, MicroShift, k0s) run in a few hundred megabytes of memory, though exact footprints vary by version and workload.

#### Attaching an OT VLAN with Multus

```yaml
apiVersion: k8s.cni.cncf.io/v1
kind: NetworkAttachmentDefinition
metadata:
  name: ot-vlan20
  namespace: ot-edge
spec:
  config: |
    {
      "cniVersion": "0.3.1",
      "type": "macvlan",
      "master": "eth1.20",
      "mode": "bridge",
      "ipam": {
        "type": "static",
        "addresses": [{ "address": "192.168.20.201/24" }]
      }
    }
```

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: opcua-gateway
  namespace: ot-edge
spec:
  replicas: 1
  strategy:
    type: Recreate          # Avoids two instances holding the same device session or IP
  selector:
    matchLabels: { app: opcua-gateway }
  template:
    metadata:
      labels: { app: opcua-gateway }
      annotations:
        k8s.v1.cni.cncf.io/networks: ot-vlan20
    spec:
      nodeSelector:
        plant.example/zone: line-3
      securityContext:
        runAsNonRoot: true
        seccompProfile: { type: RuntimeDefault }
      containers:
        - name: gateway
          image: registry.plant.local/ot/opcua-gateway:1.4.2@sha256:<digest>
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities: { drop: ["ALL"] }
          resources:
            requests: { cpu: "1", memory: 512Mi }
            limits:   { cpu: "1", memory: 512Mi }   # requests == limits gives Guaranteed QoS
          livenessProbe:
            tcpSocket: { port: 4840 }
            periodSeconds: 15
```

#### Default-Deny NetworkPolicy

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-all
  namespace: ot-edge
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-broker-ingress-from-gateway
  namespace: ot-edge
spec:
  podSelector:
    matchLabels: { app: mqtt-broker }
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels: { app: opcua-gateway }
      ports:
        - { protocol: TCP, port: 8883 }
```

[Unverified] NetworkPolicy applies to the primary cluster network. Secondary interfaces attached through Multus are generally *not* governed by standard NetworkPolicy unless the CNI or an additional policy mechanism supports it. Confirm enforcement for the specific CNI chain, and add switch ACLs or firewall rules for secondary interfaces.

**Edge orchestration considerations**

- **Control plane placement.** Run the control plane at Level 3 (or on a redundant pair of nodes at the site), and make workers tolerant of control-plane loss. Running workloads keep running when the control plane is unreachable, but they will not be rescheduled.
- **Single-node clusters.** Many sites run one-node K3s or plain Compose for simplicity. There is no failover, so the plan for hardware failure must be explicit.
- **GitOps agents** (Flux, Argo CD) pull desired state from a repository mirrored inside the plant.

### Real-Time and Determinism

Containers do not add a hypervisor layer, so their CPU overhead is small. Determinism, however, depends on the host kernel, scheduler, interrupts, and cache and memory contention, none of which a container isolates by default.

#### Latency Budget

For a control loop with cycle time $T_{cycle}$, the end-to-end path must satisfy:

$$L_{total} = L_{sense} + L_{net} + L_{sched} + L_{proc} + L_{actuate} \le T_{cycle}$$

where $L_{sched}$ is the scheduling delay of the containerized process, and $L_{proc}$ is its computation time. Jitter is characterized by:

$$J = t_{max} - t_{min}$$

measured over the observation window. The design target is the worst case, not the average, so the tail of the latency distribution (for example the 99.99th percentile or the maximum) is what matters.

#### Host Tuning Techniques

| Technique | Purpose |
| --- | --- |
| **PREEMPT_RT kernel** | Makes most kernel code preemptible, reducing worst-case scheduling latency |
| **`isolcpus`, `nohz_full`, `rcu_nocbs`** | Remove cores from the general scheduler, tick, and RCU callbacks |
| **IRQ affinity** | Keep device interrupts off the real-time cores |
| **cgroup `cpuset`** | Pin containers to specific cores and NUMA nodes |
| **`SCHED_FIFO` / `SCHED_RR`** | Real-time scheduling policies (needs `CAP_SYS_NICE` or an rtprio limit for the container) |
| **Memory locking and hugepages** | Avoid page faults and swapping |
| **Disabling deep C-states and frequency scaling** | Avoid wake-up latency |
| **Kubernetes CPU Manager (static policy)** | Gives Guaranteed-QoS Pods with integer CPU requests exclusive cores |
| **Time-Sensitive Networking (TSN) NICs** | Hardware timestamping and scheduled traffic, with PTP (IEEE 1588) for time sync |

#### Example: Pinning a Real-Time Container

```bash
# Kernel command line (example): isolate cores 2-3 for real-time work
# isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0,1

docker run -d --name rt-app \
  --cpuset-cpus="2,3" \
  --cap-add=SYS_NICE \
  --ulimit rtprio=90 \
  --ulimit memlock=-1 \
  --memory=1g --memory-swap=1g \
  registry.plant.local/ot/rt-app:2.1.0@sha256:<digest>

# Measure scheduling latency on the isolated cores (from the host)
sudo cyclictest --mlockall --smp --priority=80 --interval=1000 \
  --distance=0 --affinity=2-3 --duration=1h --histogram=200
```

**Output (illustrative format, values depend on hardware)**

```text
T: 0 ( 1234) P:80 I:1000 C:3600000 Min:  3 Act:  5 Avg:  6 Max:  38
T: 1 ( 1235) P:80 I:1000 C:3600000 Min:  3 Act:  4 Avg:  6 Max:  41
```

#### Virtual PLCs

Several vendors offer software PLC runtimes that run on Linux, some as containers or container-like packages (for example CODESYS Control for Linux, vendor virtual-PLC products). The runtime typically needs real-time scheduling, access to a deterministic fieldbus or TSN interface, and often a vendor-supported host configuration.

[Inference] Virtual PLCs in containers are best treated as supported-configuration products rather than a generic "any PLC in Docker" approach. Check the vendor's validated host, kernel, and hardware matrix. Behavior varies by vendor and version.

**Key Points**

- A container cap on CPU (for example `--cpus=1.0`) uses CFS bandwidth throttling, which can introduce latency spikes for latency-sensitive loops. Prefer cpuset pinning for real-time workloads.
- Test with the full production load, because noisy neighbors on shared caches and memory buses can dominate worst-case latency.
- Safety-rated functions (SIL/PL-rated logic) must stay on certified safety hardware.

### State, Storage, and Data Continuity

| Concern | Pattern |
| --- | --- |
| **Configuration** | Mount as read-only files or ConfigMaps. Keep in version control |
| **Secrets and certificates** | Use orchestrator secrets, a vault, or a hardware root of trust (TPM). Never bake into images |
| **Persistent data** | Named volumes or PersistentVolumes on redundant local storage. Back up on a schedule |
| **Store-and-forward** | Buffer telemetry locally (broker persistence, local queue, or embedded database) so uplink loss does not lose data |
| **Time-series and historian data** | Prefer a purpose-built historian or time-series database with explicit retention |
| **Logs** | Rotate locally (size caps), then ship to a central collector through an allowed conduit |

Buffer sizing for store-and-forward follows:

$$B_{min} = R_{data} \times T_{outage}$$

where $R_{data}$ is the sustained data rate (bytes per second) and $T_{outage}$ is the longest uplink outage the design must survive. Add a safety margin for bursts.

### Security

Containers change the attack surface but do not remove OT security requirements. The IEC 62443 series applies: 62443-3-3 defines system security requirements by Security Level (SL 1 to 4) across foundational requirements, and 62443-4-1 and 4-2 cover secure development lifecycle and component requirements, which matter for vendor-supplied images.

#### Threat Model Highlights

| Threat | Mitigation |
| --- | --- |
| **Container escape** (kernel exploit, misconfiguration) | Keep kernels patched. Run non-root. Drop capabilities. Apply seccomp and AppArmor/SELinux. Avoid `--privileged`. Consider sandboxed runtimes (gVisor, Kata Containers) for untrusted workloads |
| **Malicious or vulnerable image** | Signed images, pinned digests, vulnerability scanning, SBOMs, a curated internal registry |
| **Excessive host access** | Never mount the Docker socket into a container. Avoid `hostPath` and `hostNetwork` unless required |
| **Lateral movement** | Default-deny network policies, separate VLANs, firewall rules per container IP, no flat networks |
| **Secrets exposure** | Short-lived credentials, mutual TLS, secret stores |
| **Supply-chain compromise** | Reproducible builds, provenance attestations (SLSA), verification at admission |
| **Orchestrator compromise** | Restrict API access, enable RBAC, audit logging, mTLS between components, network isolation of the control plane |

#### Image Signing and Verification

```bash
# Build, scan, generate SBOM, sign (one possible toolchain)
docker build -t registry.plant.local/ot/opcua-gateway:1.4.2 .
trivy image --severity HIGH,CRITICAL --exit-code 1 registry.plant.local/ot/opcua-gateway:1.4.2
syft registry.plant.local/ot/opcua-gateway:1.4.2 -o spdx-json > sbom.spdx.json
docker push registry.plant.local/ot/opcua-gateway:1.4.2
cosign sign --key cosign.key registry.plant.local/ot/opcua-gateway:1.4.2
cosign verify --key cosign.pub registry.plant.local/ot/opcua-gateway:1.4.2
```

An admission controller (for example Kyverno or OPA Gatekeeper) can enforce that only signed images from the approved registry are scheduled.

#### Runtime Hardening Checklist

- Non-root user, read-only root filesystem, `no-new-privileges`
- All capabilities dropped, then only specific ones added back with justification
- Default or custom seccomp profile, and an LSM profile
- Memory, CPU, and PID limits on every container
- No `latest` tags, and digest pinning for production
- Host OS minimized, with an immutable or atomically updated design where possible
- Centralized audit logging of orchestrator and runtime events
- Time synchronization (NTP or PTP) on all nodes, so logs and certificate validity are consistent

#### Network Security Controls

- Segment by zone: one VLAN or interface per security zone, with firewalls enforcing conduits.
- Use TLS everywhere the protocol supports it (OPC UA SecureChannel with signed and encrypted messages, MQTT over TLS, HTTPS for management).
- Limit the registry, orchestrator, and management interfaces to a dedicated management network.
- Treat Layer 2 attachments (macvlan, passthrough) as extending the OT network into the container. Apply the same port security and ACL policy as for a physical device.

### Lifecycle: CI/CD, Updates, and Validation

OT change management is slower and more formal than IT release practice. The goal is to keep the benefits of repeatable, auditable builds while honoring plant processes (maintenance windows, validation, regulatory records).

```mermaid
sequenceDiagram
    participant Dev as Developer / Vendor
    participant CI as CI Pipeline (L4/5)
    participant Reg as Master Registry
    participant DMZ as IDMZ Mirror (L3.5)
    participant Site as Site Registry (L3)
    participant Node as Edge Node (L2)
    Dev->>CI: Commit and tag release
    CI->>CI: Build, test, scan, SBOM, sign
    CI->>Reg: Push signed image
    Reg->>DMZ: Replicate approved image
    Note over DMZ: Quarantine and approval gate
    DMZ->>Site: Release to plant after approval
    Site->>Node: Pull during maintenance window
    Node->>Node: Verify signature, start new version
    alt Health checks pass
        Node-->>Site: Report success
    else Health checks fail
        Node->>Node: Roll back to previous digest
        Node-->>Site: Report rollback
    end
```

**Practices**

- **Environments:** development, test (ideally with simulated or hardware-in-the-loop PLCs), staging, and production, with promotion by digest rather than rebuild.
- **Offline and air-gapped sites:** transfer images as OCI archives (`docker save`, `skopeo copy` to `oci-archive`) with signatures and checksums, and load them into the local registry.
- **Rollback:** keep the previous image digest and configuration available locally, and prefer atomic switchover (blue/green, or Recreate for singletons).
- **Version control of everything:** Compose files, manifests, PLC project versions that the containerized services interface with, and certificate inventories.
- **Validation:** regulated industries (pharmaceutical, food, nuclear, utilities) may require documented validation and change control for each release. Automation helps produce evidence (test results, SBOMs, signatures).
- **Support lifecycle:** align base image and host OS support windows with the plant's expected lifetime, and plan for periodic rebuilds because unpatched images accumulate known vulnerabilities.

### Observability

| Layer | Signals | Common tooling |
| --- | --- | --- |
| **Host** | CPU, memory, disk, temperature, clock offset, NIC errors | Node exporter, vendor agents |
| **Container** | Resource use, restarts, OOM kills, health status | cAdvisor, orchestrator metrics |
| **Application** | Connection state to PLCs, read/write latency, error rate, queue depth | Prometheus-style metrics endpoints |
| **Network** | Flow data, protocol anomalies, passive OT monitoring | Switch mirror ports, OT-aware IDS |
| **Logs** | Structured events with time and correlation IDs | Local rotation, forwarder to a central collector |

Instrument protocol gateways with domain-specific indicators, such as the age of the last successful poll, the number of stale tags, and the session reconnect count, in addition to generic container metrics. Alerts should reach operators through the plant's existing alarm channels.

### Availability and High Availability

If a single instance has availability $a$, then $N$ independent redundant instances provide:

$$A = 1 - (1 - a)^N$$

For example, with $a = 0.99$ and $N = 2$, $A = 1 - 0.01^2 = 0.9999$. This holds only when failures are independent and failover is instantaneous. In practice the failover time, shared dependencies (power, switch, storage), and split-brain risk reduce it.

**Patterns**

- **Active/standby with a virtual IP**, for services that must expose one stable address to field devices.
- **Active/active behind a load balancer**, for stateless services such as MQTT broker clusters or API gateways.
- **Leader election** for gateways that must hold exclusive sessions to a device (for example a single OPC UA subscription owner).
- **Node anti-affinity** so replicas land on separate hardware.
- **Local persistence plus replay** so a failover does not lose buffered data.

**Where not to containerize (or to proceed only with vendor support)**

- Safety instrumented functions and certified safety logic.
- Hard real-time control with microsecond-level determinism on unvalidated general-purpose hardware.
- Applications whose vendors do not support container deployment, because it may void support or certification.
- Software that needs direct, exclusive access to proprietary hardware (dongles, special PCI cards) without a validated passthrough procedure.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using default bridge networking for L2 or multicast protocols | Discovery fails, I/O connections cannot be established | Use macvlan, ipvlan L2, or host networking |
| macvlan host isolation | Host or management tooling cannot reach containers | Add a macvlan shim interface on the host |
| Running containers as root or with `--privileged` | Easier container escape and host compromise | Non-root, dropped capabilities, explicit device mappings |
| `latest` tags and unpinned images | Unreviewed changes appear at restart | Pin by digest, and promote through environments |
| CPU limits on real-time loops | Throttling-induced jitter | Pin with cpuset, use Guaranteed QoS, avoid CFS quota for critical loops |
| Clock drift between nodes | TLS and OPC UA certificate failures, misordered logs | Run NTP or PTP, and monitor offset |
| Unbounded logs or volumes | Disk full, node failure | Log rotation, volume quotas, alerts |
| Dependence on cloud registries at runtime | Restart fails when the uplink is down | Local registry with pre-pulled images |
| Overlay networks on the OT data path | Added latency, MTU issues, harder troubleshooting | Keep OT data on direct L2/L3 interfaces |
| MTU mismatches (VLAN tags, overlays) | Fragmentation or silent drops | Verify end-to-end MTU, including encapsulation overhead |
| Orchestrator upgrades during production | Unplanned restarts | Schedule within maintenance windows, and test in staging |
| Ignoring vendor support statements | Loss of support or certification | Confirm supported platforms with each vendor |

### Practical Deployment Workflow

1. **Inventory and classify** workloads by Purdue level, protocols, latency needs, and safety impact.
2. **Select the platform** (industrial edge device, IPC, or server cluster) and the host OS strategy.
3. **Design the network**: VLANs, IP plan, interface per zone, firewall conduits, time source.
4. **Define the supply chain**: build pipeline, signing, SBOM, registry hierarchy through the IDMZ.
5. **Harden** images, runtime settings, and the host.
6. **Prototype** against simulators or a lab PLC, and measure latency and jitter under load.
7. **Plan operations**: monitoring, alerting, backup, rollback, disaster recovery.
8. **Pilot** on a non-critical line, document results, and expand incrementally.

### Conclusion

Containerized applications bring repeatable deployments, resource isolation, rapid rollback, and a consistent software supply chain to OT environments, particularly at Purdue Levels 2 and 3 where protocol gateways, SCADA components, analytics, and data brokers live. Success depends on adapting IT container practice to OT constraints: choosing network drivers that preserve Layer 2 semantics, tuning hosts for bounded latency where needed, enforcing IEC 62443-aligned segmentation and image integrity, and fitting releases into plant change management. Control logic with hard real-time or safety responsibilities remains the domain of certified controllers and vendor-supported virtual PLC offerings.

### Related Topics

**Related Topics**

- Virtual PLCs and Software-Defined Automation
- Industrial Edge Computing Architectures
- OPC UA Pub/Sub and Information Modeling
- MQTT and Sparkplug B Architecture
- Time-Sensitive Networking (TSN) and PTP Time Synchronization
- IEC 62443 Zones, Conduits, and Security Levels
- IDMZ Design and Secure Remote Access
- Kubernetes for Edge and GitOps for OT
- NAMUR Open Architecture (NOA) and Open Process Automation (O-PAS)
- OT Network Monitoring and Passive Intrusion Detection
- Software Bill of Materials and Supply-Chain Security for Industrial Software