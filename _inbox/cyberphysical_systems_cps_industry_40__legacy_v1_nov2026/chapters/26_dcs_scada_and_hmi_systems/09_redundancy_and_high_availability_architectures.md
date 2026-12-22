## Redundancy and High Availability Architectures


### Introduction

**Redundancy** is the deliberate duplication of critical components, functions, or data paths so that the failure of one element does not cause the failure of the system. **High Availability (HA)** is the resulting system property: the ability to deliver the required service for a very high fraction of time, with failures detected and masked quickly, ideally without operator intervention.

In **DCS (Distributed Control System)**, **SCADA (Supervisory Control and Data Acquisition)**, and **HMI (Human-Machine Interface)** environments, redundancy protects continuous processes (refining, power generation, water treatment, chemicals) where an unplanned stop can cause safety incidents, product loss, environmental releases, or equipment damage. In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, the same principles extend to edge nodes, industrial networks, time-series historians, message brokers, and cloud-connected services.

Redundancy is not a safety function by itself. It improves **availability**. **Functional safety** (IEC 61508 / IEC 61511) addresses the probability of dangerous failure and is a separate engineering discipline, although the two often share architectures.

### Core Concepts and Terminology

- **Availability ($A$):** The probability that a system is operational when required.
- **Reliability ($R(t)$):** The probability that a system performs its function without failure over time $t$.
- **MTBF (Mean Time Between Failures):** Average operating time between failures of a repairable item.
- **MTTR (Mean Time To Repair/Restore):** Average time to restore service after a failure.
- **Failover:** The transfer of function from a failed element to a standby or peer.
- **Switchover:** A deliberate, controlled transfer (for maintenance or testing).
- **Bumpless transfer:** A switchover in which controller outputs do not step or disturb the process.
- **Single Point of Failure (SPOF):** Any component whose failure stops the whole service.
- **Common Cause Failure (CCF):** A single event (power loss, firmware bug, overheating, flooding) that defeats multiple redundant elements at once.
- **Fault tolerance:** Continued correct operation despite one or more faults.
- **Diagnostic coverage:** The fraction of failures detected by self-test and monitoring.
- **Fail-over time (switchover time):** The interval between failure detection and restored function.
- **Split-brain:** A condition where two nodes both believe they are the active primary, often after the link between them fails.
- **RTO / RPO:** **Recovery Time Objective** is the maximum tolerable downtime. **Recovery Point Objective** is the maximum tolerable data loss, measured in time.

### Availability Mathematics

#### Basic Availability

For a repairable component with constant failure and repair rates:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Unavailability is $U = 1 - A$.

#### Series and Parallel Systems

For $n$ independent components **in series** (all must work):

$$A_{series} = \prod_{i=1}^{n} A_i$$

For $n$ independent components **in parallel** (at least one must work):

$$A_{parallel} = 1 - \prod_{i=1}^{n} (1 - A_i)$$

#### k-out-of-n Systems

A system that works if at least $k$ of $n$ identical, independent components work (each with availability $A_c$):

$$A_{k/n} = \sum_{i=k}^{n} \binom{n}{i} A_c^{\,i} (1 - A_c)^{\,n-i}$$

#### Downtime per Year

$$\text{Downtime} = (1 - A) \times 8760 \text{ hours/year}$$

| Availability | Common Name | Approx. Downtime per Year |
| --- | --- | --- |
| 99% | Two nines | 87.6 hours |
| 99.9% | Three nines | 8.76 hours |
| 99.99% | Four nines | 52.6 minutes |
| 99.999% | Five nines | 5.26 minutes |
| 99.9999% | Six nines | 31.5 seconds |

#### Worked Example 1: Single vs. Redundant Controller

A controller has $MTBF = 200{,}000$ h and $MTTR = 8$ h.

$$A_s = \frac{200000}{200000 + 8} \approx 0.99996$$

A redundant pair (ideal, independent, perfect failover):

$$A = 1 - (1 - 0.99996)^2 = 1 - (0.00004)^2 \approx 0.9999999984$$

#### Worked Example 2: A Realistic Chain

Consider a SCADA data path in series: field controller pair, network pair, SCADA server pair, and a single historian with $A = 0.999$. Each redundant pair has $A = 0.99999$.

$$A_{total} = 0.99999^3 \times 0.999 \approx 0.99899$$

The single historian dominates unavailability. **A chain is only as available as its least-redundant link.** In practice, imperfect failover coverage $c$ (probability that a failover succeeds) and shared dependencies reduce the figure further. A first-order model of a 1-out-of-2 pair with coverage $c$ is:

$$A_{pair} \approx 1 - \left[ (1 - A_s)^2 + (1 - c) \cdot 2 (1 - A_s) \right]$$

This shows why diagnostic coverage and a tested failover mechanism matter as much as the duplicate hardware. [Inference] This is a simplified approximation. Detailed analysis typically uses Markov models, reliability block diagrams, or fault tree analysis.

### Redundancy Configurations

#### Terminology

| Notation | Meaning | Example |
| --- | --- | --- |
| 1oo1 | Single component, no redundancy | Basic PLC |
| 1oo2 / 1+1 | One of two required (hot or cold standby) | Redundant controller pair |
| 2oo2 | Both must agree (high safety, lower availability) | Safety voting |
| 2oo3 (TMR) | Two of three vote (high safety and high availability) | Triple Modular Redundancy |
| N+1 | N units needed, plus one spare | Server cluster with one spare node |
| 2N | Fully duplicated system | Dual independent power paths |
| 2N+1 | Fully duplicated plus an extra spare | Mission-critical facilities |

#### Standby Modes

| Mode | Description | Failover Time | Notes |
| --- | --- | --- | --- |
| **Cold standby** | Backup is powered off or idle, started on failure | Minutes to hours | Lowest cost, loses state |
| **Warm standby** | Backup is powered and partially synchronized | Seconds to minutes | State may need rebuild |
| **Hot standby** | Backup is fully synchronized and ready | Milliseconds to seconds | Standard for controllers and servers |
| **Active-active** | Both nodes share load and each can take over | Near-zero | Needs load-balancing and state consistency |
| **Active-passive** | One serves, one waits | Fast | Simpler consistency |

#### Redundancy Topology (Mermaid)

```mermaid
flowchart TB
    subgraph L1["Field Level"]
        IO1["Remote I/O A"]
        IO2["Remote I/O B"]
    end
    subgraph L2["Control Level"]
        CPUA["Controller A - Primary"]
        CPUB["Controller B - Standby"]
        CPUA <-->|"Sync link - state, I/O image"| CPUB
    end
    subgraph L3["Network Level"]
        SWA["Switch / Ring Node A"]
        SWB["Switch / Ring Node B"]
        SWA --- SWB
    end
    subgraph L4["Supervisory Level"]
        SRVA["SCADA Server A"]
        SRVB["SCADA Server B"]
        HIST["Historian Cluster"]
    end
    subgraph L5["Operations"]
        HMI1["Operator Station 1"]
        HMI2["Operator Station 2"]
    end
    IO1 --> CPUA
    IO1 --> CPUB
    IO2 --> CPUA
    IO2 --> CPUB
    CPUA --> SWA
    CPUB --> SWB
    SWA --> SRVA
    SWB --> SRVB
    SRVA <--> SRVB
    SRVA --> HIST
    SRVB --> HIST
    SRVA --> HMI1
    SRVB --> HMI2
```

### Redundancy by Architectural Layer

DCS and SCADA systems are chains of layers. Each layer needs its own redundancy strategy, and the design must avoid hidden SPOFs between layers.

#### 1. Power Supply

- **Redundant power supplies** in controllers, I/O racks, and network gear, fed from **independent sources** (for example, separate UPS A and UPS B, or separate utility feeders).
- **UPS** (online double-conversion) plus generator for ride-through.
- **Diode or active redundancy modules** (ORing) on 24 VDC rails so a failed supply does not drag down the bus.
- **Power distribution:** Separate breakers and cabling paths, with each half of a redundant pair on a different power circuit.

A common mistake is placing both halves of a redundant pair on one UPS or one breaker, which turns the redundancy into a CCF risk.

#### 2. Field I/O and Instrumentation

- **Redundant I/O modules** and redundant remote I/O adapters.
- **Redundant field sensors** (for example, 2 or 3 transmitters on a critical measurement) with selection logic such as median select, average, or high/low select.
- **Sensor voting** with deviation alarms to detect drift in one transmitter.
- **Redundant field networks** (PROFIBUS-DP redundancy, PROFINET S2/R1/R2 system redundancy, FOUNDATION Fieldbus link-active scheduler redundancy, redundant HART multiplexers). [Unverified] Exact options and naming vary by vendor and product generation.

**Median selection** of three transmitters:

$$y = \text{median}(x_1, x_2, x_3)$$

This tolerates one failed or drifting sensor and keeps a sensible value without a step change when one sensor fails to an extreme value.

#### 3. Controllers (PLC / DCS Controller / RTU)

Controller redundancy generally follows a **primary/standby** hot-standby model:

1. Both controllers execute the same program on the same inputs (or the standby tracks the primary's state).
2. A **synchronization link** (dedicated fiber or copper, often called a redundancy or sync link) transfers variable values, timers, PID integrator states, and I/O images.
3. A **heartbeat** and diagnostics determine health.
4. On failure of the primary, the standby assumes control, ideally with **bumpless transfer**.

**Synchronization methods:**

| Method | Description | Characteristics |
| --- | --- | --- |
| Lock-step execution | Both CPUs execute identical instructions in sync | Very fast failover, tight coupling, common design faults possible |
| Cycle-by-cycle state transfer | Primary copies state to standby each scan | Common in PLC/DCS hot-standby |
| Checkpointing | Periodic state snapshots | Lower overhead, possible small state loss |
| Event-driven replication | Only changes are sent | Efficient for large data sets |

**Typical failover triggers:** CPU fault, power loss, memory error, program fault, loss of I/O communication, firmware mismatch, manual switchover. Typical vendor-quoted switchover times are in the range of milliseconds to a few hundred milliseconds [Unverified], and **vary by vendor, scan time, and configuration**. Always confirm against the process's tolerance (for example, valve positions held, loops that tolerate one missed scan).

**Triple Modular Redundancy (TMR)** uses three channels with 2oo3 voting. It is common in safety systems and high-integrity DCS controllers. Voting masks one faulty channel with no switchover event.

#### 4. Industrial Network

Network redundancy protocols differ in recovery time and topology:

| Protocol / Technology | Standard | Topology | Recovery Behavior |
| --- | --- | --- | --- |
| **RSTP** (Rapid Spanning Tree) | IEEE 802.1w / 802.1D | Mesh/ring/tree | Recovery typically from tens of milliseconds to a few seconds depending on topology and implementation |
| **MRP** (Media Redundancy Protocol) | IEC 62439-2 | Ring | Typically within tens of milliseconds, with configurable profiles |
| **PRP** (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent parallel LANs | **Zero recovery time**: frames sent on both networks, duplicates discarded |
| **HSR** (High-availability Seamless Redundancy) | IEC 62439-3 | Ring | **Zero recovery time**: frames circulate both directions |
| **DLR** (Device Level Ring) | ODVA (EtherNet/IP) | Ring | Fast ring recovery, typically in the low milliseconds range [Unverified] |
| **Link aggregation / LACP** | IEEE 802.1AX | Parallel links | Link-level failover and bandwidth |
| **Dual-homing / dual NIC** | Vendor/OS | Two switches | Host chooses or bonds interfaces |

**PRP** provides two fully independent LANs (LAN A and LAN B). Each frame carries a redundancy control trailer (RCT) with a sequence number so the receiver accepts the first copy and discards the duplicate. It tolerates the loss of an entire LAN without any interruption. **HSR** achieves a similar zero-recovery behavior in a ring using special ring nodes.

#### Network Redundancy Illustration (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PRP Dual-LAN Redundancy (svg_diagram)</text>
<rect x="40" y="130" width="140" height="80" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="110" y="165" text-anchor="middle" fill="#111111">Sender</text>
<text x="110" y="185" text-anchor="middle" fill="#111111">(DAN-P: 2 ports)</text>
<rect x="580" y="130" width="140" height="80" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="650" y="165" text-anchor="middle" fill="#111111">Receiver</text>
<text x="650" y="185" text-anchor="middle" fill="#111111">(DAN-P: 2 ports)</text>
<rect x="290" y="55" width="180" height="55" rx="8" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="380" y="87" text-anchor="middle" fill="#0d47a1">LAN A (Switch A)</text>
<rect x="290" y="230" width="180" height="55" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="380" y="262" text-anchor="middle" fill="#bf360c">LAN B (Switch B)</text>
<line x1="180" y1="150" x2="288" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="470" y1="85" x2="578" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="180" y1="190" x2="288" y2="255" stroke="#333333" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="470" y1="258" x2="578" y2="192" stroke="#333333" stroke-width="2" marker-end="url(#arrow2)" />
<text x="380" y="325" text-anchor="middle" font-size="11" fill="#333333">Frames are duplicated on both LANs. The receiver keeps the first copy and discards the duplicate by sequence number.</text>
</svg>

#### 5. SCADA Servers and Applications

- **Hot-standby server pairs:** The standby maintains synchronized tag databases, alarm states, and connections to field devices. A heartbeat over a dedicated link (and a secondary path) detects failure.
- **Dual polling vs. single polling:** In some designs both servers poll the field devices (higher load on devices, faster takeover). In others only the primary polls and the standby takes over on failure (lower load, slightly slower).
- **Cluster/failover managers:** Windows Server Failover Clustering, Pacemaker/Corosync on Linux, or vendor-specific redundancy managers.
- **Virtualization HA:** Hypervisor clusters (for example VMware vSphere HA, Proxmox, Hyper-V failover clustering) restart virtual machines on surviving hosts. VM restart typically means a minute-scale recovery and loss of in-memory state, so it is a **warm/cold failover**, unlike hot standby.
- **Containers and orchestration:** Kubernetes can reschedule workloads, but **stateful** industrial applications need persistent volumes, leader election, and careful design.

#### 6. Data Acquisition and Communication Drivers

- **Redundant communication paths** to each controller or RTU (primary and backup channels, such as dual Ethernet or primary radio and backup cellular/satellite).
- **Redundant OPC UA servers** (OPC UA defines **server redundancy** concepts, including cold, warm, and hot modes, and a `ServerRedundancy` information model so clients can discover and switch to backup servers).
- **Channel failover logic:** Automatic selection with timeout and retry thresholds, plus alarms on switchover.
- **Store-and-forward** at RTUs and edge gateways for data continuity during link loss.

#### 7. Historians and Databases

- **Replication:** Synchronous replication gives zero data loss ($RPO = 0$) but adds write latency. Asynchronous replication gives better performance but permits some data loss (the replication lag).
- **Clustering:** Active-passive shared-storage clusters, or shared-nothing replicated clusters (for example, PostgreSQL streaming replication with Patroni, or time-series databases with clustering).
- **Historian collector buffering:** Local buffering so that tag data is backfilled when the central historian returns.
- **Backups and restores** remain mandatory, because replication also replicates corruption and accidental deletions.

#### 8. HMI and Operator Stations

- **Multiple operator stations** with overlapping area coverage so loss of one console does not blind the operator.
- **Terminal server / thin-client** farms with load balancing and session persistence.
- **Dual-monitor and dual-network connections** per station.
- **Local fallback HMI** (for example, a panel at the controller) for continued operation if the SCADA layer fails.
- **Configuration redundancy:** Consistent project files and a central versioned repository.

#### 9. Time Synchronization

- Redundant **NTP** servers or **PTP** (IEEE 1588) grandmaster clocks, preferably with a GNSS source plus a holdover oscillator.
- Consistent timestamps are required so that sequence-of-events (SOE) records and redundancy synchronization behave correctly.

### Failure Detection and Failover Logic

#### Detection Mechanisms

- **Heartbeat:** Periodic "I am alive" messages over one or more links.
- **Watchdog timers:** Hardware or software timers that trigger a reset or failover if not refreshed.
- **Self-diagnostics:** Memory checks, CPU checks, I/O module diagnostics, and power monitoring.
- **Quorum and witness:** A third voter (a witness node or arbiter) decides which node holds the active role, reducing split-brain risk.
- **Fencing / STONITH ("Shoot The Other Node In The Head"):** Forcing the suspect node off the network or power so that it cannot continue to act as primary.

#### Failover Sequence (Mermaid)

```mermaid
sequenceDiagram
    participant P as Primary
    participant S as Standby
    participant W as Witness
    participant IO as Field I/O
    P->>S: Heartbeat + state sync
    P->>IO: Control outputs
    Note over P: Fault occurs
    P--xS: Heartbeat missed
    S->>W: Request quorum / confirm primary lost
    W-->>S: Grant active role
    S->>P: Fence (isolate failed node)
    S->>IO: Take over outputs (bumpless)
    S->>S: Raise failover alarm to operators
```

#### Split-Brain Prevention

Two nodes that both think they are primary can issue conflicting commands or corrupt shared data. Defenses include:

1. **Multiple independent heartbeat paths** (a dedicated sync link plus the production network).
2. **Quorum or witness** with an odd number of voters.
3. **Fencing** of the node that loses quorum.
4. **Deterministic priority rules** (for example, a fixed primary preference after recovery, to avoid flapping).
5. **I/O-level arbitration**, where the field I/O accepts commands only from the node holding a valid token.

#### Failover Timing Budget

$$T_{failover} = T_{detect} + T_{decide} + T_{switch} + T_{resync}$$

The required $T_{failover}$ must be less than the **process tolerance time** (how long the process can run without control action). For fast loops (for example, compressor anti-surge) this may be milliseconds. For slow thermal loops it may be seconds. [Inference] A design that meets the process tolerance time for the fastest critical loop generally satisfies slower loops.

### Redundancy Design Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| **Hot-standby controller pair** | Synchronized primary and standby with bumpless transfer | DCS and PLC process control |
| **TMR / 2oo3 voting** | Three channels, majority vote | Safety instrumented systems, turbomachinery control |
| **Dual-homed network** | Each device connects to two independent networks | PRP, dual-NIC servers |
| **Ring with redundancy manager** | One node blocks a link and unblocks on failure | MRP/DLR rings |
| **Active-active cluster** | Several nodes share load and state | Web servers, brokers, message queues |
| **Geographic redundancy (DR site)** | Duplicate control room or data center at a distant site | Pipelines, utilities, critical infrastructure |
| **Store-and-forward edge buffering** | Local queue absorbs connectivity gaps | RTUs, IIoT gateways |
| **Diversity (design diversity)** | Different hardware, software, or vendors for each channel | Reducing common cause failures |
| **Graceful degradation** | System sheds nonessential functions to maintain core control | Loss of historian or analytics |

### Example 1: Redundant MQTT Broker and SCADA Gateway

An Industry 4.0 architecture often places an MQTT broker cluster between OT and consumers. A client should reconnect to another node automatically.

```python
import json
import time
import random
import paho.mqtt.client as mqtt

BROKERS = [
    ("broker-a.dmz.example.org", 8883),
    ("broker-b.dmz.example.org", 8883),
]

state = {"index": 0}


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code == 0:
        print("Connected to", BROKERS[state["index"]])
        client.subscribe("plant/+/+/+/level", qos=1)
    else:
        print("Connect failed:", reason_code)


def on_disconnect(client, userdata, flags, reason_code, properties):
    # Rotate to the next broker with exponential backoff and jitter
    attempt = 0
    while True:
        state["index"] = (state["index"] + 1) % len(BROKERS)
        host, port = BROKERS[state["index"]]
        delay = min(30, (2 ** attempt)) + random.random()
        time.sleep(delay)
        try:
            client.connect(host, port, keepalive=15)
            return
        except OSError:
            attempt += 1


def on_message(client, userdata, msg):
    data = json.loads(msg.payload)
    print(msg.topic, data)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="scada-consumer-01", clean_session=False)
client.tls_set()
client.on_connect = on_connect
client.on_disconnect = on_disconnect
client.on_message = on_message

host, port = BROKERS[0]
client.connect(host, port, keepalive=15)
client.loop_forever()
```

**Notes**

- `clean_session=False` (persistent session) with QoS 1 lets the broker queue messages for a disconnected subscriber, subject to broker limits. In MQTT 5, this corresponds to a session expiry interval.
- A short `keepalive` shortens failure detection but increases traffic.
- Production brokers (for example EMQX, HiveMQ, or Mosquitto with bridging) provide clustering or bridging. Behavior of session takeover during cluster failover **varies by broker and version**.
- A load balancer or DNS-based failover in front of the broker cluster is a common alternative to client-side lists.

### Example 2: Linux Active-Passive Cluster for a SCADA Server (Pacemaker)

A virtual IP, shared service, and filesystem fail over together. The commands below use the `pcs` tool.

```bash
# Create the cluster (run on both nodes after installing pacemaker, corosync, pcs)
pcs host auth scada-a scada-b
pcs cluster setup scada_cluster scada-a scada-b
pcs cluster start --all
pcs cluster enable --all

# Fencing is required for safe failover. Example uses a placeholder agent.
pcs property set stonith-enabled=true
# pcs stonith create fence_scada fence_ipmilan ...   (site-specific parameters)

# Floating IP that operators and gateways connect to
pcs resource create scada_vip ocf:heartbeat:IPaddr2 \
    ip=10.30.0.50 cidr_netmask=24 op monitor interval=10s

# The SCADA service managed through systemd
pcs resource create scada_service systemd:scada-server \
    op monitor interval=15s timeout=30s

# Keep the VIP and the service together and start them in order
pcs constraint colocation add scada_service with scada_vip INFINITY
pcs constraint order scada_vip then scada_service

# Prefer node A when healthy, but avoid immediate fail-back flapping
pcs resource defaults resource-stickiness=100
```

**Notes**

- A two-node cluster needs a reliable arbitration method (fencing, plus quorum devices such as `corosync-qdevice`) to avoid split-brain.
- Replace the placeholder fencing with an agent appropriate for the hardware (IPMI/iLO/iDRAC, a smart PDU, or a hypervisor API).
- Whether the application can run safely in an active-passive arrangement depends on the vendor. Some SCADA products provide their own redundancy manager and should **not** be wrapped in a generic cluster unless the vendor supports it.

### Example 3: Detecting Split-Brain Risk with a Simple Health Check

This simplified Python script demonstrates a node that only assumes the primary role if it holds a lease from a witness (here modeled with a shared key-value service). It is illustrative, not production code.

```python
import time
import uuid
import requests

WITNESS = "https://witness.dmz.example.org/lease"
NODE_ID = str(uuid.uuid4())
LEASE_SECONDS = 6
RENEW_EVERY = 2


def try_acquire_or_renew():
    r = requests.post(
        WITNESS,
        json={"node": NODE_ID, "ttl": LEASE_SECONDS},
        timeout=1.0,
    )
    return r.status_code == 200 and r.json().get("holder") == NODE_ID


def run():
    is_primary = False
    while True:
        try:
            has_lease = try_acquire_or_renew()
        except requests.RequestException:
            has_lease = False  # cannot reach witness: do not claim primary

        if has_lease and not is_primary:
            print("Promoting to PRIMARY")
            is_primary = True
            # start control outputs / enable writes
        elif not has_lease and is_primary:
            print("Lease lost: demoting to STANDBY")
            is_primary = False
            # stop issuing commands immediately

        time.sleep(RENEW_EVERY)


run()
```

The key design property is that a node that **cannot prove** it holds the lease demotes itself. This is a **lease-based leader election** pattern, and it relies on bounded clock drift and bounded network delay. [Inference] In real control systems, the demotion decision should also be enforced at the I/O or output level, because software demotion alone can lag behind a hung process.

### Redundancy in Safety vs. Availability

| Aspect | Availability-Oriented (e.g., 1oo2 hot standby) | Safety-Oriented (e.g., 2oo3, 1oo2D) |
| --- | --- | --- |
| Goal | Keep the process running | Reach a safe state on dangerous faults |
| Failure of concern | Spurious loss of control | Dangerous undetected failure |
| Typical action on fault | Switch to the healthy unit | Vote, or trip to a safe state |
| Governing standards | Owner/vendor requirements, IEC 62439 for networks | IEC 61508, IEC 61511, IEC 62443 (security) |
| Metrics | Availability, MTTR | SIL (Safety Integrity Level), PFD/PFH, SFF, HFT |

**Key relationships:** Adding redundancy for safety ($2oo2$) can **reduce** availability (either channel failing can cause a trip), while $1oo2$ for availability can **increase** spurious or dangerous failure exposure if diagnostics are poor. $2oo3$ is commonly chosen because it balances both. The **PFD** (Probability of Failure on Demand) for a simple 1oo1 low-demand function with dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_I$ is approximately:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

Safety calculations must follow the standard and the device safety manuals. The simplified formula above is for illustration.

### Common Cause Failures and Diversity

Redundant elements often fail together because they share something. Typical CCF sources and mitigations:

| CCF Source | Example | Mitigation |
| --- | --- | --- |
| Power | Both controllers on one UPS | Independent power paths |
| Environment | Same cabinet, overheating, dust | Separate cabinets or rooms, HVAC redundancy |
| Software/firmware | Identical bug in both nodes | Staged updates, diversity, extensive testing |
| Configuration | Same wrong setpoint pushed to both | Change management, peer review, simulation |
| Network | Both links in one conduit | Physical route diversity |
| Human error | One technician maintains both halves at once | Procedures, lockout, one-side-at-a-time maintenance |
| Cyber | Same vulnerability exploited on both | Segmentation, defense in depth, diversity |
| Time | Same clock error | Redundant, independent time sources |

A widely used way to model CCF in reliability calculations is the **beta-factor** $\beta$, the fraction of a component's failures that affect all redundant channels together. The effective unavailability of a redundant pair with CCF is approximately:

$$U_{pair} \approx \left[(1-\beta)U\right]^2 + \beta U$$

Even a small $\beta$ (a few percent) can dominate the result, because the $\beta U$ term is first-order in $U$ while the independent term is second-order. This is why redundancy gives less benefit than a naive calculation suggests.

### Cybersecurity and Redundancy

Redundancy and security interact:

- **Redundancy increases attack surface** (more nodes, more links, more management interfaces) but also improves resilience against denial-of-service and hardware tampering.
- **Secure the synchronization link.** The sync channel carries control state and should be on a dedicated, physically controlled path or authenticated and encrypted where supported.
- **Identical configurations on redundant nodes** can propagate malicious changes to both. Use role separation, change approval, and offline backups.
- **Segmentation** (IEC 62443 zones and conduits) with redundant firewalls (active/standby pair with state synchronization) in the industrial DMZ.
- **Ransomware resilience:** Offline, immutable backups and tested restore procedures. HA clustering does **not** protect against ransomware that encrypts both nodes.
- **Patching** redundant pairs one side at a time, with a validated failover between steps.

### Disaster Recovery and Geographic Redundancy

HA addresses component failures. **Disaster Recovery (DR)** addresses loss of an entire site (fire, flood, cyberattack, regional outage).

| Strategy | Description | RTO / RPO Tendency |
| --- | --- | --- |
| Backup and restore | Offline backups, rebuild on demand | Hours to days / hours |
| Pilot light | Minimal core running at DR site, scaled up on need | Hours / minutes to hours |
| Warm standby | Reduced-capacity replica continuously updated | Minutes / seconds to minutes |
| Hot site / active-active sites | Full capacity at both sites | Near zero / near zero |

Control-room redundancy examples include a **backup control center** that can take over supervision of remote assets (common in pipelines, power transmission, and water utilities). Local controllers must be able to continue running autonomously, so site-level control remains safe if the WAN to the central SCADA is lost.

### Maintenance, Testing, and Operations

Redundancy that is never tested often fails when needed. Operational practices include:

1. **Scheduled failover tests:** Periodically force switchover (primary to standby and back) during planned windows and verify bumpless behavior.
2. **Online maintenance procedures:** Upgrade or repair one half of a pair while the other controls. Verify synchronization state before and after.
3. **Monitoring and alarms for loss of redundancy:** The "lost redundancy" state (running on a single unit) must raise a clear, prioritized alarm so it is repaired within the target MTTR.
4. **Spare parts and staged units:** Keep spares that match firmware and hardware revisions.
5. **Configuration management:** Version control of controller programs, HMI projects, network device configurations, with documented baselines.
6. **Firmware compatibility rules:** Many redundant controller pairs require matching firmware versions. Mismatches can prevent synchronization or cause unexpected behavior. Check vendor release notes.
7. **Runbooks and training:** Operators and technicians should rehearse failure scenarios, including degraded-mode operation.
8. **Post-incident analysis:** Root cause analysis of every failover event, including the "healthy" ones, to catch latent defects.

### Testing and Validation Approach

| Test | Purpose |
| --- | --- |
| **FAT (Factory Acceptance Test)** | Verify redundancy behavior under fault injection before shipment |
| **SAT (Site Acceptance Test)** | Verify behavior with real wiring, power, and networks |
| **Fault injection** | Pull power, unplug sync links, disconnect cables, kill processes, and verify detection and recovery |
| **Switchover timing** | Measure and record actual $T_{failover}$ and process disturbance |
| **Split-brain tests** | Isolate nodes from each other and verify safe arbitration |
| **Load and soak tests** | Verify performance under peak alarm and event rates and during long runs |
| **Recovery tests** | Restore from backup, rebuild a failed node, and resynchronize |
| **Cyber resilience exercises** | Tabletop and technical simulations of malware or DoS scenarios |

### Design Checklist

1. Define availability targets, RTO, RPO, and the process tolerance time per function.
2. Identify all SPOFs with a reliability block diagram or FMEA (Failure Mode and Effects Analysis).
3. Choose a redundancy level per layer (power, I/O, controller, network, server, historian, HMI).
4. Use independent power, cabling routes, and cabinets for each half of a pair.
5. Select a network redundancy protocol that meets recovery time (PRP/HSR for zero recovery, MRP/RSTP/DLR where brief interruption is acceptable).
6. Specify bumpless transfer and verify controller synchronization behavior.
7. Prevent split-brain with quorum, fencing, and multiple heartbeat paths.
8. Provide a local fallback and ensure site control survives loss of upper layers.
9. Design alarms for loss of redundancy, plus operator procedures.
10. Plan DR separately from HA, including backups, restore tests, and a secondary site where justified.
11. Address common cause failures (diversity, environmental separation, change control).
12. Integrate security (segmentation, secure sync links, patch strategy, immutable backups).
13. Test failure modes during FAT/SAT, then repeat on a schedule during operation.
14. Document, version-control, and train.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Redundant pair on one power source | Single event kills both halves | Independent power feeds and UPS |
| Shared switch or cable duct | Network SPOF hidden behind "dual" nodes | Physical path diversity |
| Failover never tested | Standby fails to take over when needed | Scheduled switchover tests |
| No "lost redundancy" alarm | Operating on one unit for months unnoticed | Prioritized alarm and MTTR tracking |
| Split-brain after link loss | Conflicting commands, data corruption | Quorum, fencing, I/O arbitration |
| Mismatched firmware or configuration | Failed sync or erratic failover | Version control and upgrade procedures |
| Single historian or database | Data loss or blind spot despite redundant control | Replication plus buffering and backups |
| Confusing HA with backup | Corruption or ransomware replicated to all nodes | Immutable, offline backups |
| Failover slower than process tolerance | Process upset during switchover | Timing analysis and testing |
| Treating redundancy as safety | Insufficient protection against dangerous failures | Separate, standards-based safety design |
| Flapping (repeated failover/fail-back) | Instability and wear | Hysteresis, stickiness, manual fail-back |
| Over-engineering | Added complexity creates new failure modes | Apply redundancy where risk analysis justifies it |

### Role in Industry 4.0 and CPS

- **Edge redundancy:** Edge gateways deployed as pairs or clusters, with local buffering so analytics and MES data flow continues through WAN interruptions.
- **Unified Namespace (UNS):** The central MQTT broker becomes critical infrastructure and is deployed as a cluster with persistent storage and monitored replication.
- **Cloud and hybrid resilience:** Multi-zone cloud deployments for dashboards and analytics, with local operations independent of cloud availability.
- **Digital twins and predictive maintenance:** Redundant sensors and data pipelines provide trustworthy inputs. Predictive models can detect degradation of redundant components before failure and shorten MTTR.
- **Software-defined and virtualized control:** Virtual PLCs and containerized control functions on redundant compute clusters are an emerging direction. [Speculation] Deterministic real-time performance, qualified failover times, and vendor support models are still evolving, so deployments need careful validation.
- **Resilience engineering:** Beyond redundancy, the focus broadens to detecting, absorbing, and recovering from disruptions, including cyber events, through monitoring, automation, and rehearsed response.

**Key Points**

- **Availability** is quantified by $A = \frac{MTBF}{MTBF + MTTR}$. Redundancy raises availability sharply, but real gains are limited by coverage, shared dependencies, and common cause failures.
- Every layer (power, I/O, controllers, networks, servers, historians, HMIs, time sources) needs its own redundancy strategy. The least redundant link in the chain sets the overall availability.
- Hot-standby controller pairs, TMR voting, PRP/HSR zero-recovery networks, and clustered servers are the standard building blocks. The right choice depends on the process tolerance time.
- Prevent split-brain with quorum, fencing, and multiple heartbeat paths, and always alarm on **loss of redundancy**.
- Redundancy improves availability. It is not a replacement for functional safety design, backups, disaster recovery, or cybersecurity.
- Test failover regularly. Untested redundancy is an assumption, not a capability.
- Vendor behavior, timing figures, and product features vary by version, so verify against current documentation and confirm in your own environment.

**Conclusion**

Redundancy and high availability architectures keep DCS, SCADA, and HMI systems operating through component faults, maintenance, and network disturbances. A sound design starts from quantified availability and recovery targets, removes single points of failure layer by layer, controls common cause failures, and uses well-understood mechanisms such as hot standby, voting, dual networks, and quorum-based arbitration. It is completed by testing, monitoring for degraded redundancy, disaster recovery planning, and security measures. In Industry 4.0 environments, the same discipline extends to edge nodes, brokers, and hybrid cloud services, while local control remains autonomous and safe.

**Related Topics**

- Reliability Block Diagrams, FMEA, and Fault Tree Analysis
- Markov models for availability and safety analysis
- IEC 62439 (MRP, PRP, HSR) network redundancy in depth
- Functional safety: IEC 61508 / IEC 61511, SIL verification, and Safety Instrumented Systems
- Triple Modular Redundancy controller architectures
- OPC UA server redundancy and client failover
- Clustering with Pacemaker, Windows Failover Clustering, and Kubernetes for industrial workloads
- Time-series historian replication and store-and-forward design
- Industrial DMZ design with redundant firewalls
- Disaster recovery planning and backup control centers
- Virtual PLCs and software-defined automation
- Resilience engineering and chaos testing for OT environments