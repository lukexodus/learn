## PTP Profiles for Industry and Power


### Purpose of PTP Profiles

IEEE 1588 (Precision Time Protocol, PTP) is a toolbox. It defines many optional features: transports, delay mechanisms, clock types, message rates, and management schemes. Two conforming devices can therefore be unable to synchronize with each other. A **PTP profile** is a documented selection of those options. It fixes required and prohibited features, attribute defaults and ranges, the transport, and the node types. This gives an industry a predictable, interoperable, testable subset of PTP.

Different industries need very different subsets:

- **Industrial automation** needs deterministic, TSN-integrated sync for motion control and coordinated I/O.
- **Power utilities** need sub-microsecond, layer-2, hardware-assisted sync for sampled values, synchrophasors, and protection.
- **Telecom** needs wide-area phase and frequency distribution.
- **Broadcast** needs media-clock alignment.

**Key Points**

- A profile does not change the PTP wire format. It constrains how PTP is used, and it may add TLVs (Type-Length-Value extensions) or management requirements.
- Devices running different profiles on the same domain and transport can misbehave. Profile isolation through domain numbers and the `transportSpecific`/`majorSdoId` field is a design requirement.
- Behavior can vary by standard edition and by vendor implementation. Always validate against the edition your devices claim.

### IEEE 1588 Refresher

#### Message Exchange and Timing Equations

Master and subordinate clocks exchange timestamped messages. **Sync** and **Follow_Up** carry the master's transmit time. **Delay_Req** and **Delay_Resp** implement the end-to-end (E2E) delay mechanism. **Pdelay_Req**, **Pdelay_Resp** and **Pdelay_Resp_Follow_Up** implement the peer-to-peer (P2P) mechanism, which measures each link individually.

For the E2E mechanism, let $t_1$ be the Sync transmit time at the master, $t_2$ the Sync receive time at the subordinate, $t_3$ the Delay_Req transmit time, and $t_4$ its receive time at the master:

$$d=\frac{(t_2-t_1)+(t_4-t_3)}{2}$$



$$\text{offset}=\frac{(t_2-t_1)-(t_4-t_3)}{2}$$

For the P2P mechanism, let $t_1$ be the Pdelay_Req transmit time at the requester, $t_2$ its receive time at the responder, $t_3$ the Pdelay_Resp transmit time, and $t_4$ its receive time at the requester:

$$d_{link}=\frac{(t_4-t_1)-(t_3-t_2)}{2}$$

Both mechanisms assume a symmetric path. If the forward delay is $d_{ms}$ and the reverse delay is $d_{sm}$, the uncorrected offset error is:

$$\epsilon_{asym}=\frac{d_{ms}-d_{sm}}{2}$$

#### Clock Types

- **Ordinary Clock (OC):** one PTP port, either grandmaster or subordinate.
- **Boundary Clock (BC):** multiple ports. It terminates PTP on the subordinate port and regenerates it on master ports.
- **End-to-End Transparent Clock (E2E TC):** forwards PTP event messages and adds residence time to the `correctionField`.
- **Peer-to-Peer Transparent Clock (P2P TC):** adds residence time plus the measured upstream link delay to the `correctionField`.

The `correctionField` is expressed in nanoseconds scaled by $2^{16}$, that is $\text{correctionField}=\text{ns}\times 2^{16}$.

The **Best Master Clock Algorithm (BMCA)** compares announced datasets to elect the grandmaster (GM). It compares `priority1`, `clockClass`, `clockAccuracy`, `offsetScaledLogVariance`, `priority2`, and finally `clockIdentity`.

Standard `clockClass` values include 6 (locked to a primary reference), 7 (holdover within specification), 13/14 (application-specific), 52/58 (degraded alternates), 187/193 (alternate-profile holdover), 248 (default), and 255 (subordinate-only).

PTP time uses the TAI-based PTP epoch. The `currentUtcOffset` field maps it to UTC, and is 37 s at the time of writing.

#### Transport Addressing

| Transport | Identifiers | Primary multicast | Peer-delay multicast |
| --- | --- | --- | --- |
| UDP/IPv4 | UDP 319 (event), 320 (general) | 224.0.1.129 | 224.0.0.107 |
| UDP/IPv6 | UDP 319, 320 | FF0E::181 | FF02::6B |
| IEEE 802.3 Layer 2 | EtherType 0x88F7 | 01-1B-19-00-00-00 | 01-80-C2-00-00-0E |

### Profile Landscape

```mermaid
flowchart TD
    A["IEEE 1588 PTP (2008 = v2, 2019 = v2.1)"] --> B["Default Profiles (E2E, P2P)"]
    A --> C["IEEE 802.1AS gPTP"]
    A --> D["Power Utility Profiles"]
    A --> E["Telecom Profiles (ITU-T)"]
    A --> F["Media Profiles (SMPTE, AES67)"]
    A --> G["Fieldbus Profiles (CIP Sync, PTCP)"]
    C --> H["IEC/IEEE 60802 TSN-IA"]
    C --> I["Automotive and AV (AVnu)"]
    D --> J["IEEE C37.238-2011"]
    J --> K["IEEE C37.238-2017 / IEC/IEEE 61850-9-3"]
    E --> L["G.8265.1 (frequency)"]
    E --> M["G.8275.1 (phase, full support)"]
    E --> N["G.8275.2 (phase, partial support)"]
```

| Profile | Domain | Transport | Delay mechanism | Nominal Sync interval | Accuracy objective |
| --- | --- | --- | --- | --- | --- |
| 1588 Default E2E | General | UDP/IP or L2 | E2E | 1 s | None normative |
| 1588 Default P2P | General | UDP/IP or L2 | P2P | 1 s | None normative |
| IEEE 802.1AS (gPTP) | TSN, AV, industrial | L2 only | P2P only | 125 ms initial | About 1 µs over 7 hops (design target) |
| IEC/IEEE 60802 | Industrial automation | L2 (gPTP) | P2P | Per profile | About 1 µs over up to 64 hops [Unverified; depends on edition] |
| IEEE C37.238 / IEC/IEEE 61850-9-3 | Power utility | L2 only | P2P only | 1 s | ≤ 1 µs total (GM + network) |
| CIP Sync (ODVA) | EtherNet/IP | UDP/IPv4 | E2E or P2P (transparent clocks) | Implementation-defined | Sub-µs class typical [Unverified] |
| PROFINET PTCP | PROFINET IRT | L2 | Own delay measurement | Cyclic | Sub-µs class typical |
| ITU-T G.8275.1 | Telecom | L2 multicast | E2E | 16 Sync/s | ±1.5 µs end-to-end (G.8271) |
| ITU-T G.8275.2 | Telecom | UDP/IP unicast | E2E | Configurable | ±1.5 µs end-to-end, partial on-path support |

### Industrial Automation Profiles

#### IEEE 802.1AS (gPTP)

gPTP is the timing foundation of **Time-Sensitive Networking (TSN)**, the IEEE 802.1 toolset for deterministic Ethernet. It is a PTP profile with these constraints:

- **Layer 2 only**, using the non-forwardable multicast address 01-80-C2-00-00-0E for all messages.
- **Peer delay only.** Delay_Req/Delay_Resp is not used.
- **No transparent clocks.** Every bridge is a time-aware system that receives time on one port and regenerates it on others, adding measured residence time.
- **Every link must be gPTP-capable.** A port that fails the peer-delay checks is marked `asCapable = FALSE`. This is a compliance guard rather than a fallback mode.
- **Rate ratios are propagated.** Each node computes a neighbor rate ratio (NRR) and accumulates a cumulative rate offset to the GM, which lets bridges scale residence time correctly.
- `transportSpecific` = 1 (the `majorSdoId` field in 802.1AS-2020) distinguishes gPTP from other PTP traffic.

The neighbor rate ratio is computed from Pdelay timestamps, where $t_{3,n}$ is the responder's Pdelay_Resp transmit time and $t_{4,n}$ is its receive time at the requester:

$$\text{NRR}=\frac{t_{3,n}-t_{3,0}}{t_{4,n}-t_{4,0}}$$

The rate-compensated link delay is:

$$D=\frac{\text{NRR}\,(t_4-t_1)-(t_3-t_2)}{2}$$

**Default message intervals** (adjustable at run time with the Signaling Message Interval Request TLV):

| Message | Initial `logMessageInterval` | Period |
| --- | --- | --- |
| Sync | -3 | 125 ms |
| Pdelay_Req | 0 | 1 s |
| Announce | 0 | 1 s |

**802.1AS-2020 enhancements:**

- **Multiple gPTP domains** run concurrently, each with its own GM.
- **One-step operation** is allowed.
- **Hot-standby and redundant GM** designs are supported.
- **Terminology moves** from master/slave to primary/secondary style names.
- **A PTP Relay Instance** and **PTP End Instance** architecture is introduced.

The multi-domain capability is the basis for redundant time distribution in industrial deployments.

#### IEC/IEEE 60802 TSN Profile for Industrial Automation

IEC/IEEE 60802 selects TSN features for industrial systems. Its timing part builds on 802.1AS-2020 and typically expects:

- **Two time domains:** a *global time* domain, traceable to an external reference such as UTC/TAI, and a *working clock* domain, an autonomous plant-local time base used for control cycles.
- **Redundant timing** through separate domains on separate paths, with each domain having its own GM.
- **Large networks,** with hop counts and error budgets well beyond the 7-hop gPTP design target.

The exact domain numbers, hop-count objectives and conformance classes depend on the published edition or draft [Unverified]. Confirm them against the edition your devices claim.

#### Fieldbus-Specific Timing

| Technology | Timing approach |
| --- | --- |
| EtherNet/IP (CIP Sync) | ODVA-defined use of IEEE 1588-2008 over UDP/IPv4 with transparent clocks. Used by CIP Motion for coordinated drives. |
| PROFINET IRT | Precision Transparent Clock Protocol (PTCP), which is PTP-like but not wire-compatible with IEEE 1588. PROFINET over TSN uses gPTP. |
| EtherCAT | Distributed Clocks (DC), where each slave keeps a 64-bit ns-resolution time synchronized along the line. It can be aligned to an external PTP grandmaster through a gateway master. |
| CC-Link IE TSN | Uses gPTP (IEEE 802.1AS) for time distribution. |
| POWERLINK / SERCOS III | Cycle-based synchronization frames (SoC / MST) rather than PTP. |

**Illustrative application timing requirements** (application-dependent):

| Application | Typical time accuracy |
| --- | --- |
| Sequence-of-events recording | 1 ms |
| Process automation | 1 ms to 100 µs |
| Coordinated multi-axis motion | ≈ 1 µs |
| High-performance drives and synchronized sampling | ≤ 1 µs, sometimes sub-µs |

### Power Utility Profiles

#### Application Timing Requirements

Substation applications include IEC 61850-9-2 Sampled Values (SV), synchrophasor measurement (IEEE C37.118), line differential protection, and event recording. Time error converts to phase error and to Total Vector Error (TVE):

$$\Delta\phi=360^{\circ}\cdot f\cdot\Delta t$$



$$\text{TVE}\approx 2\pi f\,\Delta t$$

A 1% TVE budget therefore allows $\Delta t=0.01/(2\pi f)$, about 26.5 µs at 60 Hz and 31.8 µs at 50 Hz. Because IEEE C37.118 devices also need margin for measurement error, and protection needs tighter alignment, network time accuracy targets are far tighter than the TVE limit alone.

IEC 61850-5 defines time-synchronization classes:

| Class | Accuracy | Typical use |
| --- | --- | --- |
| T1 | ±1 ms | Event time tagging |
| T2 | ±100 µs | Distributed synchrophasors, some SV |
| T3 | ±25 µs | Synchrophasor |
| T4 | ±4 µs | Zone-selective protection, SV |
| T5 | ±1 µs | Sampled values (process bus), line differential |

#### IEEE C37.238-2011 and the 2017 Revision (IEC/IEEE 61850-9-3)

The **Power Profile** was created by IEEE PES to distribute time inside substations without needing a GNSS/IRIG-B receiver at every device. IEC/IEEE 61850-9-3 (published 2016) was developed jointly with IEEE, and IEEE C37.238-2017 is the harmonized revision. The core mechanics are common to both editions:

- **Layer 2 only,** with Ethernet multicast. Sync and Announce use 01-1B-19-00-00-00. Peer delay uses 01-80-C2-00-00-0E.
- **Peer-to-peer delay mechanism.** Devices in the path are P2P transparent clocks or boundary clocks, and every network device in the timing path must be PTP-aware. Non-aware switches break the error budget.
- **Domain number 0** by default.
- **1 s intervals** for Sync, Announce and Pdelay_Req by default. The profile documents the announce receipt timeout used for GM failure detection. The value has differed between editions, so confirm it in the edition you deploy.
- **One-step and two-step** clocks are both allowed.
- **A dedicated TLV** in Announce (and Sync/Follow_Up so the network can accumulate contributions) carries `grandmasterID`, `grandmasterTimeInaccuracy`, and `networkTimeInaccuracy`. The organization identifier belongs to IEEE PES [Unverified].
- **Alternate Time Offset Indicator TLV** conveys the local time offset and daylight-saving change so devices can display local time while keeping TAI internally.
- **SNMP management (MIB)** is specified for configuration and monitoring.
- **Total time inaccuracy target** is 1 µs from GM to end device, over a defined maximum hop count (stated as 16 for C37.238-2011; other editions may specify differently) [Unverified].

The differences between the 2011 and 2017 editions are mostly in details. These include profile identity, TLV usage, BMCA tie-breaking via `grandmasterID`, and management. Do not assume the two editions interoperate in a mixed deployment without testing [Unverified].

**Key Points**

- The TLV lets every subordinate compute a *total time inaccuracy*: $T_{inacc}=T_{GM,inacc}+T_{net,inacc}$. An IED can then declare its time quality as sufficient or insufficient for its application class.
- Because the profile is L2 and P2P, there is no dependence on IP addressing or DHCP in the time path.

#### Error Budget Example

For an end-to-end budget $T_{total}=\epsilon_{GM}+\sum_{i=1}^{N}\epsilon_i+\epsilon_{IED}$, assume the T5 class (±1 µs):

**Example**

| Component | Contribution |
| --- | --- |
| Grandmaster (GNSS-disciplined) | 100 ns |
| 16 TC hops at 40 ns each (worst case, linear sum) | 640 ns |
| End-device (IED) timestamping and servo | 100 ns |
| **Total** | **840 ns** |
| Remaining margin against 1 µs | 160 ns |

Systematic errors (fixed asymmetries) add linearly, so a per-hop bound of $1000\text{ ns}/16=62.5\text{ ns}$ is the ceiling. Random errors add roughly as $\sqrt{N}\,\sigma_{hop}$, which is why measured results are usually better than the worst-case sum.

#### Redundancy

- **Grandmaster redundancy:** two or more GMs with different `priority1`/`grandmasterID` values. BMCA switches to the standby, and failover time depends on the Announce interval and receipt timeout.
- **PRP (Parallel Redundancy Protocol):** IEC 62439-3 covers PTP over PRP. Each dual-attached node runs PTP independently on its two LAN interfaces, so timing survives the loss of one LAN.
- **HSR (High-availability Seamless Redundancy) rings:** IEC 62439-3 also defines PTP over HSR. PTP messages travel both directions around the ring, and HSR nodes handle them as PTP-aware devices instead of blind duplicate-discard forwarders [Unverified on detailed behavior; implementations vary].
- **GNSS independence:** a substation grandmaster typically holds over on a stable oscillator during GNSS outage. The profile's inaccuracy signaling tells devices when holdover drift exceeds the budget.

#### Substation Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-label="Substation PTP power profile topology (svg_diagram)">
<title>Substation PTP Power Profile Topology (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Substation PTP Power Profile Topology (svg_diagram)</text>
<rect x="30" y="50" width="130" height="44" rx="6" fill="#eef2ff" stroke="#3b4a8c" stroke-width="1.5" />
<text x="95" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">GNSS receiver</text>
<line x1="95" y1="94" x2="95" y2="140" stroke="#555555" stroke-width="1.5" />
<rect x="30" y="140" width="130" height="64" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="95" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Grandmaster</text>
<text x="95" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">clockClass 6 (locked)</text>
<rect x="290" y="60" width="140" height="56" rx="6" fill="#e3f2fd" stroke="#1f6feb" stroke-width="1.5" />
<text x="360" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">LAN A</text>
<text x="360" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">P2P transparent clock</text>
<rect x="290" y="230" width="140" height="56" rx="6" fill="#fff3e0" stroke="#d9480f" stroke-width="1.5" />
<text x="360" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">LAN B</text>
<text x="360" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">P2P transparent clock</text>
<line x1="160" y1="160" x2="290" y2="88" stroke="#1f6feb" stroke-width="1.8" />
<line x1="160" y1="184" x2="290" y2="258" stroke="#d9480f" stroke-width="1.8" stroke-dasharray="6 4" />
<line x1="430" y1="88" x2="570" y2="74" stroke="#1f6feb" stroke-width="1.5" />
<line x1="430" y1="88" x2="570" y2="169" stroke="#1f6feb" stroke-width="1.5" />
<line x1="430" y1="88" x2="570" y2="264" stroke="#1f6feb" stroke-width="1.5" />
<line x1="430" y1="258" x2="570" y2="74" stroke="#d9480f" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="430" y1="258" x2="570" y2="169" stroke="#d9480f" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="430" y1="258" x2="570" y2="264" stroke="#d9480f" stroke-width="1.5" stroke-dasharray="6 4" />
<rect x="570" y="50" width="160" height="48" rx="6" fill="#f5f5f5" stroke="#444444" stroke-width="1.5" />
<text x="650" y="79" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Merging unit (SV)</text>
<rect x="570" y="145" width="160" height="48" rx="6" fill="#f5f5f5" stroke="#444444" stroke-width="1.5" />
<text x="650" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Protection IED</text>
<rect x="570" y="240" width="160" height="48" rx="6" fill="#f5f5f5" stroke="#444444" stroke-width="1.5" />
<text x="650" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PMU / PDC</text>
<text x="380" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Solid = LAN A, dashed = LAN B (PRP parallel redundancy). Every device in the timing path is PTP-aware.</text>
</svg>

### Telecom Profiles for Wide-Area Utility Links

Utilities often cross wide-area networks between substations and control centers. ITU-T telecom profiles are relevant there:

- **G.8265.1** distributes frequency only, over unicast IP with no on-path support.
- **G.8275.1** distributes phase and time with full on-path support. Every node is a telecom boundary clock over Ethernet multicast, at 16 Sync/s, using domains 24 to 43.
- **G.8275.2** distributes phase and time with partial on-path support over unicast IP, using domains 44 to 63.

These target end-to-end phase accuracy of ±1.5 µs (ITU-T G.8271). They are not substation-internal profiles, but they are the standard route for carrying time between substations and primary references.

### Implementation and Engineering

#### Timestamping and Asymmetry

- **Hardware timestamping at the PHY or MAC** is essentially mandatory for sub-µs profiles. Software timestamping adds microseconds of jitter.
- **Fiber length asymmetry** creates offset error. Light travels at about 5 ns per meter, so 1 m of difference between forward and reverse fibers gives about 2.5 ns of error.
- **Single-fiber bidirectional optics** use two wavelengths with different group delays. Calibrate this asymmetry.
- **Energy-Efficient Ethernet (EEE)** should be disabled on timing paths, since it introduces variable latency.
- **Media converters and non-PTP-aware switches** are frequent causes of unexplained error and should not be used in the timing path.
- **Cascaded boundary clocks** can amplify noise through servo peaking. Power and gPTP designs prefer transparent or relay-style forwarding to limit this.

#### Example: gPTP and Power Profile Configuration with linuxptp

These are illustrative. Verify option names against your installed linuxptp version.

**Example**

```ini
# gPTP (IEEE 802.1AS) style
[global]
gmCapable               1
priority1               248
priority2               248
logAnnounceInterval     0
logSyncInterval         -3
syncReceiptTimeout      3
neighborPropDelayThresh 800
min_neighbor_prop_delay -20000000
assume_two_step         1
path_trace_enabled      1
follow_up_info          1
transportSpecific       0x1
ptp_dst_mac             01:80:C2:00:00:0E
network_transport       L2
delay_mechanism         P2P
domainNumber            0
```

```ini
# Power-profile style (C37.238 / 61850-9-3), values illustrative
[global]
domainNumber            0
network_transport       L2
delay_mechanism         P2P
time_stamping           hardware
priority1               128
priority2               128
logAnnounceInterval     0
logSyncInterval         0
logMinPdelayReqInterval 0
announceReceiptTimeout  2
# Newer linuxptp releases also expose power_profile.* keys for the TLV
# (grandmasterID, inaccuracy values); check `man ptp4l` for your version.
```

```bash
ptp4l -f gPTP.cfg -i eth0 -i eth1 -m
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Output** (illustrative format from a subordinate reaching lock)



```
ptp4l[512.104]: port 1: LISTENING to UNCALIBRATED on RS_SLAVE
ptp4l[512.905]: port 1: UNCALIBRATED to SLAVE on MASTER_CLOCK_SELECTED
ptp4l[513.905]: rms  412 max  655 freq -18320 +/-  95 delay   540 +/-   3
ptp4l[523.906]: rms   14 max   31 freq -18402 +/-  11 delay   538 +/-   2
```

### Verification and Metrics

Time error is $x(t)=T_{sub}(t)-T_{ref}(t)$. Common metrics:

- **max|TE|:** the peak absolute time error, compared directly to the profile limit (for example 1 µs).
- **cTE / dTE:** constant and dynamic time error. The constant part reflects calibration and asymmetry, and the dynamic part reflects noise and wander.
- **MTIE (Maximum Time Interval Error)**, defined over observation window $\tau$:

$$\text{MTIE}(\tau)=\max_{t}\left[\max_{t\le u\le t+\tau}x(u)-\min_{t\le u\le t+\tau}x(u)\right]$$

- **TDEV (Time Deviation):** characterizes the noise type (white, flicker, random walk) across observation intervals.

Typical test cases include BMCA and GM failover timing, holdover behavior, TLV correctness (power), `asCapable` transitions (gPTP), asymmetry sensitivity, and behavior under network load. Load is the practical stress test, because heavy traffic and bursty queues create packet delay variation that PTP must reject or avoid through TC/relay hardware.

### Security and Resilience

- **GNSS vulnerability:** jamming and spoofing threaten GNSS-locked grandmasters. Mitigations include multi-constellation or multi-band receivers, holdover oscillators, and cross-checks against a second timing source.
- **PTP integrated security:** IEEE 1588-2019 includes an experimental security mechanism. Deployment maturity and vendor support vary [Unverified].
- **MACsec (IEEE 802.1AE) on timing links** needs hardware that timestamps at the correct point relative to encryption. Otherwise it adds error.
- **Access control:** restrict who can inject PTP frames (port security, VLAN isolation, filtering unexpected `clockClass` and `priority` values at the edge).
- **High-accuracy option:** the IEEE 1588-2019 High Accuracy Default PTP Profile, based on White Rabbit, targets sub-nanosecond synchronization over fiber, for cases such as accelerator facilities and precision measurement.

### Profile Selection Guide

| Requirement | Suggested profile |
| --- | --- |
| Deterministic TSN-based control network | IEEE 802.1AS (gPTP), with IEC/IEEE 60802 conventions where applicable |
| Substation process bus, sampled values, synchrophasors | IEEE C37.238-2017 / IEC/IEEE 61850-9-3 |
| Sync across the WAN between substations | ITU-T G.8275.1 or G.8275.2 |
| EtherNet/IP motion systems | CIP Sync |
| PROFINET IRT | PTCP, or gPTP for PROFINET over TSN |
| General-purpose or lab use | 1588 Default E2E or P2P |
| Sub-nanosecond needs | 1588-2019 High Accuracy Default PTP Profile |

### Common Pitfalls

- Mixing profiles on one domain or L2 segment. Set distinct domain numbers and verify the `transportSpecific`/`majorSdoId` values.
- Putting a non-PTP-aware switch in a power or gPTP timing path.
- Ignoring calibration: SFP latency, PHY latency asymmetry, and cable length asymmetry.
- Assuming the 2011 and 2017 power-profile editions interoperate, or that different vendors interpret optional behavior alike.
- Trusting GM status without checking holdover quality and inaccuracy signaling.
- Testing only in an idle network. Verify under realistic traffic load.

**Related Topics**

- IEEE 802.1AS-2020 multi-domain and redundant GM architecture
- IEC/IEEE 60802 conformance classes and time-synchronization test procedures
- IEC 62439-3 PRP and HSR timing behavior
- IEEE C37.118 synchrophasor requirements and TVE compliance testing
- ITU-T G.8271, G.8272 and G.8273.x timing performance and clock classes
- SyncE (ITU-T G.8262) and hybrid frequency/phase distribution
- White Rabbit and the IEEE 1588-2019 High Accuracy profile
- GNSS resilience: anti-spoofing, holdover oscillators, and eLoran-style backups
- YANG and SNMP management models for PTP/gPTP devices
- Timestamping hardware design: PHY, MAC and FPGA implementations