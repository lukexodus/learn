## IEEE 802.1 TSN Standards Overview


### Overview

**Time-Sensitive Networking (TSN)** is a family of IEEE 802.1 standards, together with one IEEE 802.3 amendment, that adds time synchronization, bounded low latency, high reliability and managed resource allocation to standard Ethernet. A TSN network remains an Ethernet network: it uses the same frames, MAC addresses, VLAN tags and bridges. The new capabilities live mostly in bridges (switches) and end stations and are largely defined as amendments to **IEEE 802.1Q** (Bridges and Bridged Networks). Successive revisions of 802.1Q fold many of these amendments into the base standard.

Four terms are used throughout this reference:

- **Talker / listener:** the sending and receiving end stations of a data stream.
- **Stream:** a unicast or multicast flow of frames with defined timing and reliability needs, identified by a stream ID.
- **Traffic class:** a queue on a bridge port. IEEE 802.1Q supports up to eight, selected by the 3-bit priority code point (PCP) in the VLAN tag.
- **Gate:** an on/off switch in front of a queue that decides whether frames from that queue may be transmitted.

**Key Points**

- TSN has four functional pillars: **time synchronization**, **bounded low latency**, **reliability** and **resource management/configuration**.
- Each standard addresses one specific gap in best-effort Ethernet. Real designs combine several.
- Time synchronization underpins most scheduled mechanisms. Some mechanisms (credit-based shaping, asynchronous traffic shaping, frame preemption) work without it.
- TSN standards are building blocks. **Profiles** (industrial, automotive, aerospace, fronthaul) select which blocks to use and how to configure them so devices from different vendors interoperate.
- Standards status changes. The status notes in this reference reflect what could be verified at the time of writing and should be rechecked against the IEEE and IEC pages.

### Pillars and Goals

| Pillar | Problem in Standard Ethernet | TSN Answer |
| --- | --- | --- |
| **Time synchronization** | Devices have no common time reference | IEEE 802.1AS (generalized precision time protocol, gPTP) |
| **Bounded low latency** | Queuing delay depends on competing traffic, and a frame in transmission cannot be interrupted | Credit-based shaper, time-aware shaper, frame preemption, cyclic queuing and forwarding, asynchronous traffic shaping |
| **Reliability** | Single link or device failures lose frames, faulty senders can flood queues | Frame replication and elimination, per-stream filtering and policing, path control |
| **Resource management** | No way to reserve capacity or schedule streams network-wide | Stream reservation, centralized and distributed configuration models, YANG data models |

### Standards Family Map

The table lists the main TSN-related standards. Dates are those of the original amendment or standard, and many were later consolidated into revisions of IEEE 802.1Q (2014, 2018, 2022). Consult the current consolidated text for normative detail.

| Standard | Title / Mechanism | Pillar |
| --- | --- | --- |
| **IEEE 802.1AS** | Timing and synchronization (gPTP): a profile of IEEE 1588 for bridged LANs | Time |
| **IEEE 802.1Qav** | Forwarding and queuing enhancements for time-sensitive streams (credit-based shaper, CBS) | Latency |
| **IEEE 802.1Qbv** | Enhancements for scheduled traffic (time-aware shaper, TAS) | Latency |
| **IEEE 802.1Qbu** with **IEEE 802.3br** | Frame preemption and interspersing express traffic | Latency |
| **IEEE 802.1Qch** | Cyclic queuing and forwarding (CQF) | Latency |
| **IEEE 802.1Qcr** | Asynchronous traffic shaping (ATS) | Latency |
| **IEEE 802.1Qci** | Per-stream filtering and policing (PSFP) | Reliability / protection |
| **IEEE 802.1CB** | Frame replication and elimination for reliability (FRER) | Reliability |
| **IEEE 802.1Qca** | Path control and reservation (explicit paths, redundant trees) | Reliability / management |
| **IEEE 802.1Qat** | Stream reservation protocol (SRP) | Resource management |
| **IEEE 802.1Qcc** | SRP enhancements and TSN configuration models (user and network configuration) | Resource management |
| **IEEE 802.1Qcp** | YANG data model for bridges | Management |
| **IEEE 802.1Qcw** | YANG data models for scheduled traffic, frame preemption and per-stream filtering and policing | Management |
| **IEEE 802.1CS** | Link-local registration protocol | Management |
| **IEEE 802.1AB** | LLDP (station and media access control connectivity discovery), used for topology discovery | Management |
| **IEEE 802.1BA** | Audio video bridging systems (the earlier AVB profile) | Profile |

### Current Status of the Standards

The following reflects public IEEE and IEC pages found at the time of writing, which may change.

- The TSN task group lists IEEE 802.1AS-2020, IEEE 802.1AX-2020 (link aggregation), IEEE 802.1CB-2017 and IEEE 802.1CS-2020 (link-local registration protocol) among its base standards. Its current page also lists a 2025 edition of IEEE 802.1AS. IEEE 802.1AS defines time-sync transport using a PTP profile and includes features beyond IEEE 1588. [Time-Sensitive Networking (TSN) Task Group +2](https://1.ieee802.org/?p=30)
- IEEE 802.1Q-2022 has been amended by 802.1Qcz-2023, 802.1Qcw-2023, 802.1Qcj-2023, 802.1Qdj-2024, 802.1Qdx-2024 and 802.1Qdy-2025. Of these, Qcz addresses congestion isolation, Qcw the YANG models named in the table above, and Qdj configuration enhancements [Unverified for the others]. [ieee](https://standards.ieee.org/ieee/60802/12698)
- Profile standards: IEEE 802.1DG-2025 covers the automotive in-vehicle Ethernet profile, and IEEE 802.1DP-2025 (also SAE AS 6675) covers the aerospace onboard Ethernet profile. IEEE 802.1CM-2018, as amended by 802.1CMde-2020, covers fronthaul. [ieee802](https://1.ieee802.org/tsn/)[ieee802](https://1.ieee802.org/?p=30)
- Industrial profile: the IEEE project page for IEC/IEEE 60802 carries a 2026 designation, and an IEC preview document is titled IEC/IEEE 60802:2026. Confirm the publication state on the IEC and IEEE stores before citing it as a final standard. [ieee](https://standards.ieee.org/ieee/60802/12698)[technickenormy](https://www.technickenormy.cz/publicdoc/iec_previews/4265403.pdf)
- Ongoing work: the 802.1 pages list projects for cut-through forwarding (802.1DU), shaper parameter settings for bursty traffic with bounded latency (802.1Qdq), PFC enhancements (802.1Qdt), CQF enhancements (802.1Qdv), source flow control (802.1Qdw), a resource allocation protocol, half-duplex support in 802.1AS, fault-tolerant timing with time integrity, and a revision of 802.1CB. Project names, scopes and states change, so verify them before relying on them. [ieee802](https://1.ieee802.org/tag/ot/)

### Per-Hop Bridge Architecture

A TSN bridge port processes each frame through a pipeline of optional stages. Which stages are present depends on the product's supported features.

```mermaid
flowchart LR
    A["Frame arrives on ingress port"] --> B["Stream identification"]
    B --> C["Per-stream filtering and policing - 802.1Qci"]
    C --> D["Forwarding decision - MAC table, VLAN, 802.1Qca paths"]
    D --> E["Frame replication and elimination - 802.1CB"]
    E --> F["Traffic class queues 0 to 7"]
    F --> G["Transmission selection"]
    G --> H["Gates - time-aware shaper 802.1Qbv"]
    H --> I["Shapers - CBS 802.1Qav, ATS 802.1Qcr, CQF 802.1Qch"]
    I --> J["Preemption - express and preemptable MACs 802.1Qbu and 802.3br"]
    J --> K["Frame leaves on egress port"]
    L["Time sync - 802.1AS"] -. "common time base" .-> H
    L -. "common time base" .-> I
    M["Configuration - 802.1Qcc, YANG, NETCONF"] -. "schedules, filters, shapers" .-> C
    M -. "schedules, filters, shapers" .-> H
```

### Time Synchronization: IEEE 802.1AS (gPTP)

IEEE 802.1AS defines **generalized precision time protocol (gPTP)**, a profile of IEEE 1588 PTP for bridged Ethernet. It restricts PTP to the options needed for time-sensitive networks and adds features for them. Main characteristics:

- **Time-aware systems:** Every bridge and end station in the gPTP domain takes part in the protocol, so no unaware device sits in the time path.
- **Grandmaster selection:** A best master clock algorithm selects the grandmaster from Announce messages. The synchronization tree then spreads time hop by hop from the grandmaster.
- **Peer-to-peer delay measurement:** Each link measures its own delay with Pdelay messages, so link delay does not depend on the path taken by Sync messages.
- **Hop-by-hop correction:** Each bridge adds its residence time (the time a Sync message spends inside it) and the measured link delay to the carried time information.
- **Rate ratio:** Neighbor rate ratio and cumulative rate ratio measurements let bridges correct for frequency differences between oscillators.
- **Multiple domains:** The 2020 edition supports several time domains in one network, for example a working clock and a universal time reference.
- **Time scale:** gPTP uses the PTP time scale, based on International Atomic Time (TAI), not UTC, so leap seconds do not disturb it.
- **Default message rate:** Sync messages are sent every 125 ms by default for the gPTP profile [verify against the edition in use].
- **Design target:** The original design objective was a time error of about 1 µs over seven hops, a figure for the profile's target rather than a guarantee for any specific network.

#### Peer Delay Computation

With four time stamps from a Pdelay exchange, where $t_1$ is the request transmission time and $t_4$ the response reception time on the initiator, and $t_2$ the request reception time and $t_3$ the response transmission time on the responder, the link delay (assuming equal clock rates) is:

$$d = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

The responder's clock offset cancels out of the difference, so the delay is measured without knowing the offset. The standard additionally applies the neighbor rate ratio to correct for frequency differences between the two clocks. The computation assumes symmetric link delay in both directions. Asymmetry $\Delta d$ between the two directions produces an offset error of $\Delta d / 2$.

Amendments to 802.1AS-2020 exist for topics such as hot-standby redundancy and YANG management [Unverified: check the current amendment list].

### Scheduled Traffic: IEEE 802.1Qbv (Time-Aware Shaper)

The **time-aware shaper (TAS)** puts a gate in front of each traffic class queue on a bridge egress port. A repeating **gate control list (GCL)** opens and closes the gates at defined times. Parameters include:

- **Base time:** the start of the schedule on the synchronized time scale
- **Cycle time:** the length of the repeating schedule
- **GCL entries:** each a gate-state bitmask for the eight traffic classes and a time interval

If the schedules of all bridges along a stream's path are aligned to the same time base and the talker transmits at the right instant, a critical frame meets open gates at every hop and experiences no queuing behind other traffic. The result is a bounded, repeatable latency. TAS therefore depends on accurate time synchronization.

#### Guard Band

A best-effort frame that starts transmitting just before a critical window closes the gate could still be on the wire when the critical frame needs the port. To prevent that, the schedule closes all lower-priority gates for a **guard band** before the critical window. Without preemption, the guard band must be at least the transmission time of one maximum-size frame (1542 bytes on the wire for a VLAN-tagged frame). Frame preemption (next section) can shrink it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280" width="800" height="280" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="800" height="280" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Time-Aware Shaper Gate Schedule, 500 us Cycle at 100 Mbit/s (svg_diagram)</text>
<text x="40" y="64" fill="#111111">TC7 gate (critical)</text>
<rect x="40" y="72" width="140" height="40" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="110" y="97" text-anchor="middle" fill="#111111">open</text>
<rect x="180" y="72" width="560" height="40" fill="#e5e7eb" stroke="#6b7280" />
<text x="460" y="97" text-anchor="middle" fill="#111111">closed</text>
<text x="40" y="136" fill="#111111">TC0 to TC6 gates (best effort and other classes)</text>
<rect x="40" y="144" width="140" height="40" fill="#e5e7eb" stroke="#6b7280" />
<text x="110" y="169" text-anchor="middle" fill="#111111">closed</text>
<rect x="180" y="144" width="387" height="40" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<text x="373" y="169" text-anchor="middle" fill="#111111">open: 276.64 us</text>
<rect x="567" y="144" width="173" height="40" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<text x="653" y="169" text-anchor="middle" fill="#111111">guard band 123.36 us</text>
<line x1="40" y1="196" x2="740" y2="196" stroke="#333333" />
<line x1="40" y1="190" x2="40" y2="202" stroke="#333333" />
<line x1="180" y1="190" x2="180" y2="202" stroke="#333333" />
<line x1="567" y1="190" x2="567" y2="202" stroke="#333333" />
<line x1="740" y1="190" x2="740" y2="202" stroke="#333333" />
<text x="40" y="220" text-anchor="middle" fill="#111111">0</text>
<text x="180" y="220" text-anchor="middle" fill="#111111">100 us</text>
<text x="567" y="220" text-anchor="middle" fill="#111111">376.64 us</text>
<text x="740" y="220" text-anchor="middle" fill="#111111">500 us (repeat)</text>
<text x="400" y="252" text-anchor="middle" fill="#111111">Guard band wastes 24.7% of the cycle at 100 Mbit/s without preemption</text>
</svg>

### Frame Preemption: IEEE 802.1Qbu and IEEE 802.3br

**Frame preemption** lets an **express** frame interrupt a **preemptable** frame that is already being transmitted. The preemptable frame is split into fragments, and the remainder is sent after the express frame. IEEE 802.3br defines the MAC-level mechanism (express and preemptable MAC service interfaces, fragment framing and a check value per fragment) and IEEE 802.1Qbu defines how bridges configure which traffic classes are express and which are preemptable. Key points:

- Both ends of a link must support preemption, and a verification handshake confirms this before it is enabled.
- Fragments have minimum size constraints (on the order of 64 bytes) so a frame can only be preempted after a minimum amount has been sent and only if enough remains to send.
- Preemption reduces worst-case blocking of express traffic from a full maximum-size frame to roughly the time of a small fragment plus overhead. [Inference] At 100 Mbit/s this is of the order of 10 µs instead of 123 µs, and the exact value depends on the configured parameters.
- It complements TAS by shrinking the guard band, so more bandwidth stays available to other traffic.
- Preemption does not by itself provide time awareness, and fragmentation adds some overhead per interrupted frame.

### Traffic Shapers and Cyclic Mechanisms

| Mechanism | Standard | Principle | Needs Time Sync | Typical Use |
| --- | --- | --- | --- | --- |
| **Credit-based shaper (CBS)** | 802.1Qav | A credit counter limits a class to its reserved rate ($idleSlope$), transmission is allowed only with non-negative credit | No | Audio/video and soft real-time streams |
| **Time-aware shaper (TAS)** | 802.1Qbv | Gate schedule per traffic class | Yes | Hard real-time control with fixed cycles |
| **Cyclic queuing and forwarding (CQF)** | 802.1Qch | Frames received in one cycle are sent in the next. Two queues alternate between receive and transmit roles | Yes (cycle alignment) | Periodic traffic in simple networks |
| **Asynchronous traffic shaping (ATS)** | 802.1Qcr | Per-flow token-bucket state computes an eligibility time for each frame, so bursts are reshaped at each hop | No | Mixed periodic and bursty traffic, large networks |

#### CBS Parameters

For a port with transmit rate $R_{port}$ and a reserved rate $R_{res}$:

$$idleSlope = R_{res} \qquad sendSlope = idleSlope - R_{port}$$

The credit limits are $hiCredit = maxInterferenceSize \cdot \frac{idleSlope}{R_{port}}$ and $loCredit = maxFrameSize \cdot \frac{sendSlope}{R_{port}}$, with sizes in bits.

#### CQF Latency

For $h$ hops and a cycle time $T$, the end-to-end delay of a frame in CQF is bounded approximately between $(h-1)\,T$ and $(h+1)\,T$ plus fixed per-hop delays. The bound is easy to reason about but coarse, because latency granularity equals the cycle time. See the standard for the exact expressions.

### Reliability and Protection

#### Per-Stream Filtering and Policing (802.1Qci)

PSFP checks each stream against its declared traffic contract at a bridge ingress. It consists of:

- **Stream filters:** match a stream by identifier and priority and can enforce a maximum frame size.
- **Stream gates:** open and close on a schedule (based on the synchronized time) so only frames arriving in the expected window are accepted.
- **Flow meters:** token-bucket meters (a two-rate three-color style marker) that mark or drop frames exceeding the contract.

PSFP contains faults. A device that sends too much, too early or with the wrong size is stopped at the first bridge and cannot disturb other streams (a "babbling idiot" failure).

#### Frame Replication and Elimination for Reliability (802.1CB, FRER)

FRER sends copies of each frame over disjoint paths and removes the duplicates at the merge point, so a single link or bridge failure causes no frame loss and no recovery time. The principal elements are:

- **Stream identification:** associates frames with a stream, for example by destination MAC address and VLAN.
- **Sequence generation and encoding:** a redundancy tag (R-TAG) carries a sequence number.
- **Replication:** at the split point, frames are copied onto member streams.
- **Elimination:** at the merge point, the sequence recovery function accepts the first copy of each sequence number and discards later ones.
- **Cost:** it uses bandwidth on every path and needs configured disjoint paths.

#### Path Control (802.1Qca)

Provides explicit path control and reservation, which can be used to establish the disjoint paths that FRER needs.

### Configuration and Management

#### Stream Reservation and Configuration Models

**Stream Reservation Protocol (SRP, 802.1Qat)** lets talkers advertise streams and listeners request them. Bridges along the path reserve bandwidth and check that latency goals can be met. It is fully distributed.

**IEEE 802.1Qcc** extends SRP and defines three configuration models:

| Model | Description |
| --- | --- |
| **Fully distributed** | Talkers and listeners signal requirements and bridges configure themselves with the distributed protocol |
| **Centralized network / distributed user** | A **centralized network configuration (CNC)** entity configures bridges, while end stations exchange user requirements with the network by a distributed protocol |
| **Fully centralized** | A **centralized user configuration (CUC)** entity collects the end stations' requirements and passes them to the CNC, which computes paths and schedules and configures the bridges |

Fully centralized configuration is the model most associated with industrial automation, because a single controller knows all streams and cycle times and can compute globally consistent schedules.

A stream request typically carries:

- a **stream ID** (a MAC address plus a 2-byte unique identifier)
- the **traffic specification** (interval, maximum frames per interval, maximum frame size, and optionally time-aware offsets)
- **user-to-network requirements** such as the maximum acceptable latency and the number of redundant paths

#### YANG Data Models and Management

Bridges expose their TSN configuration as **YANG** models (IEEE 802.1Qcp for bridges, 802.1Qcw for scheduled traffic, frame preemption and per-stream filtering and policing), typically accessed with NETCONF or RESTCONF. LLDP (802.1AB) provides topology discovery that a CNC can use. The link-local registration protocol (802.1CS) provides a way to replicate registered attributes between neighbors.

```mermaid
sequenceDiagram
    participant T as Talker
    participant U as CUC
    participant N as CNC
    participant B as Bridges
    participant L as Listener
    T->>U: Stream request - interval, max frame size, latency need
    L->>U: Join request for stream
    U->>N: Join - stream ID and requirements
    N->>N: Discover topology, compute paths and schedule
    N->>B: Configure gates, filters, shapers via YANG and NETCONF
    N-->>U: Stream status and transmit offsets
    U-->>T: Configure transmit schedule
    U-->>L: Configure receive parameters
    T->>L: Scheduled frames over configured path
```

### Profiles

A profile selects features and parameter ranges from the base standards so that a defined class of products interoperates.

| Profile | Domain | Role |
| --- | --- | --- |
| **IEEE 802.1BA** | Audio video | Earlier AVB systems profile |
| **IEEE 802.1CM** | Mobile fronthaul | Selects TSN features for transporting radio data |
| **IEEE 802.1DG** | Automotive in-vehicle networks | Selection and configuration for in-vehicle Ethernet |
| **IEEE 802.1DP / SAE AS 6675** | Aerospace onboard networks | Selection and configuration for aircraft and spacecraft systems |
| **IEC/IEEE 60802** | Industrial automation | Selects features, options and defaults of bridges, end stations and LANs for industrial networks, and specifies YANG modules for remote procedure calls and actions |

Industrial automation requirements that shaped IEC/IEEE 60802 include plant-wide time synchronization, support for control loops, redundancy and high availability, support for brownfield installations and protection of the TSN domain against outside traffic. Industrial protocol families (such as OPC UA PubSub, PROFINET and EtherNet/IP) use or plan to use TSN as their transport, with the choice of protocol features separate from the choice of TSN features.

### Choosing Mechanisms

| Requirement | Typical Combination |
| --- | --- |
| Strict cycle-based control (motion, drives) | gPTP + TAS, with preemption to reduce the guard band |
| Protection from faulty or misconfigured senders | PSFP on bridge ingress |
| Zero-loss failover | FRER over disjoint paths, with path control |
| Simple periodic traffic, small network | CQF |
| Mixed periodic and bursty traffic without a global schedule | ATS (optionally with PSFP) |
| Audio/video or soft real-time | CBS |
| Large networks with many streams | Centralized configuration (CNC and CUC) with YANG |

### Worked Example: TAS, CBS and Peer Delay

The script computes three quantities with the formulas above: a TAS schedule with its guard band cost (no preemption), CBS credit parameters for a 20 Mbit/s reservation on a 100 Mbit/s port, and a peer-delay measurement where the responder's clock is offset by 1 ms from the initiator.

**Example**

```python
# --- 1. Time-aware shaper schedule (no preemption) -------------------------
def tas_schedule(cycle_us, crit_us, rate_bps, max_frame_wire=1542):
    guard_us = 8 * max_frame_wire / rate_bps * 1e6
    be_us = cycle_us - crit_us - guard_us
    return {
        "guard_us": round(guard_us, 2),
        "be_open_us": round(be_us, 2),
        "be_share_pct": round(100 * be_us / cycle_us, 1),
        "guard_share_pct": round(100 * guard_us / cycle_us, 1),
    }

print("TAS 100M:", tas_schedule(500, 100, 100e6))
print("TAS 1G  :", tas_schedule(500, 100, 1e9))

# --- 2. Credit-based shaper parameters (IEEE 802.1Qav) ---------------------
def cbs(idle_bps, port_bps, max_interf_wire=1542, max_frame_wire=1542):
    send_slope = idle_bps - port_bps
    hi = max_interf_wire * 8 * idle_bps / port_bps
    lo = max_frame_wire * 8 * send_slope / port_bps
    return {"idleSlope_Mbps": idle_bps / 1e6, "sendSlope_Mbps": send_slope / 1e6,
            "hiCredit_bits": round(hi, 1), "loCredit_bits": round(lo, 1)}

print("CBS:", cbs(20e6, 100e6))

# --- 3. Peer delay measurement (equal-rate simplification) -----------------
def peer_delay_ns(t1, t2, t3, t4):
    return ((t4 - t1) - (t3 - t2)) / 2

offset = 1_000_000          # responder clock ahead by 1 ms
link = 500                  # true one-way link delay (ns)
turn = 10_000               # responder turnaround (ns)
t1 = 0
t2 = t1 + link + offset
t3 = t2 + turn
t4 = t1 + link + turn + link
print("peer delay (ns):", peer_delay_ns(t1, t2, t3, t4), "| clock offset removed:", offset)
```

**Output**



```
TAS 100M: {'guard_us': 123.36, 'be_open_us': 276.64, 'be_share_pct': 55.3, 'guard_share_pct': 24.7}
TAS 1G  : {'guard_us': 12.34, 'be_open_us': 387.66, 'be_share_pct': 77.5, 'guard_share_pct': 2.5}
CBS: {'idleSlope_Mbps': 20.0, 'sendSlope_Mbps': -80.0, 'hiCredit_bits': 2467.2, 'loCredit_bits': -9868.8}
peer delay (ns): 500.0 | clock offset removed: 1000000
```

Observations:

- At 100 Mbit/s with a 500 µs cycle, the guard band costs 24.7% of the cycle, leaving only 55.3% for other traffic. At 1 Gbit/s the same schedule wastes only 2.5%. Link rate and preemption both reduce this cost.
- The peer delay equals the true 500 ns link delay even though the clocks differ by 1 ms, because the offset cancels in the formula.

### Implementation Notes

#### Hardware and Software Support

- TSN features are mostly implemented in switch and NIC hardware. Software-only forwarding generally cannot meet microsecond-level guarantees.
- Feature support varies by product. Check which of gPTP, TAS, preemption, PSFP, FRER and CBS are supported, how many gate-control-list entries and streams are available, and whether features can be used together.
- Hardware time stamping and a PTP hardware clock on end stations are needed for accurate synchronization.

#### Linux Example

Linux provides gPTP through the linuxptp package and TSN queueing disciplines in the kernel. These commands are illustrative, and behavior depends on the kernel, driver and NIC.

```bash
# Run gPTP on an interface with the gPTP profile configuration shipped with linuxptp
ptp4l -i eth0 -f gPTP.cfg -m

# Example time-aware priority schedule with the taprio qdisc (illustrative values)
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1528743495910289987 \
  sched-entry S 01 300000 \
  sched-entry S 02 300000 \
  sched-entry S 04 400000 \
  clockid CLOCK_TAI
```

#### Network Design

- Plan the topology, stream list and cycle times before selecting hardware, and compute worst-case latency analytically (serialization, hops, guard bands).
- Keep every device in the time path TSN-capable. One unaware device breaks the synchronization path.
- Treat the configuration (schedules, filters, paths) as engineering data under version control.
- Verify interoperability on the actual combination of devices, since optional features and defaults differ.

### Common Pitfalls

- **Assuming TSN is a single feature:** It is a toolbox, and a product claiming "TSN support" may implement only a subset.
- **Schedules without synchronization:** TAS and CQF fail silently if clocks drift or schedules are not aligned across bridges.
- **Ignoring the guard band cost:** At 100 Mbit/s a quarter of the cycle may be lost without preemption.
- **Unaware devices in the path:** A non-TSN switch breaks time propagation or adds uncontrolled queuing.
- **Mismatched cycle and talker timing:** Even a perfect network schedule fails if the talker application does not transmit at the scheduled offset.
- **Missing policing:** Without per-stream filtering, one faulty talker can still disturb others.
- **Overestimating redundancy:** FRER requires truly disjoint paths, and shared bridges or cables remove the benefit.
- **Treating draft features as stable:** Check the status of newer amendments and profiles before depending on them.

### Recent and Emerging Directions

- **Industrial profile maturity:** IEC/IEEE 60802 appears to have reached a 2026 designation, which should improve interoperability once products implement it [Unverified: confirm publication state and product conformance programs].
- **Cut-through forwarding, resource allocation and shaper improvements:** The 802.1 pages list projects on cut-through forwarding, a resource allocation protocol, shaper parameter settings for bursty traffic, and CQF enhancements [Unverified: project state may have changed].
- **Fault-tolerant timing:** Work on hot-standby and time-integrity extensions to 802.1AS targets safety-relevant time distribution.
- **Convergence with higher-layer standards:** OPC UA PubSub over TSN and TSN-based versions of industrial Ethernet families aim to unify field-level communication on one network. [Speculation] The pace of adoption will depend on tooling maturity and vendor interoperability results.
- **Wireless and 5G integration:** Work on bridging TSN streams across wireless links is ongoing. [Speculation] Whether wireless segments can meet hard real-time guarantees depends on the deployment.

**Conclusion**

The IEEE 802.1 TSN standards give Ethernet the capabilities that control applications need: a shared time base (802.1AS), bounded latency through shaping, scheduling and preemption (Qav, Qbv, Qbu with 802.3br, Qch, Qcr), protection and redundancy (Qci, CB, Qca), and managed configuration (Qat, Qcc, YANG models). Each standard fills a specific gap, and practical systems combine a few of them, selected by profiles such as IEC/IEEE 60802 for industry, 802.1DG for automotive and 802.1DP for aerospace. Successful designs start from latency and reliability bounds, verify end-to-end support in hardware, and confirm the current status of the standards they depend on.

**Related Topics**

- IEEE 802.1AS gPTP clock hierarchy, best master clock algorithm and time error budgets
- IEEE 1588 precision time protocol profiles
- Time-aware shaper scheduling algorithms and gate control list synthesis
- Frame preemption parameters and verification
- Credit-based shaper and audio/video bridging
- Cyclic queuing and forwarding and asynchronous traffic shaping
- Per-stream filtering and policing configuration
- Frame replication and elimination design and path planning
- TSN configuration with CNC, CUC and NETCONF/YANG
- IEC/IEEE 60802 industrial profile requirements
- OPC UA over TSN and industrial protocol integration
- Automotive and aerospace TSN profiles
- Network calculus for TSN delay analysis
- TSN conformance testing and interoperability events