## Cloud-Native Design for Industrial Applications


### Overview and Definitions

**Cloud-native design** builds applications as loosely coupled, containerized services that are described declaratively, deployed through automation, observed continuously, and designed to tolerate failure. The Cloud Native Computing Foundation (CNCF) frames cloud-native technologies as enabling scalable applications in dynamic environments (public, private and hybrid clouds), with containers, service meshes, microservices, immutable infrastructure and declarative APIs as typical building blocks.

**Industrial applications** here means software for manufacturing, process industries, energy, logistics and other Cyber-Physical Systems (CPS) in which software interacts with physical processes. Compared with typical enterprise IT workloads, industrial systems differ in important ways:

| Characteristic | Typical IT workload | Typical industrial workload |
| --- | --- | --- |
| Timing | Best-effort, elastic | Deterministic deadlines (µs to seconds) for control; relaxed for analytics |
| Failure consequence | Lost revenue, degraded UX | Scrap, downtime, equipment damage, injury, environmental harm |
| Lifecycle | Months to a few years | 15 to 30+ years for plant assets; long-lived brownfield equipment |
| Connectivity | Reliable data-center networks | Intermittent WAN, segmented OT networks, sometimes air-gapped |
| Protocols | HTTP, gRPC, SQL | OPC UA, Modbus, PROFINET, EtherNet/IP, MQTT, fieldbuses |
| Change management | Continuous deployment | Controlled changes, maintenance windows, validation and audit evidence |
| Security model | Perimeter plus zero trust | IEC 62443 zones and conduits, safety and availability prioritized over confidentiality |

**Refresher: the edge-fog-cloud continuum.** *Edge* nodes sit at or near machines (industrial PCs, gateways). *Fog* nodes are plant-level or regional servers that aggregate several edge nodes. *Cloud* is elastic, centralized compute and storage reached over a wide-area network (WAN). Cloud-native design for industry applies the *same engineering principles* (containers, declarative state, automation, observability) across all three tiers, rather than moving every workload into a public cloud.

**Refresher: OT and IT.** *Operational Technology* (OT) is hardware and software that monitors or controls physical processes (PLCs, SCADA, drives). *Information Technology* (IT) covers enterprise and data systems. Cloud-native industrial design sits at their convergence, so its central challenge is to import IT agility without compromising OT determinism and safety.

**Core tension.** Cloud-native platforms are optimized for elasticity, eventual consistency and rapid change. Industrial control is optimized for bounded latency, predictability and safety. A sound architecture does not replace deterministic control with cloud-native services. It *separates the control plane from the data and analytics plane*, keeps safety functions local, and uses cloud-native tooling around them.

### Why Cloud-Native for Industry 4.0

| Driver | How cloud-native practice helps |
| --- | --- |
| Faster software delivery | CI/CD and declarative deployment reduce lead time for new analytics, dashboards and integrations |
| Fleet consistency | Identical, versioned artifacts across dozens or hundreds of sites replace hand-configured servers |
| Portability | OCI containers run on edge PCs, site servers and cloud, reducing vendor lock-in at the runtime layer |
| Resilience | Health probes, restarts, replication and self-healing reduce manual recovery |
| Scalability | Cloud tiers absorb bursty analytics and model training |
| Observability | Uniform telemetry makes distributed, multi-site systems diagnosable |
| Security posture | Signed images, SBOMs, least-privilege policies and automated patching improve supply-chain hygiene |
| Ecosystem | Large open-source ecosystem (Kubernetes, OpenTelemetry, Prometheus, Argo CD and others) |

**Key Points**

- Cloud-native is an *engineering approach*, not a hosting location. It applies at the edge and in the plant as well as in the cloud.
- Hard real-time control, safety functions and fieldbus communication generally remain on PLCs, drives and real-time systems.
- The biggest wins are in the *data, analytics, orchestration and lifecycle* layers above the control loop.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 490" width="860" height="490" font-family="Arial, Helvetica, sans-serif">
<rect width="860" height="490" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#0f172a">Cloud-Native Industrial Reference Architecture (svg_diagram)</text>
<rect x="30" y="50" width="640" height="76" rx="8" fill="#dbeafe" stroke="#334155" stroke-width="1.5" />
<text x="350" y="76" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Cloud platform</text>
<text x="350" y="97" text-anchor="middle" font-size="12" fill="#0f172a">Lakehouse, ML training and model registry, fleet management, digital twin</text>
<text x="350" y="114" text-anchor="middle" font-size="12" fill="#0f172a">Multi-site analytics, artifact registry, global observability</text>
<rect x="30" y="166" width="640" height="76" rx="8" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="350" y="192" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Site / fog tier (Kubernetes cluster)</text>
<text x="350" y="213" text-anchor="middle" font-size="12" fill="#0f172a">MQTT broker (Unified Namespace), stream processing, time-series store</text>
<text x="350" y="230" text-anchor="middle" font-size="12" fill="#0f172a">Local registry mirror, GitOps agent, observability collector</text>
<rect x="30" y="282" width="640" height="76" rx="8" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="350" y="308" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Edge nodes (industrial PCs, gateways)</text>
<text x="350" y="329" text-anchor="middle" font-size="12" fill="#0f172a">Protocol connectors (OPC UA, Modbus), inference containers</text>
<text x="350" y="346" text-anchor="middle" font-size="12" fill="#0f172a">Local buffering, store-and-forward, local dashboards</text>
<rect x="30" y="398" width="640" height="76" rx="8" fill="#fee2e2" stroke="#334155" stroke-width="1.5" />
<text x="350" y="424" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">OT / control layer</text>
<text x="350" y="445" text-anchor="middle" font-size="12" fill="#0f172a">PLCs, drives, robots, sensors, SCADA: deterministic control</text>
<text x="350" y="462" text-anchor="middle" font-size="12" fill="#0f172a">Safety functions and interlocks never depend on upper tiers</text>
<line x1="200" y1="126" x2="200" y2="166" stroke="#334155" stroke-width="1.5" marker-start="url(#cna)" marker-end="url(#cna)" />
<text x="212" y="150" font-size="11" fill="#0f172a">Outbound-only TLS (conduit)</text>
<line x1="200" y1="242" x2="200" y2="282" stroke="#334155" stroke-width="1.5" marker-start="url(#cna)" marker-end="url(#cna)" />
<text x="212" y="266" font-size="11" fill="#0f172a">MQTT / gRPC inside site zone</text>
<line x1="200" y1="358" x2="200" y2="398" stroke="#334155" stroke-width="1.5" marker-start="url(#cna)" marker-end="url(#cna)" />
<text x="212" y="382" font-size="11" fill="#0f172a">OPC UA, Modbus, PROFINET</text>
<rect x="690" y="50" width="150" height="424" rx="8" fill="#f1f5f9" stroke="#64748b" stroke-width="1.2" stroke-dasharray="6 4" />
<text x="765" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Cross-cutting</text>
<text x="765" y="116" text-anchor="middle" font-size="11" fill="#0f172a">Security (zero trust)</text>
<text x="765" y="156" text-anchor="middle" font-size="11" fill="#0f172a">Identity (X.509, SPIFFE)</text>
<text x="765" y="196" text-anchor="middle" font-size="11" fill="#0f172a">Observability (OTel)</text>
<text x="765" y="236" text-anchor="middle" font-size="11" fill="#0f172a">GitOps delivery</text>
<text x="765" y="276" text-anchor="middle" font-size="11" fill="#0f172a">Time sync (PTP / NTP)</text>
<text x="765" y="316" text-anchor="middle" font-size="11" fill="#0f172a">Policy as code</text>
<text x="765" y="356" text-anchor="middle" font-size="11" fill="#0f172a">SBOM and image signing</text>
<text x="765" y="396" text-anchor="middle" font-size="11" fill="#0f172a">Backup and recovery</text>
</svg>

#### Mapping to ISA-95 and IEC 62443

| ISA-95 / Purdue level | Typical content | Cloud-native role |
| --- | --- | --- |
| Level 0 | Sensors, actuators | Data source only |
| Level 1 | PLCs, drives, safety controllers | Remains deterministic and local |
| Level 2 | SCADA, HMI, edge gateways | Edge container runtimes, protocol connectors |
| Level 3 | MES, historians, site operations | Site Kubernetes cluster, brokers, stream processing |
| Level 3.5 (DMZ) | Brokered, firewalled exchange | Protocol break, outbound-only conduits |
| Level 4 and above | Enterprise IT, cloud | Analytics, ML training, fleet management |

**Refresher: IEC 62443 zones and conduits.** The standard series for industrial cybersecurity groups assets with similar security needs into *zones*, and controls communication between zones through *conduits* with defined security requirements. Target security levels (SL 1 to 4) express the strength of protection against increasingly capable attackers.

#### Design Tenets

1. **Separate control from data planes.** Deterministic control stays local, and analytics and orchestration use cloud-native services.
2. **Edge autonomy.** Every site must continue operating, and every site-local function must keep working, when the WAN or cloud is unavailable.
3. **Outbound-only connectivity.** Sites initiate connections to upper tiers, avoiding inbound firewall openings into OT networks.
4. **Declarative everything.** Desired state of infrastructure and applications lives in version control.
5. **Immutable, signed artifacts.** Deploy by replacing images, not by patching running machines.
6. **Observability by default.** Metrics, logs and traces from every component, with local buffering for disconnected operation.
7. **Zero trust and least privilege.** Authenticate and authorize each workload and each message path.
8. **Open standards at the seams.** OPC UA, MQTT, OCI, OpenTelemetry and open schemas reduce lock-in.
9. **Incremental brownfield adoption.** Wrap legacy systems behind adapters instead of rewriting them.
10. **Respect the safety boundary.** Cloud-native components advise or supervise but are not part of safety functions.

### Twelve-Factor Principles Adapted for Industry

The *twelve-factor app* methodology describes practices for portable, resilient services. Industrial adaptations include:

| Factor | Industrial interpretation |
| --- | --- |
| Codebase | One repository per service, plus a separate Git repository for deployment configuration per site or ring |
| Dependencies | Pin library and base-image versions by digest. Build reproducibly, because plants may rebuild years later |
| Config | Inject per-line and per-site settings (tag maps, endpoints, thresholds) via ConfigMaps or environment, versioned in Git, not baked into images |
| Backing services | Treat brokers, databases and historians as attachable resources reachable by configuration |
| Build, release, run | Strictly separate: CI builds immutable images, GitOps releases, runtime executes |
| Processes | Keep services stateless where possible, with state in brokers or databases |
| Port binding | Services expose well-defined endpoints, for example OPC UA, MQTT, gRPC, HTTP |
| Concurrency | Scale by running more instances. At the edge, capacity is fixed, so plan for peak |
| Disposability | Fast start and graceful shutdown (handle SIGTERM and flush buffers), since nodes restart on power loss and updates |
| Dev/prod parity | Use simulators, recorded data replay and digital twins to approximate the plant in test |
| Logs | Write to stdout and ship them via a collector with local buffering |
| Admin processes | Run migrations and one-off tasks as jobs with audit trails |

### Containerization and Orchestration

#### Container Image Practices

- Use minimal or distroless base images for compiled languages, and slim bases for interpreted runtimes, to shrink attack surface and update bandwidth.
- Build **multi-architecture** images (amd64 and arm64), because edge hardware is heterogeneous.
- Run as a non-root user with a read-only root filesystem, drop all Linux capabilities and apply the default seccomp profile.
- Pin base images and dependencies by digest. Avoid mutable tags such as `latest` for production.
- Keep secrets and site-specific configuration out of images.

**Example: Dockerfile for a Python protocol connector (multi-stage, non-root)**

```dockerfile
# syntax=docker/dockerfile:1
FROM python:3.12-slim AS build
WORKDIR /src
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim
RUN useradd --system --uid 10001 --no-create-home connector
COPY --from=build /install /usr/local
WORKDIR /app
COPY src/ /app/
USER 10001
ENTRYPOINT ["python", "-m", "connector"]
```

#### Kubernetes Concepts Used in Industrial Deployments

| Object | Purpose | Industrial note |
| --- | --- | --- |
| Pod | Smallest deployable unit (one or more containers) | Sidecars can add protocol translation, logging or mTLS |
| Deployment | Replicated, stateless workloads with rolling updates | Connectors, APIs, stream processors |
| StatefulSet | Stable identity and storage | Brokers, databases at sites with multiple nodes |
| DaemonSet | One pod per node | Node-level collectors, device plugins |
| Job / CronJob | Batch and scheduled tasks | Backups, calibration exports |
| Service / Ingress | Stable networking and routing | Local HMIs, APIs |
| ConfigMap / Secret | Configuration and sensitive values | Tag maps, certificates (prefer external secret management) |
| Namespace | Logical isolation and policy scope | One per application or tenant |
| NetworkPolicy | Pod-level firewalling | Default deny with explicit allows |
| CustomResourceDefinition + Operator | Domain-specific automation | Device or asset abstractions |
| PodDisruptionBudget | Limit voluntary disruption | Keep minimum replicas during drains |
| Probes (startup, readiness, liveness) | Health signalling | Prevent routing to unready connectors |

#### Example: Edge Connector Deployment

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: opcua-mqtt-connector
  namespace: line3
  labels: {app: opcua-mqtt-connector}
spec:
  replicas: 1                       # one active connector per PLC group; see failover notes
  strategy:
    type: Recreate                  # avoid two connectors polling the same PLC during rollout
  selector:
    matchLabels: {app: opcua-mqtt-connector}
  template:
    metadata:
      labels: {app: opcua-mqtt-connector}
    spec:
      nodeSelector:
        node-role.example.com/edge: "true"
      automountServiceAccountToken: false
      securityContext:
        runAsNonRoot: true
        seccompProfile: {type: RuntimeDefault}
      containers:
        - name: connector
          image: registry.site.local/connectors/opcua-mqtt@sha256:<digest>
          args: ["--config", "/etc/connector/tags.yaml"]
          resources:
            requests: {cpu: "250m", memory: "128Mi"}
            limits:   {memory: "256Mi"}
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities: {drop: ["ALL"]}
          volumeMounts:
            - {name: config, mountPath: /etc/connector, readOnly: true}
            - {name: tmp, mountPath: /tmp}
          startupProbe:
            httpGet: {path: /healthz, port: 8080}
            failureThreshold: 30
            periodSeconds: 2
          readinessProbe:
            httpGet: {path: /ready, port: 8080}
            periodSeconds: 5
          livenessProbe:
            httpGet: {path: /healthz, port: 8080}
            periodSeconds: 10
            failureThreshold: 3
      volumes:
        - name: config
          configMap: {name: line3-tag-map}
        - name: tmp
          emptyDir: {}
```

Notes: `Recreate` is chosen because a rolling update would briefly run two connectors against the same PLC. Whether this matters depends on whether the connector is idempotent and the PLC tolerates multiple sessions. Probe endpoints and image coordinates are placeholders.

#### Edge Runtime Options

| Option | Fits when | Considerations |
| --- | --- | --- |
| Docker Compose or Podman with systemd | Single node, small footprint, few services | Simple, but no multi-node scheduling. Manage with Git-driven scripts or configuration management |
| Lightweight Kubernetes (K3s, MicroK8s, k0s) | Several services, desire for the Kubernetes API and ecosystem | Full API compatibility with a reduced footprint. Single-node sites have no control-plane redundancy |
| Edge-oriented Kubernetes extensions (KubeEdge, OpenYurt) | Many nodes behind unreliable links managed from a central control plane | Designed for edge autonomy. Maturity and feature sets vary by project and version |
| Cloud vendor edge runtimes (for example AWS IoT Greengrass, Azure IoT Edge/Operations) | Tight integration with one cloud's services | Convenience versus portability. Service names and capabilities change, so check current documentation |
| WebAssembly runtimes | Very small, sandboxed, portable modules | Emerging for edge workloads. Ecosystem maturity is workload-dependent [Inference] |
| Embedded RTOS plus OTA | Microcontroller devices | Not "containers", but cloud-native ideas still apply: declarative device state, signed OTA, telemetry |

**Decision guidance.** Kubernetes at the edge pays off when a site runs *many* services, needs standard deployment tooling across a fleet, or requires self-healing. For a handful of containers on a single gateway, a simpler runtime plus GitOps-style configuration is often easier to operate. Choose the *least complex platform that meets the operational requirements*.

#### Real-Time Considerations

- Kubernetes does not provide hard real-time guarantees, and a general-purpose Linux node has scheduling jitter from the kernel, other containers and garbage collection.
- For soft real-time workloads (tens of milliseconds and slower), mitigations include the **Guaranteed** QoS class (requests equal limits), static CPU manager policy for exclusive cores, CPU isolation, hugepages, a `PREEMPT_RT` kernel, dedicated nodes via taints and tolerations, and avoiding noisy neighbors.
- Hard real-time control belongs on PLCs, motion controllers or real-time operating systems. *Virtualized PLCs* and software-defined automation (including IEC 61499 and container-based runtimes with deterministic networking such as TSN) are active developments, and maturity and certification status vary by vendor and use case [Inference].
- Always measure worst-case latency on the target hardware under load. Behavior varies with kernel, hardware and configuration.

### Microservices and Domain Decomposition

#### Industrial Bounded Contexts

| Service domain | Responsibility | Typical interface |
| --- | --- | --- |
| Asset registry | Equipment hierarchy, metadata, relationships | REST/gRPC, event stream of changes |
| Connectivity | Protocol adapters (OPC UA, Modbus, S7, EtherNet/IP) | MQTT or OPC UA PubSub northbound |
| Telemetry ingestion | Validation, timestamping, quality flags, normalization | Message broker |
| Alarm and event management | Rationalization, deduplication, escalation | Events and notifications |
| OEE and KPI computation | Availability, performance, quality metrics | Stream processing |
| Quality and traceability | Genealogy, inspection results, lot tracking | Event-sourced store, queries |
| Maintenance orchestration | Work orders, condition triggers | Events to CMMS/ERP |
| Recipe and batch management | Versioned recipes, approvals, distribution | Strongly consistent API |
| Digital twin | Current and historical state projection | Read models via events |
| Model serving | ML inference, feature access | gRPC/REST, local or remote |

#### Patterns

| Pattern | Use |
| --- | --- |
| Adapter / anti-corruption layer | Translate legacy protocols and data models into clean domain models, keeping legacy semantics out of new services |
| Strangler fig | Incrementally replace parts of a legacy system by routing selected functions to new services |
| API gateway / backend-for-frontend | Single entry point and per-client APIs for HMIs, mobile and partner access |
| Sidecar | Add mTLS, logging or protocol translation without changing the main container |
| Event-carried state transfer | Services publish state changes so others can maintain local read copies |
| CQRS | Separate write models (commands) from read models (queries, dashboards, twin) |
| Event sourcing | Store state changes as an append-only log, which supports audit and replay |
| Outbox | Write the event and business state in one transaction, then publish reliably |
| Saga | Coordinate multi-service workflows with compensating actions |
| Circuit breaker, bulkhead, timeout, retry with backoff | Contain failures and prevent cascades |
| Idempotent consumer | Make repeated delivery harmless |
| Competing consumers / shared subscriptions | Scale message processing horizontally |

**When *not* to split.** Tight control loops, microsecond-scale exchanges and tiny teams are poor fits for many fine-grained services across network hops. A **modular monolith** per site, with clean module boundaries, is often a good starting point. Each remote call adds latency, failure modes and operational overhead.

#### OEE Service Example

**Refresher: Overall Equipment Effectiveness (OEE)** is a standard manufacturing KPI:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}}, \qquad P = \frac{t_{ideal}\,N_{total}}{T_{run}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

where $T_{run}$ is run time, $T_{planned}$ is planned production time, $t_{ideal}$ is the ideal cycle time per part and $N$ are part counts. Because $A \times P = t_{ideal} N_{total}/T_{planned}$, run time cancels out.

```python
def oee(planned_min: float, downtime_min: float, ideal_cycle_min: float,
        total_count: int, good_count: int) -> dict:
    run = planned_min - downtime_min
    a = run / planned_min
    p = (ideal_cycle_min * total_count) / run
    q = good_count / total_count
    return {"availability": a, "performance": p, "quality": q, "oee": a * p * q}

print(oee(planned_min=480, downtime_min=47, ideal_cycle_min=0.5,
          total_count=700, good_count=665))
```

**Output**

| Metric | Value |
| --- | --- |
| Availability | 0.902 (433 / 480) |
| Performance | 0.808 (350 / 433) |
| Quality | 0.950 (665 / 700) |
| OEE | 0.693 (about 69.3%) |

In production, this logic runs as a stateful stream processor that consumes machine-state and counter events from the broker. It must handle out-of-order events, late data, shift boundaries and microstops, and republish results to the same namespace.

### Industrial Data and Messaging Backbone

#### Protocols

| Protocol | Role | Notes |
| --- | --- | --- |
| OPC UA (client/server) | Standard industrial information model and access | Rich semantics, security model, companion specifications for machine types |
| OPC UA PubSub | Publish/subscribe variant | Can run over MQTT or UADP (including over TSN) |
| MQTT 3.1.1 / 5 | Lightweight publish/subscribe for telemetry | MQTT 5 adds session expiry, user properties, reason codes and shared subscriptions |
| Sparkplug (Eclipse) | MQTT topic namespace, payload and state-management specification | Defines birth and death messages, state handling and a Protobuf payload, supporting interoperability |
| Kafka-compatible logs | High-throughput durable event streaming | Strong replay and partitioned scaling. Heavier to run at small edge sites |
| NATS | Lightweight messaging, JetStream persistence | Small footprint |
| AMQP | Reliable enterprise messaging | Broker features such as routing and queues |
| DDS | Data-centric pub/sub with QoS policies | Used in robotics and real-time distributed systems |
| gRPC / REST | Service-to-service APIs | Synchronous request/response |

#### Unified Namespace (UNS)

A **Unified Namespace** is an architectural pattern in which a hierarchical, semantically organized topic space on a broker holds the current state of the enterprise: each system publishes to it and consumes from it, rather than integrating point to point. A common structure follows ISA-95 levels:



```
<enterprise>/<site>/<area>/<line>/<cell>/<asset>/<category>/<signal>
acme/dortmund/packaging/line3/filler01/telemetry/temperature
acme/dortmund/packaging/line3/filler01/state/machine_state
acme/dortmund/packaging/line3/filler01/kpi/oee
```

Benefits are fewer point-to-point integrations, event-driven decoupling and a shared context. Risks are topic-sprawl without governance, unclear ownership and schema drift, so combine it with **schema management** (Avro, Protobuf or JSON Schema with a registry or Git-based contracts), naming conventions and access control lists per topic subtree.

#### Delivery Semantics

| MQTT QoS | Guarantee (per hop) | Typical use |
| --- | --- | --- |
| 0 | At most once | High-rate, loss-tolerant telemetry |
| 1 | At least once (duplicates possible) | Default for important telemetry and events |
| 2 | Exactly once (between client and broker) | Commands where duplicates are harmful, at a performance cost |

End-to-end "exactly once" is usually achieved as **at-least-once delivery plus idempotent processing**: include a stable message identifier or sequence number and deduplicate in consumers. Other features commonly used are *retained messages* (last known value for new subscribers), *Last Will and Testament* (signal a client's abnormal disconnect) and persistent sessions.

#### Data Model and Semantics

- **Timestamps:** record the *source timestamp* (when measured) separately from the *ingest timestamp*. Use UTC and ISO 8601 or epoch milliseconds. Synchronize clocks with NTP, or with PTP (IEEE 1588) where sub-millisecond accuracy matters.
- **Quality:** carry a quality indicator (OPC UA status codes use good, uncertain and bad categories) so consumers can distinguish a valid reading from a stale or substituted one.
- **Semantic models:** OPC UA information models and companion specifications, the Asset Administration Shell (AAS) used in Industry 4.0 ecosystems, the W3C Web of Things Thing Description, and domain schemas give shared meaning. Use *units* explicitly (SI preferred).
- **Contracts:** version schemas, enforce compatibility rules (backward or forward) in CI, and never change a signal's meaning silently.

#### Example: Publisher and Idempotent Consumer

```python
import json, time, uuid, collections
import paho.mqtt.client as mqtt

TOPIC = "acme/dortmund/packaging/line3/filler01/telemetry/temperature"

# paho-mqtt 2.x requires the callback API version argument
pub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="line3-connector")
pub.tls_set()                                         # configure CA and client certificates in production
pub.will_set("acme/dortmund/packaging/line3/connector/status", "offline", qos=1, retain=True)
pub.connect("broker.site.local", 8883)
pub.loop_start()

seq = 0
def publish_reading(value: float, quality: str = "good"):
    global seq
    seq += 1
    msg = {
        "source": "line3-connector",
        "seq": seq,                                    # monotonic per source, enables deduplication
        "ts": time.time_ns() // 1_000_000,             # source timestamp, epoch ms (UTC)
        "value": value, "unit": "degC", "quality": quality,
    }
    pub.publish(TOPIC, json.dumps(msg), qos=1)

# ---- Consumer side: bounded-memory deduplication ----
class Dedup:
    def __init__(self, capacity=100_000):
        self.seen = collections.OrderedDict()
        self.capacity = capacity
    def first_time(self, source, seq) -> bool:
        key = (source, seq)
        if key in self.seen:
            return False
        self.seen[key] = True
        if len(self.seen) > self.capacity:
            self.seen.popitem(last=False)              # evict the oldest entry
        return True
```

Client API details and broker features vary by library and broker versions.

#### Sizing the Pipeline

Ingest rate for $N_{tags}$ signals sampled at frequency $f$ with payload $S$ bytes:

$$R = N_{tags}\, f\, S$$

**Example.** 50,000 tags at 1 Hz with a 32-byte payload: $R = 50000 \times 1 \times 32 = 1.6$ MB/s, which is $138.24$ GB/day raw. At roughly 10:1 time-series compression (workload-dependent), this is about 13.8 GB/day, or about 415 GB for 30 days of local retention.

**Little's Law** relates concurrency to throughput and latency: $L = \lambda W$. For a stream processor handling $\lambda = 5000$ msg/s with 20 ms mean processing time, about $L = 100$ messages are in flight on average, so provision at least that much concurrency plus headroom.

**Store-and-forward buffer sizing:** to survive an uplink outage of duration $T_{out}$ at upstream rate $R_{up}$, the buffer needs

$$B \ge R_{up}\, T_{out}\, (1 + \text{margin})$$

For $R_{up} = 0.2$ MB/s (after edge filtering and compression) and a 24 h outage, $B \ge 0.2 \times 86400 = 17{,}280$ MB, about 17.3 GB, before margin. Define a policy for what to drop when the buffer fills (for example, drop low-priority telemetry before alarms).

### Resilience and Availability Engineering

#### Failure Domains

Design for failure at each level: process, container, node, rack or cabinet, site, WAN link, cloud region, and *operational* failures (misconfiguration, bad rollouts, expired certificates). In industrial settings the dominant causes are often power events, network changes, certificate expiry, clock drift and operator or integrator error rather than hardware faults alone.

#### Availability Mathematics

$$A = \frac{MTBF}{MTBF + MTTR}$$

Components *in series* (all required): $A_{sys} = \prod_i A_i$. Redundant components *in parallel* (any one suffices): $A_{sys} = 1 - \prod_i (1 - A_i)$.

| Case | Computation | Result |
| --- | --- | --- |
| Three services in series, each 99.9% | $0.999^3$ | 99.70% |
| Two replicas in parallel, each 99% | $1 - 0.01^2$ | 99.99% |
| Downtime at 99.9% per year | $0.001 \times 8760$ h | 8.76 h |
| Downtime at 99.99% per year | $0.0001 \times 8760$ h | 52.6 min |
| Downtime at 99.999% per year | $0.00001 \times 8760$ h | 5.26 min |

Parallel redundancy assumes *independent* failures. Shared power, shared switches, a shared bad configuration or the same software bug break independence, so correlated failure often limits real-world availability.

**Quorum.** Consensus systems (etcd, Raft-based brokers) need a majority: $\lfloor n/2 \rfloor + 1$ members. Three members tolerate one failure and five tolerate two. Two-node clusters tolerate none, and a two-site design needs a tie-breaker (witness) to avoid split-brain.

**RTO and RPO.** *Recovery Time Objective* is the acceptable time to restore service. *Recovery Point Objective* is the acceptable data loss window. Set them per function: a recipe store may need near-zero RPO, while raw vibration telemetry may accept hours.

#### Edge Autonomy and Degraded Modes

| Condition | Required behavior |
| --- | --- |
| WAN down | Site continues all local functions, buffers outbound data, and exposes local dashboards |
| Site broker down | Connectors buffer or fail over to a secondary broker. Control is unaffected |
| Cloud ML unavailable | Fall back to the local model or rule-based logic |
| Time source lost | Continue with the local clock and flag timestamps with reduced quality |
| Certificate nearing expiry | Rotate automatically, alert well before expiry, and keep a documented manual recovery path |
| Configuration push fails | Keep the last known-good configuration, with automatic rollback |

#### Resilience Patterns in Code

Retry with **exponential backoff and full jitter** avoids synchronized retry storms after an outage ends:

$$\text{sleep}_n = \operatorname{Uniform}\big(0,\; \min(t_{cap},\; t_0 \cdot 2^{n})\big)$$

```python
import random, time

def retry(fn, attempts=6, base=0.5, cap=30.0, retry_on=(ConnectionError, TimeoutError)):
    for n in range(attempts):
        try:
            return fn()
        except retry_on:
            if n == attempts - 1:
                raise
            time.sleep(random.uniform(0, min(cap, base * 2 ** n)))
```

Combine retries with timeouts, circuit breakers (stop calling a failing dependency for a cool-down period) and bulkheads (isolated resource pools), and only retry *idempotent* operations.

#### Chaos and Fault Testing

Fault-injection testing (killing pods, dropping network links, adding latency, expiring certificates) builds confidence in resilience, but run it in staging, simulation or digital-twin environments, and never inject faults into live safety or production control loops.

### Observability

**Refresher: observability** is the ability to understand a system's internal state from its external outputs. The classic signals are *metrics* (aggregated numbers), *logs* (event records) and *traces* (request paths across services), with continuous profiling as a growing fourth signal.

| Concern | Tooling (examples) |
| --- | --- |
| Instrumentation standard | OpenTelemetry (OTel) SDKs and the OTLP protocol |
| Metrics | Prometheus-compatible stores, VictoriaMetrics, Grafana |
| Logs | Loki, Elasticsearch/OpenSearch |
| Traces | Tempo, Jaeger |
| Edge collection | OpenTelemetry Collector or Grafana Alloy with batching, memory limits and persistent queues |

#### Industrial Service-Level Indicators

| SLI | Meaning |
| --- | --- |
| Data freshness | Age of the most recent value per signal or line |
| Ingest lag | Time from source timestamp to availability in the store |
| Message loss / gap rate | Missing sequence numbers per source |
| Pipeline p99 latency | Tail latency from edge connector to dashboard or alarm |
| Connectivity ratio | Fraction of devices or connectors online |
| Alarm delivery time | Time from alarm condition to operator notification |
| Deployment success rate and rollback frequency | Health of the delivery process |

**SLOs and error budgets.** For an SLO of $s$ (for example 99.9% of messages delivered within 5 s), the error budget is $1 - s$. The *burn rate* is

$$\text{burn rate} = \frac{\text{observed error rate}}{1 - s}$$

A burn rate of 1 consumes the budget exactly over the SLO window, and a sustained burn rate of 14.4 over one hour would exhaust a 30-day budget in about two days. Multi-window burn-rate alerts are a common practice.

#### Edge Collector Configuration (Disconnected-Tolerant)

```yaml
extensions:
  file_storage:
    directory: /var/lib/otelcol/queue       # persistent queue survives restarts and outages

receivers:
  otlp:
    protocols:
      grpc: {endpoint: 0.0.0.0:4317}

processors:
  memory_limiter:
    check_interval: 1s
    limit_mib: 256
    spike_limit_mib: 64
  batch:
    timeout: 5s
    send_batch_size: 8192

exporters:
  otlphttp:
    endpoint: https://observability.example.com
    retry_on_failure: {enabled: true, max_elapsed_time: 0}     # keep retrying during long outages
    sending_queue:
      enabled: true
      storage: file_storage                  # persist the queue on disk

service:
  extensions: [file_storage]
  pipelines:
    traces:  {receivers: [otlp], processors: [memory_limiter, batch], exporters: [otlphttp]}
    metrics: {receivers: [otlp], processors: [memory_limiter, batch], exporters: [otlphttp]}
    logs:    {receivers: [otlp], processors: [memory_limiter, batch], exporters: [otlphttp]}
```

Component availability (for example `file_storage`) depends on the Collector distribution, and configuration keys evolve across versions.

#### Example Alert Rule (Data Freshness)

```yaml
groups:
  - name: data-freshness
    rules:
      - alert: LineTelemetryStale
        expr: time() - max by (site, line) (last_message_timestamp_seconds) > 60
        for: 2m
        labels: {severity: warning}
        annotations:
          summary: "No telemetry from {{ $labels.site }}/{{ $labels.line }} for over 60 s"
```

`last_message_timestamp_seconds` is a custom metric that the ingestion service must export.

**Cardinality caution.** Labels with unbounded values (serial numbers, request IDs, free text) create excessive metric series and degrade storage. Keep high-cardinality identifiers in logs and traces.

### Security

#### Security Architecture

- **Defense in depth and zero trust.** Authenticate and authorize every workload and message path rather than relying on network location alone.
- **Segmentation.** Align Kubernetes namespaces and network policies with IEC 62443 zones, and place brokers and gateways in the DMZ between OT and enterprise or cloud networks.
- **Outbound-only conduits.** Edge components open TLS connections upward, so the plant firewall needs no inbound rules from outside.
- **Identity.** Device identities via X.509 certificates (ideally anchored in a TPM or secure element), workload identity via SPIFFE/SPIRE, mutual TLS between services, and short-lived credentials with automated rotation.
- **Secure and measured boot** with remote attestation, where hardware supports it.
- **Secrets.** Use an external secret manager (for example HashiCorp Vault or cloud KMS), encrypt Kubernetes Secrets at rest, and never place credentials in images or Git in plaintext.
- **Service mesh.** A mesh (Istio, Linkerd and others) adds mTLS, policy and telemetry, but consumes CPU and memory and adds operational complexity, which matters on small edge nodes. Consider lighter-weight alternatives (workload identity plus library-level TLS) at constrained sites.

#### Supply-Chain Security

| Control | Purpose | Examples |
| --- | --- | --- |
| Software Bill of Materials (SBOM) | Inventory components for vulnerability response | SPDX, CycloneDX, generators such as Syft |
| Image signing and verification | Ensure only trusted images run | Sigstore cosign, admission policy |
| Build provenance | Attest where and how artifacts were built | SLSA framework |
| Vulnerability scanning | Detect known CVEs before release and continuously after | Trivy, Grype |
| Admission control | Enforce policy at deploy time | Kyverno, OPA Gatekeeper |
| Pod Security Standards | Restrict privileges (privileged, baseline, restricted profiles) | Pod Security Admission |
| Default-deny networking | Limit lateral movement | NetworkPolicy, CNI policies |
| RBAC and audit logging | Least privilege and traceability | Kubernetes RBAC, audit logs |

```yaml
# Default deny, then explicitly allow DNS and the site broker
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny, namespace: line3}
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: connector-egress, namespace: line3}
spec:
  podSelector:
    matchLabels: {app: opcua-mqtt-connector}
  policyTypes: [Egress]
  egress:
    - to:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: kube-system}
      ports:
        - {protocol: UDP, port: 53}
        - {protocol: TCP, port: 53}
    - to:
        - namespaceSelector:
            matchLabels: {kubernetes.io/metadata.name: messaging}
      ports:
        - {protocol: TCP, port: 8883}
    - to:
        - ipBlock: {cidr: 10.20.30.0/24}      # PLC subnet (example)
      ports:
        - {protocol: TCP, port: 4840}         # OPC UA
```

NetworkPolicy enforcement requires a CNI plugin that supports it, and behavior depends on that plugin.

#### Threat Model Summary

| Threat | Example | Mitigations |
| --- | --- | --- |
| Compromised container | Vulnerable library exploited | Minimal images, non-root, seccomp, read-only FS, rapid patching, runtime monitoring |
| Lateral movement from IT to OT | Pivot from corporate network | Zones and conduits, DMZ, default-deny policies, no direct cloud-to-PLC paths |
| Malicious or tampered update | Compromised pipeline or registry | Signed artifacts, provenance, admission verification, protected branches, approvals |
| Credential theft | Leaked token or key | Short-lived credentials, secret managers, hardware-backed keys, rotation |
| Rogue device or spoofed message | Fake sensor publishes | Device certificates, per-topic ACLs, payload validation, anomaly detection |
| Denial of service | Message flood, resource exhaustion | Rate limits, quotas, resource limits, back-pressure |
| Insider or integrator error | Wrong setpoint pushed | Review and approval, setpoint guards, audit trails, staged rollout |
| Data exfiltration | Bulk export of process data | Egress controls, DLP, access logging, encryption |

**Compliance context.** Relevant frameworks include IEC 62443 (system and product security, including secure development lifecycle requirements), the EU NIS2 Directive, the EU Cyber Resilience Act for products with digital elements, and sector or customer requirements. Applicability and obligations depend on the product, sector and jurisdiction, so confirm with security and legal specialists.

**Patching in OT.** Plant systems cannot always patch immediately. Practice staged updates in test environments, coordinate maintenance windows, obtain vendor validation for control-adjacent software, and use compensating controls (segmentation, virtual patching, monitoring) when patching is delayed.

### Delivery: GitOps, CI/CD and Fleet Management

#### GitOps Model

**Refresher: GitOps** stores the desired state of infrastructure and applications in Git, and an agent in each cluster continuously *pulls* and reconciles that state. The pull-based model suits edge sites because the cluster needs only outbound access, continues operating if the repository is temporarily unreachable, and corrects configuration drift automatically.

| Capability | Tools (examples) |
| --- | --- |
| Reconciliation agents | Argo CD, Flux |
| Fleet-scale management | Argo CD ApplicationSets, Rancher Fleet, Open Cluster Management, cloud-provider Kubernetes fleet services |
| Configuration composition | Kustomize overlays, Helm charts |
| Policy as code | Kyverno, OPA Gatekeeper |
| Cluster provisioning | Cluster API, Terraform or OpenTofu, immutable OS images (for example Talos, Flatcar, Ubuntu Core, Yocto-based) |
| Device OTA (non-Kubernetes) | Mender, SWUpdate, RAUC, MCUboot-based flows |

#### Repository Layout (Example)



```
platform-config/
  base/                    # shared manifests for connectors, broker, processors
  overlays/
    ring0-lab/
    ring1-pilot/
    ring2-standard/
    sites/
      dortmund/            # per-site tag maps, endpoints, resource sizing
      wroclaw/
```

#### Fleet Rollout with ApplicationSet

```yaml
apiVersion: argoproj.io/v1alpha1
kind: ApplicationSet
metadata: {name: line-apps, namespace: argocd}
spec:
  generators:
    - clusters:
        selector:
          matchLabels: {ring: pilot}            # promote by changing the ring label
  template:
    metadata:
      name: '{{name}}-line-apps'
    spec:
      project: industrial
      source:
        repoURL: https://git.example.com/platform-config.git
        targetRevision: main
        path: overlays/ring1-pilot
      destination:
        server: '{{server}}'
        namespace: line3
      syncPolicy:
        automated: {prune: true, selfHeal: true}
        syncOptions: [CreateNamespace=true]
```

Manifest schemas and generator options change between Argo CD releases, so check current documentation. Some plants should disable automatic sync and require an explicit maintenance-window sync.

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant CI as CI pipeline
    participant Git as Git (desired state)
    participant Lab as Ring 0: lab cluster
    participant Pilot as Ring 1: pilot line
    participant Fleet as Ring 2: remaining sites
    Dev->>CI: Merge change
    CI->>CI: Build, test, scan, sign, generate SBOM
    CI->>Git: Update image digest in ring 0 overlay
    Lab->>Git: Agent pulls and reconciles
    Lab-->>CI: Health and SLO checks pass
    CI->>Git: Promote digest to ring 1 overlay
    Pilot->>Git: Agent pulls in maintenance window
    Pilot-->>CI: Soak period metrics pass
    CI->>Git: Promote digest to ring 2 overlay
    Fleet->>Git: Agents pull per site schedule
    Fleet-->>CI: Health checks, on failure CI reverts the commit
```

#### CI Pipeline Steps (Shell Sketch)

```bash
# Build multi-architecture image and push
docker buildx build --platform linux/amd64,linux/arm64 -t "$IMG" --push .

# Scan, fail the build on serious findings
trivy image --exit-code 1 --severity HIGH,CRITICAL "$IMG"

# Generate and attach an SBOM, then sign the image (keyless signing needs an OIDC identity)
syft "$IMG" -o spdx-json > sbom.spdx.json
cosign attest --yes --predicate sbom.spdx.json --type spdxjson "$IMG"
cosign sign --yes "$IMG"
```

Command flags differ across tool versions. Deploy by digest (not tag) so the promoted artifact is exactly the one that was tested.

#### Rollout Strategies

| Strategy | Description | Industrial notes |
| --- | --- | --- |
| Ring-based promotion | Lab, then pilot line, then low-criticality sites, then critical sites | Standard fleet approach, with soak times between rings |
| Canary | Route a small share of traffic to the new version | Works for cloud-side services. At sites, canary by *line or node* |
| Blue/green | Switch between two full environments | Needs spare capacity, rare on small edge hardware |
| Shadow mode | New version processes real inputs but its outputs are not acted upon | Excellent for ML and analytics validation |
| Feature flags | Decouple deployment from activation | Allows quick disablement without redeploy |
| Maintenance-window gating | Apply changes only in approved windows | Required in many plants |
| A/B OS partitions | Update to inactive partition and roll back on failed boot | Immutable OS updates |

**Validation.** Test with simulators and recorded-data replay, contract tests for schemas and APIs, hardware-in-the-loop for connectors, and digital-twin environments for integration. In regulated industries (for example pharmaceuticals or medical devices), software changes may require documented validation, change control and traceability, so design pipelines to generate that evidence automatically.

### State, Storage and Consistency

| Data type | Characteristics | Typical approach |
| --- | --- | --- |
| Telemetry and time series | High volume, append-only, tolerant of slight delay | Time-series database at the site, downsampled replication to the cloud |
| Events and alarms | Ordered, must not be lost | Durable log or broker with persistence, idempotent consumers |
| Reference and master data | Low volume, strongly consistent | Relational or document database with backups |
| Recipes and parameters | Versioned, approval workflows, safety relevance | Strongly consistent store, signed releases, audit trail |
| Images and large files | Large, immutable | Object storage with tiering |
| ML models and artifacts | Versioned binaries | Registry with signing and lineage |

**Consistency trade-offs.** The CAP theorem states that during a network partition a distributed system must choose between consistency and availability, and PACELC extends this to latency-versus-consistency trade-offs when no partition exists. For industrial systems, *telemetry* is usually fine with eventual consistency, but *recipes, setpoint limits and interlock parameters* need strong consistency and explicit versioning, and local sites should always hold their last approved version.

**Storage at the edge.** Prefer local persistent volumes with replication or frequent backup, and be cautious with heavy distributed storage systems on small clusters because they add resource and operational overhead. Define retention and downsampling policies per data class (hot, warm, cold), for example raw data for days, aggregated data for months and archived Parquet files in object storage for years.

**Multi-tenancy.** When an OEM serves many customers, isolate tenants by cluster, namespace or account depending on risk, enforce data-sovereignty boundaries, and keep per-tenant encryption keys where contracts require it.

### Cloud-Edge ML and Digital Twins

**Refresher: MLOps** automates the lifecycle of machine-learning models (data preparation, training, validation, deployment and monitoring). **Refresher: a digital twin** is a synchronized virtual representation of an asset or process.

- **Train in the cloud, infer at the edge.** Package models as versioned, signed artifacts (for example ONNX or TFLite files in OCI registries or inside container images), and deliver them with the same GitOps pipeline as other software.
- **Serving.** Use runtimes such as ONNX Runtime, NVIDIA Triton or KServe, depending on hardware and scale.
- **Safe rollout.** Use shadow deployments, per-site canaries, and automatic rollback when drift or error metrics breach thresholds.
- **Monitoring.** Track input distribution drift, prediction distributions and (when available) labeled outcomes. Retain representative raw samples for retraining.
- **Twin as read model.** Maintain the twin by consuming events (CQRS read model), for example with Eclipse Ditto, AAS-based services or cloud twin platforms. Keep the twin separate from control, so the twin informs decisions without sitting in the control path.

### Industrial Integration Patterns

#### Protocol Adapters

Southbound connectors translate PLC and fieldbus protocols into the platform's messaging format. Practical considerations:

- Run connectors close to the equipment, on the plant network segment that can reach the PLCs, and keep their permissions narrow.
- Avoid `privileged` containers. For specific device access, use device plugins or narrowly scoped device mounts, and use `hostNetwork` only when a protocol requires broadcast discovery and the risk is accepted.
- Handle *connection state* explicitly: reconnect with backoff, flag stale data with quality codes, and avoid hammering PLCs. Poll within the controller's communication capacity so monitoring never disturbs control.
- Prefer subscription (OPC UA monitored items) over polling where supported.
- Discovery frameworks such as Akri (a CNCF project for exposing leaf devices to Kubernetes) can simplify device inventory, though maturity depends on version and device type [Inference].

#### Setpoint Guard Pattern

When cloud or ML services propose control changes (for example an optimized setpoint), validate them locally before they reach the PLC. This guard is defense in depth, and the PLC's own limits and interlocks remain authoritative.

```python
import time
from dataclasses import dataclass

@dataclass(frozen=True)
class Limits:
    min_v: float
    max_v: float
    max_rate_per_s: float      # maximum allowed change rate
    max_age_s: float           # reject stale proposals

class SetpointGuard:
    def __init__(self, limits: Limits, safe_default: float, initial: float):
        self.l, self.safe_default, self.current = limits, safe_default, initial
        self.last_t = time.monotonic()

    def validate(self, proposed: float, proposed_ts: float, now_wall: float) -> float:
        if now_wall - proposed_ts > self.l.max_age_s:
            return self.current                          # stale command: hold last value
        v = min(max(proposed, self.l.min_v), self.l.max_v)       # clamp to absolute limits
        now = time.monotonic()
        max_step = self.l.max_rate_per_s * (now - self.last_t)
        v = min(max(v, self.current - max_step), self.current + max_step)   # rate limit
        self.current, self.last_t = v, now
        return v

    def fail_safe(self) -> float:
        self.current = self.safe_default                 # called on loss of supervision
        return self.current
```

**Safety boundary.** Safety functions (emergency stop, interlocks, safety-rated monitoring) are implemented with certified safety hardware and logic under standards such as IEC 61508 and ISO 13849, with their own validation. They must not depend on Kubernetes, the network, cloud services or ML components.

#### Brownfield Integration

- Wrap legacy systems (historians, MES, SCADA) with adapters or an anti-corruption layer, and use the strangler-fig approach to migrate functions incrementally.
- Use OPC UA gateways or protocol converters for devices that cannot speak modern protocols.
- Document and respect existing change-control and validation processes. Introduce cloud-native tooling around them first, such as observability and read-only analytics, before touching write paths.

#### Cross-Company Data Exchange

For data sharing between organizations, data-space initiatives (such as Gaia-X, Catena-X and Manufacturing-X) and connector frameworks (for example Eclipse Dataspace Components) address identity, policy-based usage control and interoperability. Scope and maturity differ by initiative and sector.

### Scalability, Performance and Cost

- **Resource requests and limits** drive scheduling and QoS. Set memory limits to avoid node-wide out-of-memory events, and be cautious with CPU limits on latency-sensitive services because throttling can add latency.
- **Autoscaling** applies mainly to cloud-side workloads. Edge capacity is fixed, so size for peak plus headroom. The Horizontal Pod Autoscaler computes

$$\text{desired} = \left\lceil \text{current} \times \frac{\text{current metric}}{\text{target metric}} \right\rceil$$

For example, 4 replicas at 90% CPU against a 60% target yields $\lceil 4 \times 1.5 \rceil = 6$ replicas. Event-driven autoscaling (for example KEDA, scaling on queue depth) suits bursty ingestion.

- **Footprint.** Lightweight Kubernetes distributions reduce control-plane overhead, but still budget CPU, memory and disk for the system components, the observability agents and the container runtime on small nodes.
- **Data movement cost.** Filter and aggregate before sending upstream, compress payloads and batch messages. Watch cloud egress and message-metering charges, which vary by provider and tier.
- **Image distribution.** Use a pull-through cache or registry mirror at each site so that updates cross the WAN once per site and not once per node, and use layer reuse to keep updates small.
- **FinOps.** Tag resources by site, line and application, track *cost per monitored machine per month*, use spot or preemptible capacity for tolerant training jobs and move cold data to cheaper storage classes.

### Worked Example: Packaging Line Platform

**Scenario.** A food-packaging plant runs five lines with PLCs exposing OPC UA. The goals are real-time OEE dashboards, condition monitoring of fillers, multi-site benchmarking and a continuously improving anomaly model, with production unaffected by outages.

```mermaid
flowchart LR
    PLC["PLCs and sensors"] -->|"OPC UA"| CON["Edge connector container"]
    CON -->|"MQTT QoS 1 over TLS"| BRK["Site MQTT broker (UNS)"]
    BRK --> SP["Stream processor: OEE, alarms"]
    BRK --> TS["Site time-series store"]
    SP --> BRK
    BRK -->|"bridge, store-and-forward"| CB["Cloud ingest"]
    CB --> LH["Lakehouse"]
    LH --> ML["Model training and registry"]
    ML -->|"signed model image"| REG["Site registry mirror"]
    REG --> INF["Edge inference container"]
    INF --> BRK
    GIT["Git repository: desired state"] -.->|"GitOps pull"| K8S["Site Kubernetes cluster"]
    K8S -.-> CON
    K8S -.-> SP
    K8S -.-> INF
```

**Component and technology choices**

| Function | Choice (example) | Rationale |
| --- | --- | --- |
| Orchestration | 3-node lightweight Kubernetes cluster at the site | Tolerates one node failure and standard tooling |
| Southbound connectivity | OPC UA subscription connector container per line group | Narrow permissions and isolated failure domain |
| Messaging | MQTT broker cluster with persistence, UNS topic hierarchy | Decoupling, standard tooling, edge-friendly |
| Stream processing | Stateful stream processor (OEE, alarm rationalization) | Event-time windows, late data handling |
| Local storage | Time-series database with 30-day retention | Local dashboards and autonomy |
| Cloud pipeline | Bridge with store-and-forward, lakehouse in Parquet/Delta/Iceberg format | Cost-effective analytics at scale |
| ML | Train in the cloud, ONNX model packaged as signed OCI artifact, shadow mode then canary per line | Safe model rollout |
| Delivery | Git repository with ring overlays and a GitOps agent per site | Fleet consistency and auditable changes |
| Observability | OTel Collector with persistent queue, metrics, logs and traces | Diagnosable during and after outages |
| Security | mTLS, per-topic ACLs, default-deny network policies, signed images, outbound-only WAN | IEC 62443-aligned zoning |

**Example service-level objectives (illustrative)**

| SLI | Target |
| --- | --- |
| Edge connector to site dashboard p99 latency | below 2 s |
| Message gap rate at the site broker | below 0.01% |
| Site operation during a 24 h WAN outage | 100% of local functions, with buffered data replayed afterwards |
| Telemetry freshness per line | below 60 s staleness, 99.9% of time |
| Rollout failure auto-rollback | within 10 minutes of a failed health check |

**Failure walkthrough.** If the WAN link fails, the bridge buffers outbound data on disk and local dashboards, OEE and alarms continue. When the link returns, buffered messages are replayed with original source timestamps, and the cloud ingest deduplicates by source and sequence. If a node fails, Kubernetes reschedules pods onto the remaining nodes, the broker cluster retains quorum, and the connector resumes OPC UA subscriptions with a quality flag marking the gap.

### Anti-Patterns and Pitfalls

1. **Lift-and-shift of IT stacks** onto the plant floor without considering footprint, determinism or OT constraints.
2. **Putting the cloud in the control loop**, or letting a cloud outage stop production.
3. **Chatty microservices over the WAN**, causing latency and fragile dependencies.
4. **Over-engineering small sites** with full service meshes and distributed storage on tiny nodes.
5. **Mutable "snowflake" edge nodes** configured by hand, which makes fleets undiagnosable.
6. **Using `latest` tags and unsigned images**, which makes rollbacks and audits unreliable.
7. **Ignoring time synchronization**, which corrupts event ordering and analytics.
8. **Missing resource limits and probes**, leading to noisy neighbors and silent failures.
9. **Unbounded metric cardinality and log volume**, which inflate cost and degrade monitoring.
10. **Topic and schema sprawl** with no ownership or governance, producing a "data swamp".
11. **Certificate expiry surprises** caused by missing rotation and alerting.
12. **Treating OT patching like IT patching**, or the reverse, ignoring plant change-control processes.
13. **No offline plan**: no store-and-forward, no local fallback logic and no documented manual recovery.
14. **Vendor lock-in through proprietary data models** and APIs, without exit paths.

### Adoption Roadmap

| Stage | Focus | Typical deliverables |
| --- | --- | --- |
| 1. Observe | Read-only data collection and dashboards | Connectors, broker, time-series store, basic observability |
| 2. Standardize | Common namespace, schemas and identity | UNS conventions, schema registry, certificate automation |
| 3. Automate delivery | GitOps, signed artifacts, ring rollouts | Fleet pipelines, policy as code, SBOMs |
| 4. Harden | Segmentation, zero trust, resilience testing | Network policies, mTLS, failover drills, backup and restore tests |
| 5. Optimize | Cloud-edge ML, closed-loop recommendations with guards | Model registry, shadow mode, setpoint guards, FinOps |
| 6. Scale | Multi-site, multi-tenant, data-space exchange | Fleet management, tenant isolation, cross-company data sharing |

### Best-Practice Checklist

1. Classify each function by deadline, safety relevance and data rate, and keep deterministic control and safety functions off the cloud-native stack.
2. Design every site for autonomy, with local buffering, local fallbacks and documented degraded modes.
3. Use open standards at integration seams (OPC UA, MQTT, OCI, OpenTelemetry) and govern namespaces and schemas.
4. Pick the *simplest* runtime that meets requirements, and justify Kubernetes, service meshes and distributed storage case by case.
5. Build multi-architecture, minimal, non-root, signed images, and deploy by digest.
6. Keep all desired state in Git, deliver via pull-based agents, and promote through rings with automated health gates and rollback.
7. Enforce zero trust: device and workload identity, mTLS, default-deny networking, secret management and least-privilege RBAC aligned with IEC 62443 zones.
8. Instrument everything with OpenTelemetry, define industrial SLIs and SLOs, and make collectors tolerant of disconnection.
9. Make consumers idempotent, carry source timestamps, sequence numbers and quality codes, and synchronize clocks.
10. Validate changes using simulators, replay and digital twins, and generate the evidence that regulated environments require.
11. Guard any automated write path with local validation (limits, rate, staleness) and keep the PLC authoritative.
12. Track cost and resilience continuously (data movement, edge operations effort, recovery time) and revisit architecture decisions as workloads and prices change.

**Conclusion**

Cloud-native design brings proven engineering practices (containers, declarative delivery, observability, automation and zero-trust security) to industrial software, but only pays off when adapted to OT realities: deterministic control stays local, safety functions remain independent, sites operate autonomously, and changes follow controlled, auditable processes. The most effective architectures separate the control plane from a cloud-native data and analytics plane, apply the principles uniformly across edge, fog and cloud, standardize on open interfaces, and adopt capabilities incrementally, starting with observation and moving toward optimization.

**Related Topics**

- Kubernetes at the edge: K3s, KubeEdge and OpenYurt operations
- Virtualized PLCs and software-defined automation (IEC 61499, container-based control)
- Unified Namespace governance and Sparkplug implementation
- OPC UA information modeling and companion specifications
- Asset Administration Shell and semantic interoperability
- Time-Sensitive Networking and deterministic networking for containers
- Service mesh trade-offs on resource-constrained nodes
- SPIFFE/SPIRE workload identity and device attestation
- Software supply-chain security (SLSA, Sigstore, SBOM management)
- Policy as code (Kyverno, OPA) for industrial clusters
- Event sourcing, CQRS and stream processing for manufacturing data
- FinOps and data-lifecycle management for industrial telemetry
- IEC 62443 secure development lifecycle and system security requirements
- MLOps for edge fleets and shadow-mode validation