## Edge, Fog, and Cloud Robotics Architectures


### Overview and Scope

**Cloud robotics** offloads computation, storage, or knowledge sharing from robots to remote data centers. **Edge robotics** places compute on the robot or in immediate proximity (on-board computers, accelerators, or a nearby gateway). **Fog computing** is an intermediate tier between the edge and the cloud, typically on-premises servers, site gateways, or regional micro data centers, that provides low-latency, locally controlled compute for many robots.

The architectural question is **workload placement**: for each function (control loop, perception, planning, mapping, learning, analytics, fleet orchestration), decide which tier executes it, given latency, bandwidth, reliability, cost, security, and safety constraints.

**Key Points**

- Placement is driven by the **latency budget** of each function, the **bandwidth** needed to move its inputs, and whether the function must **survive disconnection**.
- Hard real-time control and certified safety functions stay on the robot. Learning, fleet-wide analytics, and long-horizon planning suit the cloud. Site-wide coordination and heavy perception fit the fog tier.
- Robots should degrade gracefully when offloaded services become slow or unavailable.
- Modern designs are usually **hybrid**: the same capability may have an on-board fallback and an offloaded high-quality variant.

### Terminology

| Term | Meaning |
| --- | --- |
| Edge | Compute on the robot or directly attached to it (embedded CPU/GPU, microcontrollers, TPU/NPU) |
| Far edge / near edge | Robot-attached hardware versus a nearby gateway or server on the same local network |
| Fog | Intermediate tier between edge and cloud, usually on-premises or regional |
| Cloud | Remote, elastic, shared data-center compute |
| MEC | Multi-access Edge Computing: compute co-located with cellular network infrastructure (for example 5G) |
| Offloading | Executing a computation on a different tier than where it originated |
| Cloud-native robotics | Applying containers, orchestration, and CI/CD practices to robot software |
| Digital twin | A synchronized virtual model of a robot or site, used for simulation and monitoring |
| RTT | Round-trip time between two endpoints |
| Split computing | Partitioning a computation (for example a neural network) across tiers |

### The Three-Tier Continuum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="sans-serif" font-size="13">
<title>Edge-Fog-Cloud Continuum for Robotics (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Edge-Fog-Cloud Continuum for Robotics (svg_diagram)</text>
<rect x="20" y="40" width="720" height="130" fill="#eef4ff" stroke="#3b6fd4" rx="8" />
<text x="34" y="60" font-weight="bold">Cloud Tier (regional / global, latency: tens to hundreds of ms)</text>
<rect x="40" y="76" width="150" height="76" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="115" y="102" text-anchor="middle">Model Training</text>
<text x="115" y="120" text-anchor="middle">Data Lake</text>
<text x="115" y="138" text-anchor="middle">Fleet Analytics</text>
<rect x="210" y="76" width="150" height="76" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="285" y="102" text-anchor="middle">Simulation /</text>
<text x="285" y="120" text-anchor="middle">Digital Twin</text>
<text x="285" y="138" text-anchor="middle">Multi-site Orchestration</text>
<rect x="380" y="76" width="150" height="76" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="455" y="102" text-anchor="middle">OTA / Registry</text>
<text x="455" y="120" text-anchor="middle">Identity / IAM</text>
<text x="455" y="138" text-anchor="middle">CI/CD</text>
<rect x="550" y="76" width="170" height="76" fill="#fff" stroke="#3b6fd4" rx="4" />
<text x="635" y="102" text-anchor="middle">Knowledge Sharing</text>
<text x="635" y="120" text-anchor="middle">Shared Maps / Skills</text>
<text x="635" y="138" text-anchor="middle">Dashboards</text>
<rect x="20" y="200" width="720" height="130" fill="#eefaf0" stroke="#2e9a4d" rx="8" />
<text x="34" y="220" font-weight="bold">Fog Tier (on-premises / MEC, latency: roughly 1 to 20 ms on local links)</text>
<rect x="40" y="236" width="150" height="76" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="115" y="262" text-anchor="middle">Fleet / Traffic Mgr</text>
<text x="115" y="280" text-anchor="middle">Task Dispatcher</text>
<rect x="210" y="236" width="150" height="76" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="285" y="262" text-anchor="middle">GPU Inference</text>
<text x="285" y="280" text-anchor="middle">Shared Perception</text>
<rect x="380" y="236" width="150" height="76" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="455" y="262" text-anchor="middle">Map Server</text>
<text x="455" y="280" text-anchor="middle">Local Broker / Cache</text>
<rect x="550" y="236" width="170" height="76" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="635" y="262" text-anchor="middle">Container Registry</text>
<text x="635" y="280" text-anchor="middle">Mirror / Edge K8s</text>
<rect x="20" y="360" width="720" height="140" fill="#fff6ea" stroke="#d98a1f" rx="8" />
<text x="34" y="380" font-weight="bold">Edge Tier (on robot, latency: microseconds to a few ms)</text>
<rect x="40" y="396" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="115" y="422" text-anchor="middle">Real-time Control</text>
<text x="115" y="440" text-anchor="middle">Motor Loops</text>
<text x="115" y="458" text-anchor="middle">Safety Function</text>
<rect x="210" y="396" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="285" y="422" text-anchor="middle">Localization</text>
<text x="285" y="440" text-anchor="middle">Obstacle Avoidance</text>
<text x="285" y="458" text-anchor="middle">Local Planner</text>
<rect x="380" y="396" width="150" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="455" y="422" text-anchor="middle">Onboard Perception</text>
<text x="455" y="440" text-anchor="middle">Lightweight Models</text>
<text x="455" y="458" text-anchor="middle">Sensor Drivers</text>
<rect x="550" y="396" width="170" height="90" fill="#fff" stroke="#d98a1f" rx="4" />
<text x="635" y="422" text-anchor="middle">Mission Executor</text>
<text x="635" y="440" text-anchor="middle">Offload Client</text>
<text x="635" y="458" text-anchor="middle">Store-and-Forward</text>
<line x1="380" y1="170" x2="380" y2="200" stroke="#555" stroke-width="2" />
<line x1="380" y1="330" x2="380" y2="360" stroke="#555" stroke-width="2" />
</svg>

**Tier characteristics (typical, not universal)**

| Property | Edge (on-robot) | Fog (on-prem / MEC) | Cloud |
| --- | --- | --- | --- |
| Latency to robot | Sub-ms to a few ms | A few ms to tens of ms (Wi-Fi/5G dependent) | Tens to hundreds of ms |
| Compute | Constrained (power, weight, thermal) | Moderate to high (shared GPUs) | Effectively elastic |
| Availability if link drops | Unaffected | Site-local, unaffected by WAN loss | Unavailable |
| Data scope | Single robot | Site or fleet | Multi-site, historical |
| Cost model | Capital (hardware per robot) | Capital plus operations per site | Operational, usage-based |
| Data sovereignty | Full local control | Local control | Depends on provider and region |
| Update cadence | Slowest, most controlled | Moderate | Fastest |

### Workload Placement Framework

**Step 1: Classify each function by latency budget.**

| Function | Typical Deadline | Recommended Placement |
| --- | --- | --- |
| Motor current and joint control loops | 0.1 to 10 ms, hard real-time | Edge (dedicated MCU or RT core) |
| Safety stop, safety-rated scanner logic | Deterministic, certified | Edge, independent hardware |
| Obstacle avoidance and local planning | 10 to 100 ms | Edge |
| Visual-inertial odometry, localization | 10 to 50 ms | Edge |
| Object detection for navigation | 30 to 100 ms | Edge, or fog if the link is reliable |
| Grasp planning, heavy perception | 100 ms to seconds | Fog (with edge fallback) |
| Multi-robot traffic and task allocation | 100 ms to seconds | Fog |
| Global route planning, scheduling | Seconds to minutes | Fog or cloud |
| Map merging and semantic map building | Seconds to minutes | Fog or cloud |
| Model training and fleet analytics | Hours to days | Cloud |
| OTA update orchestration | Minutes to hours | Cloud, staged through fog |

**Step 2: Check the bandwidth and data-gravity constraint.** Raw sensor streams are large. A rough uplink estimate for one robot streaming a camera is:

$$B = \frac{W \cdot H \cdot c \cdot b \cdot f}{r}$$

where $W \times H$ is resolution, $c$ is channels, $b$ is bits per channel, $f$ is frame rate, and $r$ is the compression ratio. For example, a 1280x720 RGB stream at 30 fps with 8 bits per channel is $1280 \cdot 720 \cdot 3 \cdot 8 \cdot 30 \approx 663$ Mbit/s uncompressed, so it must be compressed heavily or processed locally. Multiplied by $n$ robots, the aggregate demand is $nB$.

**Step 3: Evaluate the offloading gain.** Offloading a computation is worthwhile when the total remote time beats local execution:

$$T_{\text{local}} = \frac{C}{S_r}
\qquad
T_{\text{offload}} = \frac{D_{\text{up}}}{B_{\text{up}}} + \frac{C}{S_s} + \frac{D_{\text{down}}}{B_{\text{down}}} + \text{RTT}$$

Here $C$ is the workload in compute units, $S_r$ and $S_s$ are robot and server speeds, $D_{\text{up}}$ and $D_{\text{down}}$ are payload sizes, and $B_{\text{up}}$ and $B_{\text{down}}$ are link bandwidths. Offload when $T_{\text{offload}} < T_{\text{local}}$ and the result meets the function's deadline with margin. If the robot is battery-limited, an **energy** comparison is added, since radio transmission also consumes power. The variance of the network, not just its mean, matters for deadline-driven tasks.

**Step 4: Decide the failure behavior.** Every offloaded function needs an explicit answer to "what does the robot do when this service is late or gone?" (fallback model, cached result, safe stop, or degraded speed).

**Step 5: Apply data governance.** Camera streams of people, proprietary maps, or regulated environments may be required to stay on-site, which pushes processing to the edge or fog tier.

### Reference Patterns

**Pattern 1: Autonomous edge with cloud sync.** The robot is fully self-sufficient and uploads logs, maps, and telemetry opportunistically. The cloud performs training and analytics and pushes updates. It offers the highest resilience and suits field robotics with weak connectivity.

**Pattern 2: Edge plus fog offload.** Basic navigation and safety run on the robot; heavy perception, fleet coordination, and shared mapping run on an on-premises server reached over a local network or private 5G. Typical for warehouses and factories.

**Pattern 3: Cloud brain (thin robot).** Most cognition runs remotely and the robot mainly executes commands. It reduces per-robot hardware cost but is fragile to latency and outages, so it is best restricted to non-safety-critical, latency-tolerant tasks such as remote monitoring or slow, supervised operations.

**Pattern 4: Split or cascaded inference.** A small on-board model handles common cases and escalates ambiguous inputs to a larger model in the fog or cloud. A confidence threshold decides when to offload.

**Pattern 5: Cloud-trained, edge-deployed learning loop.** The fleet collects data, the cloud trains models, and the models are validated in simulation, then quantized and deployed to robots. It closes a continuous improvement cycle.

**Pattern 6: Digital-twin synchronization.** State is streamed from robots and sensors to a twin in the fog or cloud for monitoring, what-if planning, and predictive maintenance. Commands returning from the twin should pass through validation before they reach the robot.

### Offloading Sequence with Fallback

```mermaid
sequenceDiagram
    participant S as Robot Sensors
    participant E as Edge Perception (on-board)
    participant O as Offload Client
    participant F as Fog Inference Server
    participant P as Local Planner
    S->>E: Camera frame
    E->>E: Run lightweight model
    alt Confidence high
        E->>P: Detections (edge result)
    else Confidence low and link healthy
        E->>O: Escalate cropped region
        O->>F: Request with deadline and request ID
        alt Response within deadline
            F-->>O: High-accuracy detections
            O->>P: Detections (fog result)
        else Timeout or error
            O->>P: Edge result plus low-confidence flag
            P->>P: Slow down or treat region as obstacle
        end
    else Link down
        E->>P: Edge result plus degraded-mode flag
    end
    Note over O,F: Circuit breaker opens after repeated failures, then probes to recover
```

### Example: Offload Client with Deadline, Circuit Breaker, and Fallback

```python
import time
import concurrent.futures as cf
from dataclasses import dataclass

@dataclass
class Detection:
    label: str
    confidence: float
    source: str  # "edge" or "fog"

class CircuitBreaker:
    def __init__(self, failure_threshold=3, reset_timeout=5.0):
        self.failure_threshold = failure_threshold
        self.reset_timeout = reset_timeout
        self.failures = 0
        self.opened_at = None

    def allow(self) -> bool:
        if self.opened_at is None:
            return True
        # Half-open: permit a probe after the reset timeout
        return (time.monotonic() - self.opened_at) >= self.reset_timeout

    def record_success(self):
        self.failures = 0
        self.opened_at = None

    def record_failure(self):
        self.failures += 1
        if self.failures >= self.failure_threshold:
            self.opened_at = time.monotonic()

class HybridPerception:
    def __init__(self, edge_model, fog_client,
                 deadline_s=0.08, conf_threshold=0.6):
        self.edge_model = edge_model
        self.fog_client = fog_client
        self.deadline_s = deadline_s
        self.conf_threshold = conf_threshold
        self.breaker = CircuitBreaker()
        self.pool = cf.ThreadPoolExecutor(max_workers=2)

    def detect(self, frame) -> Detection:
        local = self.edge_model.infer(frame)  # always compute the safe baseline
        if local.confidence >= self.conf_threshold:
            return Detection(local.label, local.confidence, "edge")

        if not self.breaker.allow():
            return Detection(local.label, local.confidence, "edge")

        future = self.pool.submit(self.fog_client.infer, frame)
        try:
            remote = future.result(timeout=self.deadline_s)
            self.breaker.record_success()
            return Detection(remote.label, remote.confidence, "fog")
        except (cf.TimeoutError, Exception):
            future.cancel()
            self.breaker.record_failure()
            return Detection(local.label, local.confidence, "edge")
```

**Key Points**

- The edge result is computed first, so a valid answer always exists before any network call is made.
- The circuit breaker prevents repeatedly waiting on a dead service, which would waste the deadline budget on every frame.
- A late remote answer must be discarded, not applied to a scene that has already changed. Attach request IDs and timestamps, and drop stale responses.
- `future.cancel()` cannot stop a call that has already started, so server-side deadlines and client timeouts should both be configured.

### Communication and Connectivity

| Link | Characteristics | Typical Use |
| --- | --- | --- |
| Wired Ethernet / TSN | Low, predictable latency | Fixed cells, robot-internal buses, manipulators |
| Wi-Fi (Wi-Fi 6/6E) | Good throughput, roaming can cause latency spikes | Indoor mobile robots |
| Private 5G / 4G LTE | Managed QoS, wide coverage, network slicing options | Campuses, ports, mines, factories |
| Public cellular | Variable latency and coverage | Outdoor, wide-area fleets |
| Satellite / LoRa | High latency or very low bandwidth | Remote telemetry only |

**Protocol guidance**

- **ROS 2 (DDS)** works well within a robot and on a local network. Discovery traffic and multicast can be problematic on Wi-Fi and across WANs, so use discovery servers, unicast peers, or a bridge.
- **Zenoh** is used to route and bridge ROS 2 traffic across edge, fog, and cloud with fewer discovery constraints (support varies by ROS 2 distribution and bridge version).
- **MQTT** suits low-rate telemetry and command traffic through a broker, with QoS levels 0, 1, and 2 trading overhead for delivery guarantees.
- **gRPC** suits request/response offload calls (inference, planning services) and supports deadlines natively.
- **WebRTC** can carry low-latency video for teleoperation.

**Design rules**

1. Keep high-rate sensor topics local and publish only compact derived data upward.
2. Put **deadlines and timeouts** on every remote call.
3. Use **store-and-forward** queues with bounded size and priority, so critical telemetry survives disconnection and bulk logs are dropped first.
4. Measure the **tail latency** (p95, p99) of the actual link in the actual environment. Mean latency hides the spikes that break deadlines.
5. Keep clocks synchronized (NTP, or PTP where tighter accuracy is needed), since offload decisions and log correlation depend on consistent time.

### Cloud-Native Robotics Practices

- **Containerization.** Package robot software as OCI containers for reproducibility. GPU access on the robot uses vendor container runtimes (for example NVIDIA's container toolkit on Jetson-class devices).
- **Orchestration.** Lightweight Kubernetes distributions (such as K3s or MicroK8s) can run on fog nodes and sometimes on capable robots. Robot-side orchestration must tolerate frequent disconnection, so pull-based, eventually consistent designs are preferred over centralized push.
- **Fleet device management.** IoT platforms and robotics-focused services provide device registries, jobs, and shadow/twin state. Examples include AWS IoT Greengrass and AWS IoT Core, Azure IoT Edge, Google Cloud IoT-style patterns, and open-source options such as Eclipse Hono/Ditto or balena. [Unverified] Specific vendor product names, availability, and feature sets change over time, so consult current documentation.
- **GitOps and CI/CD.** Build, test, and sign artifacts centrally, then promote through simulation, staging, and canary fleets.
- **Simulation in the loop.** Cloud-scale simulation runs regression and scenario tests before deployment.
- **Observability.** Collect metrics, structured logs, and traces at each tier. Use local buffering and sampling to control bandwidth, and OpenTelemetry-style instrumentation for consistency.

**Example: Kubernetes Deployment for a Fog Inference Service**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fog-perception
  labels:
    app: fog-perception
spec:
  replicas: 2
  selector:
    matchLabels:
      app: fog-perception
  template:
    metadata:
      labels:
        app: fog-perception
    spec:
      nodeSelector:
        tier: fog
      containers:
        - name: detector
          image: registry.site.local/perception/detector:1.4.2
          ports:
            - containerPort: 50051
          resources:
            requests:
              cpu: "2"
              memory: 4Gi
            limits:
              nvidia.com/gpu: 1
          readinessProbe:
            grpc:
              port: 50051
            periodSeconds: 5
---
apiVersion: v1
kind: Service
metadata:
  name: fog-perception
spec:
  selector:
    app: fog-perception
  ports:
    - port: 50051
      targetPort: 50051
```

Notes: the `nodeSelector` pins the workload to fog nodes, the local registry mirror avoids dependence on WAN pulls, and the readiness probe keeps unhealthy replicas out of rotation. The GPU limit assumes the NVIDIA device plugin is installed.

### Data Management and Learning

- **Data tiering.** Keep raw data on the robot briefly, keep processed and selected data at the fog tier, and archive curated data in the cloud.
- **Event-triggered recording.** Upload only interesting segments (failures, low-confidence detections, near-misses) to limit bandwidth and storage.
- **Federated learning.** Robots or sites train locally and share only model updates, which reduces raw data transfer and can help with privacy. Aggregation is done at the fog or cloud tier. It adds complexity around heterogeneous data and update validation.
- **Model lifecycle.** Version, sign, and validate models, and roll them out gradually with rollback. Edge deployment typically involves quantization or pruning (for example INT8) and hardware-specific compilation, which should be revalidated against accuracy targets.
- **Shared knowledge.** Fleets can share maps, object models, and skills through a common repository. Consistency and versioning rules prevent one robot's bad map from propagating.

### Safety, Reliability, and Real-Time Constraints

- **Safety independence.** Safety functions (protective stops, speed and separation monitoring, safety-rated scanners) run on certified on-board hardware and must not depend on fog or cloud availability. Consult applicable standards such as ISO 13849, IEC 61508, ISO 3691-4, and ISO 10218 for the deployment.
- **Bounded degradation.** Define what happens as connectivity degrades: full offload, then edge-only with reduced capability, then safe stop.
- **Determinism.** Cloud and shared networks give no hard timing guarantees. Use offloading only where late or missing responses are tolerable, or where TSN or managed 5G QoS provides bounds appropriate to the function.
- **Watchdogs.** Both robot and remote services monitor each other's heartbeats and act on timeout.
- **Idempotent, versioned messages.** Duplicated or reordered messages over unreliable links must not repeat physical actions.
- **Remote command validation.** The robot should validate incoming commands (velocity limits, geofences, plausibility) regardless of who sent them.

Behavior under network faults varies by implementation, radio environment, and middleware settings, so validate on the target deployment.

### Security

- **Identity.** Give each robot and each service a unique identity (X.509 certificates or hardware-backed keys such as a TPM or secure element), with revocation and rotation.
- **Transport encryption.** Use mTLS for gRPC/MQTT/HTTP, and SROS2 or a secured bridge for ROS 2/DDS traffic.
- **Least privilege.** Scope each identity's permissions, for example MQTT topic ACLs or cloud IAM policies limited to its own resources.
- **Secure boot and signed updates.** Verify firmware and container image signatures before running them.
- **Network segmentation.** Separate robot, fog, and corporate networks, and expose the minimum inbound surface. Prefer outbound-initiated connections from robots.
- **Data protection.** Encrypt data at rest on the robot and in storage, and apply retention and anonymization for video of people.
- **Supply chain.** Maintain a software bill of materials (SBOM) and scan dependencies and images.

### Cost and Energy Considerations

- **Capex versus opex.** More on-board compute raises per-robot hardware cost and power draw. More cloud offload raises recurring bandwidth and compute charges.
- **Energy.** Running a large model locally consumes battery, but continuous radio transmission also does. Evaluate both for the specific radio and workload.
- **Utilization.** Shared fog GPUs serve many robots and amortize hardware, but concurrency spikes can cause queueing. Capacity planning should use peak concurrent requests, not averages.
- **Egress and storage fees.** Cloud data transfer and storage costs grow with retained sensor data, so tiering and event-based upload matter.

### Design Trade-offs and Decision Guide

| Scenario | Suggested Direction |
| --- | --- |
| Warehouse or factory with reliable local network | Edge plus on-premises fog; keep navigation and safety on-robot |
| Remote agriculture, mining, or offshore | Autonomous edge with opportunistic sync; minimal reliance on connectivity |
| Cost-sensitive, low-speed service robots in dense urban Wi-Fi/5G coverage | More offload, with strict deadlines, fallbacks, and conservative behavior |
| Tight data-privacy or air-gapped site | Edge and on-premises fog only; cloud limited to offline updates |
| Very large fleets needing continuous learning | Cloud training pipeline, fog aggregation, edge inference |
| Teleoperation or remote assistance | Low-latency video path (WebRTC or private 5G), local safety overrides, and bounded command authority |

### Common Pitfalls

1. **Placing safety or hard real-time control across a network.** Latency and outages make this unsafe.
2. **Averaging instead of measuring tails.** Mean latency looks fine while p99 spikes break control and perception deadlines.
3. **No fallback path.** A robot that stalls when the cloud is unreachable has effectively turned a network issue into a physical stoppage.
4. **Applying stale remote results.** A response for an old frame or pose can produce wrong actions unless timestamped and checked.
5. **Streaming raw sensors upstream.** It saturates links and inflates cost. Compress, crop, or process locally.
6. **Multicast discovery over Wi-Fi/WAN.** DDS discovery can flood or fail, so use discovery servers, unicast peers, or bridges.
7. **Uncontrolled updates.** Simultaneous OTA to the whole fleet risks a fleet-wide outage. Use canaries and rollback.
8. **Ignoring clock skew.** Misaligned clocks corrupt latency measurement, sensor fusion, and audit logs.
9. **Overlooking data governance.** Uploading video or maps without legal review can violate policy or regulation.
10. **Fog as an unmanaged snowflake.** On-premises nodes need the same automation, monitoring, and patching discipline as cloud infrastructure.

**Conclusion**

Edge, fog, and cloud architectures are not competing choices but a continuum along which each robotics function is placed according to its deadline, data volume, reliability need, and governance constraints. The robust pattern keeps deterministic control and safety on the robot, uses a nearby fog tier for low-latency shared services and site-wide coordination, and reserves the cloud for elastic training, analytics, and operations. Deadlines, fallbacks, circuit breakers, versioned and signed artifacts, and measured network behavior make the resulting distributed system dependable enough for physical deployment.

**Related Topics**

- Multi-Robot and Fleet Architectures
- Latency budgeting and real-time systems on ROS 2
- ROS 2 DDS tuning, Zenoh bridging, and discovery servers
- Split computing and model partitioning for inference
- Federated learning for robot fleets
- Private 5G, network slicing, and Time-Sensitive Networking
- Lightweight Kubernetes and container runtimes on robots
- Digital twins and simulation-based validation pipelines
- OTA update strategies, secure boot, and supply-chain security
- Teleoperation and remote assistance architectures