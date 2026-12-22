## Mobile Edge Computing


### Overview

**Mobile Edge Computing (MEC)** places compute, storage, and networking resources inside or adjacent to the access network (cellular base stations, aggregation sites, or on-premises radio networks) so that applications run milliseconds away from devices rather than in a distant cloud region. ETSI originally defined it as *Mobile* Edge Computing and later renamed it **Multi-access Edge Computing** to cover non-cellular access (Wi-Fi, fixed). In 3GPP terminology the closely related concept is *Edge Computing* in 5G (Release 15 onward; 3GPP TS 23.501 and TS 23.548). Specifications evolve, so verify clause numbers and feature availability against the release you target.

For robotics and automation, MEC provides an intermediate compute tier between the robot and the cloud:

- **Offloading** heavy workloads (SLAM, 3D perception, path planning, fleet optimization) from battery- and weight-constrained robots.
- **Low and bounded latency** for supervisory and teleoperation loops over 5G or Wi-Fi.
- **Data locality**, keeping raw sensor streams on site for privacy, bandwidth, and regulatory reasons.
- **Resilience**, since local MEC hosts can keep operating when the WAN is degraded.

Hard real-time control loops (kHz servo loops, safety functions) remain on the robot or on a wired real-time controller. MEC targets soft real-time loops in roughly the 10 ms to several hundred ms range, depending on radio, transport, and workload [Inference: achievable figures depend on deployment].

### Core Concepts

| Term | Meaning |
| --- | --- |
| **MEC Host** | Compute node (virtualization infrastructure plus MEC platform) that runs MEC applications |
| **MEC Platform (MEP)** | Provides service registry, traffic rules, DNS rules, and service APIs to applications |
| **MEC Orchestrator (MEO)** | System-level function managing app packages, placement, and lifecycle across hosts |
| **MEC Platform Manager (MEPM)** | Host-level management of the platform and application lifecycle |
| **MEC Application** | Containerized or VM workload serving devices (for example a perception service) |
| **UPF (User Plane Function)** | 5G core data-plane element; can be deployed at the edge to steer traffic locally |
| **Local Breakout (LBO)** | Routing selected traffic to the local edge instead of the central core |
| **Network Slice** | Logical network with its own QoS and isolation characteristics |
| **Private 5G (NPN)** | Non-Public Network operated by or for an enterprise, often with on-prem UPF and MEC |

Standards references (verify current versions): ETSI GS MEC 003 (framework and reference architecture), MEC 010 (management), MEC 011 (platform application enablement), MEC 012 (Radio Network Information Service), MEC 013 (Location API), MEC 015 (bandwidth management), and MEC 021 (application mobility). 3GPP defines edge enabling architecture in TS 23.558 (Enabling Edge Applications) [Unverified: confirm the exact current numbering].

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 440" width="100%" role="img" aria-labelledby="mec1">
<title id="mec1">MEC Reference Architecture for Robotics (svg_diagram)</title>
<rect x="0" y="0" width="960" height="440" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">MEC Reference Architecture for Robotics (svg_diagram)</text>
<rect x="20" y="60" width="170" height="120" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="105" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Robots / AMRs</text>
<text x="105" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">5G/Wi-Fi 6 modem</text>
<text x="105" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Onboard real-time</text>
<text x="105" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">control + sensors</text>
<rect x="220" y="60" width="150" height="120" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="295" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">RAN</text>
<text x="295" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">gNB / small cells /</text>
<text x="295" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Wi-Fi APs</text>
<rect x="400" y="50" width="330" height="190" rx="8" fill="#fdf1e0" stroke="#c98a2b" />
<text x="565" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">MEC Host (on-prem / far edge)</text>
<rect x="415" y="88" width="140" height="60" rx="6" fill="#ffffff" stroke="#c98a2b" />
<text x="485" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">UPF (local</text>
<text x="485" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">breakout)</text>
<rect x="575" y="88" width="140" height="60" rx="6" fill="#ffffff" stroke="#c98a2b" />
<text x="645" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">MEC Platform</text>
<text x="645" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">(services, rules)</text>
<rect x="415" y="160" width="300" height="64" rx="6" fill="#ffffff" stroke="#c98a2b" />
<text x="565" y="184" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">MEC Apps: SLAM, perception (GPU),</text>
<text x="565" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">fleet manager, teleop gateway, broker</text>
<rect x="760" y="60" width="180" height="120" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="850" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Regional / Central Cloud</text>
<text x="850" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">5G core (control plane),</text>
<text x="850" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">ML training, long-term</text>
<text x="850" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">storage, global analytics</text>
<rect x="400" y="290" width="150" height="90" rx="8" fill="#f5eefa" stroke="#8a5cb0" />
<text x="475" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">MEO</text>
<text x="475" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Placement, app</text>
<text x="475" y="354" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">catalog, lifecycle</text>
<rect x="580" y="290" width="150" height="90" rx="8" fill="#f5eefa" stroke="#8a5cb0" />
<text x="655" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">MEPM / VIM</text>
<text x="655" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Kubernetes or VM</text>
<text x="655" y="354" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">infrastructure mgmt</text>
<line x1="190" y1="120" x2="218" y2="120" stroke="#555555" stroke-width="2" marker-end="url(#a1)" />
<line x1="370" y1="120" x2="398" y2="120" stroke="#555555" stroke-width="2" marker-end="url(#a1)" />
<line x1="730" y1="120" x2="758" y2="120" stroke="#555555" stroke-width="2" marker-end="url(#a1)" />
<line x1="475" y1="290" x2="475" y2="242" stroke="#555555" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#a1)" />
<line x1="655" y1="290" x2="655" y2="242" stroke="#555555" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#a1)" />
<rect x="20" y="400" width="920" height="28" rx="6" fill="#fafafa" stroke="#bbbbbb" />
<text x="480" y="419" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Solid: user/data plane · Dashed: management plane · Cross-cutting: security, time sync, observability</text>
</svg>

**Key Points (architecture)**

- The **user plane** is anchored at a local UPF so robot-to-app traffic does not traverse the WAN.
- The **management plane** (MEO, MEPM, VIM) deploys and scales apps, typically on Kubernetes at the edge.
- The **central core and cloud** retain control-plane functions, ML training, and global analytics.

### Deployment Tiers

| Tier | Location | Typical Latency Class | Typical Workloads |
| --- | --- | --- | --- |
| **On-robot** | Onboard computer | Microseconds to ms | Servo control, safety, local obstacle avoidance |
| **Near edge (on-prem)** | Factory or warehouse server room, private 5G site | ~1 to 20 ms [Inference] | Perception offload, SLAM, fleet control, teleoperation gateways |
| **Far edge / network edge** | Operator aggregation site or metro PoP | ~5 to 30 ms [Inference] | Campus or city-scale fleets, shared inference |
| **Regional cloud** | Cloud region | ~20 to 100+ ms [Inference] | Training, batch analytics, digital twin history |

Latencies above are indicative and depend on radio conditions, backhaul, scheduling, and load.

### Latency and Offloading Analysis

#### End-to-End Latency Budget

$$L_{e2e} = L_{sense} + L_{encode} + L_{uplink} + L_{queue} + L_{compute} + L_{downlink} + L_{actuate}$$

Offloading only makes sense if remote execution (including communication) is faster than local execution.

#### Offloading Decision Model

Let $C$ be the computation (cycles), $f_r$ the robot CPU/GPU rate, $f_e$ the edge rate, $D$ the data to send (bits), $B$ the effective uplink bandwidth, and $L_{rtt}$ the round-trip network time. Then:

$$T_{local} = \frac{C}{f_r}, \qquad T_{edge} = \frac{D}{B} + L_{rtt} + \frac{C}{f_e}$$

Offload when $T_{edge} < T_{local}$ and the result is still fresh enough for the control loop. A simple energy criterion adds the robot's radio energy:

$$E_{local} = P_{cpu}\,T_{local}, \qquad E_{edge} = P_{tx}\,\frac{D}{B} + P_{idle}\,\frac{C}{f_e}$$

Offload to save battery when $E_{edge} < E_{local}$.

**Worked example:** a 2 Mbit compressed LiDAR/camera frame ($D = 2\times10^6$ bits), uplink $B = 100$ Mbit/s, $L_{rtt} = 8$ ms, workload $C = 5\times10^{9}$ cycles, with the robot at $f_r = 2\times10^{9}$ cycles/s and an edge GPU-equivalent at $f_e = 20\times10^{9}$ cycles/s:

$$T_{local} = \frac{5\times10^9}{2\times10^9} = 2.5\ \text{s}$$



$$T_{edge} = \frac{2\times10^6}{100\times10^6} + 0.008 + \frac{5\times10^9}{20\times10^9} = 0.02 + 0.008 + 0.25 = 0.278\ \text{s}$$

Offloading is roughly $9\times$ faster in this illustrative case. The cycles-based model is a simplification, and real accelerators do not map cleanly to cycle counts, so measure on target hardware.

#### Queueing at the Edge Host

Treat an edge service as an M/M/1 queue as a first approximation, with arrival rate $\lambda$ (fleet frames per second) and service rate $\mu$:

$$\rho = \frac{\lambda}{\mu}, \qquad W = \frac{1}{\mu - \lambda}\quad (\rho < 1)$$

For 40 robots each sending 10 frames/s ($\lambda = 400$/s) to a service with $\mu = 500$/s, $W = 1/100 = 10$ ms. As $\lambda \to \mu$, delay grows rapidly, which is why admission control and capacity headroom matter. Real workloads are rarely M/M/1, so use this only for sizing intuition [Inference].

#### Network Latency Components

- **Radio access:** scheduling, retransmissions (HARQ), and uplink grant delay. Uplink-heavy robotics traffic is sensitive to uplink slot configuration (TDD pattern).
- **Transport and backhaul:** fiber or Ethernet hops to the edge host.
- **Core traversal:** the UPF location determines whether packets stay local.
- **Host networking and virtualization:** CNI overhead, virtual switches, and optional SR-IOV or DPDK acceleration.
- **Application:** serialization, queueing, GPU inference batching.

### Core Technologies

#### 5G Features Relevant to Robotics

| Feature | Role |
| --- | --- |
| **URLLC** (Ultra-Reliable Low-Latency Communication) | Low-latency, high-reliability service class for time-critical flows |
| **eMBB** | High-throughput uplink for video/point-cloud streaming |
| **mMTC** | Dense, low-power sensors |
| **Network slicing** | Isolates traffic classes (control vs. video) with distinct QoS |
| **QoS flows (5QI)** | Per-flow priority, delay budget, and packet error targets |
| **Local UPF / Local Breakout** | Keeps data on-prem |
| **TSN integration** | 5G as a logical TSN bridge for deterministic industrial Ethernet [Inference: maturity varies by release and vendor] |
| **Private 5G / NPN** | Enterprise-controlled spectrum and policy |

#### Wi-Fi as an Access Network

Wi-Fi 6/6E/7 with OFDMA and scheduled access can also host MEC, and ETSI's "multi-access" scope covers it. Roaming behavior and deterministic latency generally require careful design, and performance varies widely with interference and AP density.

#### Virtualization and Orchestration

- **Kubernetes** (K3s, MicroK8s, or full distributions) with GPU device plugins is the dominant edge orchestration substrate. Lightweight distributions suit resource-constrained sites.
- **Containers vs. VMs:** containers have lower overhead. VMs (or Kata-style sandboxes) provide stronger isolation for multi-tenant operator edges.
- **Acceleration:** GPUs, FPGAs, or DPUs for inference and packet processing. Multi-Instance GPU or time-slicing helps share accelerators.
- **Network attachments:** Multus (multiple interfaces per pod), SR-IOV device plugins, and secondary networks for deterministic data paths.
- **Service mesh:** useful at the edge for mTLS and observability, but adds latency and overhead, so evaluate carefully for tight loops.

#### MEC Platform Services (ETSI MEC 011/012/013)

| Service | Purpose for Robotics |
| --- | --- |
| **Service registry and discovery** | Apps advertise and locate edge services |
| **Traffic rules / DNS rules** | Steer selected robot flows to local apps |
| **RNIS (Radio Network Information Service)** | Exposes radio conditions (signal quality, load) so apps can adapt bitrate or offloading |
| **Location service** | Device or zone location for geofenced behavior |
| **Bandwidth management** | Reserve or limit bandwidth for application flows |
| **Application mobility** | Relocate app context as a device moves between hosts |

Exposure of operator network capabilities is also standardized through the CAMARA open-source API initiative and 3GPP northbound APIs (NEF/SCEF). API sets and operator support vary.

### Robotics Workload Patterns

| Pattern | Offloaded Function | Data Path | Edge Requirement |
| --- | --- | --- | --- |
| **Cloud/edge SLAM** | Map building, loop closure, multi-robot map merging | Compressed keyframes up, map updates down | GPU/CPU, persistent map storage |
| **Remote perception** | Object detection and segmentation on camera/LiDAR | Video or point cloud up, detections down | GPU inference, low jitter |
| **Fleet coordination** | Traffic management, task allocation, deadlock avoidance | Pose/state up, route commands down | Low-latency messaging, state store |
| **Teleoperation** | Operator video and haptic/command relay | Video up, commands down | Bounded latency, adaptive bitrate |
| **Digital twin sync** | Real-time twin of the cell or floor | Telemetry up | Streaming ingest, time series store |
| **Collaborative AR/VR** | Remote rendering for operator assistance | Pose up, rendered frames down | GPU rendering, very low motion-to-photon latency |
| **Federated/split learning** | Local training on site data, aggregated centrally | Model updates only | Privacy-preserving, on-prem compute |

**Split computing** partitions a neural network between robot and edge. Early layers run on the robot, producing a compact intermediate tensor, and the remaining layers run at the edge. The best split point minimizes total latency:

$$k^{*} = \arg\min_{k}\left(T_{robot}(1..k) + \frac{S_k}{B} + L_{rtt} + T_{edge}(k+1..N)\right)$$

where $S_k$ is the size of the activation tensor after layer $k$.

### Example: Offloading Decision in Code

```python
from dataclasses import dataclass

@dataclass
class Link:
    uplink_bps: float      # measured effective uplink throughput
    rtt_s: float           # measured round-trip time

@dataclass
class Task:
    cycles: float          # estimated computation
    payload_bits: float    # data to ship if offloaded
    deadline_s: float      # max tolerable end-to-end latency

def should_offload(task: Task, link: Link, f_robot: float, f_edge: float,
                   edge_queue_delay_s: float = 0.0) -> bool:
    t_local = task.cycles / f_robot
    t_edge = (task.payload_bits / link.uplink_bps
              + link.rtt_s
              + edge_queue_delay_s
              + task.cycles / f_edge)

    if t_edge > task.deadline_s and t_local > task.deadline_s:
        return False  # neither meets the deadline: degrade (lower resolution, skip frame)
    if t_edge <= task.deadline_s and t_local > task.deadline_s:
        return True
    if t_local <= task.deadline_s and t_edge > task.deadline_s:
        return False
    return t_edge < t_local  # both feasible: pick the faster path

# Example usage with illustrative numbers
task = Task(cycles=5e9, payload_bits=2e6, deadline_s=0.5)
link = Link(uplink_bps=100e6, rtt_s=0.008)
print(should_offload(task, link, f_robot=2e9, f_edge=20e9, edge_queue_delay_s=0.01))
```

In practice, estimate `uplink_bps` and `rtt_s` continuously (for example from RNIS data or active probing), and fall back to on-robot execution when the link degrades.

### Example: Deploying an Edge Perception Service on Kubernetes

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: perception-service
  namespace: mec-apps
spec:
  replicas: 2
  selector:
    matchLabels:
      app: perception-service
  template:
    metadata:
      labels:
        app: perception-service
    spec:
      nodeSelector:
        mec.example.com/site: warehouse-a      # pin to the on-prem edge site
      containers:
        - name: detector
          image: registry.plant.local/perception/detector:1.4.2
          ports:
            - containerPort: 9000
              protocol: UDP
          resources:
            requests:
              cpu: "2"
              memory: 4Gi
              nvidia.com/gpu: 1
            limits:
              cpu: "4"
              memory: 8Gi
              nvidia.com/gpu: 1
          readinessProbe:
            tcpSocket:
              port: 9001
            initialDelaySeconds: 10
            periodSeconds: 5
---
apiVersion: v1
kind: Service
metadata:
  name: perception-service
  namespace: mec-apps
  annotations:
    # Example: request a dedicated secondary network (requires Multus; names are cluster-specific)
    k8s.v1.cni.cncf.io/networks: robot-data-net
spec:
  type: ClusterIP
  selector:
    app: perception-service
  ports:
    - name: frames
      port: 9000
      protocol: UDP
```

Annotation names, device plugin resource names, and CNI configuration depend on your cluster and plugins.

### Example: Registering a MEC Application Service (Illustrative)

ETSI MEC 011 defines a REST API for service registration. The payload below illustrates the general shape. Field names and endpoints should be checked against the specification version your platform implements.

```json
{
  "serName": "perception-detections",
  "version": "1.4.2",
  "state": "ACTIVE",
  "transportInfo": {
    "id": "t1",
    "name": "REST",
    "type": "REST_HTTP",
    "protocol": "HTTP",
    "version": "2.0",
    "endpoint": { "uri": "https://perception.mec-apps.svc:8443/v1" }
  },
  "serializer": "JSON"
}
```

### Example: Latency Measurement Probe

```python
import socket, struct, time, statistics

def probe(host: str, port: int, n: int = 200, interval_s: float = 0.01):
    """UDP echo RTT probe. Requires an echo responder on the MEC host."""
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(0.5)
    rtts, lost = [], 0
    for seq in range(n):
        t0 = time.monotonic_ns()
        s.sendto(struct.pack("!IQ", seq, t0), (host, port))
        try:
            data, _ = s.recvfrom(64)
            rseq, _ = struct.unpack("!IQ", data[:12])
            if rseq == seq:
                rtts.append((time.monotonic_ns() - t0) / 1e6)
        except socket.timeout:
            lost += 1
        time.sleep(interval_s)
    rtts.sort()
    return {
        "loss_pct": 100 * lost / n,
        "p50_ms": statistics.median(rtts),
        "p99_ms": rtts[int(0.99 * (len(rtts) - 1))],
        "jitter_ms": statistics.pstdev(rtts),
    }

# print(probe("mec-edge.plant.local", 7000))
```

Report percentiles (p95, p99) and jitter rather than only averages. Control-relevant behavior is dominated by tail latency.

### Mobility, Handover, and Application Relocation

Robots moving across cells or sites trigger **handover** at the radio layer. MEC adds a second problem: the best edge host may change.

```mermaid
sequenceDiagram
    participant R as Robot
    participant G1 as gNB 1
    participant G2 as gNB 2
    participant E1 as MEC Host A (source)
    participant E2 as MEC Host B (target)
    participant O as MEO

    R->>G1: Traffic via local UPF
    G1->>E1: Frames to App instance A
    Note over R,G2: Robot moves, radio handover begins
    R->>G2: Handover to gNB 2
    O->>O: Detect better host (latency, load)
    O->>E2: Instantiate/prepare App instance B
    E1->>E2: Transfer app context (map cache, session state)
    O->>G2: Update traffic rules to steer to Host B
    R->>E2: Frames now served by Host B
    O->>E1: Terminate or idle instance A
```

Design considerations:

- **State minimization:** keep edge apps as stateless as possible, with session state in a replicated store (Redis, etcd, or a small distributed database) to simplify relocation.
- **Make-before-break:** prepare the target instance before steering traffic to avoid service gaps.
- **Stable addressing:** use anycast, DNS rules, or a gateway so the robot does not need to reconfigure endpoints.
- **Fallback:** the robot should degrade gracefully (reduced autonomy, slower speed) if the edge is unreachable.

### Security

- **Device identity:** SIM/eSIM credentials plus per-device X.509 certificates, with mutual TLS between robots, gateways, and apps.
- **Isolation:** namespaces, network policies, and runtime sandboxing between tenants and between OT and IT workloads.
- **Zero trust:** authenticate every service call, and authorize by identity and policy rather than network location.
- **Image supply chain:** signed container images, SBOMs, and vulnerability scanning at the registry and admission controller.
- **Data protection:** encrypt data in transit and at rest, and apply data-minimization (process and discard raw video locally when possible).
- **Segmentation:** align with the IEC 62443 zones-and-conduits model for industrial environments.
- **Physical security:** edge sites are often less protected than data centers, so use tamper detection, disk encryption, and secure boot.
- **Safety separation:** never make personnel-safety functions depend on the MEC or the wireless link. Keep certified safety logic on dedicated safety controllers.

### Reliability and Failure Handling

| Failure | Mitigation |
| --- | --- |
| Radio link degradation | Adaptive bitrate and resolution, local fallback inference, safe-stop policy |
| Edge host failure | Multi-node edge cluster, replicas, health checks, rapid rescheduling |
| WAN outage | Local autonomy for core functions, store-and-forward for telemetry |
| Overload | Admission control, priority classes, load shedding (drop stale frames) |
| Stale results | Timestamp every request and response and discard results older than the deadline |
| Clock drift | PTP/NTP synchronization so latency measurements and sensor fusion are valid |

**Freshness over completeness:** for streaming perception, drop old frames rather than queueing them. A late detection can be worse than none.

### Observability and SLOs

Define service-level objectives per workload class, for example:

- Teleoperation video: p99 glass-to-glass latency under a defined bound, packet loss below a defined threshold.
- Perception offload: p95 request latency, inference throughput, GPU utilization.
- Fleet control: command delivery latency and message loss rate.

Instrument with metrics (Prometheus-compatible), traces (OpenTelemetry), and structured logs. Track per-robot link quality (RSRP, RSRQ, SINR, throughput) alongside application latency to correlate radio conditions with robot behavior.

### Design Trade-offs and Decision Guide

| Question | Guidance |
| --- | --- |
| Is the loop hard real-time (sub-ms, safety-critical)? | Keep on the robot or a wired real-time controller |
| Is the workload compute-heavy and latency-tolerant to tens of ms? | Offload to near-edge MEC |
| Is data sensitive or bandwidth-heavy? | Process on-prem, send only summaries to cloud |
| Is the fleet large and geographically spread? | Hierarchical edge plus regional cloud |
| Need deterministic traffic isolation? | Private 5G with slicing and QoS flows, or wired TSN for critical paths |
| Operating without operator infrastructure? | Self-hosted private 5G or Wi-Fi with on-prem Kubernetes |
| Need rapid model improvement? | Edge inference with cloud or federated training |

**Common trade-offs:**

- **Latency vs. cost:** more edge sites reduce latency but increase capex and operational burden.
- **Centralization vs. autonomy:** consolidating compute improves utilization, while distributing it improves resilience.
- **Operator-hosted vs. self-hosted:** operator MEC gives wide coverage and managed infrastructure, while private on-prem gives control, privacy, and customization.
- **Generality vs. performance:** Kubernetes and service meshes add overhead. Tight loops may need kernel-bypass networking and pinned CPUs.

### Common Pitfalls

1. **Offloading hard real-time loops** that must stay on the robot.
2. **Optimizing average latency** while ignoring tail latency and jitter.
3. **Ignoring uplink capacity,** since robotics traffic is uplink-dominated while many networks are tuned for downlink.
4. **Mismatched UPF placement,** where traffic hairpins through a distant core and loses the edge benefit.
5. **No degradation path** when the edge or link fails.
6. **Stateful edge apps** that cannot relocate during handover.
7. **Unsynchronized clocks,** corrupting latency measurements and sensor fusion.
8. **Unbounded queues,** causing stale-frame buildup and cascading delay.
9. **Underestimating GPU contention** when many robots share inference capacity.
10. **Treating the edge as a trusted zone** and skipping authentication and isolation.

**Key Points**

- MEC brings compute adjacent to the access network to cut latency, save bandwidth, and keep data local, and it complements rather than replaces on-robot control and the cloud.
- The architecture combines a local data plane (UPF/local breakout), a MEC platform with services and traffic rules, and an orchestration layer (MEO, MEPM, Kubernetes).
- Offloading decisions weigh computation, payload size, link quality, edge queueing, and deadlines, and should be made adaptively with a local fallback.
- Mobility requires coordinated radio handover and application relocation, favoring minimal and externalized state.
- Security, time synchronization, and observability with tail-latency SLOs are integral to the design.
- Safety-critical functions must not depend on the wireless link or the edge.

**Conclusion**

Mobile Edge Computing gives robotics and automation systems a practical middle tier: close enough to the robot to support soft real-time offloading, teleoperation, and fleet coordination, yet flexible enough to run modern containerized and GPU-accelerated workloads. Successful designs anchor traffic at a local UPF, orchestrate applications on lightweight Kubernetes, adapt offloading to measured link conditions, plan for handover and failure, and enforce zero-trust security, all while keeping deterministic control and safety logic on the robot.

**Related Topics**

- 5G architecture: gNB, AMF, SMF, UPF, and service-based architecture
- Private 5G (NPN) deployment and spectrum options
- URLLC, 5QI, and network slicing configuration
- TSN and 5G-TSN integration for industrial determinism
- ETSI MEC APIs (011, 012, 013, 015, 021) and 3GPP Edge Enabling Architecture
- CAMARA network APIs and the 3GPP NEF
- Kubernetes at the edge (K3s, MicroK8s, KubeEdge, Open Horizon)
- GPU sharing and inference serving at the edge
- Split computing and neural network partitioning
- Cloud-edge SLAM and multi-robot map merging
- Teleoperation video pipelines and adaptive bitrate control
- Federated learning for robotic fleets
- Zero-trust architectures and IEC 62443 for edge sites
- Open RAN and RAN Intelligent Controllers (xApps/rApps)