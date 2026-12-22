## Stream Reservation and Configuration Models


A **TSN stream** is a unidirectional flow of data frames from one **Talker** (the source end station) to one or more **Listeners** (the destination end stations), identified so that bridges can apply guaranteed treatment to it. Deterministic behavior depends on every bridge on the path agreeing to the same bandwidth, queue, schedule, and filtering decisions. **Stream reservation** and **configuration models** define how those decisions are requested, computed, distributed, and verified.

This item covers:

- Stream identity and the traffic and requirement descriptors exchanged between users and the network.
- The distributed reservation protocols: Multiple Registration Protocol (MRP), Multiple Stream Reservation Protocol (MSRP), and the Stream Reservation Protocol (SRP) framework.
- The three TSN configuration models of IEEE 802.1Qcc (clause 46 of IEEE 802.1Q).
- The Centralized Network Configuration (CNC) and Centralized User Configuration (CUC) entities.
- Configuration protocols and YANG data models: NETCONF, RESTCONF, and the TSN YANG modules.
- Industrial profiles and practical deployment guidance for robotics and automation.

Refreshers for terms used throughout:

- **Credit Based Shaper (CBS, IEEE 802.1Qav):** a per-queue shaper that limits a reserved class to its `idleSlope` bandwidth by tracking credit.
- **Time-Aware Shaper (TAS, IEEE 802.1Qbv):** a cyclic gate control list that opens and closes each egress queue's transmission gate at scheduled times.
- **gPTP (IEEE 802.1AS):** the generalized Precision Time Protocol profile that gives all devices a common time base, which TAS schedules depend on.
- **Frame Replication and Elimination for Reliability (FRER, IEEE 802.1CB):** seamless redundancy that sends duplicate frames over disjoint paths.
- **Per-Stream Filtering and Policing (PSFP, IEEE 802.1Qci):** ingress filters, gates, and meters that police each stream against its declared traffic profile.

### Why Reservation and Configuration Are Needed

Shapers and schedulers only deliver guarantees when their parameters are consistent end to end. Examples:

- A CBS `idleSlope` must equal the sum of admitted stream bandwidths at that port.
- A TAS gate window must open when the stream's frames arrive, so every hop's schedule must be offset coherently.
- A FRER-protected stream needs disjoint paths and replication/elimination functions placed at the right bridges.

Configuring these by hand does not scale beyond small networks and invites silent errors, such as one misconfigured port that breaks a latency bound. The reservation and configuration framework therefore provides three things:

1. **Admission control:** a stream is accepted only if the network can honor its requirements without breaking existing streams.
2. **Resource programming:** the bridges and end stations are told which parameters to apply.
3. **Feedback:** the user learns whether the stream was established, the worst-case latency, and the reason for any failure.

### Stream Concepts and Descriptors

#### Stream Identification

- **StreamID:** a unique 64-bit identifier formed from the Talker's 48-bit MAC address and a 16-bit UniqueID.
- **Data frame specification:** how the stream's frames look on the wire, such as destination MAC address, VLAN ID, priority code point (PCP), and optionally IP/transport tuples.
- **Stream identification function (IEEE 802.1CB):** maps received frames to a stream handle, for example by destination MAC plus VLAN ID. Downstream filtering, policing, and replication functions key off this handle.

#### Traffic Specification (TSpec)

The Talker declares how much traffic it will send:

| Descriptor | Meaning | Used by |
| --- | --- | --- |
| `MaxFrameSize` | Largest frame payload size (excluding per-frame wire overhead) | MSRP, CBS sizing |
| `MaxIntervalFrames` | Maximum frames per class measurement interval | MSRP, CBS sizing |
| `Interval` / `MaxFramesPerInterval` / `MaxBytesPerInterval` | Period-based traffic description in IEEE 802.1Qcc | CNC |
| `TransmissionSelection` | Which transmission selection algorithm the stream expects (e.g., strict priority, credit-based) | CNC |
| `TimeAware` (`EarliestTransmitOffset`, `LatestTransmitOffset`, `Jitter`) | When within the cycle the Talker will transmit | CNC (TAS scheduling) |

#### User-to-Network Requirements

- `NumSeamlessTrees`: how many redundant (disjoint) paths FRER should provide.
- `MaxLatency`: the maximum acceptable end-to-end latency.

#### Interface Capabilities

End stations declare what they can do, for example `VlanTagCapable`, `CbSeamlessCapable` (can generate or eliminate duplicates), and the supported stream identification and sequencing types. The CNC uses this to decide where FRER functions can be placed.

#### Status Returned to the User

After processing a request, the network returns:

- A **Talker status** and **Listener status**, such as ready, partially failed, or failed.
- A **failure code** when applicable.
- The **AccumulatedLatency**, which is the worst-case latency sum along the path.
- The **InterfaceConfiguration** the end station should apply, for example the VLAN tag, destination MAC, and time-aware transmit offset.

### Distributed Reservation: MRP, MSRP, and SRP

#### Multiple Registration Protocol (MRP)

**MRP** (IEEE 802.1Q clause 10, originally IEEE 802.1ak) is a generic attribute registration and propagation protocol. Applications such as MVRP (VLAN registration), MMRP (multicast registration), and MSRP (stream reservation) are built on it.

Key properties:

- Each bridge port runs an **Applicant** state machine (declares attributes) and a **Registrar** state machine (records attributes declared by the peer).
- Attributes propagate hop by hop within the active topology (a spanning tree context).
- Declarations are refreshed by periodic **JoinIn** messages and removed by **Leave** messages or when the registrar's leave timer expires. A periodic **LeaveAll** forces re-declaration so stale state is purged.
- Typical default timers are a Join timer of about 200 ms, a Leave timer of about 1 s, and a LeaveAll timer of about 10 s. [Unverified] Treat these as common defaults and confirm against the IEEE 802.1Q revision and the device implementation.

#### Multiple Stream Reservation Protocol (MSRP)

**MSRP** (IEEE 802.1Qat, now IEEE 802.1Q clause 35) is the MRP application that performs stream reservation. It uses four attribute types:

| Attribute | Direction | Contents |
| --- | --- | --- |
| **Talker Advertise** | Talker toward Listeners | StreamID, data frame parameters (destination MAC, VLAN ID), TSpec (`MaxFrameSize`, `MaxIntervalFrames`), priority and rank, accumulated latency |
| **Talker Failed** | Propagated onward when a bridge cannot admit the stream | Same as Talker Advertise plus the failing bridge ID and a failure code |
| **Listener** | Listener toward Talker | StreamID and a declaration type: Ready, Asking Failed, or Ready Failed |
| **Domain** | Both | SR class ID, SR class priority, and SR class VLAN ID, so devices agree which priority belongs to which class |

**Rank** distinguishes emergency (0) from non-emergency (1) streams. When resources are scarce, a higher-rank stream can preempt a lower-rank one.

A representative subset of MSRP failure codes: insufficient bandwidth, insufficient bridge resources, insufficient bandwidth for the traffic class, StreamID in use by another Talker, stream destination address already in use, stream preempted by a higher-rank stream, and reported latency has changed. [Unverified] Exact numeric values are defined in the standard's failure-code table; verify before decoding packets.

#### Reservation Procedure

```mermaid
sequenceDiagram
    participant T as Talker
    participant B1 as Bridge 1
    participant B2 as Bridge 2
    participant L as Listener
    T->>B1: Talker Advertise (StreamID, TSpec, rank)
    Note over B1: Check bandwidth + resources,<br/>add hop latency to AccumulatedLatency
    B1->>B2: Talker Advertise (updated latency)
    Note over B2: Same admission check
    B2->>L: Talker Advertise
    L->>B2: Listener Ready
    Note over B2: Reserve bandwidth, program shaper,<br/>install forwarding entry
    B2->>B1: Listener Ready
    Note over B1: Reserve bandwidth, program shaper,<br/>install forwarding entry
    B1->>T: Listener Ready
    T->>L: Stream data frames (class priority / VLAN)
```

Procedure summary:

1. The Talker declares **Talker Advertise**. Each bridge checks whether the egress port(s) toward the Listener(s) have enough unreserved bandwidth for the stream's SR class and enough internal resources. It also adds its own worst-case per-hop latency to the AccumulatedLatency.
2. If a bridge cannot admit the stream, it converts the declaration to **Talker Failed** and the failure propagates downstream.
3. Each Listener answers with **Listener Ready** (or Asking Failed if it cannot receive the stream). Reservations are committed only on the path from Talker to Listeners as Ready declarations propagate back.
4. On Ready, each bridge increments the reserved bandwidth for the class on the egress port (raising the CBS `idleSlope`) and installs the forwarding entry for the stream's destination address and VLAN.
5. The Listener can compare the AccumulatedLatency to its tolerance before using the stream.

#### Bandwidth Admission Control

Each SR class has a **class measurement interval**: 125 µs for SR Class A and 250 µs for SR Class B. Bandwidth for one stream:

$$B_{stream} = \frac{maxIntervalFrames \cdot (maxFrameSize + 42) \cdot 8}{T_{class}}$$

The constant 42 bytes is the per-frame wire overhead: 8 preamble/SFD, 12 for destination/source MAC address, 2 for EtherType, 4 for the VLAN tag, 4 for the FCS, and 12 inter-frame gap. The admission rule at a port with line rate $R$ and allowed reservable fraction $\alpha$ (default 75% for SR classes) is:

$$\sum_{s \in \text{admitted}} B_s + B_{new} \le \alpha \cdot R$$

An additional per-hop latency check ensures the accumulated latency stays within the class target (for example, 2 ms over 7 hops for Class A):

$$L_{acc} = \sum_{h \in \text{path}} L_h \le L_{max}$$

**Example**

A 100 Mbit/s link with $\alpha = 0.75$ (75 Mbit/s reservable) is asked to admit streams in order.

```python
LINK_BPS = 100e6
LIMIT_BPS = 0.75 * LINK_BPS
OVERHEAD = 42                       # bytes per frame on the wire (see formula)
INTERVAL = {"A": 125e-6, "B": 250e-6}

def bandwidth_bps(max_frame, frames, sr_class):
    return (max_frame + OVERHEAD) * 8 * frames / INTERVAL[sr_class]

requests = [
    ("joint_state",  "A",   64, 1),
    ("force_torque", "A",  128, 1),
    ("audio_mic",    "A",  192, 1),
    ("camera_roi",   "B", 1000, 1),
    ("camera_2",     "B", 1000, 1),
]

reserved = 0.0
for name, cls, size, n in requests:
    bw = bandwidth_bps(size, n, cls)
    if reserved + bw <= LIMIT_BPS:
        reserved += bw
        verdict = "ACCEPT"
    else:
        verdict = "REJECT (insufficient bandwidth)"
    print(f"{name:<14} class {cls}  {bw/1e6:7.3f} Mbit/s  "
          f"reserved {reserved/1e6:7.3f} Mbit/s  {verdict}")
```

**Output**

```plaintext
joint_state    class A    6.784 Mbit/s  reserved   6.784 Mbit/s  ACCEPT
force_torque   class A   10.880 Mbit/s  reserved  17.664 Mbit/s  ACCEPT
audio_mic      class A   14.976 Mbit/s  reserved  32.640 Mbit/s  ACCEPT
camera_roi     class B   33.344 Mbit/s  reserved  65.984 Mbit/s  ACCEPT
camera_2       class B   33.344 Mbit/s  reserved  65.984 Mbit/s  REJECT (insufficient bandwidth)
```

The second camera would bring the reservation to 99.328 Mbit/s, above the 75 Mbit/s limit, so the bridge would send Talker Failed with an insufficient-bandwidth code.

#### Scalable Registration

**Link-local Registration Protocol (LRP, IEEE 802.1CS)** is a more scalable replacement for MRP's registration transport, intended for large numbers of attributes and streams. It addresses MRP's timer-driven refresh overhead and convergence behavior in larger networks.

#### Limits of the Distributed Approach

- Reservations are **class-level**: bridges program CBS bandwidth per SR class, not per-stream schedules.
- There is no global view, so computing coordinated TAS schedules, optimal paths, or FRER trees is not possible from local decisions alone.
- Registration is typically **unauthenticated**. A rogue or misbehaving device can declare streams and consume reservable bandwidth unless ports are protected (port access control, domain boundary ports, MACsec, ingress policing).
- Reservation setup time depends on MRP timers and hop count.
- Every bridge in the path must run MSRP; a non-SRP bridge breaks the reservation chain.

### TSN Configuration Models (IEEE 802.1Qcc)

IEEE 802.1Qcc defines the **TSN configuration** framework as clause 46 of IEEE 802.1Q, with three models that differ in where decisions are made. The core entities are:

- **Centralized Network Configuration (CNC):** knows the topology and bridge capabilities, computes paths, schedules, and shaper parameters, and configures bridges.
- **Centralized User Configuration (CUC):** knows the end stations' communication requirements and configures end stations' use of TSN features.
- **User/Network Interface (UNI):** the standardized exchange of stream requirements (user to network) and results (network to user). It is expressed as a YANG model (`ieee802-dot1q-tsn-config-uni`).

(svg_diagram) The three models side by side:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 730 310" width="730" height="310" font-family="sans-serif" font-size="12">
<title>TSN Configuration Models (svg_diagram)</title>
<text x="365" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">TSN Configuration Models (svg_diagram)</text>
<text x="120" y="48" text-anchor="middle" font-weight="bold" fill="currentColor">Fully distributed</text>
<rect x="30" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="70" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="130" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="170" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="30" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="70" y="241" text-anchor="middle" fill="currentColor">Talker</text>
<rect x="130" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="170" y="241" text-anchor="middle" fill="currentColor">Listener</text>
<line x1="70" y1="220" x2="70" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="170" y1="220" x2="170" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="110" y1="147" x2="130" y2="147" stroke="currentColor" stroke-width="1.5" />
<text x="120" y="196" text-anchor="middle" fill="currentColor">MSRP</text>
<text x="120" y="284" text-anchor="middle" fill="currentColor">no central entity</text>
<text x="370" y="44" text-anchor="middle" font-weight="bold" fill="currentColor">Centralized network /</text>
<text x="370" y="58" text-anchor="middle" font-weight="bold" fill="currentColor">distributed user</text>
<rect x="320" y="72" width="100" height="30" fill="#e8742a" opacity="0.5" stroke="currentColor" />
<text x="370" y="92" text-anchor="middle" fill="currentColor">CNC</text>
<rect x="280" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="320" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="380" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="420" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="280" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="320" y="241" text-anchor="middle" fill="currentColor">Talker</text>
<rect x="380" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="420" y="241" text-anchor="middle" fill="currentColor">Listener</text>
<line x1="320" y1="220" x2="320" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="420" y1="220" x2="420" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="360" y1="102" x2="320" y2="130" stroke="currentColor" stroke-dasharray="5 3" />
<line x1="380" y1="102" x2="420" y2="130" stroke="currentColor" stroke-dasharray="5 3" />
<text x="338" y="196" text-anchor="middle" fill="currentColor">MSRP at UNI</text>
<text x="370" y="120" text-anchor="middle" font-size="10" fill="currentColor">NETCONF/YANG</text>
<text x="370" y="284" text-anchor="middle" fill="currentColor">users signal via SRP</text>
<text x="610" y="44" text-anchor="middle" font-weight="bold" fill="currentColor">Fully centralized</text>
<rect x="510" y="72" width="80" height="30" fill="#9467bd" opacity="0.5" stroke="currentColor" />
<text x="550" y="92" text-anchor="middle" fill="currentColor">CUC</text>
<rect x="640" y="72" width="80" height="30" fill="#e8742a" opacity="0.5" stroke="currentColor" />
<text x="680" y="92" text-anchor="middle" fill="currentColor">CNC</text>
<line x1="590" y1="87" x2="640" y2="87" stroke="currentColor" stroke-width="1.5" />
<text x="615" y="66" text-anchor="middle" font-size="10" fill="currentColor">UNI</text>
<rect x="530" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="570" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="630" y="130" width="80" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="670" y="151" text-anchor="middle" fill="currentColor">Bridge</text>
<rect x="530" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="570" y="241" text-anchor="middle" fill="currentColor">Talker</text>
<rect x="630" y="220" width="80" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="670" y="241" text-anchor="middle" fill="currentColor">Listener</text>
<line x1="665" y1="102" x2="580" y2="130" stroke="currentColor" stroke-dasharray="5 3" />
<line x1="690" y1="102" x2="680" y2="130" stroke="currentColor" stroke-dasharray="5 3" />
<polyline points="510,87 500,87 500,237 530,237" fill="none" stroke="currentColor" stroke-dasharray="2 3" />
<text x="610" y="196" text-anchor="middle" fill="currentColor">CUC configures end stations</text>
<text x="610" y="284" text-anchor="middle" fill="currentColor">no SRP needed</text>
</svg>

#### Model 1: Fully Distributed

- **Entities:** no CNC and no CUC. End stations signal reservations with MSRP and bridges configure themselves from the declarations they receive.
- **Use:** plug-and-play audio/video bridging (the IEEE 802.1BA Audio Video Bridging profile) and small networks.
- **Strengths:** no central point of failure, minimal engineering effort, dynamic stream join and leave.
- **Weaknesses:** no global optimization, limited to class-level shaping (CBS), little support for computed TAS schedules or FRER trees, and no direct user-to-network requirements beyond the TSpec.

#### Model 2: Centralized Network, Distributed User

- **Entities:** a CNC configures bridges; end stations still use the SRP-based user signaling (Talker and Listener declarations) at the network edge.
- **How it works:** the edge bridges receive the end stations' declarations, forward the stream requests to the CNC, and apply the CNC-computed configuration. The CNC returns the results (and any configuration, such as transmission offsets) that flow back to the end stations through the signaling channel.
- **Strengths:** end stations stay simple and dynamic; the network gains centralized path and schedule computation.
- **Weaknesses:** the signaling channel carries limited information, so rich requirements (time-aware offsets, redundancy trees) are harder to exchange. Edge bridges must translate between MSRP and the CNC interface.

#### Model 3: Fully Centralized

- **Entities:** a CUC and a CNC.
- **How it works:** the CUC learns the communication requirements of the end stations (from an engineering tool, a device description, or an application protocol) and sends them to the CNC across the UNI. The CNC computes and programs the network, then returns status and per-interface configuration. The CUC applies that configuration to the end stations using its own mechanisms.
- **Strengths:** a global view enables optimal paths, coordinated TAS schedules, PSFP and FRER configuration, and per-stream latency guarantees; engineering is predictable and auditable. This is the typical choice for factory and robot-cell networks.
- **Weaknesses:** centralized components are a dependency (mitigated by redundancy and by leaving established streams running if the CNC is unreachable), and the CUC needs an end-station configuration path.

The IEEE 802.1Qdj amendment enhances these configuration models, especially the fully centralized and centralized network/distributed user ones. It extends the User/Network Interface with new capabilities for bridges and end stations. It was published in 2024 as an amendment to IEEE 802.1Q-2022, describes how CUC and CNC divide responsibilities, and specifies a YANG model that a protocol such as NETCONF can use for CUC-to-CNC communication. [ieee802](https://1.ieee802.org/tsn/802-1qdj/)[ansi](https://webstore.ansi.org/standards/ieee/ieee8021qdj2024)

#### Comparison

| Aspect | Fully distributed | Centralized network / distributed user | Fully centralized |
| --- | --- | --- | --- |
| Central entities | None | CNC | CNC + CUC |
| User signaling | MSRP | MSRP-based user interface | UNI (YANG) between CUC and CNC |
| Bridge configuration | Local, from MSRP | CNC | CNC |
| TAS schedule computation | Not feasible globally | Feasible | Feasible |
| FRER and PSFP setup | Manual or vendor-specific | CNC | CNC |
| Typical environment | AVB, small networks | Mixed environments | Industrial automation, robot cells |
| Engineering effort | Lowest | Medium | Highest (but most deterministic) |

### Fully Centralized Workflow

```mermaid
sequenceDiagram
    participant ES as End Stations
    participant CUC as CUC
    participant CNC as CNC
    participant BR as Bridges
    BR-->>CNC: Topology (LLDP) + capabilities (YANG via NETCONF)
    ES-->>CUC: Stream requirements (application/engineering data)
    CUC->>CNC: Join request (Talker group, Listener group)
    Note over CNC: Compute paths, queue assignment,<br/>TAS schedule, CBS/PSFP/FRER parameters
    CNC->>BR: Configure via NETCONF/YANG (commit)
    CNC-->>CUC: Status (ready/failed, AccumulatedLatency,<br/>InterfaceConfiguration)
    CUC->>ES: Apply VLAN/MAC/PCP/transmit offset
    ES->>BR: Stream traffic flows
    CUC->>CNC: Leave request (when stream ends)
```

1. **Discovery.** The CNC discovers the topology with LLDP (IEEE 802.1AB) and reads bridge capabilities and state over NETCONF/YANG.
2. **Request.** The CUC submits a Talker group and Listener group (a "join").
3. **Computation.** The CNC selects paths, assigns traffic classes and queues, computes TAS gate control lists, sets CBS slopes and PSFP filters, and plans FRER trees when `NumSeamlessTrees` > 1.
4. **Programming.** The CNC writes configuration to each bridge, ideally with a transactional commit.
5. **Feedback.** The CNC returns status with `AccumulatedLatency` and the interface configuration the end stations need.
6. **End-station setup.** The CUC applies the configuration to Talkers and Listeners.
7. **Teardown.** A leave request frees resources.

**Example**

An illustrative Talker request in the structure of the Qcc UNI Talker group (field names follow the standard's groups; the exact YANG encoding differs and should be taken from the module in use):

```json
{
  "stream-id": "00-11-22-33-44-55:0001",
  "talker": {
    "stream-rank": 1,
    "end-station-interfaces": [
      {"mac-address": "00-11-22-33-44-55", "interface-name": "eth0"}
    ],
    "data-frame-specification": [
      {"destination-mac-address": "91-E0-F0-01-00-01"},
      {"priority-code-point": 6, "vlan-id": 100}
    ],
    "traffic-specification": {
      "interval": {"numerator": 1, "denominator": 1000},
      "max-frames-per-interval": 1,
      "max-frame-size": 128,
      "time-aware": {
        "earliest-transmit-offset": 0,
        "latest-transmit-offset": 50000,
        "jitter": 0
      }
    },
    "user-to-network-requirements": {
      "num-seamless-trees": 2,
      "max-latency": 500000
    },
    "interface-capabilities": {"vlan-tag-capable": true, "cb-seamless-capable": true}
  }
}
```

Reading it: a 1 ms cyclic stream of one 128-byte frame per cycle, transmitted within the first 50 µs of each cycle, requiring two disjoint FRER paths and at most 500 µs end-to-end latency (offsets and latency in nanoseconds).

### CNC Computation: Paths and Schedules

The CNC solves a joint problem:

- **Routing:** choose a path (or `NumSeamlessTrees` disjoint paths) from each Talker to every Listener.
- **Queue assignment:** map each stream to a traffic class so scheduled, shaped, and best-effort traffic are isolated.
- **Scheduling:** compute per-port gate control lists and per-stream transmit offsets so frames never collide in the same window and the latency bound holds.
- **Shaper sizing:** set CBS slopes and PSFP meter and gate parameters.

For periodic streams, the schedule repeats every **hyperperiod**, the least common multiple of all stream periods:

$$T_{hyper} = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

Practical CNCs bound this computation with heuristics or with constraint/ILP/SMT solvers under time limits, because joint routing and scheduling is computationally hard in general formulations. The result is expressed as configuration, such as a gate control list.

**Example**

Two cyclic streams share a 1 ms cycle on a 100 Mbit/s port. Stream F1 (TC7) carries a 128-byte payload and stream F2 (TC6) carries a 256-byte payload. Using 42 bytes of wire overhead:

- F1 on the wire: $170 \cdot 8 / 10^8 = 13.6\,\mu s$, rounded up to a 14 µs window.
- F2 on the wire: $298 \cdot 8 / 10^8 = 23.84\,\mu s$, rounded up to a 26 µs window.
- Remaining 960 µs: lower classes (guard bands omitted for brevity).

An illustrative NETCONF payload following the structure of the `ieee802-dot1q-sched` YANG module (leaf names should be confirmed against the module revision on the target device):

```xml
<config xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
    <interface>
      <name>swp1</name>
      <gate-parameters xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
        <gate-enabled>true</gate-enabled>
        <admin-control-list>
          <index>0</index>
          <operation-name>set-gate-states</operation-name>
          <sgs-params>
            <gate-states-value>128</gate-states-value>     <!-- TC7 open -->
            <time-interval-value>14000</time-interval-value>
          </sgs-params>
        </admin-control-list>
        <admin-control-list>
          <index>1</index>
          <operation-name>set-gate-states</operation-name>
          <sgs-params>
            <gate-states-value>64</gate-states-value>      <!-- TC6 open -->
            <time-interval-value>26000</time-interval-value>
          </sgs-params>
        </admin-control-list>
        <admin-control-list>
          <index>2</index>
          <operation-name>set-gate-states</operation-name>
          <sgs-params>
            <gate-states-value>63</gate-states-value>      <!-- TC0-5 open -->
            <time-interval-value>960000</time-interval-value>
          </sgs-params>
        </admin-control-list>
        <admin-cycle-time><numerator>1</numerator><denominator>1000</denominator></admin-cycle-time>
        <config-change>true</config-change>
      </gate-parameters>
    </interface>
  </interfaces>
</config>
```

The three interval values sum to 1,000,000 ns (1 ms), matching the cycle time. A real deployment also sets an admin base time in the future, so the new schedule activates at the same instant on all devices.

### Configuration Protocols and Data Models

| Layer | Technology | Role |
| --- | --- | --- |
| Data modeling | YANG (RFC 7950) | Describes configuration, state, RPCs, and notifications |
| Protocol | NETCONF (RFC 6241), RESTCONF (RFC 8040) | Reads and writes YANG-modeled data on devices |
| Transport/security | SSH or TLS; NETCONF Access Control Model (RFC 8341) | Authentication and authorization |
| Discovery | LLDP (IEEE 802.1AB) | Topology and neighbor information |

TSN-related YANG modules:

- **Bridge and interface models** (IEEE 802.1Q bridge YANG, IEEE 802.1Qcp): VLANs, ports, forwarding tables.
- **Scheduled traffic, frame preemption, and per-stream filtering and policing models** (IEEE 802.1Qcw): TAS gate control lists, preemption classes, and PSFP filters, gates, and meters. [Unverified] Confirm the exact set of features covered by each published revision.
- **UNI model** (`ieee802-dot1q-tsn-config-uni`, IEEE 802.1Qcc): Talker/Listener groups and status.
- **CUC-CNC model** (IEEE 802.1Qdj).
- **FRER model** (IEEE 802.1CB YANG): sequence generation, recovery, and stream identification tables.
- **gPTP model** (IEEE 802.1AS YANG): time synchronization instances.

NETCONF features worth using in practice: a **candidate datastore** with `commit` for atomic multi-device changes, **confirmed commit** (automatic rollback if the controller does not confirm), and **notifications** for link or schedule events.

On Linux-based bridges and CNC prototypes, sysrepo with Netopeer2 is a common NETCONF server stack, and the `mrpd` daemon from OpenAvnu is a commonly used MRP/MSRP implementation. [Unverified] Project maintenance status and feature coverage vary; check the repositories before adopting them.

### Industrial Profile: IEC/IEEE 60802

The **TSN Profile for Industrial Automation** selects TSN features and options so devices from different vendors interoperate. IEC/IEEE 60802:2026 defines TSN profiles for industrial automation by choosing features, options, defaults, protocols, and procedures for bridges, end stations, and LANs. It also specifies YANG modules for a digital data sheet and for remote procedure calls and actions needed by industrial networks. Published in mid-2026, it targets centralized configuration with a CNC [Inference, based on its emphasis on YANG RPCs and device data sheets]. Industrial application protocols layered on TSN (for example OPC UA based field-level communication) generally pair with CUC-style configuration, though the details are protocol-specific. [scc-ccn](https://scc-ccn.ca/standardsdb/standards/2058859)

### Choosing a Model for Robotics and Automation

| Scenario | Suggested model | Rationale |
| --- | --- | --- |
| Multi-axis robot cell with cyclic motion control, vision, and safety | Fully centralized | Needs coordinated TAS windows, PSFP, and optional FRER with auditable latency |
| Small sensor/audio network with dynamic devices | Fully distributed | Plug-and-play, CBS-class guarantees are sufficient |
| Mixed legacy and TSN network migrating gradually | Centralized network / distributed user | Keeps end-station signaling while centralizing bridge control |
| Automotive/aerospace profiles | Follow the applicable profile | Profiles constrain the model and features |

Design flow:

1. Inventory streams: period, frame size, deadline, jitter tolerance, redundancy need.
2. Pick the model and confirm every bridge and end station supports the needed YANG modules or MSRP.
3. Ensure time synchronization (gPTP) is stable before enabling any scheduled traffic.
4. Reserve conservatively: keep total class bandwidth within the configured limit and leave headroom for best-effort and network control.
5. Apply configuration transactionally and verify the resulting operational state, not only the intended state.
6. Monitor for topology changes and re-run configuration when links fail.

### Security Considerations

- Protect management access with SSH/TLS, certificate or key-based authentication, and NACM roles; restrict who can change schedules.
- Treat MSRP/MRP as untrusted at the edge: use port access control, SRP domain boundary ports, and ingress policing (PSFP) so a rogue Talker cannot consume reserved bandwidth.
- Consider MACsec (IEEE 802.1AE) for link protection, noting that it adds per-frame overhead that must be included in `MaxFrameSize` and bandwidth calculations.
- A compromised CNC can reprogram the whole network; harden, redundantly deploy, and audit it.

### Troubleshooting

- **Stream request rejected:** read the failure code. Typical causes are insufficient class bandwidth, a StreamID or destination address collision, a latency bound exceeded, or a bridge on the path that lacks the required capability.
- **Schedule appears correct but latency is wrong:** check that gPTP is locked on every device, that base times are in the future and identical in meaning, and that the PCP-to-traffic-class mapping is consistent on every hop.
- **Reservations vanish periodically (MSRP):** inspect MRP timers and LeaveAll behavior, spanning-tree topology changes, and links that flap.
- **Device rejects NETCONF edits:** the device may implement a different YANG module revision or a subset of features; read its advertised capabilities and supported feature list first.
- **FRER not effective:** verify `NumSeamlessTrees` paths are truly disjoint and that the elimination point sits where the paths merge.
- Behavior may vary across vendors, firmware versions, and YANG module revisions, so validate with hardware timestamps on the target system.

**Conclusion**

Stream reservation and configuration models determine how TSN guarantees are established. MSRP over MRP gives dynamic, class-level reservations in a fully distributed network. IEEE 802.1Qcc adds the centralized-network and fully centralized models, in which a CNC (and a CUC) computes paths, schedules, and shaper and filter parameters from a global view and programs devices through NETCONF/YANG. For robotics and automation, the fully centralized model, as used by industrial profiles, offers the most predictable and verifiable behavior, while the distributed model remains useful for small or dynamic networks.

**Related Topics**

- Time-Aware Shaper gate control list synthesis and guard-band sizing
- Per-Stream Filtering and Policing (IEEE 802.1Qci) configuration
- Frame Replication and Elimination for Reliability (IEEE 802.1CB) planning and YANG model
- Link-local Registration Protocol (IEEE 802.1CS)
- NETCONF, RESTCONF, and YANG tooling (sysrepo, Netopeer2)
- CNC scheduling algorithms (ILP, SMT, heuristics) and network calculus verification
- TSN security: MACsec (IEEE 802.1AE) and port-based access control
- OPC UA and fieldbus-over-TSN integration with CUC functionality