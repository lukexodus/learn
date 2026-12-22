## Edge Computing Architectures and Use Cases


### Overview

**Edge computing** places compute, storage, networking, and analytics close to where data is produced or where actions must occur (machines, production lines, vehicles, buildings, substations, cell sites). It complements centralized cloud computing and does not replace it.

Three tiers are used as a shared vocabulary:

- **Edge**: compute at or near the data source. In this reference it means any tier between the device and the central cloud, from a gateway on a machine to a plant server room.
- **Fog computing**: a hierarchical continuum with intermediate nodes between edge and cloud. The OpenFog Reference Architecture was adopted as IEEE 1934. In practice "fog" and "site edge" overlap heavily.
- **Cloud**: centralized, elastic data center resources with global reach.

In Cyber-Physical Systems (CPS), software continuously senses a physical process, computes, and actuates. The edge hosts the part of that sense-compute-actuate loop that cannot tolerate wide-area latency, and it keeps working when the wide-area link fails. It also reduces and contextualizes data before it moves to the cloud.

#### Drivers

| Driver | Explanation | Industrial example |
| --- | --- | --- |
| **Latency** | Round trips to a distant cloud add tens of milliseconds and jitter | Rejecting a defective part before it passes a diverter |
| **Bandwidth and cost** | Raw high-rate data (vision, vibration, video) is expensive or impossible to ship upstream | A camera producing over 1 Gbit/s of raw frames |
| **Autonomy and resilience** | Production must continue when the WAN or cloud is down | Remote pump station with intermittent satellite link |
| **Data sovereignty and privacy** | Regulation or IP policy may keep raw data on site | Process recipes, personal data from workers or patients |
| **Determinism** | Local networks and schedulers give more predictable timing than the internet | Coordinated robot cells |
| **Scalability of integration** | Normalize protocols and data models once per site | Heterogeneous PLC fleet exposed as one data model |
| **Safety and compliance** | Some functions must stay inside certified or audited boundaries | Safety interlocks remain on safety controllers |

**Key Points**

- Edge is a **placement strategy** for workloads along a continuum, not a single technology.
- Hard real-time control and functional safety remain on controllers (PLCs, drives, safety PLCs). The edge handles supervisory, soft real-time, analytic, and integration workloads.
- A sound edge architecture treats **autonomy, security, lifecycle management, and observability** as first-class concerns, because there may be hundreds or thousands of unattended nodes.
- Product names, lifecycles, and feature sets change often. Verify vendor details against current documentation before committing.

---

### Fundamental Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Edge node** | A computing device or server that runs workloads near the data source |
| **Device edge (far edge)** | Compute on or within the machine or sensor (microcontrollers, smart sensors, PLCs with extra compute) |
| **Site edge (near edge)** | Gateways and industrial PCs at a line, cell, or building |
| **On-premises data center edge (fog)** | Servers or small clusters in a plant server room |
| **Network (provider) edge** | Compute hosted by telecom or service providers at access, aggregation, or metro locations |
| **MEC (Multi-access Edge Computing)** | ETSI-defined architecture for hosting applications at the network edge, originally "Mobile Edge Computing" and renamed to cover non-cellular access |
| **Cloudlet** | A small, trusted, resource-rich cluster close to users, a precursor concept to edge nodes |
| **Mist computing / TinyML** | Machine learning and processing on extremely constrained microcontrollers |
| **Southbound / northbound** | Interfaces toward devices (southbound) and toward upstream systems (northbound) |
| **Store-and-forward** | Buffering data locally during outages and transmitting later |
| **Computation offloading** | Moving a task from one tier to another to meet latency, energy, or capacity goals |
| **Edge-native** | Software designed for intermittent connectivity, limited resources, and remote lifecycle management |

#### The Edge-to-Cloud Continuum

(svg_diagram) below summarizes the tiers. Latency figures are indicative and depend on network, hardware, and workload.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img" font-family="Arial, sans-serif" font-size="11">
<title>Edge-to-Cloud Continuum (svg_diagram)</title>
<rect width="800" height="370" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Edge-to-Cloud Continuum (svg_diagram)</text>
<rect x="26" y="50" width="140" height="170" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="96" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Device Edge</text>
<text x="96" y="96" text-anchor="middle" fill="#0f172a">On the machine</text>
<text x="96" y="114" text-anchor="middle" fill="#0f172a">MCU, PLC, smart sensor</text>
<text x="96" y="132" text-anchor="middle" fill="#0f172a">Control loops, TinyML,</text>
<text x="96" y="148" text-anchor="middle" fill="#0f172a">signal conditioning</text>
<text x="96" y="178" text-anchor="middle" font-size="10" fill="#334155">Latency to machine</text>
<text x="96" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">under 1 ms to few ms</text>
<rect x="178" y="50" width="140" height="170" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="248" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Site Edge</text>
<text x="248" y="96" text-anchor="middle" fill="#0f172a">At the line or cell</text>
<text x="248" y="114" text-anchor="middle" fill="#0f172a">Gateway, industrial PC</text>
<text x="248" y="132" text-anchor="middle" fill="#0f172a">Protocol conversion,</text>
<text x="248" y="148" text-anchor="middle" fill="#0f172a">local inference</text>
<text x="248" y="178" text-anchor="middle" font-size="10" fill="#334155">Latency to machine</text>
<text x="248" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">1 to 10 ms</text>
<rect x="330" y="50" width="140" height="170" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="400" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Fog / On-Prem</text>
<text x="400" y="96" text-anchor="middle" fill="#0f172a">Plant server room</text>
<text x="400" y="114" text-anchor="middle" fill="#0f172a">Rack servers, K8s</text>
<text x="400" y="132" text-anchor="middle" fill="#0f172a">Historian, MES services,</text>
<text x="400" y="148" text-anchor="middle" fill="#0f172a">plant analytics</text>
<text x="400" y="178" text-anchor="middle" font-size="10" fill="#334155">Latency to machine</text>
<text x="400" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">5 to 20 ms</text>
<rect x="482" y="50" width="140" height="170" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="552" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Network Edge</text>
<text x="552" y="96" text-anchor="middle" fill="#0f172a">Telecom or metro POP</text>
<text x="552" y="114" text-anchor="middle" fill="#0f172a">5G MEC hosts</text>
<text x="552" y="132" text-anchor="middle" fill="#0f172a">Multi-site and mobile</text>
<text x="552" y="148" text-anchor="middle" fill="#0f172a">workloads</text>
<text x="552" y="178" text-anchor="middle" font-size="10" fill="#334155">Latency to machine</text>
<text x="552" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">10 to 30 ms</text>
<rect x="634" y="50" width="140" height="170" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="704" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#0f172a">Cloud</text>
<text x="704" y="96" text-anchor="middle" fill="#0f172a">Regional or hyperscale</text>
<text x="704" y="114" text-anchor="middle" fill="#0f172a">Elastic IaaS and PaaS</text>
<text x="704" y="132" text-anchor="middle" fill="#0f172a">Model training,</text>
<text x="704" y="148" text-anchor="middle" fill="#0f172a">fleet analytics</text>
<text x="704" y="178" text-anchor="middle" font-size="10" fill="#334155">Latency to machine</text>
<text x="704" y="196" text-anchor="middle" font-weight="bold" fill="#0f172a">30 to 150+ ms</text>
<line x1="26" y1="245" x2="774" y2="245" stroke="#334155" stroke-width="2" />
<polygon points="774,245 764,240 764,250" fill="#334155" />
<text x="26" y="270" fill="#0f172a">Closer to the machine: lowest latency, highest autonomy, least compute per node</text>
<text x="774" y="290" text-anchor="end" fill="#0f172a">Farther away: elastic compute, central management, higher and more variable latency</text>
<text x="400" y="340" text-anchor="middle" font-size="10" fill="#334155">Latency ranges are indicative only and vary by network, hardware, and workload.</text>
</svg>

---

### Edge Node Hardware

| Node class | Typical resources | Typical roles | Considerations |
| --- | --- | --- | --- |
| **Microcontroller** | Kilobytes to a few MB of RAM, milliwatts to watts | Sensor preprocessing, TinyML, protocol endpoints | No general-purpose OS, firmware update discipline |
| **Smart sensor / drive / PLC with app runtime** | Vendor-defined | Local analytics close to the signal | Vendor-controlled runtime and lifecycle |
| **Embedded gateway (ARM or low-power x86)** | 1 to 8 cores, 1 to 16 GB RAM | Protocol conversion, filtering, buffering, light inference | Fanless designs, wide temperature range, DIN-rail mounting |
| **Industrial PC / edge server** | 4 to 64 cores, tens to hundreds of GB RAM, optional GPU | Container platform, vision inference, local historian | ECC memory, redundant power, TPM, remote management (out-of-band) |
| **AI accelerator module** | GPU, NPU, VPU, TPU-class devices | Inference at tens to hundreds of frames per second | Thermal limits, driver and runtime lifecycle |
| **FPGA / SoC** | Programmable logic plus CPU cores | Deterministic signal processing, protocol offload | Specialized skills, toolchain complexity |
| **Micro data center** | Several servers in a ruggedized enclosure | Site-level fog tier | Cooling, power, physical security |

Selection criteria include environmental rating (temperature, vibration, ingress protection), lifecycle availability of the hardware (industrial products are often supported for 7 to 10+ years, so verify per vendor), real-time features (TSN-capable NICs, hardware timestamping), security features (TPM 2.0, secure boot), and out-of-band remote management.

---

### Reference Architectures and Standards

#### Functional Layers

| Layer | Responsibilities | Typical building blocks |
| --- | --- | --- |
| **Connectivity and acquisition** | Read from and write to devices | OPC UA clients, Modbus, fieldbus drivers, MQTT, GPIO |
| **Data processing** | Filter, normalize, aggregate, detect events | Stream processors, rules engines, complex event processing (CEP) |
| **Local storage** | Buffer and retain recent data | Time-series store, embedded database, durable outbox |
| **Application runtime** | Execute logic | Containers, VMs, WebAssembly modules, soft PLC runtimes |
| **Analytics and AI** | Inference and local learning | ONNX Runtime, TensorRT, OpenVINO, TensorFlow Lite (also branded LiteRT) |
| **Orchestration and lifecycle** | Deploy, update, monitor, roll back | Kubernetes distributions, device management agents, OTA systems |
| **Security** | Identity, attestation, policy, encryption | TPM, PKI, secrets management, firewalls |
| **Northbound integration** | Publish upward and receive commands | MQTT, AMQP, HTTPS, gRPC |
| **Observability** | Logs, metrics, traces | OpenTelemetry, Prometheus, Fluent Bit |

#### Edge Node Internal Architecture

```mermaid
flowchart TB
    subgraph HW["Hardware and firmware"]
        TPM["TPM 2.0 and secure boot"]
        NIC["TSN-capable NICs and fieldbus interfaces"]
        ACC["GPU, NPU, or FPGA accelerator"]
    end
    OS["Host OS: hardened Linux, optional PREEMPT_RT"]
    CR["Container runtime or hypervisor"]
    AG["Management agent: orchestrator, OTA, attestation"]
    subgraph DP["Data plane"]
        CON["Connectors: OPC UA, Modbus, MQTT"]
        BUS["Local broker or message bus"]
        SP["Stream processing and rules"]
        TS["Time-series store and durable outbox"]
    end
    subgraph APPS["Applications"]
        ML["Inference service"]
        VPLC["Supervisory or soft control logic"]
        HMI["Local HMI and dashboards"]
    end
    HW --> OS
    OS --> CR
    CR --> DP
    CR --> APPS
    AG --> CR
    CON --> BUS
    BUS --> SP
    SP --> TS
    BUS --> ML
    BUS --> VPLC
    TS --> HMI
    TS -->|"store-and-forward"| UP["Uplink: mutual TLS to cloud"]
```

#### Standards and Reference Models

| Reference | Scope | Relevance to edge design |
| --- | --- | --- |
| **Purdue Model / ISA-95** | Functional hierarchy from field devices (Level 0) to enterprise (Levels 4 and 5) | Placement of edge nodes in zones, industrial DMZ design |
| **RAMI 4.0** (Reference Architecture Model Industrie 4.0) | Three-axis model: layers, life cycle and value stream, hierarchy levels | Mapping assets and their digital representations |
| **IIRA** (Industrial Internet Reference Architecture, Industry IoT Consortium) | Viewpoints: business, usage, functional, implementation | Architecture documentation and stakeholder concerns |
| **ISO/IEC 30141** | IoT reference architecture | Generic IoT domains and capabilities |
| **IEEE 1934 (OpenFog)** | Fog computing pillars: security, scalability, openness, autonomy, RAS (reliability, availability, serviceability), agility, hierarchy, programmability | Hierarchical edge and fog design principles |
| **ETSI MEC** | Hosting applications at the network edge with standardized APIs | Private 5G and telecom-hosted edge |
| **IEC 62443** | Industrial automation and control systems security: zones, conduits, security levels | Segmentation and secure product development |
| **LF Edge taxonomy** | Edge tiers from constrained device edge to cloud (naming varies by publication) | Common language for open-source edge projects |

#### ETSI MEC Overview

| Element | Role |
| --- | --- |
| **MEC host** | Virtualization infrastructure plus the MEC platform where applications run |
| **MEC platform** | Provides services to apps: traffic rules, DNS handling, service registry |
| **MEC orchestrator** | Overall view of hosts, resources, and app lifecycle |
| **MEC platform manager** | Manages platform and application lifecycle on a host |
| **User plane function (UPF) with local breakout** | Steers selected traffic from the 5G core to local MEC apps without hairpinning to a central data center |
| **MEC service APIs** | Standardized APIs for application enablement, radio network information, and location (ETSI GS MEC 011, 012, and 013, verify current specification versions) |

For private 5G campus networks, the UPF is placed on site and local breakout delivers device traffic directly to edge applications, which keeps data local and reduces latency.

---

### Architectural Patterns

| Pattern | Description | When to use | Trade-offs |
| --- | --- | --- | --- |
| **Gateway / aggregation** | One node bridges many devices and protocols to a common northbound interface | Heterogeneous machines, brownfield plants | Single point of failure unless made redundant |
| **Protocol translation** | Convert fieldbus or serial protocols to OPC UA or MQTT with a unified data model | Legacy equipment | Semantic mapping effort |
| **Filter-and-forward / data reduction** | Deadband, downsampling, feature extraction, event detection at the edge | High-rate sensors | Information loss if poorly tuned |
| **Store-and-forward (offline-first)** | Durable local buffer, ordered replay on reconnect | Intermittent connectivity | Buffer sizing, duplicate handling |
| **Local closed-loop analytics** | Inference or rules at the edge trigger local actions | Latency-bound decisions | Model lifecycle at scale |
| **Train in cloud, infer at edge** | Heavy training centrally, compact model deployed to nodes | Most industrial ML | Drift monitoring, rollout safety |
| **Split inference** | Part of a neural network runs at the edge, the rest upstream | Limited edge compute, privacy-sensitive features | Extra network dependency |
| **Federated learning** | Nodes train locally and share only model updates | Data cannot leave sites | Heterogeneous data, communication cost |
| **Hierarchical edge** | Device, site, regional tiers with progressively broader scope | Multi-site enterprises | Coordination and consistency |
| **Collaborative / peer edge** | Nearby nodes share state or compute | Mobile robots, vehicle platoons | Discovery, trust, partition handling |
| **Edge cache / data proxy** | Cache reference data, models, recipes locally | Bandwidth-limited sites | Cache invalidation |
| **Edge digital twin / shadow** | Local replica of device state synchronized upstream | Disconnected operation, fast local queries | Conflict resolution |
| **Virtualized / software-defined control** | Soft controllers on edge servers | Flexible automation | Determinism depends on real-time tuning, requires measurement |
| **Unified Namespace** | A hierarchical, shared topic space holding current state of the enterprise, commonly built on MQTT | Decoupling producers and consumers | Governance of naming and payloads |
| **Active/standby edge pair** | Redundant nodes with automatic failover | Availability-critical sites | Split-brain risk without quorum or fencing |
| **Sidecar / service mesh** | Per-service proxies for identity, retry, and telemetry | Container platforms with many services | Resource overhead on small nodes |

---

### Data and Processing Architecture

#### Typical Edge Data Pipeline

1. **Acquire**: poll or subscribe to device data (OPC UA subscriptions, Modbus polling, MQTT subscriptions).
2. **Normalize**: map to a common schema and units, add timestamps and quality codes.
3. **Reduce and enrich**: deadband filtering, resampling, windowed aggregation, feature extraction, contextualization with asset metadata.
4. **Detect and act**: rules, CEP patterns, or ML inference raise events or write setpoints back through approved interfaces.
5. **Persist locally**: short-term time-series store and a durable outbox.
6. **Publish upstream**: QoS-aware transport with backoff, batching, and compression.

#### Quantitative Models

**Raw data rate and reduction.** For $N$ sources sampling at $f_s$ with $b$ bits per sample:

$$R_{raw} = N \cdot f_s \cdot b \qquad \rho = \frac{R_{raw}}{R_{out}}$$

where $\rho$ is the reduction factor achieved by the edge.

**Store-and-forward buffer sizing.** For an output rate $R$ and a design outage duration $T_{out}$:

$$B = R \cdot T_{out} \cdot k$$

where $k$ is a safety factor for protocol overhead, indexing, and retention. For $R = 2$ Mbit/s and $T_{out} = 4$ h, the raw backlog is $2 \times 10^{6} \times 14{,}400 / 8 = 3.6$ GB, so with $k = 2$ the buffer should be about 7.2 GB.

**Edge node queueing.** Treating an edge service as an M/M/1 queue (a simplified single-server model with random arrivals and service times), arrival rate $\lambda$ and service rate $\mu$ give utilization $\rho_u = \lambda/\mu$ and mean time in system

$$W = \frac{1}{\mu - \lambda}, \qquad \lambda < \mu$$

With $\mu = 100$ requests/s, $\lambda = 80$ gives $W = 50$ ms, $\lambda = 95$ gives $W = 200$ ms, and $\lambda = 99$ gives $W = 1$ s. Latency grows sharply near saturation, so size edge nodes for headroom (commonly under 70% to 80% sustained utilization, as a rule of thumb that depends on the workload). Real workloads are rarely M/M/1, so treat this as an intuition aid and validate by load testing.

**Offloading decision.** For a task of computational size $C$ with input size $D_{in}$, output size $D_{out}$, link bandwidth $B$, round-trip time $T_{RTT}$, and processing rates $f_{local}$ and $f_{remote}$:

$$T_{local} = \frac{C}{f_{local}} \qquad T_{off} = \frac{D_{in}}{B} + T_{RTT} + \frac{C}{f_{remote}} + \frac{D_{out}}{B}$$

Offload only if $T_{off} < T_{local}$ (and energy, cost, and availability constraints allow). **Example:** with $C = 2$ GFLOP, $f_{local} = 100$ GFLOP/s, $f_{remote} = 2000$ GFLOP/s, $D_{in} = 0.5$ MB over 100 Mbit/s, and $T_{RTT} = 30$ ms: $T_{local} = 20$ ms and $T_{off} = 40 + 30 + 1 = 71$ ms (ignoring the small output), so local execution wins.

**Example**

A vendor-neutral Python edge service that reduces a 1 kHz vibration stream to window features, applies a deadband, raises a local alarm, and uses a durable SQLite outbox so that data survives uplink outages and restarts. It uses `paho-mqtt` version 2.x. The sensor is simulated, so replace `read_window` with a real driver or an OPC UA read. Broker address and topics are placeholders.

```python
import json
import math
import random
import sqlite3
import threading
import time

import paho.mqtt.client as mqtt  # requires paho-mqtt >= 2.0

BROKER_HOST = "broker.plant.example.com"
BROKER_PORT = 8883
TOPIC = "acme/muc/packaging/line1/pump12/telemetry/vibration-features"
ALARM_TOPIC = "acme/muc/packaging/line1/pump12/alarm/vibration"
DB_PATH = "outbox.db"
SAMPLE_HZ = 1000
WINDOW_S = 1
RMS_ALARM_G = 1.5

connected = threading.Event()


class Outbox:
    """Durable FIFO buffer so data survives uplink outages and restarts."""

    def __init__(self, path):
        self.db = sqlite3.connect(path)
        self.db.execute(
            "CREATE TABLE IF NOT EXISTS outbox ("
            "id INTEGER PRIMARY KEY AUTOINCREMENT, topic TEXT, payload TEXT)"
        )
        self.db.commit()

    def put(self, topic, payload):
        self.db.execute(
            "INSERT INTO outbox(topic, payload) VALUES (?, ?)", (topic, payload)
        )
        self.db.commit()

    def peek(self, limit=200):
        cur = self.db.execute(
            "SELECT id, topic, payload FROM outbox ORDER BY id LIMIT ?", (limit,)
        )
        return cur.fetchall()

    def delete(self, ids):
        self.db.executemany("DELETE FROM outbox WHERE id = ?", [(i,) for i in ids])
        self.db.commit()

    def size(self):
        return self.db.execute("SELECT COUNT(*) FROM outbox").fetchone()[0]


class Deadband:
    """Send when the value moves by more than pct, or after max_silence_s."""

    def __init__(self, pct, max_silence_s):
        self.pct = pct
        self.max_silence_s = max_silence_s
        self.last_value = None
        self.last_sent = 0.0

    def should_send(self, value, now):
        if (
            self.last_value is None
            or now - self.last_sent >= self.max_silence_s
            or abs(value - self.last_value) > self.pct * abs(self.last_value)
        ):
            self.last_value, self.last_sent = value, now
            return True
        return False


def read_window(t0):
    """Simulated accelerometer window in g, with slow degradation after t = 20 s."""
    gain = 1.0 + max(0.0, (t0 - 20) / 10)
    return [
        0.8 * gain * math.sin(2 * math.pi * 50 * (t0 + i / SAMPLE_HZ))
        + random.gauss(0, 0.05)
        for i in range(SAMPLE_HZ * WINDOW_S)
    ]


def features(window):
    n = len(window)
    mean = sum(window) / n
    rms = math.sqrt(sum(x * x for x in window) / n)
    peak = max(abs(x) for x in window)
    crest = peak / rms if rms else 0.0
    return {
        "mean_g": round(mean, 4),
        "rms_g": round(rms, 4),
        "peak_g": round(peak, 4),
        "crest": round(crest, 3),
    }


def on_connect(client, userdata, flags, reason_code, properties):
    if not reason_code.is_failure:
        connected.set()


def on_disconnect(client, userdata, disconnect_flags, reason_code, properties):
    connected.clear()


def flush(client, outbox):
    """Publish buffered messages in order. Delete only after broker acknowledgment."""
    if not connected.is_set():
        return
    sent = []
    for rid, topic, payload in outbox.peek():
        info = client.publish(topic, payload, qos=1)
        try:
            info.wait_for_publish(timeout=5)
        except (ValueError, RuntimeError):
            break
        if not info.is_published():
            break
        sent.append(rid)
    outbox.delete(sent)


def main():
    outbox = Outbox(DB_PATH)
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="edge-gw-cell3")
    client.tls_set()  # system CA store, add client certificates for mutual TLS
    client.on_connect = on_connect
    client.on_disconnect = on_disconnect
    client.reconnect_delay_set(min_delay=1, max_delay=30)
    client.connect_async(BROKER_HOST, BROKER_PORT, keepalive=30)
    client.loop_start()

    gate = Deadband(pct=0.02, max_silence_s=10)
    raw_bytes = queued_bytes = 0
    t = 0.0
    n = 0
    try:
        while True:
            window = read_window(t)
            raw_bytes += len(window) * 2  # 16-bit samples
            feat = features(window)
            now = time.time()
            body = json.dumps({"ts": now, **feat})
            if feat["rms_g"] > RMS_ALARM_G:
                alarm = json.dumps(
                    {"ts": now, "rms_g": feat["rms_g"], "limit_g": RMS_ALARM_G}
                )
                outbox.put(ALARM_TOPIC, alarm)
                queued_bytes += len(alarm)
                print(f"ALARM rms={feat['rms_g']} g exceeds {RMS_ALARM_G} g")
            elif gate.should_send(feat["rms_g"], now):
                outbox.put(TOPIC, body)
                queued_bytes += len(body)
            flush(client, outbox)
            n += 1
            if n % 10 == 0:
                print(
                    f"t={t:4.0f}s raw={raw_bytes} B queued={queued_bytes} B "
                    f"reduction={raw_bytes / max(queued_bytes, 1):.0f}x "
                    f"backlog={outbox.size()}"
                )
            t += WINDOW_S
            time.sleep(WINDOW_S)
    except KeyboardInterrupt:
        pass
    finally:
        client.loop_stop()
        client.disconnect()


if __name__ == "__main__":
    main()
```

**Output**

Illustrative console output with the uplink offline for the first 20 seconds (values are approximate and vary with random noise and payload size):

```plaintext
t=   9s raw=20000 B queued=96 B reduction=208x backlog=1
t=  19s raw=40000 B queued=192 B reduction=208x backlog=2
t=  29s raw=60000 B queued=1152 B reduction=52x backlog=10
ALARM rms=1.5124 g exceeds 1.5 g
t=  39s raw=80000 B queued=2100 B reduction=38x backlog=0
```

The backlog drains once the broker connection is up. Messages can be delivered more than once with QoS 1 retries, so consumers should handle duplicates (for example, by deduplicating on a message ID or timestamp). Reduction drops when the signal changes quickly, because the deadband correctly forwards more data.

---

### Edge AI and Analytics

#### Deployment Targets

| Target | Typical hardware | Typical models | Notes |
| --- | --- | --- | --- |
| **TinyML on MCU** | Cortex-M class microcontrollers | Keyword spotting, simple anomaly detection, small classifiers | Kilobytes of memory, fixed-point arithmetic |
| **Embedded accelerators** | NPU or VPU modules, small GPUs | CNN-based vision, audio, time-series models | Power- and thermal-limited |
| **Industrial PC with GPU** | x86 plus discrete GPU | Multi-camera inspection, large vision models | Highest throughput at the site |
| **Network-edge GPU (MEC)** | Provider-hosted accelerators | Shared services for many sites or mobile clients | Network dependency |

#### Model Optimization

| Technique | Effect | Caveat |
| --- | --- | --- |
| **Quantization** (FP32 to INT8 or lower) | About 4x smaller than FP32 for INT8, faster on integer hardware | Possible accuracy loss, needs calibration data |
| **Pruning** | Removes low-importance weights or channels | Speedup depends on hardware support for sparsity |
| **Knowledge distillation** | Small student model learns from a large teacher | Requires training effort |
| **Operator fusion / graph compilation** | Reduces memory traffic and kernel launches | Tied to a runtime and target |
| **Batching and pipelining** | Higher throughput | Higher latency per item |

Model memory is approximately parameters times bytes per parameter. A 25-million-parameter model needs about 100 MB in FP32 and about 25 MB in INT8, before activations and runtime overhead. Common runtimes include ONNX Runtime, TensorRT, OpenVINO, and TensorFlow Lite (also branded LiteRT).

**Federated learning** keeps raw data at the site and aggregates model updates. In the widely used FedAvg scheme, the server forms the new global weights as a data-weighted average of the $K$ local models:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n} \, w_{t+1}^{k}, \qquad n = \sum_{k} n_k$$

where $n_k$ is the number of local samples at node $k$. Non-identical data distributions across sites, communication cost, and update poisoning are practical concerns.

#### Edge AI Lifecycle

```mermaid
flowchart LR
    A["Collect labeled data from edge and plant"] --> B["Train and validate in cloud or HPC"]
    B --> C["Optimize: quantize, prune, compile for target"]
    C --> D["Package and sign model artifact"]
    D --> E["Canary deploy to a few edge nodes"]
    E --> F["Monitor latency, accuracy proxies, and drift"]
    F -->|"drift or new product variant"| A
    F -->|"healthy"| G["Roll out to fleet in stages"]
    G --> F
```

Accuracy cannot always be measured directly in production because labels are scarce. Teams therefore monitor proxies such as input distribution statistics, prediction confidence, and operator override rates.

---

### Orchestration, Deployment, and Lifecycle Management

#### Platform Options

| Approach | Examples | Strengths | Limitations |
| --- | --- | --- | --- |
| **Lightweight Kubernetes** | K3s, MicroK8s, k0s, MicroShift | Standard APIs, large ecosystem, GitOps friendly | Needs reliable local networking, more operational knowledge, resource overhead on very small nodes |
| **Kubernetes extended to the edge** | KubeEdge (CNCF graduated project since October 2024), OpenYurt | Cloud-managed control plane with edge autonomy and device management features | More components to run, and node-to-cloud connectivity assumptions vary by project |
| **Edge-specific OS and orchestration** | LF Edge EVE-OS, Eclipse ioFog, Open Horizon | Designed for remote, unattended hardware, VM and container support | Smaller communities than Kubernetes |
| **Cloud-vendor edge runtimes** | AWS IoT Greengrass v2, Azure IoT Edge, Azure IoT Operations | Tight integration with the vendor's cloud services | Cloud-specific APIs, lifecycle tied to vendor roadmap |
| **Industrial vendor platforms** | Siemens Industrial Edge and similar offerings from automation vendors | Integration with PLCs, engineering tools, vendor support | Vendor ecosystem lock-in |
| **Edge application frameworks** | EdgeX Foundry, Fledge, Node-RED | Pluggable connectors and processing pipelines | Not a fleet management solution on their own |

Lifecycle note: Azure IoT Edge 1.6 LTS is the current supported release, and 1.5 LTS support ends on November 10, 2026, so deployments on 1.5 should plan to upgrade. Always check the current lifecycle pages of any product you adopt.

#### GitOps Fleet Management

In GitOps, the desired state of every site lives in a Git repository, and an agent on each cluster continuously reconciles the actual state toward it. The result is auditable, reviewable changes and a simple rollback (revert the commit).

**Example**

A Flux configuration that deploys one site's manifests from a central repository. API versions reflect Flux v2 GA and may vary by release.

```yaml
apiVersion: source.toolkit.fluxcd.io/v1
kind: GitRepository
metadata:
  name: plant-edge-config
  namespace: flux-system
spec:
  interval: 1m
  url: https://git.example.com/plant/edge-config
  ref:
    branch: main
---
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: site-muc-line1
  namespace: flux-system
spec:
  interval: 5m
  path: ./sites/muc/line1
  prune: true
  wait: true
  timeout: 5m
  sourceRef:
    kind: GitRepository
    name: plant-edge-config
```

Basic cluster bootstrap commands for two common lightweight options (flags and versions vary, so check the current documentation):

```plaintext
# K3s: server node, then agent node joining it
curl -sfL https://get.k3s.io | sh -
curl -sfL https://get.k3s.io | K3S_URL=https://server.plant.local:6443 K3S_TOKEN=<token> sh -

# KubeEdge: cloud side, then edge side
keadm init --advertise-address=<cloud-ip>
keadm join --cloudcore-ipport=<cloud-ip>:10000 --token=<token>
```

#### Over-the-Air Updates and Staged Rollouts

| Mechanism | Purpose |
| --- | --- |
| **A/B (dual-slot) root file system** | Write the new image to the inactive slot, boot it, and revert to the old slot if health checks fail (Mender, RAUC, SWUpdate) |
| **Signed artifacts** | Verify authenticity and integrity before install (TUF, Uptane, Sigstore/cosign for container images) |
| **Rings and canaries** | Test on lab nodes, then a pilot line, then a growing percentage of the fleet |
| **Maintenance windows** | Apply disruptive changes only when the process allows it |
| **Delta updates** | Reduce bandwidth over constrained links |
| **Health gates** | Automated checks decide whether a rollout continues |

```mermaid
sequenceDiagram
    participant CI as CI pipeline
    participant REG as Registry and update service
    participant R0 as Ring 0 lab nodes
    participant R1 as Ring 1 pilot line
    participant FL as Fleet of sites
    CI->>REG: Build, sign, and publish release 1.8.0 with SBOM
    REG->>R0: Deliver update (verify signature, write to B slot)
    R0-->>REG: Health OK after soak period
    REG->>R1: Deliver within maintenance window
    R1-->>REG: Health metrics within thresholds
    REG->>FL: Staged rollout at 10 percent, then 50, then 100
    FL-->>REG: Telemetry and status, failed nodes roll back to previous slot
```

#### Device Onboarding and Identity

- **Zero-touch provisioning**: a new node authenticates itself and receives configuration without manual setup. FIDO Device Onboard (FDO) is a standard for this.
- **Hardware root of trust**: TPM 2.0 holds keys, and remote attestation lets the fleet service verify what software booted.
- **Certificate lifecycle**: automate issuance and rotation so that short-lived credentials are practical.
- **Inventory**: maintain a source of truth for node location, hardware, software versions, and owner.

---

### Connectivity and Networking

#### Southbound (Toward Machines)

| Technology | Role | Determinism | Notes |
| --- | --- | --- | --- |
| **Industrial Ethernet** (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP) | Control and I/O | Varies from soft to hard real-time | Edge nodes usually act as clients or monitors, not as cyclic masters |
| **OPC UA** | Vendor-neutral information model and services | Not deterministic on its own | Used for browsing, subscriptions, and structured data |
| **OPC UA over TSN / OPC UA FX** | Controller-to-controller and field-level exchange | Depends on TSN configuration | [Unverified: maturity and vendor support vary] |
| **Time-Sensitive Networking (TSN)** | IEEE 802.1 standards for deterministic Ethernet (time sync, scheduled traffic, frame preemption, redundancy) | Bounded latency when configured end to end | Needs TSN-capable switches and NICs |
| **Wi-Fi 6/6E/7** | Mobile and flexible assets | Best effort with scheduling features | Interference-sensitive |
| **Private 5G** | Mobile robots, wide-area campuses | 3GPP defines URLLC targets, but deployed latency varies | Local UPF with edge hosting |
| **LoRaWAN, BLE, Zigbee** | Low-power sensors | Not real-time | Gateway terminates the radio protocol |

#### Northbound (Toward Cloud and Enterprise)

| Technology | Role | Notes |
| --- | --- | --- |
| **MQTT / Sparkplug** | Publish/subscribe telemetry and state | Outbound-only connections suit firewalled plants |
| **AMQP, HTTPS, gRPC** | Reliable messaging and service APIs | HTTP/2 and gRPC give efficient streaming |
| **Zenoh** | Pub/sub, queries, and storage across device-to-cloud | Useful where peer and routed topologies both matter |
| **VPN, SD-WAN, ZTNA** | Secure connectivity between sites and cloud | Policy-based path selection and segmentation |
| **Satellite, cellular, LTE-M / NB-IoT** | Remote assets | High latency, metered cost, frequent outages |

Key practices: use outbound-initiated, mutually authenticated connections; compress and batch where latency permits; apply QoS and backoff with jitter on retries; and keep an explicit offline mode.

---

### Real-Time and Determinism

| Concern | Technique |
| --- | --- |
| **Kernel scheduling** | Real-time Linux (PREEMPT_RT, merged into mainline Linux starting with 6.12), real-time priorities, avoiding priority inversion |
| **CPU isolation** | Dedicated cores (`isolcpus`, `nohz_full`, IRQ affinity), cgroup CPU limits |
| **Memory** | Pre-allocated and locked memory, avoiding page faults and garbage-collection pauses in critical paths |
| **Networking** | TSN, hardware timestamping, PTP (IEEE 1588) time synchronization, avoiding shared best-effort queues |
| **Partitioning** | Real-time hypervisors or containers with resource guarantees for mixed-criticality workloads |
| **Measurement** | Latency histograms (for example with `cyclictest`) under realistic load, tracking worst case and not only the mean |

Jitter for a periodic task is $J = \max(T_i) - \min(T_i)$ across measured cycle times $T_i$. Real-time capability is a property of the whole stack (hardware, kernel, drivers, runtime, network, application), so any determinism claim for a specific platform should be verified by measurement on that platform [Unverified for any specific product].

**Control standards.** IEC 61131-3 defines PLC programming languages. IEC 61499 defines an event-driven function-block model for distributed automation (implemented in open-source tools such as Eclipse 4diac), which maps naturally onto edge nodes. Functional safety (IEC 61508, ISO 13849, IEC 62061) requires certified components and processes, and a general-purpose edge node is not safety-rated by default. Safety functions therefore stay on safety-rated controllers.

---

### Security Architecture

| Domain | Controls |
| --- | --- |
| **Platform integrity** | Secure boot, measured boot with TPM 2.0, remote attestation, full-disk encryption, locked-down firmware settings |
| **Identity** | Per-device certificates, workload identity (for example SPIFFE/SPIRE), mutual TLS between services |
| **Software supply chain** | Signed images (Sigstore/cosign), SBOMs, vulnerability scanning, private registries, reproducible builds |
| **Runtime hardening** | Non-root containers, read-only root file systems, dropped Linux capabilities, seccomp and AppArmor or SELinux profiles, resource limits |
| **Network** | IEC 62443 zones and conduits, an industrial DMZ, microsegmentation, outbound-only cloud connections, allow-listed protocols |
| **Secrets** | Hardware-backed key storage, short-lived credentials, no secrets baked into images |
| **Updates** | Signed, rollback-capable OTA with anti-rollback counters where required |
| **Monitoring** | Centralized logs, integrity monitoring, OT-aware anomaly detection, alerting on attestation failures |
| **Physical** | Tamper-evident enclosures, disabled unused ports, protected debug interfaces |

Relevant regulations and standards include IEC 62443 (system and product security, including secure development lifecycle requirements), ISO/IEC 27001, the EU NIS2 Directive for covered entities, and the EU Cyber Resilience Act for products with digital elements. Check applicability and dates for your sector and region.

**Threats and mitigations**

| Threat | Mitigation |
| --- | --- |
| Physical access to an unattended node | Disk encryption, disabled debug ports, tamper detection, remote wipe or revocation |
| Compromised edge node pivots into OT network | Segmentation, least-privilege network policy, no inbound management paths from the internet |
| Malicious or faulty update | Signing, staged rollout, health gates, automatic rollback |
| Credential theft | Short-lived certificates, hardware-backed keys, rapid revocation |
| Poisoned model or training data | Signed model artifacts, provenance tracking, validation sets, update anomaly checks in federated settings |
| Resource exhaustion by a misbehaving container | Quotas and limits, priority classes, watchdogs |
| Data exfiltration through the uplink | Egress allow-lists, payload inspection where feasible, data classification |

---

### Reliability, Resilience, and Operations

#### Connectivity Modes and Autonomy

| Mode | Description | Design implication |
| --- | --- | --- |
| **Connected** | Reliable, low-latency link | Standard cloud-managed operation |
| **Intermittently connected** | Frequent but temporary outages | Store-and-forward, local state, idempotent sync |
| **Disconnected by design** | Rare or scheduled connectivity | Local autonomy, bulk sync, manual or physical update paths |

#### High Availability

- **Active/standby pairs** need fencing or a quorum mechanism to avoid split-brain, where both nodes believe they are primary.
- **Clustered control planes** use quorum. For an etcd-based cluster of $n$ members, quorum is $\lfloor n/2 \rfloor + 1$, so 3 members tolerate 1 failure and 5 tolerate 2. K3s with embedded etcd needs at least 3 server nodes for high availability.
- **Idealized redundancy:** two independent nodes of availability $A$ give $A_{pair} = 1 - (1-A)^2$. For $A = 0.995$ that is $0.999975$. Failover time, shared power or network, and common software defects reduce this in practice.
- **Stretching one control plane across an unreliable WAN** is risky. Prefer one cluster per site with central GitOps.

#### Observability

| Signal | Edge-specific practice |
| --- | --- |
| **Metrics** | Local Prometheus in agent mode or an OpenTelemetry Collector with remote write and buffering |
| **Logs** | Fluent Bit or similar with disk buffering, rate limiting, and local retention |
| **Traces** | Sampling to protect bandwidth |
| **Health** | Watchdogs, heartbeat or liveness signals, node attestation status |
| **Telemetry budget** | Treat monitoring traffic as a share of the uplink and set limits |

#### Testing

- **Hardware-in-the-loop (HIL)** and **simulation or digital-twin testing** before field deployment.
- **Fault injection:** network partitions, high latency, packet loss, disk-full, clock jumps, power loss during update.
- **Soak tests** for memory leaks and thermal behavior.
- **Fleet canaries** representing each hardware variant.

---

### Use Cases

#### Overview

| Use case | Latency need | Edge workload | Cloud role | Key technologies |
| --- | --- | --- | --- | --- |
| **Machine vision quality inspection** | 10 to 100 ms | Frame capture, inference, reject signal | Model training, defect analytics | GPU or NPU inference, GigE Vision cameras |
| **Predictive maintenance** | Seconds to minutes | Feature extraction, anomaly scoring | Fleet-wide model training | Vibration analytics, OPC UA, MQTT |
| **Software-defined automation (virtual PLC)** | Cycle times of milliseconds, depends on setup | Soft controller and I/O handling | Engineering, versioning, fleet management | PREEMPT_RT, IEC 61499, TSN |
| **AMR/AGV and robot fleets** | 10 to 50 ms for coordination, hard real-time on robot | Map fusion, path planning offload, traffic management | Fleet optimization, simulation | Private 5G or Wi-Fi, ROS 2, MEC |
| **Process optimization and energy management** | Seconds | Setpoint optimization, soft sensors | Plant-wide optimization, benchmarking | Local historian, model predictive control |
| **Remote and distributed assets** (pipelines, wellheads, wind farms) | Minutes, but must run offline | Local rules, buffering, protocol conversion | Fleet monitoring, planning | Satellite or cellular, store-and-forward |
| **Smart grid and microgrid** | Milliseconds to seconds | Protection-adjacent monitoring, local dispatch, DER coordination | Forecasting, market interaction | IEC 61850, edge controllers |
| **Smart buildings** | Seconds | HVAC and lighting optimization, occupancy analytics | Portfolio analytics | BACnet, Modbus, MQTT |
| **Connected vehicles and traffic** | 10 to 100 ms | Cooperative perception, V2X message handling | Map and fleet services | 5G MEC, C-V2X |
| **Worker safety and AR assistance** | Under 50 ms for comfortable AR | Pose estimation, overlay rendering offload | Content management | MEC GPU, 5G |
| **OT security monitoring** | Seconds | Passive traffic analysis, anomaly detection | Threat intelligence | Network taps, deep packet inspection |
| **Healthcare and medical devices** | Device-dependent | Local signal analysis, privacy-preserving processing | Population analytics | Regulated edge software |

#### Machine Vision Inspection

A camera produces frames that must be judged before the part reaches a reject gate.

**Bandwidth.** A 5-megapixel monochrome camera (2448 x 2048 pixels, 8 bits per pixel) at 30 frames/s produces $2448 \times 2048 \times 30 \approx 150$ MB/s, about 1.2 Gbit/s. Most plant uplinks cannot carry this, so frames are processed locally and only results are sent. If the result is about 200 bytes per frame, then $R_{out} = 6$ kB/s and $\rho \approx 25{,}000$.

**Time budget.** The available time before the part reaches the diverter is $t_{avail} = d / v$. With a gate $d = 0.2$ m downstream and belt speed $v = 1$ m/s, $t_{avail} = 200$ ms.

| Step | Edge path | Cloud path (raw frame, 100 Mbit/s uplink) |
| --- | --- | --- |
| Capture and transfer to host | 10 ms | 10 ms |
| Upload of 5 MB frame | none | 400 ms |
| Network round trip | 1 ms | 60 ms |
| Inference | 25 ms | 10 ms |
| Actuation command | 20 ms | 20 ms |
| **Total** | **about 56 ms** | **about 500 ms** |

The cloud path misses the 200 ms budget. Compressing the frame can bring the average under budget, but jitter on a wide-area link consumes the margin, and an outage stops inspection entirely. These figures are illustrative.

**Architecture.** Camera, edge inference service (GPU), a rules service that maps predictions to reject commands over a fast local I/O path, a local image buffer for audit, and an uplink for statistics, sampled images, and model retraining.

#### Predictive Maintenance

- **Edge**: sample vibration, current, and temperature, compute features (RMS, kurtosis, spectral bands), run an anomaly or remaining-useful-life model, and raise local alerts.
- **Cloud**: aggregate features from many machines, retrain models, and compare fleet behavior.
- **Design points**: compute features at fixed windows, synchronize clocks, send raw bursts only when an anomaly occurs, version models per machine type, and track false-alarm rates.

#### Software-Defined Automation

A soft controller runs on an industrial PC instead of dedicated PLC hardware, with I/O attached through fieldbus gateways or remote I/O. Benefits include easier updates, hardware consolidation, and test automation. Constraints include real-time tuning, certified safety paths staying separate, and vendor support models. Verify achievable cycle time and jitter on the actual hardware and network before committing.

#### Mobile Robots and Fleets

- **On the robot**: collision avoidance, local control, safety-rated stops.
- **At the edge**: shared map, traffic management, multi-robot planning, and offloaded perception where the wireless link supports it.
- **In the cloud**: fleet analytics, simulation, and long-horizon optimization.
- **Design points**: handover between access points, graceful degradation to safe local behavior on link loss, and time synchronization across robots.

#### Remote and Disconnected Operations

An unattended pump station, wellhead, or turbine uses an edge node with local control rules, a durable buffer sized for the longest expected outage, a compressed and prioritized uplink (alarms first), and field-serviceable updates. Power budget and environmental protection often dominate the hardware choice.

---

### Selection and Design Methodology

1. **Characterize workloads.** For each function, record latency target, jitter tolerance, data rate, availability requirement, safety class, data sensitivity, and how it behaves offline.
2. **Classify the placement.** Controller, device edge, site edge, fog, network edge, or cloud, using the latency and autonomy results from step 1.
3. **Size the nodes.** Use the quantitative models above (data rates, queueing headroom, buffer sizes, model memory), then add margin.
4. **Choose the software platform.** Consider orchestration maturity, skill availability, fleet size, vendor lock-in, and lifecycle commitments.
5. **Design the network.** Zones and conduits, local breakout, uplink redundancy, time synchronization, and protocol choices.
6. **Define security and operations.** Identity, attestation, update strategy, monitoring, incident response, and spare-parts logistics.
7. **Prove the design.** Pilot on one line, with fault injection and measurements, then scale in rings.

A simple weighted scoring approach can compare candidate platforms. With criteria weights $w_i$ (summing to 1) and scores $s_{ij}$ for candidate $j$:

$$S_j = \sum_{i} w_i \, s_{ij}$$

Typical criteria are functional fit, real-time capability, fleet management, security posture, ecosystem and skills, lifecycle risk, and total cost of ownership. The weights should reflect the plant's priorities, and the scoring is a decision aid, not a substitute for a pilot.

---

### Best Practices and Pitfalls

- **Start from the control and safety boundary.** Keep hard real-time and safety functions on certified controllers, and use the edge for supervisory and analytic workloads unless a real-time design has been measured and validated.
- **Design for disconnection.** Every edge service should define what happens offline, how long it can run, and how it resynchronizes without data loss or duplication.
- **Make messages idempotent and timestamped at the source.** Replays after outages are normal, so downstream systems need deduplication and ordering rules.
- **Reduce data deliberately.** Document what is dropped (deadband, downsampling, aggregation) and keep raw-burst capture for investigations.
- **Treat nodes as cattle where possible.** Immutable images, declarative configuration, and automated provisioning scale better than hand-maintained servers.
- **Automate updates with rollback.** A fleet that cannot be updated safely becomes a security liability.
- **Size with headroom.** Latency rises sharply as utilization approaches saturation, and thermal limits can throttle small devices.
- **Use open interfaces at boundaries** (OPC UA, MQTT, standard container images) to limit lock-in, and track vendor product lifecycles.
- **Secure the full chain.** Boot integrity, identity, supply chain, runtime hardening, segmentation, and monitoring all matter, and one weak layer undermines the others.
- **Match consistency to need.** Local state and cloud state will diverge during outages, so define conflict-resolution rules.
- **Monitor the edge itself.** Track resource use, link quality, update status, and model health, within a telemetry budget.
- **Common pitfalls:** stretching a single Kubernetes control plane over an unreliable WAN, assuming consumer-grade hardware survives plant conditions, ignoring clock synchronization, underestimating the operational effort of remote fleets, skipping rollback testing, putting inbound firewall holes into OT networks for convenience, and measuring only average latency instead of worst case.

**Conclusion**

Edge computing architectures place computation along a continuum from the device to the cloud so that latency-critical, bandwidth-heavy, privacy-sensitive, and availability-critical workloads run near the physical process, while elastic and global workloads run centrally. A robust industrial design combines a layered functional architecture (acquisition, processing, storage, application runtime, orchestration, security) with proven patterns such as store-and-forward, filter-and-forward, and train-in-cloud-infer-at-edge. It relies on lightweight orchestration with GitOps and signed OTA updates, hardware-rooted security aligned with IEC 62443, and explicit measurement of latency, jitter, and capacity. Use cases such as machine vision, predictive maintenance, software-defined automation, mobile robotics, and remote asset management show how the same building blocks are combined differently according to latency, autonomy, and safety requirements.

**Related Topics**

- Fog computing and the IEEE 1934 reference architecture in depth
- ETSI MEC, private 5G, and local breakout design
- Time-Sensitive Networking, PTP time synchronization, and OPC UA FX
- Real-time Linux tuning, cyclictest, and mixed-criticality partitioning
- Software-defined automation, virtual PLCs, IEC 61131-3, and IEC 61499 (Eclipse 4diac)
- Lightweight Kubernetes (K3s, MicroShift, KubeEdge, OpenYurt) and GitOps fleet operations
- Edge AI: quantization, TensorRT, ONNX Runtime, OpenVINO, TinyML, federated learning
- Unified Namespace, MQTT Sparkplug, and OPC UA information modeling at the edge
- IEC 62443 zones and conduits, secure boot, TPM attestation, SPIFFE/SPIRE
- Over-the-air update frameworks (TUF, Uptane, Mender, RAUC) and supply-chain security (SBOM, Sigstore)
- Digital twins and edge-cloud state synchronization
- Observability for distributed edge fleets (OpenTelemetry, Prometheus agent mode)
- Total cost of ownership and capacity planning for edge deployments