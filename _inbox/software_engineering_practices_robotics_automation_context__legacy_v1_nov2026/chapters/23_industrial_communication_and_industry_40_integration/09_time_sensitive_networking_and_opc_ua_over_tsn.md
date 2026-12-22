## Time Sensitive Networking and OPC UA over TSN


### Introduction

Robotic cells, motion-control systems, and automated production lines need communication with **bounded latency, low jitter, precise time synchronization, and high availability**. Historically these properties came from fieldbuses and proprietary real-time Ethernet variants (PROFINET IRT, EtherCAT, POWERLINK, SERCOS III, CC-Link IE). Each has its own hardware, stack, and engineering tools, and they coexist poorly with standard IT traffic.

**Time Sensitive Networking (TSN)** is a family of IEEE 802.1 and IEEE 802.3 standards that adds deterministic services to standard switched Ethernet at Layer 2. It provides:

- A common time base across all devices.
- Scheduled and shaped traffic with bounded latency.
- Frame preemption.
- Seamless redundancy.
- Per-stream policing.
- Standardized configuration through YANG models.

**OPC UA** is a vendor-neutral, platform-independent standard (IEC 62541) for information modeling and communication. Its **Publish/Subscribe (PubSub) model (OPC UA Part 14)** distributes data without per-client connections, which makes it well suited to cyclic, multicast-style control traffic. **OPC UA over TSN** binds OPC UA PubSub message streams to TSN streams. It is the foundation of the OPC Foundation's **OPC UA FX (Field eXchange)** specification for controller-to-controller and controller-to-device communication.

**Key Points**

- TSN gives **deterministic transport**: time sync, scheduling and shaping, reliability, and configuration.
- OPC UA gives **semantics and interoperability**: information models, discovery, security, and engineering metadata.
- OPC UA over TSN means one converged network carries hard real-time control, soft real-time data, video, diagnostics, and IT traffic.
- Real-time guarantees depend on correct end-to-end configuration. A single non-TSN bridge, a wrong priority mapping, or an unsynchronized clock can invalidate the guarantees.
- Behavior, feature availability, and limits (gate list sizes, queue counts, timestamp accuracy) vary by hardware, firmware, and specification version.

### Comparison with Legacy Real-Time Ethernet

| Aspect | Classic fieldbus / RTE | TSN-based (OPC UA over TSN) |
| --- | --- | --- |
| Infrastructure | Dedicated or vendor-specific hardware and stacks | Standard Ethernet MACs and TSN-capable bridges |
| Convergence with IT traffic | Limited or none | Native (traffic classes, shaping, policing) |
| Time sync | Protocol specific (e.g., IRT sync, EtherCAT DC) | IEEE 802.1AS (gPTP) |
| Redundancy | Ring protocols (MRP, DLR, HSR/PRP) | FRER (IEEE 802.1CB), plus legacy mechanisms where needed |
| Configuration | Vendor engineering tools | CUC/CNC models (IEEE 802.1Qcc), YANG/NETCONF |
| Semantics | Device profiles (GSD, ESI, EDS) | OPC UA information models and companion specifications |
| Multi-vendor interoperability | Within one ecosystem | Cross-ecosystem (goal of OPC UA FX and IEC/IEEE 60802) |

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif">
<title>OPC UA over TSN Layered Architecture (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">OPC UA over TSN Layered Architecture (svg_diagram)</text>
<rect x="40" y="50" width="520" height="52" rx="6" fill="#e8f0fe" stroke="#555555" />
<text x="300" y="81" text-anchor="middle" font-size="13" fill="#111111">Application: robot controller, PLC runtime, drive firmware</text>
<rect x="40" y="110" width="520" height="52" rx="6" fill="#d2e3fc" stroke="#555555" />
<text x="300" y="141" text-anchor="middle" font-size="13" fill="#111111">OPC UA FX and Information Models (Parts 3, 5, 80-series, companion specs)</text>
<rect x="40" y="170" width="520" height="52" rx="6" fill="#b6d4fa" stroke="#555555" />
<text x="300" y="201" text-anchor="middle" font-size="13" fill="#111111">OPC UA PubSub (Part 14): WriterGroup, ReaderGroup, UADP encoding</text>
<rect x="40" y="230" width="520" height="52" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="300" y="261" text-anchor="middle" font-size="13" fill="#111111">Transport mapping: opc.eth (EtherType 0xB62C) or opc.udp</text>
<rect x="40" y="290" width="520" height="52" rx="6" fill="#f9cf9a" stroke="#555555" />
<text x="300" y="312" text-anchor="middle" font-size="13" fill="#111111">TSN: 802.1AS time sync | 802.1Qbv, Qbu, Qch, Qcr, Qav shaping</text>
<text x="300" y="331" text-anchor="middle" font-size="13" fill="#111111">802.1CB FRER | 802.1Qci PSFP | 802.1Qcc configuration</text>
<rect x="40" y="350" width="520" height="52" rx="6" fill="#e0e0e0" stroke="#555555" />
<text x="300" y="381" text-anchor="middle" font-size="13" fill="#111111">Ethernet MAC/PHY with hardware timestamping (IEEE 802.3, 802.3br)</text>
<rect x="590" y="110" width="150" height="232" rx="6" fill="#f3e5f5" stroke="#555555" />
<text x="665" y="136" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Management plane</text>
<text x="665" y="170" text-anchor="middle" font-size="12" fill="#111111">CUC (user config)</text>
<text x="665" y="196" text-anchor="middle" font-size="12" fill="#111111">CNC (network config)</text>
<text x="665" y="222" text-anchor="middle" font-size="12" fill="#111111">NETCONF / YANG</text>
<text x="665" y="248" text-anchor="middle" font-size="12" fill="#111111">OPC UA client/server</text>
<text x="665" y="274" text-anchor="middle" font-size="12" fill="#111111">LLDP topology</text>
<line x1="590" y1="136" x2="560" y2="136" stroke="#555555" stroke-width="1.5" />
<line x1="590" y1="316" x2="560" y2="316" stroke="#555555" stroke-width="1.5" />
</svg>

### TSN Standards Landscape

Most TSN amendments have been consolidated into the base **IEEE 802.1Q** standard (2018 and 2022 editions). 802.1AS, 802.1CB, and the 802.3br preemption mechanism are published as separate documents.

| Function | Standard | Purpose |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS-2020 (gPTP) | Layer 2 profile of IEEE 1588 using peer-delay measurement; supports multiple time domains and redundant grandmasters |
| Scheduled traffic | IEEE 802.1Qbv | Time-Aware Shaper (TAS) with per-queue transmission gates |
| Frame preemption | IEEE 802.1Qbu + IEEE 802.3br | Express frames interrupt preemptable frames |
| Credit-based shaping | IEEE 802.1Qav | Bandwidth-reserved, smoothed streams (audio/video heritage) |
| Cyclic queuing | IEEE 802.1Qch (CQF) | Ping-pong buffering with bounded latency |
| Async shaping | IEEE 802.1Qcr (ATS) | Per-stream shaping without global time |
| Per-stream filtering and policing | IEEE 802.1Qci (PSFP) | Stream filters, stream gates, flow meters |
| Frame replication and elimination | IEEE 802.1CB (FRER) | Seamless redundancy over disjoint paths |
| Path control | IEEE 802.1Qca | Explicit path control and reservation |
| Stream reservation | IEEE 802.1Qat (SRP) | Distributed reservation |
| Configuration models | IEEE 802.1Qcc | Fully distributed, centralized network/distributed user, and fully centralized models |
| YANG data models | IEEE 802.1Qcp, 802.1Qcw, 802.1AS YANG, 802.1CB YANG | Standard management of bridges and end stations |
| Link-local registration | IEEE 802.1CS (LRP) | Scalable registration for distributed configuration |
| Resource allocation | IEEE 802.1Qdd (RAP) | Resource Allocation Protocol |
| Industrial profile | IEC/IEEE 60802 | TSN profile for industrial automation |
| Other profiles | IEEE 802.1BA, 802.1DG, 802.1DP | AV bridging, automotive, aerospace |

[Unverified] The publication status of IEC/IEEE 60802 and some newer amendments (e.g., 802.1Qdd, 802.1Qdj) changes over time. Check the IEEE and IEC catalogs for current status.

### Time Synchronization: gPTP (IEEE 802.1AS)

**Precision Time Protocol (PTP)**, defined in IEEE 1588, distributes time with sub-microsecond accuracy. **gPTP** is the 802.1AS profile used by TSN, with these properties:

- **Layer 2 only.** Frames use EtherType `0x88F7` and the link-local multicast address `01-80-C2-00-00-0E`, so they are never forwarded by bridges. Each bridge terminates and regenerates timing information.
- **Peer-to-peer delay mechanism only.** Each link's propagation delay is measured independently with `Pdelay_Req`, `Pdelay_Resp`, and `Pdelay_Resp_Follow_Up`.
- **Hardware timestamping** at the PHY or MAC is required for good accuracy.
- **Best Master Clock Algorithm (BMCA)** selects the grandmaster. 802.1AS-2020 adds support for multiple domains and redundant grandmasters and paths.
- **Timescale:** the PTP epoch (TAI-based, no leap seconds). On Linux this corresponds to `CLOCK_TAI` on a synchronized system.

For one link, let the requester send `Pdelay_Req` at $t_1$. The responder receives it at $t_2$, sends the response at $t_3$, and the requester receives it at $t_4$. With neighbor rate ratio $r$ (responder frequency relative to requester), the mean link delay is:

$$d = \frac{(t_4 - t_1) - r\,(t_3 - t_2)}{2}$$

As Sync information crosses a bridge, the bridge adds its residence time (scaled by the rate ratio) plus the upstream link delay to the correction field. The result is that each device computes a time offset to the grandmaster of the form:

$$\text{offset} = t_{\text{local,rx}} - (t_{\text{origin}} + \text{correction})$$

**Accuracy.** gPTP was designed for about 1 µs over 7 hops in AV use cases. Industrial profiles target tighter bounds and more hops. [Inference] Achievable accuracy ranges from tens of nanoseconds to a few microseconds, depending on hardware timestamp resolution, oscillator quality, Sync interval, and topology depth.

**Example: Linux gPTP with linuxptp**

```ini
# /etc/linuxptp/gptp-endstation.cfg (excerpt; compare with the gPTP.cfg shipped with linuxptp)
[global]
gmCapable            0
priority1            248
priority2            248
domainNumber         0
transportSpecific    0x1
network_transport    L2
delay_mechanism      P2P
ptp_dst_mac          01:80:C2:00:00:0E
logSyncInterval      -3
logAnnounceInterval  0
syncReceiptTimeout   3
neighborPropDelayThresh 800
assume_two_step      1
follow_up_info       1
```

```bash
# Verify hardware timestamping capability
ethtool -T eth0

# Run gPTP on eth0 with hardware timestamps, logging to stdout
sudo ptp4l -i eth0 -f /etc/linuxptp/gptp-endstation.cfg -H -m

# Synchronize the system clock from the NIC's PTP hardware clock (PHC);
# transportSpecific=1 matches gPTP, -w waits for ptp4l
sudo phc2sys -s eth0 -c CLOCK_REALTIME --transportSpecific=1 -w -m
```

**Output** (illustrative)



```
ptp4l[1021.221]: selected best master clock 0a1b2c.fffe.3d4e5f
ptp4l[1021.222]: port 1: LISTENING to UNCALIBRATED on RS_SLAVE
ptp4l[1022.851]: master offset  -37 s2 freq   +1203 path delay   742
ptp4l[1023.101]: master offset   12 s2 freq   +1219 path delay   741
```

`s2` indicates the servo is locked (`s0` unlocked, `s1` stepping the clock). Offsets and path delay are in nanoseconds.

### Traffic Classes, Queues, and Shaping

#### VLAN Priority and Traffic Classes

An **IEEE 802.1Q VLAN tag** is a 4-byte field in the Ethernet header: TPID `0x8100`, a 3-bit **Priority Code Point (PCP)**, a 1-bit Drop Eligible Indicator (DEI), and a 12-bit VLAN ID (VID). Bridges map PCP values to **traffic classes**, each served by an egress queue. A port supports up to 8 queues. Each bridge has a PCP-to-traffic-class mapping table, and an inconsistent mapping anywhere on the path silently breaks QoS.

The **transmission selection algorithm** per queue can be strict priority, credit-based shaper (CBS), Enhanced Transmission Selection (ETS), or asynchronous traffic shaping (ATS).

#### Time-Aware Shaper (IEEE 802.1Qbv)

The TAS places a **gate** in front of each egress queue. A cyclic **Gate Control List (GCL)** specifies, for each time interval, which gates are open. All bridges and talkers synchronized by gPTP follow the same cycle.

GCL parameters:

- **Base time:** the absolute start of a reference cycle.
- **Cycle time** $T_c$.
- **Entries:** `(operation, gate state bitmask, time interval)`.

If the current time $t$ is later than the base time $t_{\text{base}}$, the start of the next cycle is:

$$t_{\text{next}} = t_{\text{base}} + \left\lceil \frac{t - t_{\text{base}}}{T_c} \right\rceil T_c$$

Bridges keep an **admin** configuration and an **oper** (active) configuration. A `config-change` flag atomically activates the new schedule at a future cycle boundary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" font-family="Arial, Helvetica, sans-serif">
<title>Time-Aware Shaper Gate Schedule over One 1000 us Cycle (svg_diagram)</title>
<rect width="780" height="290" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">TAS Gate Schedule over One 1000 us Cycle (svg_diagram)</text>
<text x="10" y="95" font-size="13" fill="#111111">TC7 (scheduled)</text>
<text x="10" y="145" font-size="13" fill="#111111">TC5-6 (cyclic)</text>
<text x="10" y="195" font-size="13" fill="#111111">TC0-4 (other)</text>
<rect x="150" y="70" width="600" height="38" fill="#eeeeee" stroke="#999999" />
<rect x="150" y="120" width="600" height="38" fill="#eeeeee" stroke="#999999" />
<rect x="150" y="170" width="600" height="38" fill="#eeeeee" stroke="#999999" />
<rect x="150" y="70" width="60" height="38" fill="#2e7d32" />
<text x="180" y="94" text-anchor="middle" font-size="12" fill="#ffffff">open</text>
<rect x="210" y="120" width="180" height="38" fill="#1565c0" />
<text x="300" y="144" text-anchor="middle" font-size="12" fill="#ffffff">open 100-400 us</text>
<rect x="390" y="170" width="352" height="38" fill="#ef6c00" />
<text x="566" y="194" text-anchor="middle" font-size="12" fill="#ffffff">open 400-987 us</text>
<rect x="742" y="170" width="8" height="38" fill="#c62828" />
<line x1="150" y1="215" x2="150" y2="230" stroke="#111111" />
<line x1="210" y1="215" x2="210" y2="230" stroke="#111111" />
<line x1="390" y1="215" x2="390" y2="230" stroke="#111111" />
<line x1="742" y1="215" x2="742" y2="230" stroke="#111111" />
<line x1="750" y1="215" x2="750" y2="230" stroke="#111111" />
<text x="150" y="246" text-anchor="middle" font-size="12" fill="#111111">0</text>
<text x="210" y="246" text-anchor="middle" font-size="12" fill="#111111">100</text>
<text x="390" y="246" text-anchor="middle" font-size="12" fill="#111111">400</text>
<text x="735" y="246" text-anchor="middle" font-size="12" fill="#111111">987</text>
<text x="760" y="246" text-anchor="middle" font-size="12" fill="#111111">1000</text>
<text x="450" y="272" text-anchor="middle" font-size="12" fill="#111111">Red segment = guard band (about 13 us): TC0-4 gate closes so a maximum-size frame cannot overrun the next TC7 window</text>
</svg>

**Guard band.** Without preemption, a lower-priority frame that starts transmitting just before a protected window would delay it. The guard band prevents this by closing lower-priority gates early. For a maximum frame length $L_{\max}$ (octets, including VLAN tag and FCS) and link rate $R$ (bit/s), the guard band must cover:

$$T_{\text{guard}} \ge \frac{8\,(L_{\max} + 20)}{R}$$

The 20 octets are preamble, SFD, and inter-frame gap. For a 1522-octet frame at 1 Gbit/s this is $\frac{8 \times 1542}{10^9} \approx 12.3\,\mu s$. At 100 Mbit/s it is about $123\,\mu s$, which is why preemption or frame-size limits matter on slower links.

#### Frame Preemption (IEEE 802.1Qbu and IEEE 802.3br)

Preemption splits the MAC into an **express MAC (eMAC)** and a **preemptable MAC (pMAC)**. An express frame can interrupt a preemptable frame mid-transmission, and the interrupted frame resumes in later fragments.

- Fragments are carried in **mPackets** with Start MPacket Delimiters (SMD-S) and Continuation delimiters (SMD-C). Fragments of one frame are reassembled at the receiving MAC.
- Preemption is **per link, hop-by-hop**. It is enabled only after a **verification** handshake (verify/respond mPackets) shows the link partner supports it.
- A minimum non-final fragment size applies (configurable as 64, 128, 192, or 256 octets), and the remainder must be large enough to form a valid final fragment.
- Each fragment adds overhead (additional header/CRC bytes), so preemption trades some bandwidth efficiency for lower blocking.
- With preemption, worst-case blocking by lower-priority traffic drops from a full maximum-size frame to roughly one minimum fragment plus overhead (on the order of 100 to 150 octets of wire time, depending on configuration). The guard band shrinks accordingly.

TAS can interact with preemption through the GCL operations `Set-And-Hold-MAC` and `Set-And-Release-MAC`, which control the hold and release signals for the preemptable MAC.

#### Credit-Based Shaper (IEEE 802.1Qav)

The CBS smooths bursts and enforces a reserved bandwidth for a class. A credit counter increases at `idleSlope` while frames wait and decreases at `sendSlope` during transmission. Transmission is allowed when credit is non-negative.

$$\text{sendSlope} = \text{idleSlope} - \text{portTransmitRate}$$

CBS provides bounded (not zero-jitter) latency. It suits video, audio, and soft real-time streams, but not tight motion-control cycles.

#### Cyclic Queuing and Forwarding (IEEE 802.1Qch)

CQF uses two buffers per class at each egress port. In each cycle of length $T$, one buffer receives while the other transmits, and the roles swap every cycle. For $h$ hops, the commonly cited end-to-end latency bounds are:

$$(h-1)\,T + d_{\min} \;\le\; L \;\le\; (h+1)\,T + d_{\max}$$

Here $d_{\min}$ and $d_{\max}$ are the minimum and maximum per-path forwarding and propagation delays. CQF needs synchronized cycles but no per-stream schedule computation. It trades latency (a multiple of $T$) for simple configuration.

#### Asynchronous Traffic Shaping (IEEE 802.1Qcr)

ATS shapes each stream with a per-stream token bucket (committed information rate and committed burst size) and an urgency-based scheduler. It does **not** require network-wide time synchronization and handles mixed periodic and sporadic traffic well, but offers weaker jitter guarantees than TAS.

#### Choosing a Mechanism

```mermaid
flowchart TD
    A[New traffic stream] --> B{Hard deadline and synchronized end stations?}
    B -- Yes --> C[Qbv time-aware shaper with gPTP]
    B -- No --> D{Bounded latency needed without global time?}
    D -- Yes --> E[ATS or CQF]
    D -- No --> F{Bandwidth reservation for audio or video style streams?}
    F -- Yes --> G[Credit-based shaper]
    F -- No --> H[Strict priority or best effort]
    C --> I{Large frames blocking the protected window?}
    I -- Yes --> J[Add frame preemption 802.1Qbu with 802.3br]
    I -- No --> K[Guard band is sufficient]
    C --> L{Frame loss intolerable?}
    L -- Yes --> M[Add FRER 802.1CB and PSFP 802.1Qci]
    L -- No --> N[Single path is acceptable]
```

| Mechanism | Needs global time | Latency bound | Config effort | Typical use |
| --- | --- | --- | --- | --- |
| TAS (Qbv) | Yes | Tight, near-zero queuing | High (schedule synthesis) | Isochronous motion control |
| TAS + preemption | Yes | Tightest on slow links | High | Mixed traffic on 100 Mbit/s links |
| CQF (Qch) | Yes (cycle alignment) | Multiple of cycle time | Low to medium | Medium-rate periodic traffic |
| ATS (Qcr) | No | Bounded, looser | Medium | Mixed periodic/sporadic traffic |
| CBS (Qav) | No | Bounded, load dependent | Low | Audio/video, soft real-time |
| Strict priority | No | Not guaranteed under load | None | Alarms, best effort |

### Ingress Control and Reliability

#### Per-Stream Filtering and Policing (IEEE 802.1Qci)

PSFP protects the network from misbehaving talkers ("babbling idiots") and from configuration errors. It has three components:

- **Stream filters** match frames by stream handle, priority, and size limits.
- **Stream gates** open and close on their own gate control list, passing a stream only inside its scheduled arrival window. They can also assign an Internal Priority Value (IPV).
- **Flow meters** apply token-bucket policing with color marking and can drop or mark nonconforming frames.

#### Frame Replication and Elimination for Reliability (IEEE 802.1CB)

FRER sends duplicate copies of each frame over disjoint paths and eliminates duplicates at a merge point, so a single link or node failure causes **zero recovery time**.

- **Stream identification** maps frames to stream handles (null stream identification by destination MAC and VLAN, source MAC, or IP-based identification).
- **Sequence generation** adds a Redundancy Tag (R-TAG, EtherType `0xF1C1`) with a sequence number.
- **Replication** duplicates frames toward multiple egress ports.
- **Elimination** discards duplicates using the **Vector Recovery** or **Match Recovery** algorithm.

FRER consumes bandwidth on every path, so reserve capacity for it in the schedule. It complements, rather than replaces, ring protocols in brownfield networks.

### Stream Configuration and Management

A TSN **stream** is a unicast or multicast flow from one **talker** to one or more **listeners**, characterized by a traffic specification (TSpec): interval, maximum frames per interval, maximum frame size, and a required maximum end-to-end latency.

IEEE 802.1Qcc defines three configuration models:

1. **Fully distributed:** talkers and listeners signal requirements with SRP, and bridges reserve resources hop-by-hop.
2. **Centralized network, distributed user:** a **Centralized Network Configuration (CNC)** entity configures bridges, while end stations still signal via SRP.
3. **Fully centralized:** a **Centralized User Configuration (CUC)** collects end-station requirements and a CNC computes and applies network configuration. Industrial deployments mostly use this model.

```mermaid
sequenceDiagram
    participant TK as Talker Publisher
    participant LT as Listener Subscriber
    participant CUC as CUC
    participant CNC as CNC
    participant SW as TSN Bridges
    TK->>CUC: Capabilities and TSpec with interval and max frame size
    LT->>CUC: Stream requirements with max latency
    CUC->>CNC: Join request with talker and listener groups
    CNC->>SW: Discover topology and capabilities with LLDP and YANG
    CNC->>CNC: Compute paths and gate schedules
    CNC->>SW: Configure Qbv and Qci and CB via NETCONF
    CNC-->>CUC: Result with MAC and VLAN and PCP and transmit offset
    CUC-->>TK: Apply transmit window and stream parameters
    CUC-->>LT: Apply receive parameters
    TK->>LT: Cyclic stream through scheduled bridges
```

#### Schedule Synthesis

Computing the gate schedule is a constrained scheduling problem. Let $o_{s,\ell}$ be the transmission offset of stream $s$ on link $\ell$, $d_{s,\ell}$ its transmission duration, and $H$ the hyperperiod (least common multiple of all stream periods). The standard constraints are:

- **No overlap on a link** (for two streams $s$ and $s'$ sharing link $\ell$):

$$o_{s,\ell} + d_{s,\ell} \le o_{s',\ell} \;\;\lor\;\; o_{s',\ell} + d_{s',\ell} \le o_{s,\ell}$$

- **Path causality** (frame must be received before being forwarded):

$$o_{s,\ell_{k+1}} \ge o_{s,\ell_k} + d_{s,\ell_k} + \delta_{\text{prop}} + \delta_{\text{proc}}$$

- **Deadline** (end-to-end latency bound $D_s$): last-link completion minus first-link offset $\le D_s$.

Solvers use SMT, ILP, constraint programming, or heuristics, and the problem is NP-hard in general. Larger networks use incremental or heuristic scheduling and can leave slack for later stream additions.

#### YANG and NETCONF Example

Bridges expose Qbv, Qci, and frame preemption configuration through YANG modules (e.g., `ieee802-dot1q-sched`). The following is **illustrative and simplified**. Verify names, namespaces, and revisions against the YANG modules your device supports.

```xml
<config xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
    <interface>
      <name>swp1</name>
      <bridge-port xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-bridge">
        <gate-parameter-table xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
          <gate-enabled>true</gate-enabled>
          <admin-gate-states>255</admin-gate-states>
          <admin-control-list>
            <gate-control-entry>
              <index>0</index>
              <operation-name>set-gate-states</operation-name>
              <time-interval-value>100000</time-interval-value>
              <gate-states-value>128</gate-states-value>
            </gate-control-entry>
            <gate-control-entry>
              <index>1</index>
              <operation-name>set-gate-states</operation-name>
              <time-interval-value>900000</time-interval-value>
              <gate-states-value>127</gate-states-value>
            </gate-control-entry>
          </admin-control-list>
          <admin-cycle-time>
            <numerator>1000000</numerator>
            <denominator>1000000000</denominator>
          </admin-cycle-time>
          <config-change>true</config-change>
        </gate-parameter-table>
      </bridge-port>
    </interface>
  </interfaces>
</config>
```

Here gate state `128` (`0b10000000`) opens only the queue for traffic class 7 for 100 µs, and `127` opens traffic classes 0 to 6 for the remaining 900 µs of a 1 ms cycle. A real configuration also sets the admin base time and accounts for the guard band.

### Latency Budgeting

For a frame traversing multiple hops, per-hop delay is:

$$d_{\text{hop}} = d_{\text{proc}} + d_{\text{queue}} + d_{\text{tx}} + d_{\text{prop}}, \qquad d_{\text{tx}} = \frac{8L}{R}$$

For scheduled TAS traffic with a correct schedule, $d_{\text{queue}}$ is zero by construction apart from the deliberate wait for the gate to open. For non-scheduled traffic under strict priority, the worst-case blocking from one lower-priority frame is $B = \frac{8(L_{\max}+20)}{R}$ without preemption.

**Example**

Cyclic stream, 1 ms period, 100 Mbit/s links, one talker, three bridges, and one listener (four links). The illustrative frame is 14 B Ethernet header + 4 B VLAN tag + 30 B UADP headers + 100 B payload + 4 B FCS = 152 B, plus 20 B preamble/IFG, so 172 B on the wire.

- Transmission time per link: $\frac{172 \times 8}{10^8} = 13.76\,\mu s$.
- Four transmissions: $4 \times 13.76 = 55.04\,\mu s$.
- Propagation (100 m per link at about 5 ns/m): $4 \times 0.5 = 2\,\mu s$.
- Bridge processing (assumed 3 µs each, vendor dependent): $3 \times 3 = 9\,\mu s$.
- Total: about $66\,\mu s$, with zero queuing delay if the schedule is aligned.
- Link utilization for this stream: $\frac{13.76}{1000} \approx 1.4\%$.

### OPC UA PubSub Fundamentals

OPC UA supports two communication paradigms. **Client/Server** uses sessions over TCP (binary encoding, secure channel) and suits configuration, diagnostics, and browsing. **PubSub (Part 14)** uses connectionless, one-to-many data distribution and suits cyclic real-time exchange.

PubSub concepts:

- **Publisher** and **Subscriber** exchange **NetworkMessages** carrying one or more **DataSetMessages**.
- **PublishedDataSet:** the set of variables (fields) to publish. **DataSetWriter:** serializes a DataSet into DataSetMessages.
- **WriterGroup:** a group of DataSetWriters sharing publishing interval, priority, and message settings. It generates NetworkMessages.
- **ReaderGroup / DataSetReader:** the subscriber-side counterparts that filter by PublisherId, WriterGroupId, and DataSetWriterId.
- **PubSubConnection:** binds a transport address to groups.
- **Message mappings:** **UADP** (compact binary, used for real-time) and JSON.
- **Transport mappings:** `opc.udp` (UDP, unicast/multicast), `opc.eth` (Ethernet Layer 2, EtherType `0xB62C`), plus brokered MQTT and AMQP for non-real-time and cloud paths.

**UADP NetworkMessage** layout (fields optional, controlled by a content mask):

| Section | Content |
| --- | --- |
| Header | UADP version and flags, PublisherId |
| GroupHeader | WriterGroupId, GroupVersion, NetworkMessageNumber, SequenceNumber |
| PayloadHeader | Message count, DataSetWriterIds |
| Timestamp | Message timestamp (optional) |
| SecurityHeader | Security group, key info (when signing/encrypting) |
| Payload | DataSetMessages (flags, sequence number, status, version, field data) |
| Footer | Signature (when signing) |

For deterministic operation, publishers use **fixed layout** DataSets with **RawData** field encoding. All fields have constant size, so the message can be pre-built and only the changing bytes updated at known offsets each cycle.

**Security.** Part 14 supports signing and encrypting NetworkMessages (AES-CTR with HMAC-SHA256 signatures in the standard profiles). Keys are distributed per **SecurityGroup** by a **Security Key Service (SKS)**, usually accessed through OPC UA Client/Server methods.

### Binding OPC UA PubSub to TSN

Mapping between PubSub and TSN concepts:

| OPC UA PubSub | TSN concept |
| --- | --- |
| WriterGroup (one NetworkMessage per interval) | Talker stream |
| ReaderGroup / DataSetReader | Listener |
| `PublishingInterval` | TSpec interval |
| Max NetworkMessage size | TSpec max frame size |
| Destination multicast MAC + VLAN ID (in `opc.eth` URL) | Stream identification (null stream ID) |
| PCP in `opc.eth` URL / group priority | Traffic class |
| `PublishingOffset` / `SamplingOffset` | Talker transmit offset within the cycle (gate window) |
| `ReceiveOffset` / `ProcessingOffset` | Listener expected arrival and processing deadline |
| `MessageReceiveTimeout` | Listener timeout and failure detection |

Field names above follow the Part 14 time-related settings. Exact DataType names and available QoS configuration structures differ between specification versions, so consult the current Part 14 and the OPC UA FX parts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 230" width="780" height="230" font-family="Arial, Helvetica, sans-serif">
<title>OPC UA PubSub Ethernet Frame (opc.eth) (svg_diagram)</title>
<rect width="780" height="230" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">OPC UA PubSub Ethernet Frame (opc.eth) (svg_diagram)</text>
<rect x="20" y="50" width="70" height="56" fill="#e8f0fe" stroke="#333333" />
<text x="55" y="75" text-anchor="middle" font-size="12" fill="#111111">Dst MAC</text>
<text x="55" y="93" text-anchor="middle" font-size="11" fill="#111111">6 B</text>
<rect x="90" y="50" width="70" height="56" fill="#e8f0fe" stroke="#333333" />
<text x="125" y="75" text-anchor="middle" font-size="12" fill="#111111">Src MAC</text>
<text x="125" y="93" text-anchor="middle" font-size="11" fill="#111111">6 B</text>
<rect x="160" y="50" width="100" height="56" fill="#fde7c8" stroke="#333333" />
<text x="210" y="75" text-anchor="middle" font-size="12" fill="#111111">802.1Q Tag</text>
<text x="210" y="93" text-anchor="middle" font-size="11" fill="#111111">4 B</text>
<rect x="260" y="50" width="90" height="56" fill="#e8f0fe" stroke="#333333" />
<text x="305" y="72" text-anchor="middle" font-size="12" fill="#111111">EtherType</text>
<text x="305" y="88" text-anchor="middle" font-size="12" fill="#111111">0xB62C</text>
<rect x="350" y="50" width="300" height="56" fill="#b6d4fa" stroke="#333333" />
<text x="500" y="72" text-anchor="middle" font-size="12" fill="#111111">UADP NetworkMessage</text>
<text x="500" y="90" text-anchor="middle" font-size="11" fill="#111111">headers + DataSetMessages (variable)</text>
<rect x="650" y="50" width="60" height="56" fill="#e0e0e0" stroke="#333333" />
<text x="680" y="75" text-anchor="middle" font-size="12" fill="#111111">FCS</text>
<text x="680" y="93" text-anchor="middle" font-size="11" fill="#111111">4 B</text>
<text x="20" y="140" font-size="12" fill="#111111">802.1Q tag = TPID 0x8100 (16 bits) + PCP (3 bits) + DEI (1 bit) + VID (12 bits)</text>
<text x="20" y="162" font-size="12" fill="#111111">Destination MAC + VID identify the stream; PCP selects the traffic class and queue</text>
<text x="20" y="184" font-size="12" fill="#111111">Preamble, SFD, and inter-frame gap (20 B on the wire) are not part of the frame but count toward link time</text>
</svg>

**opc.eth URL.** The Ethernet address form is `opc.eth://<destination-MAC>[:<VID>.<PCP>]`, for example `opc.eth://01-00-5E-7F-00-01:8.3` (VLAN ID 8, PCP 3).

**opc.udp.** UDP mapping adds IP and UDP headers (28 bytes for IPv4) but allows routing across subnets. TSN stream identification then uses IP-based stream identification, which requires bridge support. Layer 2 (`opc.eth`) is the most common choice for the tightest cycles.

#### Time-Aware Publishing

A time-triggered cycle ties the application to the network schedule:

| Stage | Timing (cycle start $t_0$) | Purpose |
| --- | --- | --- |
| Sample inputs | $t_0 + \text{SamplingOffset}$ | Capture fresh process data |
| Prepare message | Before $t_0 + \text{PublishingOffset}$ | Update fixed-layout buffer, hand to NIC queue |
| Transmit | $t_0 + \text{PublishingOffset}$ | Aligned to the stream's gate window |
| Receive | Around $t_0 + \text{ReceiveOffset}$ | Subscriber expects frame |
| Apply and compute | By $t_0 + \text{ProcessingOffset}$ | Control law uses the data |

Design rule: the message must be queued **before** its gate opens. A late message either waits a full cycle or is dropped when launch-time hardware enforces its transmit timestamp.

**Client/Server traffic** (TCP) is not deterministic and belongs in best-effort or a reserved soft real-time class. Use it for configuration, diagnostics, and non-cyclic data, not for the control loop.

### OPC UA FX (Field eXchange)

**OPC UA FX (UAFX)** is the OPC Foundation's specification for cross-vendor communication between controllers (C2C), controllers and field devices (C2D), and devices (D2D). It grew out of the Field Level Communications initiative, is specified in the OPC 10000-8x series of parts, and is accompanied by conformance profiles and certification. [Unverified] Consult the OPC Foundation for the exact part numbers, titles, and current release.

Key concepts:

- **AutomationComponent:** a logical device or controller, represented in the address space and containing one or more **FunctionalEntities** (units of application functionality such as a drive axis or I/O block). **Assets** represent the physical hardware.
- **ConnectionManager:** an object with methods such as `EstablishConnections` and `CloseConnections`. A engineering tool or controller invokes these over Client/Server to set up **connections** between the data endpoints of two AutomationComponents.
- **ConnectionEndpoints:** typed inputs and outputs. Connected endpoints are exchanged cyclically using **PubSub (UADP)**, over TSN where hard real-time is required.
- **Mixed communication model:** Client/Server for configuration, diagnostics, and acyclic services; PubSub for cyclic data; optional safety layers (see OPC UA Safety) and security as defined by OPC UA.
- **Network configuration:** TSN configuration (CUC/CNC interaction, stream parameters) is described in the networking-related parts of the UAFX specification.

Typical use for robotics: a cell controller establishes cyclic connections from a PLC runtime to servo drives and an I/O island, plus controller-to-controller connections to a neighboring robot or conveyor controller, using one engineering workflow independent of vendor.

### Implementation Guide (Linux End Station)

**Prerequisites:** a NIC with hardware timestamping, a PHC, and TSN offloads (e.g., Intel i225/i226 and others; check driver and kernel support), a real-time-capable kernel (PREEMPT_RT recommended), and a TSN-capable switch.

#### Step 1: Isolate Real-Time Resources

```bash
# Kernel command line (example): isolate CPUs 2-3 for the RT application
# isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 intel_idle.max_cstate=0 processor.max_cstate=1

# Pin NIC interrupt and application to isolated cores; set RT priority
sudo chrt -f 80 taskset -c 2 ./pubsub_publisher
```

#### Step 2: Synchronize Clocks

Run `ptp4l` and `phc2sys` as shown in the gPTP section. The TAS and application timers should use `CLOCK_TAI` or the PHC, not an unsynchronized system clock.

#### Step 3: Configure VLAN and PCP Mapping

```bash
# Create VLAN 8 and map socket priority 3 -> PCP 3 on egress
sudo ip link add link eth0 name eth0.8 type vlan id 8 egress-qos-map 3:3
sudo ip link set eth0.8 up
```

#### Step 4: Configure the Time-Aware Shaper with `taprio`

```bash
# 3 traffic classes, 1 ms cycle: TC0 scheduled, TC1 cyclic, TC2 best effort.
# map: socket priority 0..15 -> traffic class. queues: count@offset per class.
# flags 0x2 requests full hardware offload (requires NIC and driver support).
sudo tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1700000000000000000 \
  sched-entry S 01 100000 \
  sched-entry S 02 300000 \
  sched-entry S 04 600000 \
  flags 0x2 \
  clockid CLOCK_TAI
```

The three entries total 1,000,000 ns (1 ms). Gate masks are per traffic class (`01` opens TC0, `02` TC1, `04` TC2). Choose a `base-time` in the near future that is aligned to the cycle and to the other devices' schedules. On hardware without full offload, software `taprio` or `txtime-assist` mode has coarser timing, and behavior varies by driver and kernel version.

**Output** (illustrative)



```
$ tc qdisc show dev eth0
qdisc taprio 100: root refcnt 9 tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2
queues offset 0 count 1 offset 1 count 1 offset 2 count 2
clockid TAI flags 0x2 base-time 1700000000000000000 cycle-time 1000000 cycle-time-extension 0
        index 0 cmd S gatemask 0x1 interval 100000
        index 1 cmd S gatemask 0x2 interval 300000
        index 2 cmd S gatemask 0x4 interval 600000
```

#### Step 5: Enable Frame Preemption (if supported)

```bash
# Requires a recent kernel and ethtool with MAC Merge (mm) support
sudo ethtool --set-mm eth0 pmac-enabled on tx-enabled on verify-enabled on
sudo ethtool --show-mm eth0
```

[Unverified] Command syntax and availability depend on the kernel version, driver, and `ethtool` release. Preemptable queues are selected per priority (for example with `mqprio` or `taprio` options) in releases that support it.

#### Step 6: Application Transmit with Launch Time

```c
#include <linux/net_tstamp.h>
#include <sys/socket.h>
#include <time.h>
#include <string.h>

/* Enable launch-time transmission and set socket priority (maps to a TC via taprio) */
static int setup_socket(int fd, int prio)
{
    struct sock_txtime txt = { .clockid = CLOCK_TAI, .flags = SOF_TXTIME_REPORT_ERRORS };
    if (setsockopt(fd, SOL_SOCKET, SO_TXTIME, &txt, sizeof(txt))) return -1;
    return setsockopt(fd, SOL_SOCKET, SO_PRIORITY, &prio, sizeof(prio));
}

/* Send one frame to be launched at an absolute CLOCK_TAI time (ns) */
static int send_at(int fd, const void *buf, size_t len, uint64_t txtime_ns)
{
    char control[CMSG_SPACE(sizeof(uint64_t))] = {0};
    struct iovec iov = { .iov_base = (void *)buf, .iov_len = len };
    struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1,
                          .msg_control = control, .msg_controllen = sizeof(control) };
    struct cmsghdr *cm = CMSG_FIRSTHDR(&msg);
    cm->cmsg_level = SOL_SOCKET;
    cm->cmsg_type  = SCM_TXTIME;
    cm->cmsg_len   = CMSG_LEN(sizeof(uint64_t));
    memcpy(CMSG_DATA(cm), &txtime_ns, sizeof(uint64_t));
    return sendmsg(fd, &msg, 0);
}
```

A cyclic loop typically sleeps to an absolute wake-up time with `clock_nanosleep(CLOCK_TAI, TIMER_ABSTIME, ...)`, builds the frame, and calls `send_at` with `txtime = cycle_start + publishing_offset`.

#### Step 7: OPC UA PubSub with open62541

The open62541 stack provides PubSub with UADP over Ethernet and real-time-oriented modes (fixed-size DataSets with pre-computed offsets), plus TSN example programs in its repository's real-time PubSub examples. The following is an **illustrative skeleton**. Function names, struct fields, and real-time options differ between open62541 releases, so verify against the release in use.

```c
UA_Server *server = UA_Server_new();
UA_ServerConfig *config = UA_Server_getConfig(server);
UA_ServerConfig_setMinimal(config, 4840, NULL);
UA_ServerConfig_addPubSubTransportLayer(config, UA_PubSubTransportLayerEthernet());

/* Connection: Layer 2, multicast MAC, VLAN 8, PCP 3 */
UA_PubSubConnectionConfig cc;
memset(&cc, 0, sizeof(cc));
cc.name = UA_STRING("TSN-Connection");
cc.transportProfileUri =
    UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-eth-uadp");
cc.enabled = UA_TRUE;
cc.publisherId.numeric = 2234;
UA_NetworkAddressUrlDataType addr = {UA_STRING("eth0"),
                                     UA_STRING("opc.eth://01-00-5E-7F-00-01:8.3")};
UA_Variant_setScalar(&cc.address, &addr, &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
UA_NodeId connId;
UA_Server_addPubSubConnection(server, &cc, &connId);

/* WriterGroup: 1 ms interval, UADP encoding, fixed-size real-time level */
UA_WriterGroupConfig wg;
memset(&wg, 0, sizeof(wg));
wg.name = UA_STRING("TSN-WriterGroup");
wg.publishingInterval = 1.0;               /* milliseconds */
wg.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
wg.writerGroupId = 100;
wg.rtLevel = UA_PUBSUB_RT_FIXED_SIZE;      /* pre-computed message layout */
/* ... add PublishedDataSet (RawData fields), DataSetWriter, then enable the group.
   For hard cycle timing, drive publishing from an external RT timer thread
   aligned to the TAS schedule instead of the default server timer. */
```

### Robotics and Automation Design Patterns

A typical robotic cell traffic plan:

| Traffic | Suggested class | Mechanism |
| --- | --- | --- |
| gPTP | Highest priority, untagged link-local frames | Strict priority (implementation specific) |
| Isochronous motion-control PubSub (250 µs to 1 ms) | TC7, PCP 7 | Qbv window, optionally Qci and FRER |
| Non-isochronous cyclic I/O (2 to 10 ms) | TC6 or TC5 | Qbv window, CQF, or ATS |
| Safety (e.g., OPC UA Safety, black channel) | Same as cyclic class it rides on | Safety layer plus bounded latency and reliability |
| Alarms and events | TC4 | Strict priority |
| Vision, lidar, HMI video | TC3 to TC2 | CBS or best effort with bandwidth cap |
| OPC UA Client/Server, engineering, IT | TC1 to TC0 | Best effort |

Integration points for robotics software:

- **Soft PLC / motion controller:** time-triggered PubSub connections to servo drives, with the application cycle aligned to the network cycle.
- **ROS 2 and middleware:** ROS 2 nodes typically use DDS over UDP. Keep DDS traffic in a non-critical class, or bridge selected topics to OPC UA information models through a gateway. Use PTP-synchronized time stamps for sensor fusion. DDS-TSN is a related OMG effort.
- **Edge and cloud:** brokered PubSub (MQTT) or Client/Server carries aggregated, non-real-time data.
- **Multi-robot coordination:** controller-to-controller connections (OPC UA FX style) share state and synchronization events between cells.

### Security Considerations

- **OPC UA application security:** application instance certificates, secure channels for Client/Server, and signed or encrypted NetworkMessages for PubSub with SKS key management. Cryptographic cost per cycle must fit within the application budget, and hardware AES acceleration is common.
- **Network security:** IEEE 802.1X port-based authentication, MAC filtering and static forwarding entries for stream addresses, and **MACsec (IEEE 802.1AE)** for hop-by-hop encryption (adds a SecTAG and ICV, which must be included in frame-size and schedule calculations).
- **Policing:** PSFP (802.1Qci) limits the damage of a compromised or faulty talker.
- **Time-sync attack surface:** gPTP does not authenticate messages by itself (verify against your specification version). Mitigate with physical access control, redundant grandmasters, monitoring of offset and path delay, and link protection.
- **Configuration plane:** protect CUC/CNC and NETCONF with authentication, authorization, and encrypted transport (e.g., SSH or TLS), since schedule changes can disrupt or starve traffic.

### Testing, Monitoring, and Troubleshooting

| Check | Tool / method |
| --- | --- |
| NIC timestamping and PHC support | `ethtool -T eth0` |
| Sync health (offset, path delay, state) | `ptp4l -m` logs; `pmc` management queries |
| Queue and shaper configuration and statistics | `tc -s qdisc show dev eth0` |
| Driver counters (timestamp timeouts, TX errors) | `ethtool -S eth0` |
| Preemption status | `ethtool --show-mm eth0` (where supported) |
| Packet capture with nanosecond hardware timestamps | `tcpdump` with adapter timestamps, or inline taps |
| Protocol decode | Wireshark dissectors for PTP/gPTP and OPC UA UADP (availability depends on version) |
| Application jitter | `cyclictest`, in-application cycle statistics |
| End-to-end latency and jitter | Cross-device PHC timestamps; hardware traffic generators/analyzers |

Troubleshooting checklist:

1. Is gPTP locked on all nodes, with the same domain and transport-specific setting (`s2` state, small offsets)?
2. Do all devices use the same cycle time and a consistent base time (TAI epoch)?
3. Is the PCP set on frames and mapped to the intended traffic class at **every** bridge (ingress PCP regeneration and egress mapping tables)?
4. Does the frame reach the NIC queue before its gate opens?
5. Does the guard band cover the largest frame (or is preemption verified on every relevant link)?
6. Are stream addresses installed in the forwarding tables (static entries), avoiding unknown-multicast flooding?
7. Does any bridge on the path lack TSN features, or run in a different forwarding mode (cut-through vs. store-and-forward) than assumed in the budget?

### Pitfalls and Best Practices

**Key Points**

- **Treat the network as a system.** One misconfigured bridge breaks end-to-end guarantees. Prefer centralized configuration and automated verification.
- **Align application and network cycles.** Pick the network cycle as a divisor of the application cycles, and keep the hyperperiod small to limit schedule size.
- **Mind hardware limits.** GCL length, minimum gate interval granularity, queue count, timestamp resolution, and cut-through support are vendor specific.
- **Disable power-saving features** that add jitter on real-time paths: Energy-Efficient Ethernet, deep CPU C-states, and aggressive interrupt coalescing.
- **Reserve headroom.** Leave schedule slack and bandwidth for FRER copies, gPTP, and future streams.
- **Keep message layout fixed** for real-time PubSub: constant-size DataSets, RawData encoding, no dynamic allocation in the cyclic path.
- **Validate with measurement,** not only configuration: capture hardware-timestamped traces and confirm latency and jitter under full background load.
- **Account for every byte on the wire:** VLAN tag, R-TAG, MACsec overhead, and the 20-byte preamble/IFG all affect transmission time and guard bands.
- **Do not mix gPTP profiles** (IEEE 1588 default profile with end-to-end delay vs. 802.1AS) on the same segment without a boundary device designed for it.

### Standards Maturity and Interoperability

TSN core mechanisms (802.1AS, Qbv, Qbu/802.3br, CB, Qci) are published and widely implemented in silicon. Industry profiles (IEC/IEEE 60802) and the OPC UA FX specifications define the subset of options that multi-vendor devices must support, including conformance and certification. Public multi-vendor demonstrations of OPC UA over TSN and OPC UA FX have been shown at industry trade fairs. [Unverified] The completeness of specification releases, certification programs, and product availability evolves, so confirm against current OPC Foundation and IEC/IEEE publications before committing to a design.

### Conclusion

TSN supplies the deterministic transport layer (time synchronization, scheduling, preemption, filtering, and redundancy) on standard Ethernet, while OPC UA supplies the interoperable semantics and security. Binding OPC UA PubSub streams to TSN streams, with time-aware publishing offsets, centralized stream configuration, and fixed-layout messages, allows hard real-time robot and automation control to share one network with soft real-time and IT traffic. Success depends on precise clock synchronization, correct PCP and queue mapping, schedule synthesis with proper guard bands or preemption, application timing aligned to the network cycle, and verification by measurement.

**Related Topics**

- IEEE 802.1AS-2020 multi-domain and redundant grandmaster design
- IEC/IEEE 60802 TSN profile for industrial automation
- OPC UA FX connection management, information models, and conformance profiles
- OPC UA Safety and the black channel principle over TSN
- Schedule synthesis algorithms (SMT, ILP, heuristic, incremental scheduling)
- Network calculus and worst-case latency analysis for ATS, CBS, and TAS
- FRER design patterns for ring and dual-homed topologies
- IEEE 802.1Qdd (Resource Allocation Protocol) and distributed configuration
- Linux real-time tuning: PREEMPT_RT, CPU isolation, AF_XDP, and `SO_TXTIME`
- MACsec (IEEE 802.1AE) and 802.1X in industrial networks
- ROS 2 / DDS integration with TSN and OPC UA gateways
- IEEE 1722 (AVTP) and IEEE 1722.1 for sensor streaming over TSN

**Next Steps**

1. Build a lab with two Linux end stations and one TSN switch. Establish gPTP, verify offsets, and capture hardware timestamps.
2. Configure a 1 ms `taprio` schedule and measure latency with and without competing best-effort load.
3. Implement an open62541 PubSub publisher/subscriber pair over `opc.eth` with fixed-layout RawData DataSets and external RT timing.
4. Add PSFP policing and FRER on a redundant topology, and test failure injection.
5. Evaluate a CUC/CNC toolchain that configures bridges via NETCONF/YANG.