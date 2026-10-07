## TSN in Automotive and Converged Networks


### Overview

Modern vehicles are moving from dozens of single-purpose buses (CAN, LIN, FlexRay, MOST) to a switched Ethernet backbone. Time-Sensitive Networking (TSN) is the set of IEEE 802.1 and 802.3 standards that adds deterministic behavior to standard Ethernet: bounded latency, bounded jitter, time synchronization, and seamless redundancy. Automotive was the first mass-market application of Ethernet TSN ancestors (Audio Video Bridging, AVB), and it is now the largest-volume deployment target for TSN silicon.

"Converged" means mixed-criticality traffic shares one physical network:

- Hard real-time control, such as brake, steering, and powertrain signals
- High-bandwidth sensor streams, such as camera, radar, and lidar
- Infotainment and best-effort IP traffic
- Diagnostics (DoIP) and over-the-air (OTA) updates

TSN also converges wired and wireless domains (5G-TSN), and across industries (industrial, aerospace, and automotive profiles share the same toolbox).

**Key Points**

- TSN is a toolbox of independent standards. A vehicle uses a profile (a selected subset with fixed parameters), not every feature.
- Time synchronization (IEEE 802.1AS, "gPTP") is the foundation. Scheduled shaping, redundancy, and sensor fusion all depend on a shared time base.
- Vehicles have a fixed, known topology, so most deployments use offline (design-time) configuration rather than runtime reservation.
- Safety (ISO 26262), security (MACsec, SecOC, firewalls), and determinism are designed together.

### Why Vehicles Need Deterministic Ethernet

#### E/E Architecture Evolution

| Generation | Topology | Typical Networks | Limitation |
| --- | --- | --- | --- |
| Distributed | One ECU per function | CAN, LIN | Wiring weight and cost; ECU count explosion |
| Domain | Domain controllers (powertrain, body, ADAS, infotainment) | CAN FD, FlexRay, 100BASE-T1 backbone | Cross-domain traffic through gateways; limited bandwidth |
| Zonal | Zone controllers by physical location plus central compute | Multi-gigabit Ethernet backbone; 100M/1G/10BASE-T1S leaf links | Requires deterministic mixed-criticality transport |
| Centralized / software-defined | High-performance computers plus thin zone I/O | Switched Ethernet with TSN, service-oriented communication | Software and network configuration complexity |

#### Representative Traffic Classes

The latency and bandwidth figures below are order-of-magnitude design assumptions [Inference], not normative values.

| Traffic Class | Example | Pattern | Typical Need |
| --- | --- | --- | --- |
| Time sync | gPTP | Periodic, tiny frames | Highest priority; accuracy better than 1 µs |
| Control | Brake/steer commands, actuator setpoints | Cyclic, small frames, 1–10 ms | Bounded latency, very low jitter, loss protection |
| Sensor streams | Camera, radar, lidar | High-rate, large frames, periodic | Guaranteed bandwidth, bounded latency |
| Audio/video | Surround view, cluster, audio | Periodic isochronous | Bounded latency, synchronized presentation time |
| Service-oriented | SOME/IP events and RPC | Event-driven | Predictable but not necessarily hard real-time |
| Diagnostics | DoIP, UDS | Bursty | Bandwidth-limited, isolated |
| Bulk/best effort | OTA, logging, cloud | Elastic | Must not disturb other classes |

### Zonal Architecture with TSN

```mermaid
flowchart TD
    CC["Central Compute with gPTP Grandmaster"]
    TCU["Telematics and Gateway"]
    ZFL["Zone Controller Front Left (TSN Switch)"]
    ZFR["Zone Controller Front Right (TSN Switch)"]
    ZR["Zone Controller Rear (TSN Switch)"]
    CAM["Cameras and Radar"]
    ACT["Actuators and Body ECUs"]
    IVI["Infotainment Displays"]
    CC --- ZFL
    CC --- ZFR
    CC --- ZR
    ZFL --- ZFR
    ZFR --- ZR
    ZR --- ZFL
    CC --- TCU
    ZFL --- CAM
    ZFR --- ACT
    ZR --- IVI
```

The ring among zone controllers (ZFL, ZFR, ZR) provides two disjoint paths per stream. This is the topology pattern that IEEE 802.1CB (frame replication and elimination) exploits for fail-operational behavior.

### Automotive Ethernet Physical Layers

TSN operates at the MAC/bridge layer on top of these single-pair PHYs. Rates and standards below are well established; verify clause details against the published IEEE texts.

| PHY | IEEE Amendment | Rate | Medium | Typical Role |
| --- | --- | --- | --- | --- |
| 100BASE-T1 | 802.3bw | 100 Mb/s | Single balanced pair | Legacy/leaf sensors and ECUs |
| 1000BASE-T1 | 802.3bp | 1 Gb/s | Single balanced pair | Backbone, cameras, zone uplinks |
| 2.5/5/10GBASE-T1 | 802.3ch | 2.5/5/10 Gb/s | Single balanced pair | Central compute and zone uplinks |
| 10BASE-T1S | 802.3cg | 10 Mb/s, multidrop capable | Single pair | CAN replacement at the zone edge |
| Greater than 10 Gb/s electrical | 802.3cy | 25 Gb/s class | Electrical, automotive | Future backbone [verify status] |

**10BASE-T1S and PLCA.** In multidrop mode, 10BASE-T1S uses Physical Layer Collision Avoidance (PLCA) to give each node a scheduled transmit opportunity within a cycle. This gives bounded access delay without CSMA/CD collisions. Typical deployments connect a handful of nodes (about 8) over a short mixing segment (about 25 m) [verify exact limits in 802.3cg]. TSN shaping at the zone-controller switch complements PLCA at the edge.

### The TSN Toolbox for Vehicles

| Capability | Standard | Function | Automotive Use |
| --- | --- | --- | --- |
| Time synchronization | IEEE 802.1AS (gPTP) | Sub-microsecond common time base | Sensor fusion timestamps, schedule alignment, AVTP presentation time |
| Credit-based shaper (CBS) | 802.1Qav | Per-class bandwidth shaping | Audio/video, camera streams (legacy AVB heritage) |
| Stream reservation | 802.1Qat (SRP) | Dynamic reservation of resources | Rare in series vehicles, which prefer static config [Inference] |
| Time-aware shaper (TAS) | 802.1Qbv | Gate control list; time-scheduled windows | Cyclic control traffic |
| Frame preemption | 802.1Qbu with 802.3br | Express frames interrupt preemptable frames | Reduces guard-band loss, especially at 100 Mb/s |
| Per-stream filtering and policing (PSFP) | 802.1Qci | Per-stream gates, meters, max SDU filters | Containing babbling or compromised nodes |
| Frame replication and elimination | 802.1CB (FRER) | Duplicate frames over disjoint paths | Fail-operational links for ADAS and drive-by-wire |
| Asynchronous traffic shaping | 802.1Qcr (ATS) | Per-flow regulators without global time | Sporadic, event-driven flows |
| Configuration | 802.1Qcc, Qcw, CBcv, Qdj | Management models and YANG | Offline tooling and runtime reconfiguration |
| Automotive profile | IEEE 802.1DG | Selects and constrains TSN features for in-vehicle Ethernet | Interoperable ECU and switch behavior [verify publication status and clause content] |

**Heritage.** AVB (802.1BA profile) combined gPTP, CBS, SRP, and IEEE 1722 transport. Early automotive Ethernet infotainment used this stack. TSN extends it with scheduled traffic, preemption, per-stream protection, and redundancy.

### Standards and Industry Ecosystem

- **IEEE 802.1DG:** the automotive TSN profile. It aims to make a set of TSN features mandatory or optional with defined defaults so ECUs and switches from different vendors interoperate [verify against the published standard].
- **OPEN Alliance:** the industry consortium that produces automotive Ethernet specifications, including ECU and switch conformance tests (TC8) and sleep/wake-up behavior (TC10).
- **AUTOSAR (Classic and Adaptive):** provides Ethernet stack, time synchronization (StbM, EthTSyn), switch drivers, and SOME/IP.
- **ISO 26262:** functional safety. FRER and PSFP contribute to safety mechanisms, but safety cases need end-to-end analysis, not only network features.
- **ISO 13400 (DoIP):** diagnostics over IP (UDP/TCP port 13400).
- **IEEE 1722 (AVTP) and 1722.1 (AVDECC):** transport for time-sensitive audio, video, and control, including the AVTP Control Format (ACF) that tunnels CAN and LIN frames over Ethernet.

### Time Synchronization: IEEE 802.1AS (gPTP)

Generalized Precision Time Protocol (gPTP) is a layer-2 profile of PTP. It uses peer-to-peer delay measurement on each link, and every bridge is a time-aware system that corrects timestamps hop by hop.

Key properties:

- Messages use EtherType `0x88F7` and the link-local multicast address `01-80-C2-00-0E`... precisely `01:80:C2:00:00:0E`, so bridges never forward them as ordinary traffic.
- Each link measures its own propagation delay (peer delay), independent of the grandmaster.
- A residence-time correction accumulates in the correction field as Sync passes through bridges.
- A grandmaster is selected by the Best Master Clock Algorithm, or statically configured. Vehicles frequently use a static or pre-planned grandmaster for predictability [Inference]. AUTOSAR time synchronization models a time master/slave configuration.
- IEEE 802.1AS-2020 added multiple time domains and redundancy options. The hot-standby grandmaster work was developed in a separate amendment [verify designation and status].

#### Peer Delay Mechanism

```mermaid
sequenceDiagram
    participant Requester
    participant Responder
    Requester->>Responder: Pdelay_Req sent at t1
    Note over Responder: Received at t2
    Responder->>Requester: Pdelay_Resp sent at t3
    Note over Requester: Received at t4
    Responder->>Requester: Pdelay_Resp_Follow_Up carrying t2 and t3
```

With neighbor rate ratio $r$ (responder clock frequency relative to the requester), the mean link delay is:

$$d_{link} = \frac{r\,(t_4 - t_1) - (t_3 - t_2)}{2}$$

The time error across a chain of $N$ hops can be bounded in a worst-case, linear way:

$$TE_{max} \approx \sum_{i=1}^{N} \epsilon_i$$

where $\epsilon_i$ is the per-hop error contribution (timestamp granularity, PHY latency asymmetry, oscillator drift between Sync messages). Actual error is usually statistical, not the worst-case sum [Inference]. The 802.1AS design target for a multi-hop network is on the order of 1 µs over 7 hops [verify exact figure in the standard].

**Practical considerations**

- **Hardware timestamping** at the PHY or MAC is required for tight accuracy. Software timestamps typically give tens of microseconds or worse.
- **PHY latency asymmetry** (for example, between transmit and receive paths in multigigabit PHYs) directly becomes time error unless compensated.
- **MACsec or other inline crypto** changes where the timestamp is taken. Confirm timestamp placement relative to the crypto engine for the specific silicon.
- **Time security:** AUTOSAR time synchronization supports CRC-protected sub-TLVs in Follow_Up messages for integrity (behavior depends on AUTOSAR release).

### Traffic Shaping and Scheduling

#### Priority Mapping

Ethernet frames carry a 3-bit Priority Code Point (PCP) in the 802.1Q VLAN tag (EtherType `0x8100`). Bridges map PCP to traffic classes (queues), and each queue has its own transmission selection algorithm (strict priority, CBS, TAS gate, ATS). A typical (design-specific) mapping:

| PCP | Traffic Class | Example |
| --- | --- | --- |
| 7 | TC2 (scheduled) | Cyclic control |
| 5 | TC1 (shaped streams) | Sensor/AV streams |
| 0–4, 6 | TC0 (best effort) | SOME/IP service traffic, diagnostics, OTA |

gPTP frames are link-local untagged messages that the port implementation places in the highest-priority path [Inference; implementations vary].

#### Credit-Based Shaper (802.1Qav)

CBS regulates a queue by credit. Credit grows at `idleSlope` while frames wait and falls at `sendSlope` while transmitting:

$$sendSlope = idleSlope - portTransmitRate$$



$$hiCredit = maxInterferenceFrame \times \frac{idleSlope}{portTransmitRate}$$



$$loCredit = maxFrame \times \frac{sendSlope}{portTransmitRate}$$

Legacy AVB defines Stream Reservation classes with observation intervals of 125 µs (Class A) and 250 µs (Class B), with target maximum latencies of 2 ms and 50 ms over 7 hops respectively. By default, reserved bandwidth is capped at 75% of link rate [verify numbers in 802.1Q]. CBS bounds latency of shaped streams but does not give nanosecond-scale cyclic determinism. That is the role of TAS.

#### Time-Aware Shaper (802.1Qbv)

Each egress queue has a gate (open or closed). A Gate Control List (GCL) repeats every cycle time and each entry sets the gate states for a duration. All bridges must share a synchronized time base (gPTP), and schedule base-times are aligned across the network.

Key terms:

- **Cycle time:** the repeating period of the GCL (for example, 1 ms)
- **Base time:** the absolute start of a cycle, expressed in the synchronized timescale
- **Guard band / transmission overrun protection:** a frame may only start if it will finish before its gate closes, so that a long best-effort frame cannot bleed into a protected window

The window sizing constraint is:

$$\sum_{k} T_{window,k} \le T_{cycle}$$

and the serialization delay for an $L$-byte wire frame at rate $R$ is:

$$d_{tx} = \frac{8L}{R}$$

The end-to-end worst case over $H$ hops is a sum of per-hop terms:

$$D_{e2e} = \sum_{h=1}^{H}\left(d_{proc,h} + d_{queue,h} + d_{tx,h} + d_{prop,h}\right)$$

For a fully scheduled stream with aligned windows, $d_{queue,h}$ is bounded by the schedule offsets. For non-aligned or shaped streams it must come from network-calculus or simulation analysis.

(svg_diagram) Gate control list for a 1 ms cycle on a 100 Mb/s link:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 230" width="800" height="230" role="img">
<title>Gate Control List Timeline (svg_diagram)</title>
<rect x="0" y="0" width="800" height="230" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">Gate Control List Timeline, 1000 us cycle (svg_diagram)</text>
<rect x="50" y="60" width="70" height="70" fill="#f4b183" stroke="#333333" />
<rect x="120" y="60" width="210" height="70" fill="#9dc3e6" stroke="#333333" />
<rect x="330" y="60" width="420" height="70" fill="#c5e0b4" stroke="#333333" />
<rect x="663.9" y="60" width="86.1" height="70" fill="#d9d9d9" stroke="#333333" />
<text x="85" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">TC2</text>
<text x="85" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Control</text>
<text x="225" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">TC1</text>
<text x="225" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Shaped streams</text>
<text x="497" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">TC0</text>
<text x="497" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Best effort</text>
<text x="707" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Guard</text>
<text x="707" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">band</text>
<line x1="50" y1="140" x2="750" y2="140" stroke="#333333" />
<line x1="50" y1="135" x2="50" y2="150" stroke="#333333" />
<line x1="120" y1="135" x2="120" y2="150" stroke="#333333" />
<line x1="330" y1="135" x2="330" y2="150" stroke="#333333" />
<line x1="663.9" y1="135" x2="663.9" y2="150" stroke="#333333" />
<line x1="750" y1="135" x2="750" y2="150" stroke="#333333" />
<text x="50" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0 us</text>
<text x="120" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">100 us</text>
<text x="330" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">400 us</text>
<text x="664" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">877 us</text>
<text x="750" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1000 us</text>
<text x="400" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Guard band = wire time of a maximum-size frame (about 123 us at 100 Mb/s)</text>
</svg>

#### Frame Preemption (802.1Qbu and 802.3br)

Frames are classified as express or preemptable. An express frame can interrupt a preemptable frame, which is resumed later in fragments. This shrinks the worst-case blocking caused by a maximum-size frame in transmission.

- Without preemption, a 1538-byte wire frame (1518 bytes frame plus 8 bytes preamble/SFD plus 12 bytes IFG) takes $\frac{1538 \times 8}{100 \times 10^6} \approx 123\ \mu s$ at 100 Mb/s, and about $12.3\ \mu s$ at 1 Gb/s.
- With preemption, the residual non-preemptable portion is on the order of 100–150 bytes (about 10–12 µs at 100 Mb/s) [Unverified exact figure; derive from the 802.3br minimum fragment-size rules].
- Preemption requires both link partners to support it and to negotiate it (via LLDP-based verification in the standard). Fragment overhead reduces effective throughput slightly.

#### Asynchronous Traffic Shaping (802.1Qcr)

ATS applies per-flow, token-bucket-like regulators (interleaved regulators) at each hop, so it does not require network-wide time synchronization. It suits sporadic, bursty flows (such as event-driven SOME/IP or ADAS object lists) where a global cyclic schedule would waste bandwidth. Its worst-case latency bounds come from network-calculus analysis rather than schedule alignment.

### Reliability and Safety

#### Frame Replication and Elimination for Reliability (802.1CB)

FRER sends duplicate frames over disjoint paths and removes duplicates at the receiver, so a single link or switch failure causes no loss and no recovery delay.

Functions:

- **Sequence generation and encoding:** adds a sequence number in the R-TAG (EtherType `0xF1C1`)
- **Stream splitting / replication:** copies frames to multiple member streams
- **Sequence recovery:** eliminates duplicates (vector recovery algorithm or match recovery algorithm)
- **Individual recovery:** per-member-stream elimination
- **Latent error detection:** monitors whether one path is silently failing

```mermaid
flowchart LR
    SRC["Talker with Sequence Generation"] --> SPLIT["Replication Point"]
    SPLIT -->|Path A| SW1["Switch A"]
    SPLIT -->|Path B| SW2["Switch B"]
    SW1 --> ELIM["Elimination Point"]
    SW2 --> ELIM
    ELIM --> DST["Listener"]
```

Design notes:

- Paths must actually be physically and logically disjoint. Shared switches or shared power supplies defeat the purpose.
- Replication costs bandwidth proportional to the number of paths and must be included in schedule and shaper budgets.
- FRER protects against loss, not against corrupted or malicious content. Combine it with end-to-end protection (such as AUTOSAR E2E) and authentication (SecOC).

#### Per-Stream Filtering and Policing (802.1Qci)

PSFP places a stream filter in front of the queues:

1. **Stream identification** by destination MAC and VLAN, and optionally other fields, assigns a stream handle.
2. **Stream gate:** a per-stream gate schedule admits frames only during expected windows.
3. **Flow meter:** a token-bucket-style meter (committed rate and burst) polices rate.
4. **Max SDU filter:** drops frames larger than expected.

PSFP contains the damage from a "babbling idiot" ECU or a compromised node, because a misbehaving sender cannot consume bandwidth reserved for other streams. It is a key mechanism for combining safety-critical and untrusted traffic on one fabric. Gate and meter counters can also feed intrusion detection.

### Higher-Layer Protocols on a TSN Fabric

| Protocol | Role | Notes |
| --- | --- | --- |
| SOME/IP and SOME/IP-SD | Service-oriented RPC, events, discovery | Service discovery commonly uses UDP port 30490. Best-effort or shaped class; pre-allocate bandwidth for dynamic services |
| DoIP (ISO 13400) | Diagnostics, flashing | UDP/TCP port 13400; isolate on a dedicated VLAN and bandwidth-limited class |
| IEEE 1722 AVTP | Time-sensitive audio, video, and control streams | EtherType `0x22F0`; uses presentation time derived from gPTP |
| AVTP ACF | Tunnels CAN, LIN, and other signals over Ethernet | Eases migration of legacy buses |
| DDS | Data-centric pub/sub, used with Adaptive and autonomy stacks | Map QoS profiles to TSN traffic classes |
| XCP/CCP over Ethernet | Calibration and measurement | Bulk class; avoid disturbing control windows |

Mapping rule of thumb: the middleware chooses a priority (PCP or DSCP-to-PCP), the network enforces what that priority is allowed to do, and neither assumption is safe without the other being configured [Inference].

### Configuration Models

IEEE 802.1Qcc defines three configuration architectures:

1. **Fully distributed:** talkers and listeners use SRP to signal requirements to bridges.
2. **Centralized network, distributed user:** a Centralized Network Configuration (CNC) computes and pushes schedules, while end stations still signal via protocols.
3. **Fully centralized:** a Centralized User Configuration (CUC) collects stream requirements and a CNC configures the network.

Configuration is delivered via NETCONF/RESTCONF with YANG models (for example, those for 802.1Qbv, Qbu, and Qci and for FRER: 802.1Qcw and 802.1CBcv).

**Automotive practice.** Because topology and traffic are known at design time, a tool chain typically generates GCLs, stream filters, VLANs, and CBS parameters offline from a system description (such as AUTOSAR ARXML plus network models), and flashes them into switches and ECUs [Inference; common practice, varies by OEM]. Runtime reconfiguration (for example, after a software update that adds services) requires a re-validated schedule. A common approach is to reserve spare windows and bandwidth for future services.

### Security in a Converged Vehicle Network

| Layer | Mechanism | Purpose |
| --- | --- | --- |
| L2 link | MACsec (IEEE 802.1AE) with key agreement (MKA, via 802.1X) | Hop-by-hop confidentiality, integrity, authentication; adds about 32 bytes overhead with typical settings |
| Segmentation | VLANs, firewalling in gateways and zone controllers | Isolate domains and diagnostics |
| Stream protection | PSFP (802.1Qci) | Rate/size/timing enforcement per stream |
| PDU-level | AUTOSAR SecOC | End-to-end message authentication across gateways |
| Transport | TLS 1.3 or DTLS, IPsec | Service and external communication protection |
| Time | Secured gPTP implementations and monitoring | Prevent time spoofing, which can break schedules and fusion |

Considerations:

- MACsec adds per-hop latency and frame overhead. Include both in the schedule and in frame-size limits.
- Time is a safety and security asset. A manipulated grandmaster desynchronizes gate schedules and can effectively disable protected windows.

### Converged Networks Beyond the Vehicle

#### In-Vehicle Convergence

Consolidating domains on a single TSN fabric reduces wiring and enables flexible software deployment. The cost is a mixed-criticality integration problem: freedom from interference must be demonstrated through isolation mechanisms (TAS windows, PSFP, VLANs, CBS limits), not assumed.

#### Wired-Wireless Convergence (5G-TSN)

3GPP (from Release 16 onward) specifies how a 5G system can behave as a logical TSN bridge:

- A TSN translator at the device side (DS-TT) and at the network side (NW-TT) adapts TSN functions to the 5G system.
- A TSN Application Function interacts with the TSN configuration entity.
- Time synchronization is carried across the 5G system and exposed to the TSN domain.

Use cases include connecting vehicles, mobile robots, and remote factory cells to TSN domains. Achievable latency and jitter depend on the release, radio configuration, and deployment [Unverified for specific figures].

#### Cross-Industry Profiles

| Domain | Profile / Standard | Notes |
| --- | --- | --- |
| Industrial automation | IEC/IEEE 60802 | Selects TSN features for cyclic and acyclic factory traffic |
| Automotive | IEEE 802.1DG | In-vehicle Ethernet profile |
| Aerospace | IEEE 802.1DP / SAE AS6675 | Successor path from ARINC 664 (AFDX) [verify numbering and status] |
| Service provider / fronthaul | IEEE 802.1DF | TSN for provider networks |

Vehicle manufacturing lines (industrial TSN) and the vehicles themselves (automotive TSN) share silicon vendors, gPTP, and Qbv concepts. However, profiles differ in required features and default parameters, so interoperability is per profile, not per "TSN".

### Link Design Workflow

#### Bandwidth Budgeting

**Example**

Raw camera bit rate for a 2 MP, 12-bit, 30 fps sensor:

$$R_{cam} = 1920 \times 1080 \times 12 \times 30 \approx 746.5\ \text{Mb/s}$$

Four cameras give about $2.99\ \text{Gb/s}$. With full-size frames, Ethernet efficiency is $\frac{1500}{1538} \approx 97.5\%$, so the wire load is:

$$\frac{2.99}{0.975} \approx 3.06\ \text{Gb/s}$$

before transport-header overhead (RTP, AVTP, IP/UDP). This is about 31% of a 10 Gb/s link and cannot fit a 1 Gb/s uplink without compression or fewer cameras.

#### Scheduling a 100 Mb/s Leaf Link

**Example**

Assumptions: a 1 ms cycle on a 100BASE-T1 link carrying 4 control frames per cycle, each with 100 bytes of payload and a VLAN tag.

Wire frame size = 14 (header) + 4 (VLAN) + 100 (payload) + 4 (FCS) + 8 (preamble/SFD) + 12 (IFG) = 142 bytes.

$$d_{tx} = \frac{142 \times 8}{100 \times 10^6} = 11.36\ \mu s$$

Four frames take 45.4 µs, and a 100 µs control window leaves margin for jitter, a few more frames, and time-sync error (capacity is up to 8 frames).

| GCL Entry | Gates Open | Duration | Purpose |
| --- | --- | --- | --- |
| 0 | TC2 | 100 µs | Control |
| 1 | TC1 | 300 µs | Shaped streams (up to about 2 maximum-size frames per cycle, roughly 24 Mb/s payload) |
| 2 | TC0 | 600 µs | Best effort, with implicit guard band |

The guard band at the end of the best-effort window equals the maximum-frame wire time (123.04 µs). That is about 12.3% of the cycle during which a new maximum-size best-effort frame cannot start. With preemption, this loss falls to roughly 1% (about 11 µs) [Unverified; depends on the exact preemption parameters].

CBS parameters for a 20 Mb/s shaped class on this link (when used instead of or in addition to TAS):

- $idleSlope = 20\ \text{Mb/s}$
- $sendSlope = 20 - 100 = -80\ \text{Mb/s}$
- $hiCredit = 1538 \times \frac{20}{100} \approx 308\ \text{bytes}$
- $loCredit = 1538 \times \frac{-80}{100} \approx -1231\ \text{bytes}$

### Linux Reference Implementation

Linux-based zone gateways and development boards can exercise the same mechanisms. Behavior depends on kernel version, NIC driver, and hardware offload support. Validate on the target hardware.

#### gPTP with linuxptp

```ini
# gPTP.cfg (representative settings; compare with the file shipped with linuxptp)
[global]
gmCapable            1
priority1            248
priority2            248
logAnnounceInterval  0
logSyncInterval      -3
syncReceiptTimeout   3
neighborPropDelayThresh 800
assume_two_step      1
path_trace_enabled   1
follow_up_info       1
transportSpecific    0x1
ptp_dst_mac          01:80:C2:00:00:0E
network_transport    L2
delay_mechanism      P2P
```

```bash
# Check hardware timestamping capability
ethtool -T eth0

# Run gPTP on the interface with hardware timestamping
ptp4l -f gPTP.cfg -i eth0 -m

# Discipline the system clock from the PHC (example only; use the sync direction your design needs)
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Output**

Illustrative `ptp4l` log lines (values vary by system):

```text
ptp4l[1234.567]: rms 18 max 36 freq +4521 +/- 12 delay 512 +/- 3
```

#### Time-Aware Shaper with taprio

```bash
# Align base-time to a whole second in CLOCK_TAI, a few seconds in the future
NOW=$(python3 -c 'import time; print(time.clock_gettime_ns(time.CLOCK_TAI))')
BASE=$(( (NOW / 1000000000 + 5) * 1000000000 ))

# 3 traffic classes; skb priority 5 -> TC1 (streams), priority 7 -> TC2 (control), others -> TC0
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 0 0 0 0 0 1 0 2 0 0 0 0 0 0 0 0 \
  queues 1@0 1@1 1@2 \
  base-time $BASE \
  sched-entry S 04 100000 \
  sched-entry S 02 300000 \
  sched-entry S 01 600000 \
  flags 0x2 \
  clockid CLOCK_TAI
```

Notes:

- `sched-entry S <gate-mask> <nanoseconds>`: bit 0 of the mask is TC0, bit 1 is TC1, bit 2 is TC2.
- `flags 0x2` requests full hardware offload, and `flags 0x1` requests the software txtime-assist mode. Support depends on the driver and NIC, and the qdisc is rejected if offload is unavailable.
- Queue-to-TC mapping must match the NIC's TX queue layout.
- Software-only scheduling gives much looser guarantees than hardware gating, and timing accuracy depends on CPU scheduling and kernel configuration.

#### Credit-Based Shaper with tc

```bash
# Attach CBS to the TC1 queue (class handle depends on your mqprio/taprio layout)
tc qdisc replace dev eth0 parent 100:2 cbs \
  idleslope 20000 sendslope -80000 \
  hicredit 308 locredit -1231 offload 1
```

Check the units and parameter semantics with `man tc-cbs` for the installed iproute2 version, since the credit values are in the units documented there.

#### Inspection

**Output**

```bash
tc -s qdisc show dev eth0          # per-class counters and drops
pmc -u -b 0 -t 1 'GET TIME_STATUS_NP'   # gPTP status via management (transportSpecific 1)
```

### Validation, Testing, and Monitoring

| Stage | Method | What It Verifies |
| --- | --- | --- |
| Component | OPEN Alliance TC8 style conformance tests, vendor test suites | Protocol and PHY behavior of ECUs and switches |
| Time sync | Hardware timestamped capture, PPS output comparison with an oscilloscope or analyzer | Grandmaster-to-slave offset, convergence time, behavior after link loss |
| Schedule | Hardware-timestamped capture on mirror ports; analyzer measuring gate windows | Frames land in the intended windows; guard bands are correct |
| Latency | End-to-end measurement with synchronized endpoints | Observed worst case versus analytical bound |
| Fault injection | Link cut, switch reset, babbling talker, grandmaster loss | FRER seamlessness, PSFP containment, time re-election |
| Analysis | Network calculus or worst-case latency analysis tools; discrete-event simulation (for example, OMNeT++ with INET TSN models) | Bounds before hardware exists |

Wireshark can dissect gPTP, AVTP, SOME/IP, DoIP, and the R-TAG, but timestamps are only meaningful when taken in hardware at a known tap point.

### Common Design Pitfalls

- **Unsynchronized or drifting gates.** A TAS schedule is only as good as the time base. Monitor the offset, and define the behavior when sync is lost (for example, fall back to a safe schedule).
- **Hidden latency sources.** Store-and-forward switching, MACsec, PHY latency, and DMA/driver queuing at endpoints all add delay that is not visible in the GCL.
- **Mismatched priority maps.** If the PCP-to-traffic-class mapping or the queue count differs between devices, streams change class mid-path.
- **Guard band blindness.** Ignoring maximum frame size (including VLAN, MACsec, and R-TAG overhead) yields windows that are too short.
- **Non-disjoint redundancy.** FRER over paths sharing a switch or power domain gives no protection against that failure.
- **Dynamic services in a static schedule.** SOME/IP services appearing after deployment need preallocated bandwidth or a re-validation process.
- **Assuming preemption works end to end.** It is a per-link feature that both partners must enable and verify.
- **Treating TSN as safety.** TSN gives determinism mechanisms. A safety case still needs hazard analysis, diagnostics, and end-to-end protection.

### Verification Notes

The following items should be confirmed against the primary standard or vendor documentation before being used in a design or specification:

- Exact status and content of IEEE 802.1DG, 802.1DP/SAE AS6675, and the 802.1AS hot-standby amendment
- 802.3cy and other multigigabit-plus automotive PHY status
- Exact 10BASE-T1S node-count and cable-length limits
- Exact worst-case non-preemptable fragment size under 802.3br
- `tc` unit conventions for `cbs` and the offload support of a specific NIC driver
- AUTOSAR release-specific time synchronization and secured-time features

**Key Points**

- Automotive TSN converges control, sensor, infotainment, and bulk traffic onto one Ethernet fabric using standardized determinism mechanisms.
- gPTP is the foundation, TAS gives cyclic determinism, CBS and ATS handle shaped and sporadic flows, PSFP gives isolation, and FRER gives seamless redundancy.
- Offline, tool-generated configuration is the dominant pattern because topology and traffic are known at design time.
- Real timing bounds come from the full path: switch architecture, PHY latency, security overhead, and endpoint software, not just the GCL.
- 5G-TSN and cross-industry profiles extend the same toolbox beyond the vehicle, but interoperability is defined per profile.

**Conclusion**

TSN turns standard Ethernet into a deterministic, mixed-criticality fabric suitable for zonal and software-defined vehicle architectures. A successful deployment treats time synchronization, scheduling, protection, redundancy, and security as one integrated design problem and validates each against measured behavior on target hardware.

**Related Topics**

- IEEE 802.1AS-2020 multiple time domains and grandmaster redundancy
- Network calculus and worst-case latency analysis for TSN
- AUTOSAR Adaptive Platform and SOME/IP service design for TSN
- 10BASE-T1S PLCA and zone-edge Ethernet
- IEC/IEEE 60802 industrial automation TSN profile
- 5G-TSN integration and the 3GPP TSN bridge model
- MACsec key management and TSN timing interaction
- TSN configuration with YANG, NETCONF, and CNC/CUC tooling
- Mixed-criticality scheduling and ISO 26262 freedom from interference