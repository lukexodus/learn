## Digital Twins of Industrial Networks


### Scope and Definitions

A **digital twin of an industrial network** is a continuously synchronized virtual representation of a physical industrial communication infrastructure. That infrastructure includes switches, routers, firewalls, gateways, wireless access points, field devices, and the traffic they exchange over Industrial Ethernet and fieldbus protocols such as PROFINET, EtherNet/IP, Modbus/TCP, OPC UA, EtherCAT, and IEC 61850. The twin mirrors topology, configuration, state, and behavior. Engineers use it to analyze, predict, validate, and optimize the real network without touching production.

The following terms are often used interchangeably but differ in data flow and purpose:

| Term | Data flow | Typical use |
| --- | --- | --- |
| **Model** | Manual, one-off | Design-time planning, documentation |
| **Simulation** | Parameters supplied by the engineer | Sizing, protocol studies, scheduling research |
| **Emulation** | Runs real or near-real software stacks | Functional testing, security testing, training |
| **Digital shadow** | Automatic, physical to virtual only | Monitoring, visualization, baselining |
| **Digital twin** | Automatic, bidirectional (validated changes can flow back) | Continuous what-if analysis, change validation, closed-loop optimization |

The shadow-versus-twin distinction follows the data-flow classification commonly attributed to Kritzinger et al. (2018) for manufacturing: digital model, digital shadow, and digital twin. In practice, most industrial network "twins" are shadows with simulation attached. Fully automatic write-back to the production network is rare and normally gated by human approval.

**Network-specific properties**

- **Structure plus dynamics.** The twin must capture the graph (devices and links) and the dynamic behavior (queues, schedules, timing, failures).
- **Timing fidelity matters.** Control loops run at cycle times from about 31.25 µs (EtherCAT, IRT) up to 100 ms. Fidelity requirements depend on the cycle time.
- **Heterogeneous, long-lived assets.** Devices are often proprietary black boxes with 15 to 25 year lifecycles and limited telemetry, so the twin has to work from passive data and configuration files.
- **Safety and availability.** The twin lets engineers test risky changes (topology changes, VLAN changes, TSN schedules, firewall rules) before they reach a running plant.

---

### Motivation and Use Cases

| Use case | What the twin provides | Typical fidelity needed |
| --- | --- | --- |
| **Change validation** | Predict the effect of a VLAN, ACL, routing, or QoS change before deployment | Configuration-level plus protocol behavior |
| **Capacity planning** | Forecast link and queue utilization when adding devices or cells | Flow-level or packet-level |
| **Resilience analysis** | Simulate link, switch, or ring-redundancy failures (RSTP, MRP, HSR, PRP) and measure reconvergence | Behavioral or emulated |
| **TSN schedule verification** | Check gate control lists and end-to-end deadlines before commissioning | Packet-level, timing-accurate |
| **Commissioning and FAT/SAT support** | Virtual commissioning of network plus controllers before hardware exists | Emulation, hardware-in-the-loop |
| **Security testing** | Rehearse attacks, segmentation changes, and IDS tuning without risking production | Emulation with realistic protocol behavior |
| **Anomaly detection baselines** | Generate expected-behavior baselines and labeled synthetic anomalies | Statistical and behavioral |
| **Root-cause analysis** | Replay captured traffic and compare actual with predicted behavior | Packet-level replay |
| **Training** | Let operators practice fault handling on a safe replica | Functional emulation |
| **Brownfield migration** | Plan IT/OT convergence, IPv6, or TSN adoption incrementally | Mixed |

---

### Reference Architecture

Standards bodies describe the digital twin network (DTN) in layered terms. ITU-T Y.3090 defines requirements and an architecture for the digital twin network, and the IRTF Network Management Research Group has worked on a DTN concepts and reference architecture document (its status and numbering may have changed, so verify at the source). The same pattern appears across these sources: a **physical network**, a **twin layer** composed of data, models, and mapping, and **applications** on top, with a **management** function spanning them. In manufacturing contexts, ISO 23247 gives a general digital-twin framework that network twins can be mapped onto.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) Digital Twin Network Architecture</text>
<rect x="20" y="50" width="170" height="200" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="74" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Physical Network</text>
<text x="105" y="108" text-anchor="middle" font-size="10" fill="#111111">PLCs, I/O, drives</text>
<text x="105" y="130" text-anchor="middle" font-size="10" fill="#111111">Managed switches (TSN)</text>
<text x="105" y="152" text-anchor="middle" font-size="10" fill="#111111">Gateways, firewalls</text>
<text x="105" y="174" text-anchor="middle" font-size="10" fill="#111111">Wireless / private 5G</text>
<text x="105" y="196" text-anchor="middle" font-size="10" fill="#111111">TAP / SPAN capture</text>
<rect x="310" y="50" width="220" height="200" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="420" y="70" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Digital Twin Core</text>
<rect x="325" y="84" width="190" height="46" rx="5" fill="#fef9c3" stroke="#a16207" />
<text x="420" y="104" text-anchor="middle" font-size="11" fill="#111111">Data Repository</text>
<text x="420" y="119" text-anchor="middle" font-size="9" fill="#111111">topology, configs, telemetry</text>
<rect x="325" y="138" width="190" height="46" rx="5" fill="#dcfce7" stroke="#15803d" />
<text x="420" y="158" text-anchor="middle" font-size="11" fill="#111111">Models</text>
<text x="420" y="173" text-anchor="middle" font-size="9" fill="#111111">graph, queueing, timing, ML surrogate</text>
<rect x="325" y="192" width="190" height="46" rx="5" fill="#fde2e2" stroke="#b91c1c" />
<text x="420" y="212" text-anchor="middle" font-size="11" fill="#111111">Simulation / Emulation</text>
<text x="420" y="227" text-anchor="middle" font-size="9" fill="#111111">ns-3, OMNeT++, containers, HIL</text>
<rect x="650" y="50" width="150" height="200" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="725" y="74" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Applications</text>
<text x="725" y="108" text-anchor="middle" font-size="10" fill="#111111">What-if analysis</text>
<text x="725" y="130" text-anchor="middle" font-size="10" fill="#111111">Change validation</text>
<text x="725" y="152" text-anchor="middle" font-size="10" fill="#111111">Security testing</text>
<text x="725" y="174" text-anchor="middle" font-size="10" fill="#111111">Anomaly baselines</text>
<text x="725" y="196" text-anchor="middle" font-size="10" fill="#111111">Operator training</text>
<line x1="192" y1="112" x2="308" y2="112" stroke="#444444" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="250" y="104" text-anchor="middle" font-size="9" fill="#111111">telemetry, configs</text>
<path d="M308,200 L192,200" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr2)" />
<text x="250" y="216" text-anchor="middle" font-size="9" fill="#111111">approved changes</text>
<line x1="532" y1="112" x2="648" y2="112" stroke="#444444" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="590" y="104" text-anchor="middle" font-size="9" fill="#111111">predictions</text>
<line x1="648" y1="200" x2="532" y2="200" stroke="#444444" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="590" y="216" text-anchor="middle" font-size="9" fill="#111111">scenarios</text>
<text x="410" y="278" text-anchor="middle" font-size="10" fill="#444444">Telemetry collection is passive; twin-to-production writes are gated by approval and policy</text>
</svg>

#### Placement in the Purdue Model

The Purdue Enterprise Reference Architecture segments industrial systems into levels, from Level 0 (sensors and actuators) through Level 3 (site operations) to Levels 4 and 5 (enterprise). A DMZ (often called Level 3.5) separates operations from the enterprise. A network twin typically lives at Level 3 or in the DMZ. Telemetry flows upward through passive taps, a data diode, or a unidirectional gateway, so the twin cannot become a path into the control network. A cloud-hosted twin receives only sanitized, one-way data.

#### Lifecycle

The twin is an ongoing process of building, calibrating, validating, and operating, not a one-time model.

```mermaid
flowchart TD
    A[Discover: inventory, topology, configs, protocols] --> B[Build: graph model + behavior models]
    B --> C[Calibrate: fit parameters to measured traffic and timing]
    C --> D{Validate: twin output vs. real measurements within tolerance?}
    D -->|no| C
    D -->|yes| E[Operate: continuous sync from telemetry]
    E --> F[Scenario: proposed change or failure injection]
    F --> G[Predict: delay, loss, utilization, reconvergence]
    G --> H{Meets requirements and policy?}
    H -->|no| I[Revise change]
    I --> F
    H -->|yes| J[Human approval + change management]
    J --> K[Deploy to production network]
    K --> L[Re-measure and resync]
    L --> E
    E --> M{Drift detected between twin and real network?}
    M -->|yes| C
    M -->|no| E
```

---

### Twin Layers and Fidelity Levels

A single twin usually combines several model layers. Higher fidelity costs more to build, calibrate, and run.

| Layer | What it represents | Typical technique | Answers questions like | Limitations |
| --- | --- | --- | --- | --- |
| **L0: Inventory/topology** | Devices, links, VLANs, addresses, firmware versions | Graph database or graph library | "What is connected to what? Which assets are exposed?" | No dynamics |
| **L1: Configuration** | Switch and firewall config, routing, ACLs, QoS maps | Config parsing, YANG models, rule evaluators | "Does this ACL break PLC to HMI communication?" | Static behavior only |
| **L2: Flow-level** | Aggregate traffic matrices, link loads | Linear or graph optimization, queueing approximations | "Will this link exceed 80% utilization after the change?" | Ignores microbursts, per-packet timing |
| **L3: Packet-level timing** | Per-frame queuing, scheduling, propagation | Discrete-event simulation (ns-3, OMNeT++) | "What is worst-case latency for this PROFINET RT stream?" | Sensitive to model accuracy, compute-heavy |
| **L4: Protocol/device emulation** | Real or near-real protocol stacks and device software | Containers, virtual machines, soft PLCs, virtual switches | "How does the actual stack react to this malformed frame?" | Not hard real-time, OS scheduling jitter |
| **L5: Hardware-in-the-loop (HIL)** | Physical devices attached to the twin | Test benches, hardware testbeds | "Does the real controller tolerate this jitter?" | Costly, limited scale |
| **Process-coupled (cross-domain)** | Network model coupled to plant-process model | Co-simulation (for example FMI-based) | "Does a 5 ms network delay destabilize this control loop?" | Complex integration |

Choose the **lowest** layer that answers the question. Using a packet-level simulation to check whether an ACL allows a flow is wasteful, and using a flow-level model to certify a 1 ms deadline is unsafe.

---

### Data Sources and Synchronization

#### Acquisition

| Source | Provides | Notes |
| --- | --- | --- |
| LLDP / CDP | Neighbor and topology discovery | Usually available on managed switches, some field devices lack it |
| SNMP, NETCONF, gNMI, RESTCONF | Interface counters, queue depth, device config and state | NETCONF/gNMI use YANG models, support varies by vendor |
| Configuration backups | Authoritative config state | Diff against the live device to detect out-of-band changes |
| Passive capture (TAP/SPAN), flow export (IPFIX/NetFlow/sFlow) | Traffic matrices, protocol behavior | TAP is preferred for fidelity, SPAN may drop packets under load |
| Engineering project files | PLC and device network configuration | GSDML (PROFINET), EDS (EtherNet/IP), ESI (EtherCAT) describe device capabilities |
| Asset information models | Device identity, capabilities, relations | OPC UA information models, Asset Administration Shell (AAS, IEC 63278), AutomationML (IEC 62714) |

#### Information Model

A consistent, machine-readable information model decouples the twin from vendors. Common building blocks:

- **YANG** for network device configuration and state (for example IETF interface and routing models, and the IEEE 802.1Qcw YANG module for scheduled traffic).
- **OPC UA information models** (IEC 62541) for device and companion-specification semantics.
- **AAS submodels** for asset-level digital twins (identification, technical data, communication parameters).
- **AutomationML** for plant engineering data exchange.

An illustrative twin state record for one device (the schema is an example, not a standard):

```json
{
  "asset_id": "sw-cell3-01",
  "type": "managed_switch",
  "firmware": "4.2.1",
  "config_hash": "sha256:9f2c...e1",
  "last_sync_utc": "2026-10-05T01:20:00Z",
  "sync_mode": "periodic_60s",
  "ports": [
    {"id": 1, "peer": "plc-cell3-01", "speed_mbps": 100, "util_pct": 41.2, "errors_per_min": 0},
    {"id": 24, "peer": "sw-core-01", "speed_mbps": 1000, "util_pct": 12.7, "errors_per_min": 0}
  ],
  "drift": {"config_drift": false, "topology_drift": false, "behavior_drift_score": 0.07}
}
```

#### Synchronization Strategies

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| **Periodic polling** | Pull counters and configs every $T_s$ seconds | Simple, but can miss events shorter than $T_s$ |
| **Event-driven** | Subscribe to traps, gNMI streams, config-change events | Low latency, depends on device support |
| **Hybrid** | Streams for state plus periodic full reconciliation | Most common in practice |
| **Replay-based** | Feed captured traffic into the twin | Good for root-cause analysis, not for live prediction |

The **synchronization error** is a core quality measure. For a polled metric, a lower bound on the worst-case staleness of the twin's view is the polling period plus processing delay:

$$\epsilon_{stale} \le T_s + t_{proc}$$

Anything shorter than $T_s$ is invisible to the twin. For microburst-sensitive questions, counters polled every 60 s are inadequate and packet capture is required.

---

### Modeling Techniques

#### Graph and Reachability Models

The network is a directed graph $G = (V, E)$ with edge attributes such as capacity $C_e$, propagation delay $d_e$, and VLAN membership. Reachability, redundancy, single points of failure, and shortest paths are graph computations. Failure analysis removes an edge or node and recomputes reachability and path loads.

#### Queueing Models

For a single-server queue with Poisson arrivals (rate $\lambda$) and exponential service (rate $\mu$), the utilization and mean sojourn time are:

$$\rho = \frac{\lambda}{\mu}, \qquad W = \frac{1}{\mu - \lambda} \quad (\rho < 1)$$

**Example**

A 100 Mbit/s link carries 500-byte frames (4000 bits), so $\mu = \frac{10^{8}}{4000} = 25{,}000$ frames/s.

- At $\lambda = 20{,}000$ frames/s: $\rho = 0.8$ and $W = \frac{1}{25{,}000 - 20{,}000} = 200\ \mu s$.
- At $\lambda = 24{,}000$ frames/s: $\rho = 0.96$ and $W = \frac{1}{1{,}000} = 1\ ms$.

A 20% load increase raises mean delay fivefold, which shows why the twin should flag high utilization. Industrial traffic is mostly cyclic, not Poisson, so the M/M/1 model is best used as a rough sanity check and not as a certification tool.

#### Deterministic Network Calculus

Network calculus gives worst-case bounds, which suits hard-deadline traffic. A flow constrained by a token-bucket arrival curve $\alpha(t) = b + r\,t$ traversing a node that offers a rate-latency service curve $\beta(t) = R\,(t - T)^{+}$ (with $r \le R$) has:

$$D_{max} \le T + \frac{b}{R}, \qquad B_{max} \le b + r\,T$$

where $D_{max}$ is the delay bound and $B_{max}$ is the backlog bound. For $n$ hops, the concatenation of rate-latency servers gives a path service curve with rate $\min_i R_i$ and latency $\sum_i T_i$.

**Example**

A flow has burst $b = 4000$ bytes $= 32{,}000$ bits and sustained rate $r = 10$ Mbit/s. The switch offers $R = 100$ Mbit/s with latency $T = 50\ \mu s$.

$$D_{max} \le 50\ \mu s + \frac{32{,}000}{10^{8}}\ s = 50\ \mu s + 320\ \mu s = 370\ \mu s$$



$$B_{max} \le 32{,}000 + (10^{7})(50\times10^{-6}) = 32{,}500\ \text{bits}$$

#### Discrete-Event Simulation

Packet-level simulators advance a global event queue (packet arrival, transmission end, gate open/close). Tools commonly used for industrial network twins include:

| Tool | Notes |
| --- | --- |
| **ns-3** | Open source, strong for IP, wireless, and 5G studies. Industrial Ethernet models are limited and often custom |
| **OMNeT++ with INET** | Open source, widely used for Ethernet and TSN research. The INET framework includes TSN features (availability is version-dependent) |
| **NeSTiNg (OMNeT++)** | TSN-focused simulator component from the research community |
| **FiCo4OMNeT** | Research framework for fieldbus and industrial Ethernet simulation (verify maintenance status) |

Simulation results are stochastic. Run multiple independent replications with different random seeds and report confidence intervals:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

#### Emulation

Emulation runs real software: Linux network namespaces, virtual switches (Open vSwitch, Linux bridge), containerized or virtual machine-based devices, and soft PLCs. Common platforms include Mininet, Containerlab, GNS3, and EVE-NG. Emulation reproduces protocol behavior and configuration semantics well, but it is **not hard real-time**. Host scheduling jitter, timer resolution, and virtual switching overhead typically limit credible timing results to the tens of microseconds to millisecond range and above, depending on host and load. Do not use plain software emulation to certify sub-100 µs cycle times.

#### Learning-Based Surrogates

Machine learning models can approximate expensive simulations. Graph neural networks (for example RouteNet-style models from the research literature) predict per-flow delay and jitter from topology, routing, and traffic matrices. Surrogates are fast, so they suit interactive what-if analysis and optimization loops, but they generalize poorly outside the training distribution. [Inference] Industrial deployments will usually need periodic recalibration against a packet-level model or real measurements, and uncertainty estimates should accompany predictions.

---

### Time-Sensitive Networking in the Twin

TSN is a family of IEEE 802.1 standards that adds deterministic delivery to Ethernet. IEEE 802.1AS provides time synchronization (gPTP), IEEE 802.1Qbv defines time-aware shaping with gate control lists (GCLs), IEEE 802.1Qbu/802.3br define frame preemption, and IEEE 802.1Qcc defines configuration and stream reservation (centralized models use a Centralized User Configuration (CUC) and Centralized Network Configuration (CNC)). A twin is the natural place to **verify a computed schedule before it is pushed by the CNC**.

#### What the Twin Verifies

- Each time-critical stream meets its end-to-end deadline across every hop.
- No two scheduled streams collide in the same queue window.
- Guard bands protect scheduled windows from in-flight best-effort frames.
- The schedule remains valid after link failure, rerouting, or clock offset.

#### Guard Band Example

Without frame preemption, a guard band must cover the transmission time of the largest frame that could still be in flight when a scheduled window opens. A maximum VLAN-tagged Ethernet frame occupies 1522 bytes plus 8 bytes of preamble and 12 bytes of inter-frame gap, 1542 bytes in total (12,336 bits). At 100 Mbit/s:

$$t_{guard} = \frac{12{,}336}{10^{8}}\ s \approx 123.4\ \mu s$$

**Example**

A 1000 µs cycle might be organized as follows (illustrative):

| Window (µs from cycle start) | Open queues | Purpose |
| --- | --- | --- |
| 0 – 100 | Q7 | Scheduled critical control traffic |
| 100 – 300 | Q6 | Scheduled cyclic I/O |
| 300 – 1000 | Q0 to Q5 | Best-effort and lower-priority traffic |
| Last ~123 µs before cycle start | Closed to new best-effort starts | Guard band (without preemption) |

The twin can check these numbers against the actual stream set, including the effect of clock error.

#### Clock Offset Budget

Local oscillators drift relative to the grandmaster. Between synchronization messages, offset grows approximately linearly with the drift rate $\delta$ (in parts per million):

$$\Delta t \approx \delta \cdot T_{sync}$$

**Example**

With $\delta = 50$ ppm and a 125 ms Sync interval, the offset accumulated between Sync messages is $50\times10^{-6}\times 0.125\ s = 6.25\ \mu s$. If the schedule's tolerance is a few microseconds, this contribution must be explicitly modeled. In practice, additional error comes from the servo, residence-time measurement, and path-delay asymmetry.

---

### Example: Topology Twin with Failure What-If (Python)

This example builds a directed graph twin with capacities and link delays, routes flows by shortest delay, computes link utilization, and runs a what-if for a link failure. It is a flow-level (L2) model, so it ignores queuing and per-packet timing.

```python
import networkx as nx

LINKS = [  # (a, b, capacity_mbps, delay_us)
    ("PLC1", "SW1", 100, 5),
    ("PLC2", "SW1", 100, 5),
    ("IO1",  "SW2", 100, 5),
    ("IO2",  "SW3", 100, 5),
    ("HMI",  "SW3", 100, 5),
    ("SW1",  "SW2", 100, 10),
    ("SW2",  "SW3", 100, 10),
    ("SW1",  "SW3", 100, 10),
]
FLOWS = [  # (name, src, dst, mbps)
    ("F1", "PLC1", "IO1", 30),
    ("F2", "PLC1", "IO2", 25),
    ("F3", "PLC2", "IO2", 35),
    ("F4", "HMI",  "PLC1", 20),
]
THRESHOLD = 0.80  # engineering headroom policy

def build_twin(links):
    g = nx.DiGraph()
    for a, b, cap, dly in links:          # full duplex: one directed edge per direction
        g.add_edge(a, b, cap=cap, delay=dly)
        g.add_edge(b, a, cap=cap, delay=dly)
    return g

def evaluate(g, flows):
    load = {e: 0.0 for e in g.edges}
    paths, unreachable = {}, []
    for name, src, dst, mbps in flows:
        try:
            p = nx.shortest_path(g, src, dst, weight="delay")
        except nx.NetworkXNoPath:
            unreachable.append(name)
            continue
        paths[name] = p
        for u, v in zip(p, p[1:]):
            load[(u, v)] += mbps
    util = {e: load[e] / g.edges[e]["cap"] for e in g.edges}
    hot = {e: u for e, u in util.items() if u > THRESHOLD}
    delay = {n: sum(g.edges[u, v]["delay"] for u, v in zip(p, p[1:])) for n, p in paths.items()}
    return paths, delay, hot, unreachable

def what_if_link_failure(links, a, b):
    remaining = [l for l in links if {l[0], l[1]} != {a, b}]
    return evaluate(build_twin(remaining), FLOWS)

def report(title, result):
    paths, delay, hot, unreachable = result
    print(f"== {title} ==")
    for n, p in paths.items():
        print(f"  {n}: {' -> '.join(p)}  (link delay {delay[n]} us)")
    print("  overloaded:", {f"{u}->{v}": f"{x:.0%}" for (u, v), x in hot.items()} or "none")
    print("  unreachable:", unreachable or "none")

report("baseline", evaluate(build_twin(LINKS), FLOWS))
report("SW1-SW3 failure", what_if_link_failure(LINKS, "SW1", "SW3"))
```

**Output**

```text
== baseline ==
  F1: PLC1 -> SW1 -> SW2 -> IO1  (link delay 20 us)
  F2: PLC1 -> SW1 -> SW3 -> IO2  (link delay 20 us)
  F3: PLC2 -> SW1 -> SW3 -> IO2  (link delay 20 us)
  F4: HMI -> SW3 -> SW1 -> PLC1  (link delay 20 us)
  overloaded: none
  unreachable: none
== SW1-SW3 failure ==
  F1: PLC1 -> SW1 -> SW2 -> IO1  (link delay 20 us)
  F2: PLC1 -> SW1 -> SW2 -> SW3 -> IO2  (link delay 30 us)
  F3: PLC2 -> SW1 -> SW2 -> SW3 -> IO2  (link delay 30 us)
  F4: HMI -> SW3 -> SW2 -> SW1 -> PLC1  (link delay 30 us)
  overloaded: {'SW1->SW2': '90%'}
  unreachable: none
```

After the failure, flows F1, F2, and F3 all traverse the directed link SW1 to SW2, giving 30 + 25 + 35 = 90 Mbit/s on a 100 Mbit/s link. Every flow stays reachable, but the redundant path leaves insufficient headroom under the 80% policy. This is the kind of finding that a connectivity-only check would miss.

---

### Example: Emulated Topology with Cyclic Traffic (Mininet)

This script creates a small emulated network with link delays and bandwidth limits, then generates a 10 ms cyclic probe between a "PLC" and an "I/O" node to measure round-trip behavior. It requires root, Mininet, and Open vSwitch.

```python
#!/usr/bin/env python3
# Run with: sudo python3 twin_emul.py
import re
import statistics
from mininet.net import Mininet
from mininet.link import TCLink
from mininet.node import OVSBridge
from mininet.log import setLogLevel

def build():
    net = Mininet(switch=OVSBridge, controller=None, link=TCLink)
    plc = net.addHost("plc", ip="10.0.0.1/24")
    io1 = net.addHost("io1", ip="10.0.0.2/24")
    sw1 = net.addSwitch("sw1")
    sw2 = net.addSwitch("sw2")
    net.addLink(plc, sw1, bw=100, delay="0.05ms")
    net.addLink(sw1, sw2, bw=100, delay="0.10ms")
    net.addLink(sw2, io1, bw=100, delay="0.05ms")
    return net, plc, io1

def cyclic_rtts_ms(src, dst_ip, cycle_s=0.010, count=300):
    out = src.cmd(f"ping -c {count} -i {cycle_s} {dst_ip}")
    return [float(x) for x in re.findall(r"time=([\d.]+) ms", out)]

if __name__ == "__main__":
    setLogLevel("warning")
    net, plc, io1 = build()
    net.start()
    try:
        rtts = cyclic_rtts_ms(plc, io1.IP())
        rtts_sorted = sorted(rtts)
        p99 = rtts_sorted[int(0.99 * (len(rtts_sorted) - 1))]
        print(f"samples={len(rtts)} mean={statistics.mean(rtts):.3f} ms "
              f"stdev={statistics.pstdev(rtts):.3f} ms p99={p99:.3f} ms")
    finally:
        net.stop()
```

**Output**

The configured one-way delays sum to 0.20 ms, so the expected round-trip time is about 0.4 ms plus host stack and virtual switching overhead. Typical results land in the range of roughly 0.4 to 0.7 ms with some jitter. Exact numbers depend on the host CPU, kernel, load, and Mininet version, so treat them as indicative. The jitter you observe comes partly from the emulation platform and not from the modeled network, which is why emulation must not be used to certify hard real-time timing.

---

### Example: Quantifying Twin Fidelity

A twin is only useful if its predictions match reality. Compare the distribution of a measured metric (for example round-trip latency) against the twin's prediction, not just the means.

```python
import numpy as np
from scipy import stats

def fidelity_report(real, twin, percentiles=(50, 95, 99, 99.9)):
    real, twin = np.asarray(real, float), np.asarray(twin, float)
    rows = {}
    for p in percentiles:
        r, t = np.percentile(real, p), np.percentile(twin, p)
        rows[f"p{p}"] = {"real": r, "twin": t, "rel_err": abs(t - r) / r}
    ks = stats.ks_2samp(real, twin)        # max CDF distance
    return rows, ks.statistic

# Acceptance example: require rel_err <= 0.10 at p99 and KS statistic <= 0.15
```

The two-sample Kolmogorov-Smirnov statistic measures the largest vertical gap between the empirical cumulative distribution functions:

$$D = \sup_x \left| F_{real}(x) - F_{twin}(x) \right|$$

The mean absolute percentage error (MAPE) is common for time series of utilization or load:

$$\text{MAPE} = \frac{100}{N}\sum_{t=1}^{N}\left|\frac{y_t - \hat{y}_t}{y_t}\right|$$

Tail percentiles (p99, p99.9) matter more than means for deadline-driven traffic. Acceptance thresholds are application-specific and should be agreed with the control engineers who own the deadlines.

---

### Verification, Validation, and Credibility

Modeling and simulation practice separates three activities:

| Activity | Question | Example check |
| --- | --- | --- |
| **Verification** | Is the model implemented correctly? | Unit tests, comparison against analytical results (M/M/1 or network-calculus bounds) |
| **Validation** | Does the model match reality? | Compare twin output with measurements from the real network (fidelity report above) |
| **Accreditation** | Is it approved for a specific purpose? | Documented sign-off for "TSN schedule pre-checks on Line 2" |

Credibility is purpose-specific. A twin validated for utilization forecasting is not automatically valid for microsecond timing claims.

**Credibility practices**

- State the **intended use** and the **validity envelope** (traffic loads, topologies, protocols covered).
- Keep calibration data and validation results versioned alongside the model.
- Track **drift** continuously: configuration drift (running config differs from the twin's), topology drift (new or missing links), and behavioral drift (measured delay or load diverges from predictions).
- Report uncertainty (confidence intervals) with predictions, not single numbers.

---

### Security Applications and Risks

#### Applications

- **Segmentation and firewall testing.** Check proposed ACL or zone/conduit changes against the communication matrix before deploying. IEC 62443 describes zones and conduits as the basis for segmentation.
- **Attack rehearsal.** Practice reconnaissance, spoofing, and denial-of-service scenarios on an emulated copy. MITRE ATT&CK for ICS provides a catalog of ICS adversary techniques useful for scenario design.
- **IDS tuning.** Replay captured and synthetic traffic against intrusion detection rules and anomaly models to reduce false positives safely.
- **Patch and firmware impact analysis.** Test updated device images in emulation first.

#### Risks

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Information concentration** | The twin holds complete topology, addressing, and configuration, which is valuable reconnaissance data | Strong access control, encryption at rest, segmentation, minimal retention |
| **Inbound path to production** | A bidirectional twin is a pivot point if compromised | One-way telemetry paths, approval gates, signed change sets, no direct write access from the twin to controllers |
| **Poisoned data** | Falsified telemetry corrupts the twin and the decisions based on it | Authenticated telemetry, integrity checks, cross-validation between sources |
| **False assurance** | A change "passes" in the twin but fails in production because the model is wrong | Explicit validity envelope, staged rollout, rollback plan |
| **Sensitive live data in test** | Replayed traffic may contain process data or credentials | Sanitize or anonymize captures, restrict handling |

---

### Implementation Workflow

1. **Define purpose and scope.** Decide which questions the twin must answer and at what fidelity, such as change validation on one production cell versus site-wide capacity planning.
2. **Inventory and discover.** Build the asset list and topology from LLDP, SNMP, configs, and project files. Reconcile discrepancies with the engineering documentation.
3. **Choose the information model.** Standardize on YANG, OPC UA, AAS, or AutomationML representations where available, and define a consistent internal schema.
4. **Establish telemetry.** Deploy passive collection (TAPs, flow export, streaming telemetry). Confirm capture is lossless at peak load.
5. **Build layered models.** Start with graph and configuration models (L0 to L1), add flow-level (L2), then packet-level or emulated layers (L3 to L4) only where required.
6. **Calibrate.** Fit link delays, service rates, queue parameters, and traffic generators to measured data.
7. **Validate.** Compare twin output to measurements using distribution-level metrics. Document the validity envelope.
8. **Integrate with change management.** Make "run the twin" a mandatory step for defined change classes. Record twin results with the change ticket.
9. **Operate and resync.** Keep telemetry flowing, detect drift, and recalibrate on a schedule or when drift thresholds are exceeded.
10. **Govern.** Version models, control access, review the validity envelope after major plant or network changes.

Common tooling (availability varies by environment): ns-3, OMNeT++/INET, Mininet, Containerlab, GNS3 or EVE-NG for modeling and emulation; Wireshark/tshark, tcpreplay, Zeek, and Arkime for capture and replay; Eclipse BaSyx or similar for AAS handling; time-series databases (InfluxDB, TimescaleDB) and graph databases for state; and commercial cloud digital-twin services where policy permits.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Building the highest-fidelity twin first | Cost overruns, unvalidated complexity | Start at the lowest layer that answers the question, add fidelity incrementally |
| Stale twin | Predictions about a network that no longer exists | Automate sync, alert on configuration and topology drift |
| Trusting emulated timing | Missed deadlines in production | Use packet-level simulation or HIL for microsecond-scale claims |
| Calibrating on a quiet period | Underestimates peak and shift-change load | Calibrate across production modes, shifts, and maintenance cycles |
| Validating only means | Tail latency violations go unnoticed | Compare percentiles and full distributions |
| Ignoring black-box devices | Wrong queuing and failover behavior | Measure real devices, use HIL, document assumptions per device class |
| Open write path from twin to plant | Twin becomes an attack vector | One-way telemetry, signed and approved change sets only |
| No ownership | Twin decays after the project ends | Assign an owner, schedule recalibration, tie to change management |
| Single-point predictions | False precision | Report confidence intervals and the validity envelope |

---

### Key Points

- A digital twin of an industrial network is a synchronized, validated model used for prediction and what-if analysis, and it is distinguished from a one-off simulation by continuous data flow from the physical network.
- Most real deployments are digital shadows with simulation attached, and automatic write-back to production is rare and should be gated by approval.
- Use a layered fidelity approach: inventory and configuration models, flow-level models, packet-level timing, protocol emulation, and hardware-in-the-loop, choosing the lowest layer that answers the question.
- Analytical tools (queueing, network calculus) provide sanity checks and bounds, discrete-event simulation provides packet-level timing, and emulation provides functional realism but not hard real-time timing.
- TSN schedules, guard bands, and clock offsets can be verified in the twin before the CNC deploys them.
- Credibility requires verification, validation against real measurements (including tail percentiles), a stated validity envelope, and continuous drift monitoring.
- The twin concentrates sensitive topology and configuration data, so telemetry should be one-way and access tightly controlled.

### Conclusion

Digital twins turn industrial network engineering from reactive troubleshooting into predictive, rehearsed change management. Their value depends less on model sophistication than on disciplined calibration, honest validity limits, and integration into change processes. Start with topology and configuration twins that deliver immediate checks (reachability, segmentation, failover headroom), then add timing-accurate layers where deterministic traffic such as TSN streams demands it. Keep the twin read-mostly, secured as a high-value asset, and continuously validated against the real network.

### Related Topics

- Time-Sensitive Networking scheduling and configuration (IEEE 802.1Qbv, 802.1Qcc, 802.1AS)
- Network calculus and worst-case latency analysis
- Discrete-event simulation with ns-3 and OMNeT++/INET
- Co-simulation of network and process models (FMI)
- Asset Administration Shell (IEC 63278) and OPC UA information models
- AutomationML (IEC 62714) for engineering data exchange
- Virtual commissioning and hardware-in-the-loop test benches
- Software-defined and intent-based networking in industrial environments
- Zone and conduit modeling under IEC 62443
- ML surrogate models and graph neural networks for network performance prediction
- AI-driven anomaly detection baselines generated from twins