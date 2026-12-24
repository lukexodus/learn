## 5G and TSN Integration


### Introduction

**Time-Sensitive Networking (TSN)** is a family of IEEE 802.1 standards that adds deterministic, bounded-latency, time-synchronized delivery to standard Ethernet. It is the wired backbone of modern industrial automation, carrying cyclic control traffic for PLCs, drives, and I/O alongside best-effort traffic.

**5G integration with TSN** lets mobile or hard-to-cable assets (AGVs, robot cells, rotating machinery) participate in the same deterministic Layer-2 domain as wired devices. 3GPP specified this in Release 16 by modeling the entire 5G system (5GS) as one or more **logical TSN bridges**. Industrial controllers and TSN configuration tools can then treat the radio network as just another bridge.

Integration has to bridge three concerns:

- **Configuration**: TSN's centralized configuration model (IEEE 802.1Qcc) must be translated into 5G QoS and radio scheduling.
- **Time**: the 5G system clock and the factory's gPTP time domain must be aligned.
- **Determinism**: a scheduled radio link with variable delay must be made to look like a bridge with a bounded, reportable delay.

**Key Points**

- The 5GS acts as a Layer-2 bridge using **Ethernet PDU sessions** between a device-side translator (DS-TT) and a network-side translator (NW-TT).
- A **TSN Application Function (TSN AF)** connects the TSN configuration entity (CNC) to the 5G policy framework (PCF/SMF).
- **TSC Assistance Information (TSCAI)** tells the gNB when time-critical bursts arrive so it can pre-schedule radio resources.
- Behavior varies with 3GPP release, vendor implementation, and device capability. Verify the exact feature set before committing to a design.

### TSN Foundations

TSN is a toolbox of independent standards. A given deployment uses a subset.

| Standard | Name | Function |
| --- | --- | --- |
| IEEE 802.1AS | Timing and synchronization (gPTP) | Network-wide time distribution; defines time-aware systems and multiple gPTP domains |
| IEEE 802.1Qbv | Time-Aware Shaper (TAS) | Per-queue gates opened and closed by a cyclic Gate Control List (GCL) |
| IEEE 802.1Qbu / 802.3br | Frame preemption | Lets express frames interrupt lower-priority frames |
| IEEE 802.1Qav | Credit-Based Shaper | Bandwidth shaping for audio/video-class streams |
| IEEE 802.1Qci | Per-Stream Filtering and Policing (PSFP) | Ingress filtering, metering, and gating per stream |
| IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) | Duplicate streams over disjoint paths and eliminate duplicates at the receiver |
| IEEE 802.1Qcr | Asynchronous Traffic Shaping (ATS) | Shaping without network-wide time synchronization |
| IEEE 802.1Qch | Cyclic Queuing and Forwarding (CQF) | Simple cycle-based bounded-latency forwarding |
| IEEE 802.1Qcc | Stream Reservation Protocol enhancements and configuration | Defines the User/Network Interface (UNI) and configuration models |

IEC/IEEE 60802 defines a TSN profile for industrial automation. [Unverified] Check the current publication status of the profile and any dependent amendments before relying on it.

**IEEE 802.1Qcc configuration models**

- **Fully centralized**: a **Centralized User Configuration (CUC)** collects the talkers' and listeners' stream requirements and passes them to a **Centralized Network Configuration (CNC)**. The CNC computes paths and schedules and configures every bridge, typically via NETCONF/YANG. This is the model the 5G integration targets.
- **Fully distributed**: end stations and bridges signal requirements with the Stream Reservation Protocol (SRP).
- **Centralized network, distributed user**: a hybrid.

A stream is described to the network by its **traffic specification**: transmission interval, maximum frames per interval, maximum frame size, and optionally a time-aware transmission offset. It also carries **user-to-network requirements**, chiefly the maximum latency.

### Integration Rationale and Challenges

| Driver | Detail |
| --- | --- |
| Mobility | AGVs, mobile manipulators, and handheld devices cannot use cables |
| Flexible production | Reconfigurable cells benefit from wireless attachment |
| Hard-to-cable assets | Rotating machinery, cranes, and remote sites |
| Uniform operations | One Layer-2 domain, one configuration tool |

| Challenge | Why it matters |
| --- | --- |
| Variable radio delay | Scheduling, retransmissions, and TDD alignment add delay and jitter that wired links do not have |
| Different time sources | The 5G system clock and the factory gPTP domain are separate and must be bridged |
| Configuration translation | TSN schedules are expressed in bridge terms, while 5G uses QoS flows and radio grants |
| Device support | DS-TT and NW-TT features (hold-and-forward, filtering, timestamping) are capability-dependent |
| Accuracy | Industrial synchronization targets are about 1 µs, which is demanding over a radio interface |

### 3GPP Architecture for the 5GS Bridge

#### Logical Bridge Model

The 5GS presents itself to the TSN domain as a **Layer-2 bridge**. 3GPP defines one 5GS bridge per UPF, identified by a bridge ID.

- **Ports on the device side** are **DS-TT (Device-Side TSN Translator)** ports. A DS-TT exposes Ethernet ports to attached devices, and each port is bound to one PDU session.
- **Ports on the network side** are **NW-TT (Network-Side TSN Translator)** ports, hosted at the UPF and connected to the wired TSN network through N6.
- **The bridge's internal path** between a DS-TT port and an NW-TT port is the PDU session, carried over the radio and N3.
- **Forwarding** is by MAC address. The 5GS learns MAC addresses behind each DS-TT port and the UPF forwards Layer-2 frames accordingly. Optional 5G LAN (virtual network group) features allow local switching between UEs at the UPF.

The PDU session type must be **Ethernet**, which carries Layer-2 frames. Support for this session type depends on the core and the device.

#### Functions and Roles

| Entity | Role in the 5G-TSN Integration |
| --- | --- |
| DS-TT | UE-side translator: Ethernet ports, hold-and-forward buffering, gPTP timestamping, optional per-stream filtering and policing, port management |
| NW-TT | UPF-side translator with the same functions toward the wired network |
| TSN AF | Application function that exposes the 5GS bridge to the CNC and translates TSN configuration into 5G policy requests |
| PCF | Derives policy and charging control rules, including TSC QoS and TSCAI, from TSN AF requests |
| SMF | Applies the rules: sets up QoS flows, sends TSCAI to the gNB through the AMF and N2, and exchanges port management information |
| gNB | Uses TSCAI to schedule configured grants (uplink) and semi-persistent scheduling (downlink) |
| UE | Hosts the DS-TT, applies QoS rules, delivers 5G time to the DS-TT |
| UPF | Hosts the NW-TT, enforces QoS, forwards Ethernet frames |

Two information containers carry port-level management data:

- **PMIC (Port Management Information Container)**: management information for a TT port, exchanged between the TSN AF side and the DS-TT port (through SMF and NAS) or the NW-TT port.
- **UMIC (User plane node Management Information Container)**: management information for the user-plane node (the NW-TT / UPF bridge itself), carried on N4 between SMF and UPF.

These containers allow, for example, discovery of port capabilities and configuration of a port-level 802.1Qbv schedule.

#### TSC Assistance Information (TSCAI)

TSCAI describes a time-sensitive flow so the radio can schedule for it in advance:

- **Flow direction** (uplink or downlink).
- **Periodicity**: the burst repetition period.
- **Burst Arrival Time (BAT)**: when the first packet of a burst arrives at the ingress of the 5GS (at the NW-TT for downlink, at the DS-TT for uplink).
- **Survival time** (from Release 17): how long the application tolerates missed messages before it enters a failure state.

TSN AF supplies a TSC assistance container to the PCF. The PCF derives TSCAI, the SMF forwards it over N2, and the gNB uses it to align configured grants or semi-persistent scheduling with burst arrivals.

#### Mapping Between TSN and 5G Concepts

| TSN Concept | 5G Counterpart |
| --- | --- |
| Bridge | 5GS bridge (one per UPF) |
| Bridge port | DS-TT or NW-TT port, bound to a PDU session endpoint |
| Stream (talker to listener) | QoS flow identified by Ethernet packet filters (MAC, VLAN, priority) |
| Traffic class (priority code point) | 5QI and QoS flow identifier (QFI) |
| Gate schedule for a stream | Configured grant / SPS plus TSCAI burst arrival time and periodicity |
| Per-stream filtering and policing (802.1Qci) | QoS enforcement at the UPF and DS-TT |
| gPTP time domain | 5G system clock plus RRC reference time, with gPTP timestamping at the TTs |
| FRER (802.1CB) | Redundant PDU sessions and PDCP duplication around, or inside, the 5GS |
| CNC | Interfaces with the TSN AF, which acts for the 5GS bridge |

#### Release Evolution

| Release | TSN-Relevant Capabilities |
| --- | --- |
| Rel-15 | Ethernet PDU session type, 5QIs for delay-critical GBR, URLLC radio basics (mini-slots, configured grant, PDCP duplication) |
| Rel-16 | 5GS as logical TSN bridge, TSN AF, DS-TT/NW-TT, PMIC/UMIC, TSCAI, 5G system as a gPTP time-aware system, 5G LAN, redundant PDU sessions, multiple concurrent configured grants and SPS configurations |
| Rel-17 | Time-synchronization exposure beyond gPTP, survival time in TSCAI, propagation-delay compensation and sync accuracy enhancements, further IIoT/URLLC enhancements |
| Rel-18 and later | Continued time-sync resiliency and integration with IETF Deterministic Networking (DetNet). [Unverified] Details evolve, so check the current specifications. |

The relevant specifications are TS 23.501 (architecture), TS 23.502 (procedures), TS 23.503 (policy and charging), TS 38.300 and TS 38.331 (NR and RRC, including the reference time information), and TS 22.104 (cyber-physical service requirements).

#### End-to-End Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 480" width="100%" role="img" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>5G and TSN Integration Reference Architecture (svg_diagram)</title>
<rect width="960" height="480" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">5G and TSN Integration Reference Architecture (svg_diagram)</text>
<text x="30" y="52" font-size="11" fill="#444444">Management and control plane</text>
<rect x="30" y="60" width="110" height="44" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="85" y="86" text-anchor="middle" fill="#111111">CUC</text>
<rect x="170" y="60" width="170" height="44" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="255" y="86" text-anchor="middle" fill="#111111">CNC (IEEE 802.1Qcc)</text>
<rect x="380" y="60" width="110" height="44" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="435" y="86" text-anchor="middle" fill="#111111">TSN AF</text>
<rect x="530" y="60" width="90" height="44" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="575" y="86" text-anchor="middle" fill="#111111">PCF</text>
<rect x="660" y="60" width="90" height="44" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="705" y="86" text-anchor="middle" fill="#111111">SMF</text>
<line x1="140" y1="82" x2="168" y2="82" stroke="#444444" marker-end="url(#arr2)" />
<line x1="340" y1="82" x2="378" y2="82" stroke="#444444" marker-end="url(#arr2)" />
<line x1="490" y1="82" x2="528" y2="82" stroke="#444444" marker-end="url(#arr2)" />
<line x1="620" y1="82" x2="658" y2="82" stroke="#444444" marker-end="url(#arr2)" />
<line x1="435" y1="104" x2="435" y2="203" stroke="#6d28d9" stroke-dasharray="5 3" marker-end="url(#arr2)" />
<text x="445" y="150" font-size="11" fill="#444444">bridge info, TSC QoS, TSCAI</text>
<line x1="230" y1="104" x2="200" y2="248" stroke="#b45309" stroke-dasharray="5 3" marker-end="url(#arr2)" />
<text x="95" y="170" font-size="11" fill="#444444">Qbv schedule to wired bridges</text>
<rect x="280" y="205" width="470" height="150" rx="8" fill="#f8fafc" stroke="#64748b" stroke-dasharray="6 4" />
<text x="515" y="224" text-anchor="middle" font-weight="bold" fill="#111111">5G System as a logical TSN bridge</text>
<rect x="20" y="250" width="100" height="56" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="70" y="274" text-anchor="middle" fill="#111111">Talker</text>
<text x="70" y="292" text-anchor="middle" font-size="11" fill="#444444">PLC / controller</text>
<rect x="150" y="250" width="100" height="56" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="200" y="274" text-anchor="middle" fill="#111111">TSN Bridge</text>
<text x="200" y="292" text-anchor="middle" font-size="11" fill="#444444">802.1Qbv</text>
<rect x="295" y="250" width="120" height="56" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="355" y="272" text-anchor="middle" fill="#111111">UE + DS-TT</text>
<text x="355" y="290" text-anchor="middle" font-size="10" fill="#444444">Ethernet PDU session</text>
<rect x="450" y="250" width="100" height="56" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="500" y="272" text-anchor="middle" fill="#111111">gNB</text>
<text x="500" y="290" text-anchor="middle" font-size="10" fill="#444444">TSCAI scheduling</text>
<rect x="585" y="250" width="150" height="56" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="660" y="272" text-anchor="middle" fill="#111111">UPF + NW-TT</text>
<text x="660" y="290" text-anchor="middle" font-size="10" fill="#444444">hold-and-forward, gPTP</text>
<rect x="765" y="250" width="80" height="56" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="805" y="274" text-anchor="middle" fill="#111111">TSN Bridge</text>
<text x="805" y="292" text-anchor="middle" font-size="11" fill="#444444">802.1Qbv</text>
<rect x="870" y="250" width="75" height="56" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="907" y="274" text-anchor="middle" fill="#111111">Listener</text>
<text x="907" y="292" text-anchor="middle" font-size="11" fill="#444444">I/O, drive</text>
<line x1="120" y1="278" x2="148" y2="278" stroke="#444444" marker-end="url(#arr2)" />
<line x1="250" y1="278" x2="293" y2="278" stroke="#444444" marker-end="url(#arr2)" />
<line x1="415" y1="278" x2="448" y2="278" stroke="#666666" stroke-dasharray="4 3" marker-end="url(#arr2)" />
<line x1="550" y1="278" x2="583" y2="278" stroke="#444444" marker-end="url(#arr2)" />
<line x1="735" y1="278" x2="763" y2="278" stroke="#444444" marker-end="url(#arr2)" />
<line x1="845" y1="278" x2="868" y2="278" stroke="#444444" marker-end="url(#arr2)" />
<rect x="450" y="395" width="100" height="40" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="500" y="413" text-anchor="middle" fill="#111111">5G clock</text>
<text x="500" y="428" text-anchor="middle" font-size="10" fill="#444444">GNSS or PTP</text>
<line x1="500" y1="395" x2="500" y2="308" stroke="#16a34a" marker-end="url(#arr2)" />
<rect x="585" y="395" width="150" height="40" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="660" y="413" text-anchor="middle" fill="#111111">gPTP Grandmaster</text>
<text x="660" y="428" text-anchor="middle" font-size="10" fill="#444444">factory working clock</text>
<line x1="660" y1="395" x2="660" y2="308" stroke="#16a34a" marker-end="url(#arr2)" />
<line x1="30" y1="458" x2="70" y2="458" stroke="#444444" />
<text x="78" y="462" font-size="11" fill="#111111">Ethernet frames (data plane)</text>
<line x1="270" y1="458" x2="310" y2="458" stroke="#666666" stroke-dasharray="4 3" />
<text x="318" y="462" font-size="11" fill="#111111">NR air interface or control path</text>
<line x1="560" y1="458" x2="600" y2="458" stroke="#16a34a" />
<text x="608" y="462" font-size="11" fill="#111111">Time distribution</text>
</svg>

### Configuration and QoS Mapping

#### Configuration Flow

In the fully centralized model, the 5GS participates in CNC planning as a bridge. The TSN AF first reports bridge information (ports, supported traffic classes, bridge delay), and later receives the stream configuration the CNC computed.

```mermaid
sequenceDiagram
    participant CUC
    participant CNC
    participant AF as TSN AF
    participant PCF
    participant SMF
    participant GNB as gNB
    participant TT as DS-TT and NW-TT
    AF->>CNC: Report 5GS bridge info with ports, traffic classes, bridge delay
    CUC->>CNC: Stream requirements with interval, frame size, max latency
    CNC->>CNC: Compute paths and gate schedules using bridge delay range
    CNC->>AF: Configure 5GS bridge for the stream
    AF->>PCF: Policy request with TSC QoS and TSC assistance container
    PCF->>SMF: PCC rules with Ethernet filters, 5QI, GFBR, TSCAI
    SMF->>GNB: QoS flow setup with TSCAI over N2
    SMF->>TT: Port and node management info via PMIC and UMIC
    GNB->>GNB: Pre-schedule configured grant or SPS using burst arrival time
    CNC->>CNC: Configure wired bridges with matching Qbv schedules
```

#### Translating Stream Parameters to 5G QoS

| TSN Stream Parameter (802.1Qcc) | 5G Parameter |
| --- | --- |
| Transmission interval | TSCAI periodicity |
| Time-aware transmission offset | TSCAI burst arrival time |
| Maximum frames per interval and frame size | Maximum data burst volume and guaranteed flow bit rate (GFBR) |
| Maximum latency | Packet delay budget (PDB), after subtracting terminal residence times |
| Stream identification (MAC, VLAN) | Ethernet packet filter in the QoS rule |
| Priority code point | 5QI / QFI mapping and allocation and retention priority |
| Redundancy requirement | Redundant PDU sessions and PDCP duplication |

The required guaranteed bit rate for a stream of $N$ frames of $S$ bytes per interval $T$ is:

$$GFBR \ge \frac{N\cdot S\cdot 8}{T}$$

**Example**: 2 frames of 128 bytes every 1 ms gives $GFBR = \frac{2\cdot 128\cdot 8}{0.001} = 2.048$ Mbps. Add headroom for retransmissions and any rate-accounting differences between the Layer-2 frame and the 5G QoS flow.

Delay-critical guaranteed-bit-rate 5QIs are the usual choice for scheduled TSN streams. TS 23.501 defines 5QI 82 and 5QI 83 for discrete automation (packet delay budget 10 ms, packet error rate $10^{-4}$, with different default maximum burst volumes). Confirm the values against the release in use.

### Time Synchronization

#### Two Time Domains

- The **5G system clock** is the internal reference of the 5GS. gNBs and UPFs are synchronized to it, typically from GNSS or a PTP source.
- The **working clock domain** is the gPTP domain that the industrial devices use for scheduling, such as cyclic application timing and the Qbv gate schedule.

The 5GS carries working-domain gPTP messages across the bridge and corrects them by the time spent in transit. This is how it presents itself to TSN as a **gPTP time-aware system**.

#### Delivery Mechanisms

1. **5G system clock to UE**: the gNB provides reference time to the UE over the radio, using the RRC reference time information element, carried in system information (SIB9) or in a dedicated downlink message. The time resolution is 10 ns, and the UE compensates propagation delay (for example from timing advance). Broadcast system information is generally not integrity-protected, so unicast delivery is preferable where spoofing is a concern. [Inference]
2. **gPTP across the bridge**: gPTP Sync messages from the factory grandmaster arrive at the NW-TT. The NW-TT timestamps ingress using the 5G system clock, and the DS-TT timestamps egress using the 5G clock distributed to the UE. The residence time is added to the gPTP correction field.

```mermaid
flowchart LR
    EXT[Factory gPTP grandmaster] -->|Sync and Follow_Up| NWTT[NW-TT at UPF: ingress timestamp]
    NWTT -->|gPTP in Ethernet PDU session| DSTT[DS-TT at UE: egress timestamp]
    DSTT -->|Sync with updated correctionField| DEV[TSN end device]
    GM5G[5G clock source GNSS or PTP] --> GNB[gNB]
    GM5G --> UPF[UPF]
    GNB -->|RRC reference time| UE[UE 5G clock]
    UE --> DSTT
    UPF --> NWTT
```

#### Residence Time and Correction Field

For a gPTP Sync message crossing the 5GS:

$$RT = t_{egress,DS-TT} - t_{ingress,NW-TT}$$

where both timestamps use the 5G system clock. The forwarded correction field is updated as:

$$CF_{out} = CF_{in} + RT\cdot r$$

where $r$ is the rate ratio between the working-domain grandmaster and the 5G clock. This keeps the end device's computed offset consistent even though the message spent a variable time inside the 5GS.

#### Synchronization Error Budget

Error contributions combine as a worst-case sum or, for independent errors, as a root-sum-square:

$$\epsilon_{max} = \sum_i |\epsilon_i| \qquad \sigma_{total} = \sqrt{\sum_i \sigma_i^2}$$

Industrial targets are about 1 µs, and 3GPP time-synchronization requirements for the 5GS are of that order. The next section computes an illustrative budget (the values are design assumptions, not measurements):

| Contribution | Illustrative Error |
| --- | --- |
| External grandmaster to NW-TT | 100 ns |
| NW-TT timestamping | 50 ns |
| 5G clock delivery over the air interface | 400 ns |
| DS-TT timestamping | 50 ns |

The worst-case sum is 600 ns and the root-sum-square is about 418 ns, both within a 1 µs target. [Inference] Real budgets must include holdover behavior, temperature, and multi-cell handover effects, and must be verified by measurement.

Release 17 extended the 5GS time-synchronization capabilities, including exposure of 5G time to applications and devices that are not gPTP-aware. [Unverified] Service names and parameters vary, so consult the specifications for the release in use.

### Deterministic Delivery over the Radio

#### Aligning the TSN Cycle with the TDD Pattern

With TDD, uplink transmission opportunities occur at fixed positions in a repeating pattern. If a TSN stream's cycle time $T_c$ does not align with the TDD period $T_p$, each burst sees a different waiting time and jitter appears even without interference.

The number of distinct phases between the arrival instants and the TDD pattern is:

$$N_{phase} = \frac{T_p}{\gcd(T_c, T_p)}$$

When $T_c$ is an integer multiple of $T_p$ (or the reverse), $N_{phase}$ is small and the arrival phase is stable. A single phase gives zero alignment jitter, and the talker's transmit offset or the burst arrival time can then be tuned so bursts arrive just before an uplink slot.

**Example**

The script computes the uplink access plus transmission time (waiting for the next uplink slot, then one slot to transmit) for two TDD patterns at 30 kHz subcarrier spacing (0.5 ms slots, 2.5 ms period). `D` is a downlink slot, `S` is a special slot (treated as not carrying uplink), and `U` is an uplink slot.

```python
from math import gcd

SLOT_US = 500  # 30 kHz SCS -> 0.5 ms slots

def ul_wait_stats(pattern, cycle_us):
    period = len(pattern) * SLOT_US
    ul_starts = [i * SLOT_US for i, c in enumerate(pattern) if c == "U"]
    hyper = cycle_us * period // gcd(cycle_us, period)
    waits = []
    for t in range(0, hyper, cycle_us):
        phase = t % period
        nxt = min((s for s in ul_starts if s >= phase), default=ul_starts[0] + period)
        waits.append(nxt - phase + SLOT_US)  # wait for slot start + one UL slot of transmission
    phases = period // gcd(cycle_us, period)
    return waits, phases

print(f"{'pattern':<8}{'cycle_ms':>9}{'phases':>8}{'min_ms':>8}{'mean_ms':>9}{'max_ms':>8}{'jitter_ms':>11}")
for pattern in ("DDDSU", "DSUUU"):
    for cycle in (1000, 2000, 2500, 5000):
        w, ph = ul_wait_stats(pattern, cycle)
        print(f"{pattern:<8}{cycle/1000:>9.1f}{ph:>8}{min(w)/1000:>8.2f}{sum(w)/len(w)/1000:>9.2f}{max(w)/1000:>8.2f}{(max(w)-min(w))/1000:>11.2f}")
```

**Output**



```
pattern  cycle_ms  phases  min_ms  mean_ms  max_ms  jitter_ms
DDDSU         1.0       5    0.50     1.50    2.50       2.00
DDDSU         2.0       5    0.50     1.50    2.50       2.00
DDDSU         2.5       1    2.50     2.50    2.50       0.00
DDDSU         5.0       1    2.50     2.50    2.50       0.00
DSUUU         1.0       5    0.50     0.80    1.50       1.00
DSUUU         2.0       5    0.50     0.80    1.50       1.00
DSUUU         2.5       1    1.50     1.50    1.50       0.00
DSUUU         5.0       1    1.50     1.50    1.50       0.00
```

Cycles that are not integer multiples of the 2.5 ms TDD period (1 ms and 2 ms) produce five phases and up to 2.0 ms of alignment jitter on the downlink-heavy pattern. Aligned cycles (2.5 ms and 5 ms) produce one phase and zero alignment jitter, but a fixed offset (2.5 ms for `DDDSU`, 1.5 ms for `DSUUU`). With a single phase, shifting the burst arrival time to coincide with an uplink slot start reduces the wait to a single slot (0.5 ms). The `DSUUU` pattern gives a lower mean and a smaller worst case because it offers more uplink slots.

This model is simplified. It ignores processing time, scheduling-request and grant handshakes (which configured grants avoid), retransmissions, and the use of uplink symbols in special slots.

#### Configured Grants and Semi-Persistent Scheduling

TSCAI lets the gNB reserve resources for periodic bursts without a per-packet scheduling-request exchange. Release 16 added support for multiple concurrent configured-grant and SPS configurations, so several streams with different periodicities can coexist. Support for non-integer-millisecond periodicities and fine-grained offsets varies by release and device capability. [Unverified] Exact periodicity sets depend on the specification release and the vendor implementation.

#### Bridge Delay, Hold-and-Forward, and Downstream Schedules

A TSN bridge reports its delay per port pair and traffic class. 802.1Qcc models a frame-size-independent component and a size-dependent component. The 5GS reports a **minimum and maximum bridge delay** per port pair and traffic class, derived from its terminal residence times and the delay of the 5G QoS flow. The exact composition is specified in TS 23.501.

The delay variation determines how wide the downstream scheduling windows must be:

$$\Delta d = d_{max} - d_{min}$$

**Example**: with $d_{min} = 1.2$ ms and $d_{max} = 3.7$ ms, $\Delta d = 2.5$ ms. Unless the variation is removed, every downstream bridge's gate for that stream would have to stay open for the whole variation window, which wastes time-critical bandwidth.

The standard remedy is **hold-and-forward** at the egress translator. The TT buffers each frame and releases it at a defined time, so that the delay seen by downstream bridges is effectively deterministic (equal to $d_{max}$ plus timestamp error) rather than variable. The cost is that latency is set by the worst case, not the average.

#### Reliability

- **PDCP duplication** sends copies of each packet over independent radio legs (carrier aggregation or dual connectivity).
- **Redundant PDU sessions** (Release 16) provide disjoint paths through two UPFs, so a single user-plane failure does not drop the stream.
- **FRER (802.1CB)** can replicate and eliminate frames at TSN nodes around the 5GS, using the two redundant PDU sessions as the two paths.

For $n$ independent paths each with success probability $r$, the combined success probability is:

$$R_n = 1-(1-r)^n$$

For $r = 0.999$ and $n = 2$, $R_2 = 0.999999$. The independence assumption is optimistic, because shared blockage, a common clock, or a common transport segment reduces the gain.

#### Mobility

The DS-TT port stays attached to the same PDU session while the UE moves between cells, so the bridge topology seen by the CNC does not change. Handover can still cause a delay spike. Release 16 mobility features (conditional handover and dual active protocol stack handover) aim to reduce interruption time, but real interruption depends on the implementation, and time-critical applications must tolerate or survive it. [Inference] Use the survival time of the application to decide whether handover interruption is acceptable.

### Time-Aware Shaper Schedule for the Wired Side

A Qbv gate control list defines, for each queue, when its gate is open in a repeating cycle. A guard band before a protected window stops a lower-priority frame that started just before the window from delaying the critical traffic.

For a 1 Gbps link, one byte takes 8 ns. The wire time of a frame is $(S + 20)\cdot 8$ ns, where 20 bytes are the preamble, start-of-frame delimiter, and inter-frame gap.

**Example**

The script builds a 1 ms GCL: a protected window for four 256-byte frames on queue 7, a window for all other queues, and a guard band equal to the wire time of a maximum-size (1522-byte) frame. It then recomputes the bridge delay variation and the synchronization budget used above.

```python
import math

LINK_BPS = 1_000_000_000
NS_PER_BYTE = 8 * 1e9 / LINK_BPS
OVERHEAD_B = 20  # preamble + SFD + IFG

def wire_ns(frame_bytes):
    return int((frame_bytes + OVERHEAD_B) * NS_PER_BYTE)

cycle_ns = 1_000_000
crit_frames, crit_size = 4, 256
crit_ns = crit_frames * wire_ns(crit_size)
guard_ns = wire_ns(1522)
be_ns = cycle_ns - crit_ns - guard_ns

gcl = [
    (0,                crit_ns,  0b10000000),
    (crit_ns,          be_ns,    0b01111111),
    (crit_ns + be_ns,  guard_ns, 0b00000000),
]
print(f"{'start_ns':>10} {'gates':>10} {'len_ns':>8}")
for start, length, mask in gcl:
    print(f"{start:>10} {format(mask, '08b'):>10} {length:>8}")
print("total:", sum(e[1] for e in gcl), "ns")
print(f"critical window share: {crit_ns/cycle_ns:.4%}, best-effort share: {be_ns/cycle_ns:.4%}")

dmin, dmax = 1.2, 3.7
print(f"bridge delay variation: {dmax-dmin:.1f} ms")
terms = {"ext GM to NW-TT": 100, "NW-TT timestamp": 50, "Uu clock delivery": 400, "DS-TT timestamp": 50}
print("worst-case sum:", sum(terms.values()), "ns")
print("RSS:", round(math.sqrt(sum(v*v for v in terms.values())), 1), "ns")
```

**Output**



```
  start_ns      gates   len_ns
         0   10000000     8832
      8832   01111111   978832
    987664   00000000    12336
total: 1000000 ns
critical window share: 0.8832%, best-effort share: 97.8832%
bridge delay variation: 2.5 ms
worst-case sum: 600 ns
RSS: 418.3 ns
```

The protected window consumes under 1% of the cycle, and the guard band costs 1.2336% (12,336 ns). Without frame preemption, the guard band must cover a full maximum-size frame. Preemption (802.1Qbu) shrinks it, but support on the 5G side is not implied.

### Integration Patterns

| Pattern | Description | When It Fits | Limitations |
| --- | --- | --- | --- |
| A. Transparent link | 5GS carries Ethernet frames over a low-latency QoS flow. The CNC does not know about the 5GS delay | Brownfield, cyclic traffic with cycle times of several milliseconds or more | No bridge-aware schedule. Timing is outside CNC control |
| B. Full logical bridge | TSN AF, DS-TT, NW-TT, TSCAI, and time-aware gPTP as in 3GPP Release 16 | End-to-end CNC-computed schedules across wired and wireless | Needs vendor support for TSN AF and translators |
| C. Gateway with time synchronization service | The TSN domains are terminated at gateways and 5G time is delivered to devices as a service | Mixed gPTP and non-gPTP devices, application-level synchronization | Not a single Layer-2 domain. Gateway latency and design complexity |
| D. Hybrid | Pattern B for selected streams, A for the rest | Gradual migration | Operational complexity |

[Unverified] Support for the complete bridge model (TSN AF, PMIC/UMIC, hold-and-forward) in commercial products is limited and varies by vendor and release. Confirm the supported capability and conformance with the vendor before relying on pattern B.

### Design Decisions

| Question | Recommendation |
| --- | --- |
| Should the 5GS appear as a TSN bridge or a transparent link? | Use the bridge model when the CNC must compute end-to-end schedules and vendor support is confirmed. Otherwise use a transparent link with a delay-critical QoS flow for cycles of several milliseconds or more. |
| Which synchronization model? | Use a single gPTP working domain with the 5GS as a time-aware system if end devices are gPTP-aware. Use a time-synchronization service or application-level sync if they are not. |
| What TDD pattern? | Use an uplink-richer pattern for uplink-heavy control traffic, and set the TSN cycle to an integer multiple of the TDD period. |
| What cycle time to start with? | [Inference] Start at several milliseconds. Go to shorter cycles only after measuring the delay distribution on the real installation. |
| How to provide reliability? | Combine dual-gNB coverage, PDCP duplication, and redundant PDU sessions with FRER for availability-critical streams. |
| Where to place the UPF and NW-TT? | Place a dedicated on-premises UPF per site, with a separate UPF or slice for TSN traffic. Each UPF forms one 5GS bridge. |

### Validation and Troubleshooting

**Measurement approach**

- Use hardware-timestamped capture at both ends with synchronized clocks, so one-way delay is measured directly.
- Report percentiles (p50, p99, p99.999) and jitter, not only the mean. To demonstrate a loss probability below $p$ with about 95% confidence after zero observed losses, send about $3/p$ packets (the rule of three). For $p = 10^{-5}$, that is about $3\times 10^{5}$ loss-free packets.
- Verify synchronization by comparing a pulse-per-second output from the end devices against a reference, or with a PTP analyzer.
- Run background best-effort load to verify isolation.
- Inject failures: gNB handover, UPF restart, loss of the grandmaster, and loss of the 5G clock source, and observe holdover behavior.

**Common problems**

| Symptom | Likely Cause |
| --- | --- |
| Periodic jitter with a fixed pattern | TSN cycle not aligned with the TDD period |
| Stream dropped at the bridge ingress | Packet filters, maximum burst volume, or GFBR too small for the stream |
| Sync offset drifts or is noisy | Poor 5G clock source, no propagation-delay compensation, or timestamping at the wrong layer |
| Latency spikes at handover | Interruption time, or the stream is not covered by dual-connectivity or duplication |
| CNC cannot configure the 5GS | Missing TSN AF support, or bridge information not exposed |

### Security Considerations

- **Time source integrity**: GNSS spoofing or jamming affects the 5G clock. Use holdover-capable oscillators, multiple sources, and monitoring.
- **gPTP protection**: A rogue gPTP grandmaster can disturb the working domain. Restrict gPTP to trusted ports and monitor best-master selection.
- **Management plane**: The CNC, TSN AF, and NETCONF/YANG interfaces control network behavior. Authenticate and authorize them, and segment them from user traffic.
- **Layer-2 exposure**: The Ethernet PDU session extends a Layer-2 domain over the radio. Apply port security, MAC filtering, and storm control at the translators and bridges.
- **Zones and conduits**: Treat the NW-TT and N6 side as an IEC 62443 conduit and place monitoring there.

### Standards Reference

| Reference | Subject |
| --- | --- |
| 3GPP TS 23.501, TS 23.502, TS 23.503 | 5G system architecture, procedures, and policy and charging control, including the time-sensitive communication and TSN integration clauses |
| 3GPP TS 38.300, TS 38.331 | NR overall description and RRC (reference time information) |
| 3GPP TS 22.104, TS 22.261 | Cyber-physical service requirements and 5G service requirements |
| IEEE 802.1AS, 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB, 802.1Qcc, 802.1Qcr, 802.1Qch | TSN synchronization, shaping, preemption, policing, redundancy, and configuration |
| IEC/IEEE 60802 | TSN profile for industrial automation (verify publication status) |
| 5G-ACIA white papers | Industry guidance on 5G and TSN integration |
| IEC 62443 | Industrial control system security |

**Conclusion**

5G and TSN integration lets mobile and hard-to-cable assets join a deterministic Layer-2 factory network. The 3GPP model presents the 5GS as a logical TSN bridge with translators at both ends, a TSN AF that connects the CNC to 5G policy, TSCAI for pre-scheduling radio resources, and a time-aware gPTP implementation. Delivering deterministic behavior also depends on aligning the TSN cycle with the TDD pattern, removing delay variation with hold-and-forward, budgeting synchronization error, and validating with percentile measurements. Because product support for the complete bridge model is uneven, confirm the capabilities of each component early.

**Related Topics**

- IEEE 802.1Qbv scheduling and CNC schedule computation
- gPTP (IEEE 802.1AS) domains, best master clock selection, and holdover design
- URLLC radio mechanisms: configured grant, SPS, mini-slots, preemption, and PDCP duplication
- Redundant PDU sessions and IEEE 802.1CB FRER design
- 5G LAN and virtual network group communication
- OPC UA PubSub and PROFINET over TSN
- Release 17 and later 5G time-synchronization exposure and resiliency
- IETF DetNet integration with the 5G system
- Network slicing for TSN traffic and UPF placement
- IEC 62443 zone and conduit design for Layer-2 extended domains