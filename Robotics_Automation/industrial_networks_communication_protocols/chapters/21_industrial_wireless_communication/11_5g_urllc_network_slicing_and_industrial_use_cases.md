## 5G URLLC, Network Slicing, and Industrial Use Cases


### Overview

**5G New Radio (NR)** and the 5G System (5GS) are specified by 3GPP. ITU-R IMT-2020 groups 5G services into three categories: **enhanced Mobile Broadband (eMBB)**, **massive Machine-Type Communications (mMTC)**, and **Ultra-Reliable Low-Latency Communications (URLLC)**. In industrial automation, URLLC is the category that lets wireless links replace cables on control loops.

**Network slicing** divides one physical 5G infrastructure into multiple logical networks, each tuned for a service profile. A factory can then run deterministic motion control, high-bandwidth video, and massive sensor telemetry over one 5G deployment with different guarantees.

The **IEC 62443 zone-and-conduit model** groups assets by common security requirements and connects them through controlled communication paths. A 5G slice or private 5G network can be treated as a zone, with its connections to the plant network as conduits.

**Key Points**

- URLLC is a *set of mechanisms* (short transmission intervals, configured grants, robust coding, duplication, preemption, deterministic core handling). It is not a single feature switch.
- ITU-R M.2410 and 3GPP TR 38.913 target 1 ms user-plane radio latency and 99.999% reliability for a 32-byte packet. Many industrial applications need less than 1 ms end to end or much higher reliability. These are design targets, and real deployments should be validated by measurement.
- Industrial applications are specified in terms of **cycle time, end-to-end latency, communication service availability, survival time, and clock synchronicity**, as in 3GPP TS 22.104. Averages are not enough, because tail latency and consecutive losses decide whether a machine stops.
- Since Release 16, 5G can act as a **logical IEEE 802.1 TSN bridge** and as a time-aware system, so it can interwork with wired industrial Ethernet.
- A slice is identified by an **S-NSSAI** (SST plus optional SD) and spans RAN, transport, and core. Isolation can be logical, resource-reserved, or physical, and the choice drives cost and guarantees.
- Private 5G deployments (SNPN, PNI-NPN, or operator-managed on-premises networks) are common for industrial use because they give control over spectrum, coverage, data locality, and operations.
- The air interface is only part of the latency and reliability chain. UPF placement, transport, the application server, and device processing all count.
- Functional-safety protocols (for example PROFIsafe and CIP Safety) typically use a black-channel approach, so the 5G system does not need to be safety certified. It must still meet the timing and loss behavior the safety layer assumes.

### 5G Service Categories and Industrial Requirements

| Category | Focus | Typical Metrics | Industrial Examples |
| --- | --- | --- | --- |
| eMBB | High throughput | Gbit/s peak rates, 4 ms user-plane latency target (ITU-R) | Video inspection, AR/VR, digital twin synchronization |
| URLLC | Low latency, high reliability | 1 ms user-plane latency target, 99.999% or better | Motion control, closed-loop control, safety, mobile robots |
| mMTC | Many devices | High connection density, low power | Condition monitoring, asset tracking, sensor networks |

#### Metrics Used in Industrial Specifications

| Metric | Definition (summary) | Why It Matters |
| --- | --- | --- |
| End-to-end latency | Time to deliver a message from the sending application to the receiving application, in 3GPP service requirements | The application sees everything, not just the radio hop |
| Transfer (cycle) interval | Time between consecutive messages in a cyclic exchange | Sets the packet rate and the loss-tolerance window |
| Reliability | Probability that a packet is delivered within the required latency | A late packet counts as lost for control purposes |
| Communication service availability | Fraction of time the service meets the agreed QoS, as in TS 22.104 | Drives redundancy and maintenance design |
| Survival time | Time an application can continue without receiving an expected message | Determines how many consecutive losses are tolerable |
| Jitter | Variation in delivery delay | Matters for synchronized motion and time-critical loops |
| Clock synchronicity | Time alignment between devices, often at the microsecond or sub-microsecond level | Needed for coordinated drives and time-stamped data |
| Service area, UE speed | Area to cover and speed of mobile devices | Determines cell planning and handover requirements |

#### Representative Industrial Application Requirements

The values below are orders of magnitude drawn from 3GPP and 5G-ACIA material (for example TS 22.104). Exact values vary by application and release, so consult the current specification for design work.

| Application | Message Size | End-to-End Latency | Reliability / Availability | Notes |
| --- | --- | --- | --- | --- |
| Motion control (printing, packaging, machine tools) | Tens of bytes | About 0.5 to 2 ms | Often 99.9999% or better | Cyclic, synchronized, very low jitter |
| Cooperative motion control (mobile robots) | Tens to hundreds of bytes | About 1 ms | 99.9999% or better | Mobility and handover add difficulty |
| Mobile control panels with safety functions | Tens to hundreds of bytes | Several ms | Very high, with safety-layer watchdogs | Wireless emergency stop |
| Closed-loop process control | Hundreds of bytes | Tens of ms | 99.99% or better | Less strict than motion control |
| Process monitoring and condition monitoring | Small to medium | 50 ms to seconds | 99.9% to 99.99% | Often mMTC or RedCap |
| Video-operated remote control | Large streams | About 10 to 100 ms | 99.9% or better | Throughput as well as latency |
| AR for maintenance and assembly | Large streams | Roughly 10 ms motion-to-photon class | Moderate | Combines eMBB and low latency |

### URLLC Technical Foundations

#### Release Evolution

| 3GPP Release | Period | Relevant URLLC and Industrial Content |
| --- | --- | --- |
| Rel-15 | 2018 | NR baseline, flexible numerology, mini-slots, configured grants, DL preemption, low-BLER CQI/MCS tables, PDCP duplication, delay-critical 5QIs |
| Rel-16 | 2020 | Enhanced URLLC and IIoT: Time-Sensitive Communication (TSC), TSN integration, 5G LAN-type service, Non-Public Networks (NPN), redundant transmission paths, intra-UE prioritization, enhanced configured grants, sub-slot HARQ feedback, NR-U, time synchronization |
| Rel-17 | 2022 | Further URLLC/IIoT enhancements, enhanced time synchronization, RedCap (reduced-capability devices), NPN enhancements such as SNPN onboarding, slice-aware access enhancements, FR2 extension to 71 GHz |
| Rel-18 | 2024 | Start of 5G-Advanced: XR enhancements, RedCap evolution, further TSC and positioning work |
| Rel-19 and Rel-20 | 2025 onward | Continued 5G-Advanced work and early 6G studies [Unverified: exact content and freeze dates should be checked against current 3GPP schedules] |

Feature availability depends on the release a device, gNB, and core actually implement, so check vendor release notes.

#### Air Interface Mechanisms

**Flexible numerology.** NR scales subcarrier spacing (SCS) as $\Delta f = 15 \cdot 2^{\mu}$ kHz and slot duration as

$$T_{slot}=\frac{1\ \text{ms}}{2^{\mu}}$$

| $\mu$ | SCS | Slot Duration | OFDM Symbol (incl. CP, approx.) | Typical Use |
| --- | --- | --- | --- | --- |
| 0 | 15 kHz | 1 ms | 71.4 µs | FR1, wide coverage |
| 1 | 30 kHz | 0.5 ms | 35.7 µs | FR1 mid-band, common for private networks |
| 2 | 60 kHz | 0.25 ms | 17.9 µs | FR1 and FR2 |
| 3 | 120 kHz | 0.125 ms | 8.9 µs | FR2 (mmWave) |

Wider SCS shortens symbols and slots, which cuts transmission time and alignment waiting. The cost is a shorter cyclic prefix, so coverage and delay-spread tolerance shrink.

**Mini-slots (non-slot-based scheduling).** Transmissions can start at any symbol and span only a few symbols. Downlink type-B scheduling can be as short as 2 symbols, and uplink type-B can span 1 to 14. At 30 kHz SCS, a 4-symbol allocation lasts about 143 µs.

**Configured grant (grant-free uplink) and semi-persistent scheduling.** The UE transmits on pre-allocated periodic resources without a scheduling request and grant round trip. *Type 1* is configured entirely by RRC. *Type 2* is activated by DCI. Downlink semi-persistent scheduling plays the same role for periodic traffic.

**Robust link adaptation.** Dedicated CQI and MCS tables target a block error rate (BLER) of $10^{-5}$ instead of the usual $10^{-1}$. The first transmission is thus much more likely to succeed, at the price of lower spectral efficiency.

**Repetitions and slot aggregation.** The same transport block is sent multiple times (K repetitions). Rel-16 added PUSCH repetition type B, which allows repetitions to start at any symbol and cross slot boundaries.

**Preemption and cancellation.** A downlink preemption indication lets urgent traffic overwrite already-scheduled lower-priority resources. An uplink cancellation indication tells UEs to stop lower-priority uplink transmissions. Intra-UE prioritization resolves conflicts between a UE's own high- and low-priority transmissions.

**HARQ enhancements.** Sub-slot PUCCH feedback and multiple HARQ-ACK codebooks (with priority indices) shorten the feedback loop for high-priority traffic.

**Compact control signaling.** Smaller DCI formats (such as 0_2 and 1_2 in Rel-16) cut PDCCH payload size and improve PDCCH reliability.

**PDCP duplication and multi-connectivity.** Packets are duplicated at the PDCP layer and sent over two or more independent paths (carrier aggregation legs or dual connectivity). The receiver discards duplicates. This raises reliability when the paths fail independently.

**TDD frame structure.** Most private networks use TDD. The UL/DL pattern strongly affects latency. With a common DDDSU pattern at 30 kHz (5 slots, 2.5 ms), uplink opportunities occur once per 2.5 ms, so the average alignment wait for uplink traffic is

$$\bar{t}_{align}=\frac{P_{UL}}{2}$$

where $P_{UL}$ is the interval between uplink opportunities. For $P_{UL}=2.5$ ms this is 1.25 ms, which already exceeds a 1 ms budget. Uplink-heavy industrial traffic often needs a custom pattern with frequent uplink slots, or FDD where spectrum allows. This is a common sizing mistake.

#### Core Network and Edge

- **UPF placement.** The User Plane Function should sit on site or at a nearby edge. Hair-pinning traffic through a distant core adds propagation delay of roughly 5 µs per km of fiber, plus processing and queuing.
- **5QI and QoS flows.** The standardized 5QI table includes delay-critical GBR entries (for example 5QI 82 to 85 for discrete automation and electricity distribution, with packet delay budgets from about 5 to 30 ms). To my knowledge, standardized 5QIs do not cover sub-5 ms budgets, so tighter targets typically use operator-specific 5QIs and local policy [Unverified: confirm against TS 23.501 for the release in use].
- **PDU session types.** IPv4, IPv6, IPv4v6, **Ethernet**, and Unstructured are supported. The Ethernet type lets Layer 2 industrial protocols such as PROFINET RT (Ethertype 0x8892) cross the 5G system unchanged.
- **Redundancy.** Rel-16 added redundant transmission on N3/N9 and redundant PDU sessions over separate UPF paths, so the user plane has no single point of failure behind the gNB.

### End-to-End Latency Budget

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="urllc-title">
<title id="urllc-title">URLLC End-to-End Latency Path (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">URLLC End-to-End Latency Path (svg_diagram)</text>
<rect x="25" y="60" width="110" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="80" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device and</text>
<text x="80" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">5G UE</text>
<rect x="175" y="60" width="110" height="60" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="230" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">gNB (RAN)</text>
<rect x="325" y="60" width="110" height="60" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="380" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Transport (N3)</text>
<rect x="475" y="60" width="110" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="530" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Edge UPF</text>
<rect x="625" y="60" width="110" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="680" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Control</text>
<text x="680" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">application</text>
<line x1="135" y1="90" x2="175" y2="90" stroke="#111111" stroke-width="2" stroke-dasharray="4,3" />
<line x1="285" y1="90" x2="325" y2="90" stroke="#111111" stroke-width="2" />
<line x1="435" y1="90" x2="475" y2="90" stroke="#111111" stroke-width="2" />
<line x1="585" y1="90" x2="625" y2="90" stroke="#111111" stroke-width="2" />
<text x="155" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Air interface</text>
<text x="155" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.5 to 1.0 ms</text>
<text x="80" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">UE stack</text>
<text x="80" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.1 to 0.3 ms</text>
<text x="230" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">gNB processing</text>
<text x="230" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.1 to 0.2 ms</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fiber and switching</text>
<text x="380" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.05 to 0.5 ms</text>
<text x="530" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">UPF processing</text>
<text x="530" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.05 to 0.1 ms</text>
<text x="680" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Application</text>
<text x="680" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.05 to 0.2 ms</text>
<line x1="25" y1="235" x2="735" y2="235" stroke="#111111" stroke-width="1" />
<text x="380" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Illustrative one-way total: about 0.85 to 2.3 ms</text>
<text x="380" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Values are assumptions for illustration; measure the actual system</text>
</svg>

#### Radio Latency Model

For an uplink transmission with up to $n$ retransmissions, one-way radio latency is approximately

$$L_{air}=t_{align}+t_{tx}+t_{proc}+n\cdot t_{HARQ}$$

where $t_{align}$ is the wait for a transmission opportunity, $t_{tx}$ the over-the-air transmission time, $t_{proc}$ the receiver processing time, and $t_{HARQ}$ the HARQ round-trip time. End-to-end latency adds device, transport, core, and application delays:

$$L_{E2E}=L_{UE}+L_{air}+L_{RAN}+L_{transport}+L_{UPF}+L_{app}$$

**Example**

Assume 30 kHz SCS, grant-free uplink with one opportunity per slot (period 0.5 ms), a 4-symbol allocation, and illustrative processing values:

- $t_{align}=0.25$ ms (half the 0.5 ms period)
- $t_{tx}=4\times 35.7\ \mu s=0.143$ ms
- $t_{proc}=0.10$ ms (assumed gNB decoding time)
- Single attempt: $0.25+0.143+0.10=0.493$ ms
- Assumed $t_{HARQ}=0.5$ ms, so one retransmission gives $0.493+0.5=0.993$ ms and two retransmissions give $1.493$ ms

[Inference] These figures show why a 1 ms radio budget typically allows at most one retransmission, and why the HARQ round trip and uplink alignment dominate the design. Real values depend on UE and gNB implementation, the TDD pattern, and scheduling configuration.

### Reliability, Availability, and Survival Time

#### Reliability Through Repetition and Diversity

With per-attempt block error probability $p$ and $n$ retransmissions, failure probability under independent attempts is

$$P_{fail}=p^{\,n+1}$$

With two independent paths with failure probabilities $p_1$ and $p_2$ (PDCP duplication or redundant UPF paths),

$$P_{fail}=p_1\cdot p_2$$

For $p=10^{-3}$ and one retransmission, $P_{fail}=10^{-6}$. [Inference] Fading, interference, blockage, and common-mode failures (a shared gNB or power supply) correlate the attempts, so real failure rates are higher than the independent model predicts. Measure rather than assume.

#### Availability

For redundant independent components with availability $a$ each, combined availability is

$$A_{par}=1-(1-a)^n$$

Downtime budgets for common targets (365.25-day year):

| Availability | Allowed Downtime per Year |
| --- | --- |
| 99.99% | about 52.6 minutes |
| 99.999% | about 5.26 minutes |
| 99.9999% | about 31.6 seconds |

#### Survival Time and Consecutive Losses

If survival time is $T_s$ and the transfer interval is $T_i$, the application tolerates about $N=\lfloor T_s/T_i\rfloor$ consecutive lost messages before entering a fault state. If losses are independent with packet error rate $p$, the expected number of $N$-loss runs per day is approximately

$$R_{run}\approx\frac{86{,}400{,}000}{T_i[\text{ms}]}\cdot(1-p)\cdot p^{N}$$

Real wireless losses are bursty, so the model is optimistic. Bursty loss makes survival-time violations more likely than the independent model suggests.

```python
SECONDS_PER_DAY = 86_400
MS_PER_DAY = 86_400_000

def fmt_duration(seconds):
    if seconds < 3600:
        return f"{seconds:.1f} s"
    if seconds < 365 * SECONDS_PER_DAY:
        return f"{seconds / SECONDS_PER_DAY:.1f} days"
    return f"{seconds / (365 * SECONDS_PER_DAY):.1f} years"

def analyze(name, cycle_ms, per, n_tolerated):
    pkts_per_day = MS_PER_DAY / cycle_ms
    exp_losses = pkts_per_day * per
    # Expected starts of a run of n consecutive losses per day (independence assumed)
    runs_per_day = pkts_per_day * (1 - per) * per ** n_tolerated
    mtbv_s = SECONDS_PER_DAY / runs_per_day
    print(f"{name}: {exp_losses:.0f} lost packets/day, "
          f"mean time between survival-time violations ~ {fmt_duration(mtbv_s)}")

analyze("A (4 ms cycle, PER 1e-4, N=3)", 4, 1e-4, 3)
analyze("B (1 ms cycle, PER 1e-5, N=2)", 1, 1e-5, 2)
analyze("C (1 ms cycle, PER 1e-5, N=1)", 1, 1e-5, 1)
```

**Output**

```text
A (4 ms cycle, PER 1e-4, N=3): 2160 lost packets/day, mean time between survival-time violations ~ 126.9 years
B (1 ms cycle, PER 1e-5, N=2): 864 lost packets/day, mean time between survival-time violations ~ 115.7 days
C (1 ms cycle, PER 1e-5, N=1): 864 lost packets/day, mean time between survival-time violations ~ 100.0 s
```

Case C shows why 99.999% reliability is not enough for an application that cannot tolerate a single loss at a 1 ms cycle: a fault is expected about every 100 seconds. Tolerating one extra consecutive loss (case B) changes the interval from seconds to months, so survival time is a primary design lever.

#### Demonstrating a Reliability Target

To show with about 95% confidence that failure probability is below $p$ with zero observed failures, a test needs approximately

$$n\approx\frac{3}{p}$$

samples (the "rule of three"). For $p=10^{-5}$, $n=300{,}000$ packets, which is 5 minutes at 1 kHz. For $p=10^{-9}$, $n=3\times10^{9}$ packets, about 34.7 days at 1 kHz. Very high reliability targets are therefore verified by design analysis, redundancy, and long-term monitoring, not by short acceptance tests alone.

### Time-Sensitive Communication and TSN Integration

**Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 standards for deterministic Layer 2 Ethernet, including 802.1AS (time synchronization), 802.1Qbv (scheduled traffic), 802.1CB (frame replication and elimination), and 802.1Qcc (centralized configuration through a Centralized Network Configuration, CNC, and a Centralized User Configuration, CUC). Rel-16 lets the 5G system participate as a TSN bridge.

#### Architecture

```mermaid
flowchart LR
    CUC["CUC (centralized user configuration)"] --> CNC["CNC (centralized network configuration)"]
    DEV["Field device (TSN end station)"]
    CTRL["Controller (TSN end station)"]
    subgraph FIVEG["5G System as one logical TSN bridge"]
        DSTT["DS-TT (device-side TSN translator)"]
        UE["UE"]
        GNB["gNB"]
        UPF["UPF with NW-TT (network-side TSN translator)"]
        TSNAF["TSN AF (application function)"]
        PCF["PCF"]
        SMF["SMF"]
    end
    CNC -- "802.1Qcc configuration" --> TSNAF
    TSNAF --> PCF
    PCF --> SMF
    SMF --> UPF
    DEV --- DSTT
    DSTT --- UE
    UE -. "NR air interface" .- GNB
    GNB --- UPF
    UPF --- CTRL
```

- The 5GS appears to the TSN network as a bridge whose ports are the DS-TT (at the UE side) and NW-TT (at the UPF side).
- The **TSN AF** translates CNC requests into 5G QoS and traffic policies through the PCF and SMF.
- **TSC Assistance Information (TSCAI)** tells the RAN the burst arrival time, periodicity, and flow direction, so gNB resources can be scheduled just in time for periodic flows.
- **Time synchronization:** The 5GS can transport gPTP and appear as a time-aware system. The 5G internal clock is distributed to UEs through system information and RRC signaling. Industrial targets are in the sub-microsecond to microsecond range [Inference: achieved accuracy depends on UE and gNB implementation and the number of hops].
- **5G LAN-type service:** UEs in a Virtual Network group communicate at Layer 2 or Layer 3 through the 5GS without leaving it, which supports controller-to-controller and device-to-device traffic.

#### Protocol Interworking

| Industrial Protocol | Transport Considerations over 5G |
| --- | --- |
| PROFINET RT | Layer 2, Ethertype 0x8892. Use an Ethernet PDU session so frames cross unchanged. Check that update times and watchdog multipliers match the achievable 5G latency and loss behavior |
| EtherNet/IP (CIP) | UDP/TCP over IP. Verify multicast handling at the UPF or use unicast connections; check connection timeout against the 5G loss profile |
| OPC UA client/server and PubSub | Runs over IP. OPC UA PubSub over UDP or MQTT suits non-hard-real-time exchange. TSN-based PubSub needs TSN bridge integration |
| Modbus TCP, DNP3 | IP-based, tolerant of larger latency. Often carried by mMTC/RedCap or standard slices |
| PROFIsafe, CIP Safety | Black-channel safety layer on top of the transport. The safety watchdog time must exceed worst-case delay with margin |

### Network Slicing

#### Concepts

A **network slice** is a logical network providing specific capabilities and characteristics, spanning the RAN, transport network, and core. Three levels of a slice are distinguished in 3GPP management specifications:

- **Network Slice Instance (NSI):** the deployed end-to-end slice.
- **Network Slice Subnet Instance (NSSI):** a slice component in one domain (RAN, transport, core).
- **Network Slice as a Service (NSaaS):** a slice offered to a tenant, such as a factory operator, with an agreed SLA.

#### Identification: S-NSSAI

The Single Network Slice Selection Assistance Information has two parts:

- **SST (Slice/Service Type):** 8 bits, identifying expected behavior.
- **SD (Slice Differentiator):** optional 24 bits, separating slices of the same SST (for example by tenant).

| SST | Name | Intended Use |
| --- | --- | --- |
| 1 | eMBB | Broadband services |
| 2 | URLLC | Low-latency, high-reliability services |
| 3 | MIoT | Massive IoT |
| 4 | V2X | Vehicle communications |
| 5 | HMTC | High-performance machine-type communications |

The UE sends a *Requested NSSAI* during registration. The network (through the AMF and NSSF) returns an *Allowed NSSAI*. A UE can be registered to a limited number of slices at once (up to 8 S-NSSAIs in the allowed NSSAI). UE route selection policy (URSP) rules map applications to slices and DNNs on the device.

#### End-to-End Slicing Domains

```mermaid
flowchart LR
    UE1["UE: robot controller"]
    UE2["UE: camera and AR headset"]
    UE3["UE: sensors"]
    subgraph RAN["RAN: shared gNB, RRM policy per slice"]
        R1["URLLC share: reserved PRBs, priority scheduling"]
        R2["eMBB share: minimum and maximum PRB ratio"]
        R3["mMTC and RedCap share: capped"]
    end
    subgraph TN["Transport network"]
        T1["Slice 1: TSN or DetNet, strict priority"]
        T2["Slice 2: assured bandwidth"]
        T3["Slice 3: best effort"]
    end
    subgraph CN["Core network"]
        C1["SST 2: dedicated SMF and edge UPF"]
        C2["SST 1: shared SMF, central UPF"]
        C3["SST 3: shared SMF, central UPF"]
    end
    UE1 --> R1 --> T1 --> C1
    UE2 --> R2 --> T2 --> C2
    UE3 --> R3 --> T3 --> C3
```

#### Isolation Levels

| Domain | Logical Isolation | Resource-Reserved Isolation | Physical Isolation |
| --- | --- | --- | --- |
| RAN | Slice-aware scheduling priority | Min/dedicated PRB share (RRM policy ratio) per slice | Dedicated gNB, carrier, or spectrum |
| Transport | VLAN/VRF, DSCP marking | Rate-limited, queue-guaranteed paths | Dedicated fiber or wavelength |
| Core | Separate NF instances per slice | Reserved compute, dedicated UPF | Dedicated hardware, on-site core |

Stronger isolation improves predictability and security separation, and costs more. Industrial URLLC slices usually combine reserved RAN resources, a dedicated edge UPF, and prioritized transport.

#### Slice Management

- Roles in the 3GPP management framework (TS 28.530, TS 28.531, TS 28.541): the Communication Service Management Function (CSMF) captures the customer's service requirements, the Network Slice Management Function (NSMF) manages the end-to-end slice, and Network Slice Subnet Management Functions (NSSMF) manage the RAN, transport, and core parts.
- The GSMA **Generic Network Slice Template (GST, NG.116)** defines slice attributes, and a **Network Slice Type (NEST)** is a GST populated with values. Attributes include area of service, delay tolerance, deterministic communication support, downlink and uplink throughput per slice, isolation level, maximum number of PDU sessions, terminal density, and UE speed.
- **Network Slice Admission Control (NSAC)**, introduced in Rel-16, limits the number of UEs and PDU sessions per slice. Rel-17 added slice-aware cell reselection and random access configuration, and network slice-specific authentication and authorization (NSSAA).

**Example**

An illustrative slice profile (not a normative 3GPP or GSMA schema) for factory motion control:

```yaml
slice_profile:
  name: factory-urllc-motion
  s_nssai: { sst: 2, sd: "000001" }
  service_area: [TAC-100]
  isolation: { ran: reserved-prb, transport: priority-queue, core: dedicated-upf }
  qos:
    packet_delay_budget_ms: 2
    packet_error_rate: 1.0e-6
    survival_time_ms: 8
    availability: 0.99999
  traffic:
    cyclic: { interval_ms: 2, payload_bytes: 50 }
    max_ues: 40
  time_sync: { required: true, accuracy_us: 1 }
  tsn: { enabled: true, bridge: logical }
```

An open-source core configuration fragment that registers an eMBB and a URLLC slice (Open5GS-style; key names and structure vary by version, and `999`/`70` is a test PLMN):

```yaml
amf:
  plmn_support:
    - plmn_id: { mcc: 999, mnc: 70 }
      s_nssai:
        - sst: 1
        - sst: 2
          sd: 000001
smf:
  info:
    - s_nssai:
        - sst: 2
          sd: 000001
          dnn: [urllc.factory]
  session:
    - subnet: 10.46.0.0/16
      gateway: 10.46.0.1
      dnn: urllc.factory
```

Open-source cores support slice selection, but the full set of Rel-16 TSN integration features may not be present [Unverified]. The RAN side (reserved resources, scheduling) must be configured in the gNB vendor's management system.

### Deployment Models and Spectrum

#### Non-Public Networks and Operator Options

| Model | Description | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Public network with dedicated slice | Operator provides a slice over the public RAN and core | Lowest effort, wide-area coverage | Dependent on operator SLA, data leaves the site, limited control of RAN |
| PNI-NPN (public network integrated NPN) | NPN service delivered with the public network using slices and Closed Access Groups (CAG) | Leverages operator infrastructure with access restriction | Depends on public-network availability |
| SNPN (standalone NPN) | Fully separate network with its own PLMN ID plus Network Identifier (NID) | Full control, local data, works if WAN fails | Owner or integrator must operate and secure it |
| Operator-managed on-premises private network | Dedicated on-site RAN and core, operated by a service provider | Expertise and SLAs, local data | Contractual and integration complexity |

5G-ACIA describes reference scenarios ranging from an isolated standalone NPN, through shared RAN with separate cores, to an NPN hosted by a public network.

```mermaid
flowchart TD
    A["Define latency, reliability, data-sovereignty, and operations requirements"] --> B{"Must production data and credentials stay on site, and must service continue if the WAN fails?"}
    B -- "Yes" --> C{"Does the operator want to manage the network itself?"}
    B -- "No" --> D["Public network with dedicated slice and PNI-NPN features"]
    C -- "Yes" --> E["Standalone NPN (SNPN) with local spectrum"]
    C -- "No" --> F["Operator-managed private network: dedicated RAN and on-site core"]
    D --> G["Define SLA, slice template, and edge UPF placement"]
    E --> G
    F --> G
```

#### Spectrum Options

Spectrum availability differs by country, so confirm local regulation.

| Band Type | Examples | Notes |
| --- | --- | --- |
| Mid-band FR1 TDD | n77/n78 (3.3 to 4.2 GHz range), n79 (4.4 to 5 GHz range), n40 (2.3 GHz) | Common for private industrial networks; good capacity/coverage balance |
| Shared and local licensing | Germany local 3.7 to 3.8 GHz licenses; US CBRS (n48, 3.55 to 3.7 GHz); Japan local 5G; UK shared access | Enterprise-held or lightly licensed spectrum |
| Unlicensed (NR-U) | 5 GHz and 6 GHz bands | Lower cost, contention risk, so poorer determinism |
| FR2 (mmWave) | n257, n258, n260, n261 | Very high capacity, short range, line of sight, sensitive to blockage |

Release 16 extended FR1 to 7.125 GHz, and Release 17 extended FR2 to 71 GHz.

### Industrial Use Cases

#### Motion Control

Drives, servo axes, and printing or packaging machines exchange cyclic setpoints and feedback with controllers, typically at 0.5 to 2 ms cycles with tight jitter. 5G replaces slip rings, drag chains, and cables on rotating or moving equipment. Typical design: dedicated URLLC slice, configured grants with aligned periodicity, TSN time synchronization, short-range cells with line-of-sight antennas, and an on-site UPF. Where a cycle time is below what a wireless link can meet with margin, keep the tightest loop wired and use 5G for supervisory exchange. [Inference]

#### Mobile Robots and AGVs

Autonomous mobile robots exchange control messages, localization data, and video. Requirements combine mobility, handover reliability, and low latency. Considerations: handover interruption time, multi-connectivity or duplication during handover, edge-hosted fleet control, and consistent coverage in aisles and across racking. Fleet management can use the eMBB slice and safety or collision-avoidance signaling the URLLC slice.

#### Wireless Safety and Mobile Control Panels

Emergency-stop and enabling devices on tablets or handhelds use a safety protocol (for example PROFIsafe) over a black channel. The 5G link must keep delay and loss within what the safety watchdog expects, and the safety layer converts any violation to a safe state. Safety certification applies to the safety function, not the 5G stack, but the network design must be shown to meet the assumed timing.

#### Process Automation and Monitoring

Wireless sensors, remote I/O, and condition monitoring in process plants usually need latencies of tens of milliseconds or more and reliability of 99.9% to 99.99%. RedCap devices and mMTC slices give low cost and power. 3GPP studies of industrial wireless sensors (TR 38.825) quote latency targets of the order of 100 ms with high reliability for many sensors, and stricter values for safety-related ones [Unverified: confirm figures against the current specification].

#### Augmented Reality, Remote Assistance, and Video

AR for assembly guidance, maintenance, and remote experts needs high throughput and moderate latency (motion-to-photon on the order of 10 to 20 ms for comfortable use [Inference]). Edge rendering offloads compute from headsets. These flows belong on an eMBB slice with bandwidth guarantees, separated from control traffic.

#### Machine Vision and Quality Inspection

High-resolution cameras produce large uplink streams. Edge inference near the gNB reduces backhaul load. Uplink-heavy TDD patterns raise uplink capacity but can lengthen downlink delay, so slice and pattern design must balance both.

#### Positioning and Asset Tracking

NR positioning (introduced in Rel-16 and enhanced in Rel-17) supports tracking of tools, vehicles, and materials. Rel-17 targets for industrial use are in the decimeter range for horizontal accuracy [Unverified: depends on deployment density and conditions]. Combine with indoor anchors or other sensors where tighter accuracy is needed.

#### Digital Twin and Closed-Loop Optimization

Telemetry from machines and sensors streams to an on-site or edge platform that maintains a digital twin and sends optimized parameters back. Latency needs are usually relaxed, but data volume and security separation matter.

#### Use Case to Slice Mapping

| Use Case | Slice Type (SST) | QoS Focus | UPF Placement |
| --- | --- | --- | --- |
| Motion control | 2 (URLLC) or 5 (HMTC) | Sub-2 ms latency, 99.9999%+, TSC | On-site, dedicated |
| Mobile robots | 2 with eMBB companion slice | Handover reliability, latency | On-site/edge |
| Safety signaling | 2 | Bounded delay, high availability | On-site, redundant |
| Video and AR | 1 (eMBB) | Throughput, moderate latency | Edge |
| Sensors and monitoring | 3 (MIoT) or RedCap on eMBB | Density, power, cost | On-site or central |
| Office and guest IT | 1 | Best effort | Central |

### Reference Design Example: Automotive Body Shop

**Example**

An automotive body shop has about 40 robot controllers, 12 AGVs, AR-assisted maintenance, and several thousand sensors. The risk assessment gives the control slice a high target security level.

| Design Item | Choice |
| --- | --- |
| Deployment | Standalone NPN on locally licensed mid-band TDD spectrum, 100 MHz carrier at 30 kHz SCS |
| Slices | SST 2 (control: cooperative robot motion and AGV safety signaling), SST 1 (video, AR), SST 3 (sensors) |
| RAN | Reserved resource share for the URLLC slice, uplink-heavy TDD pattern, PDCP duplication over overlapping cells for AGV routes |
| Core | On-site 5GC with dedicated SMF and UPF for the URLLC slice, redundant UPF pair |
| Time and TSN | gPTP carried by the 5GS, 5G configured as a logical TSN bridge toward the plant network |
| QoS | Operator-specific 5QI for the control flows, delay-critical GBR 5QI for AGV supervisory flows |
| Security | Separate credentials per slice, firewall at the N6 boundary to the plant OT network, logging to the OT monitoring platform |
| Resilience | Dual transport paths to the on-site core, local operation if the WAN is lost, tested failover |

#### Slice Resource Dimensioning Model

A simple model estimates how many devices a reserved URLLC resource share supports. Assumptions (illustrative): 273 PRBs (100 MHz at 30 kHz), 2000 slots per second, 40% of slots usable for uplink, 168 resource elements (REs) per PRB per slot with 20% overhead, a 20% resource share for the slice, and 64 bytes per packet (payload plus headers) at 500 packets per second per device. Scheduling granularity, control channels, and retransmissions are ignored.

```python
PRBS = 273
SLOTS_PER_S = 2000
UL_FRACTION = 0.4
RE_PER_PRB_SLOT = 12 * 14 * 0.8        # 168 REs minus 20% overhead
SLICE_SHARE = 0.2

PKT_BITS = 64 * 8
PKT_RATE = 500                          # packets per second per device

cell_ul_re_s = PRBS * RE_PER_PRB_SLOT * SLOTS_PER_S * UL_FRACTION
slice_re_s = cell_ul_re_s * SLICE_SHARE
print(f"Slice UL budget: {slice_re_s / 1e6:.3f} Mresource-elements/s")

configs = [
    ("QPSK r=0.25, K=2", 0.5 / 2),      # bits per RE, divided by repetitions
    ("QPSK r=0.25, K=1", 0.5),
    ("16QAM r=0.5, K=1", 2.0),
]
for name, eff in configs:
    per_dev = PKT_RATE * PKT_BITS / eff
    n = int(slice_re_s // per_dev)
    print(f"{name}: {per_dev / 1e6:.3f} Mre/s per device -> {n} devices")
```

**Output**

```text
Slice UL budget: 5.871 Mresource-elements/s
QPSK r=0.25, K=2: 1.024 Mre/s per device -> 5 devices
QPSK r=0.25, K=1: 0.512 Mre/s per device -> 11 devices
16QAM r=0.5, K=1: 0.128 Mre/s per device -> 45 devices
```

The robust configuration supports roughly one eighth as many devices as the efficient one, which shows what reliability costs in capacity. [Inference] Real capacity also depends on channel quality, scheduling granularity, and TDD constraints, so this model is only a first estimate. Per-device resource cost is a main reason to separate high-reliability control flows from bulk traffic and to limit URLLC slice membership.

### QoS and Policy Mapping

| 5QI | Resource Type | Packet Delay Budget | Packet Error Rate | Example Service |
| --- | --- | --- | --- | --- |
| 82 | Delay-critical GBR | 10 ms | $10^{-4}$ | Discrete automation (small bursts) |
| 83 | Delay-critical GBR | 10 ms | $10^{-4}$ | Discrete automation (larger bursts) |
| 84 | Delay-critical GBR | 30 ms | $10^{-5}$ | Intelligent transport systems |
| 85 | Delay-critical GBR | 5 ms | $10^{-5}$ | Electricity distribution, high voltage |

These values are from the standardized 5QI table (TS 23.501) as I recall it. Verify them against the release in use, and note that Guaranteed Bit Rate and maximum data burst volume parameters accompany each entry [Unverified].

Policy flow: the application or TSN AF requests a QoS flow, the PCF creates policy and charging control rules, the SMF sets up the PDU session with QoS flows, and the gNB maps flows to data radio bearers with matching scheduling priority. Slice-level limits (NSAC, resource ratios) bound the total.

### Security and IEC 62443 Mapping

| Topic | Practice |
| --- | --- |
| Authentication | 5G-AKA or EAP-based methods (EAP-TLS, EAP-AKA') for SNPN with enterprise credentials; slice-specific authentication through NSSAA |
| SIM and credential management | Provision SIM/eSIM per device, document lifecycle (provisioning, rotation, revocation, loss of device) |
| Encryption and integrity | Air-interface ciphering and signaling integrity are standard. User-plane integrity protection is optional and subject to UE capability. IPsec on N2/N3 where the transport is not trusted |
| Network function hardening | Follow GSMA NESAS and 3GPP SCAS assurance for network equipment, apply patching and access control to core and RAN management |
| Zone and conduit design | Treat each slice or the private network as an IEC 62443 zone. The N6 interface and the 5G LAN or TSN bridge boundary are conduits and need firewalls, allow-lists, and logging |
| Device identity and onboarding | SNPN onboarding (Rel-17) and device allow-lists limit rogue devices |
| Monitoring | Forward core, RAN management, and firewall logs to the OT security monitoring platform; monitor SIM/IMEI usage |
| Availability | Protect against jamming and denial of service with redundancy, spectrum monitoring, and a documented fallback mode |

Wireless links extend the attack surface to anyone within radio range, so physical placement of antennas and RF monitoring are part of the design.

### Testing, KPIs, and Operations

- **Key KPIs:** one-way latency distribution (not just the mean, but the 99.9th, 99.99th and higher percentiles), packet loss and consecutive-loss statistics, jitter, handover interruption time, uplink and downlink throughput per slice, time-sync offset, and availability.
- **Measurement method:** use time-synchronized probes (PTP or GNSS) at both endpoints, send traffic that matches the application's packet size and cycle, and record per-packet timestamps. Tail percentiles need long measurement windows (see the rule-of-three estimate above).
- **Pre-deployment:** RF survey and propagation modeling for coverage and interference, with attention to metal structures and moving machinery.
- **Commissioning tests:** coverage and handover tests along robot and AGV paths, failover tests (gNB, UPF, transport), slice isolation tests (overload one slice and confirm the others keep their KPIs), and time-sync verification.
- **Operations:** monitor slice KPIs against the SLA, manage change windows for RAN and core updates, retain RF and configuration baselines, and rehearse the fallback to wired or local safe-state operation.
- **Interoperability:** test the actual UE modules, gNB, and core combination together. Features are optional in many specifications, so a feature listed in a release may not be implemented in a given product.

### Comparison with Other Industrial Wireless Options

| Technology | Strengths | Limitations in Control Use |
| --- | --- | --- |
| 5G (private) | Licensed or managed spectrum, QoS and slicing, mobility, wide coverage | Cost, specialist skills, device ecosystem still maturing |
| Wi-Fi 6/6E/7 | Low cost, broad device support, high throughput | Contention-based access makes tail latency less predictable [Inference], roaming behavior varies |
| WirelessHART, ISA100.11a, IEEE 802.15.4-based | Low power, proven in process monitoring | Low data rate, not for fast control loops |
| Bluetooth and BLE | Short range, low power, commissioning and asset tags | Limited range and determinism |

Choice depends on cycle time, reliability, mobility, density, and the existing ecosystem. Many plants combine several technologies.

### Limitations and Common Pitfalls

- **Treating the 1 ms and 99.999% headline as an application guarantee.** The target is for a 32-byte packet on the radio interface under defined conditions. The end-to-end result depends on the whole chain.
- **Ignoring the TDD pattern.** A downlink-heavy pattern can make uplink alignment wait alone exceed the latency budget.
- **Averages instead of tails.** Control applications fail on rare late or lost packets, so test and monitor high percentiles and consecutive-loss behavior.
- **Central UPF for local control.** Hair-pinning control traffic to a remote core adds delay and a WAN dependency.
- **Over-reliance on independence.** Duplication and retransmission models assume independent failures, but shared radio conditions and shared infrastructure correlate them.
- **Mixing traffic classes in one slice.** Video or bulk traffic in the control slice erodes determinism.
- **Assuming feature availability.** UE, gNB, and core release levels differ, and optional features (TSN bridge, redundant paths, enhanced time sync) may be missing.
- **No fallback.** Without a defined safe state or wired fallback, a radio outage stops the process.
- **Cost of reliability.** Robust coding and repetitions cut capacity sharply, as the dimensioning example shows.
- **Weak security boundaries.** A private 5G network bridged directly into the control network without a firewall creates an uncontrolled conduit.
- **Unvalidated mobility.** Handover and cell-edge behavior on AGV routes often cause the worst latency spikes and need route-level testing.

### Evolution and Emerging Directions

- **5G-Advanced (Rel-18 onward):** improved XR support, RedCap evolution for low-cost industrial devices, further TSC and time-sync improvements, AI/ML techniques in the air interface and network, enhanced positioning, and energy-saving features.
- **Deterministic and converged networking:** closer alignment of 5G with IEEE 802.1 TSN and IETF DetNet for end-to-end scheduled traffic.
- **Open and virtualized RAN:** vRAN and O-RAN architectures allow multi-vendor and software-defined deployments, with strict timing requirements on the fronthaul and the real-time DU workload.
- **Edge computing and virtualized control:** software-defined PLCs and control functions at the edge depend on the latency and reliability of the 5G link.
- **6G research:** 3GPP and ITU studies target further latency, reliability, sensing, and integrated AI. Specifications are not expected in the near term [Unverified: check current 3GPP timelines].

### Standards and References

- 3GPP TS 22.104 (service requirements for cyber-physical control applications in vertical domains) and TS 22.261 (5G service requirements)
- 3GPP TS 23.501, TS 23.502, TS 23.503 (5G system architecture, procedures, policy and charging, including TSC and NPN)
- 3GPP TS 38.300 (NR overall description) and TS 38.211, 38.213, 38.214, 38.321, 38.331 (physical layer, MAC, RRC)
- 3GPP TR 38.913 (scenarios and requirements), TR 38.824 (NR URLLC physical layer enhancements), TR 38.825 (NR industrial IoT study)
- 3GPP TS 28.530, TS 28.531, TS 28.541 (slice management)
- 3GPP TS 33.501 (5G security architecture)
- ITU-R M.2083 and M.2410 (IMT-2020 vision and minimum requirements)
- GSMA NG.116 (Generic Network Slice Template)
- 5G-ACIA white papers on 5G for connected industries and automation, NPN deployment scenarios, and TSN integration
- IEEE 802.1AS, 802.1Qbv, 802.1CB, 802.1Qcc (TSN)
- ISA/IEC 62443 series (security for industrial automation and control systems)
- IEC 61784-3 (functional safety communication profiles)

**Conclusion**

5G URLLC offers a standardized, licensed-spectrum path to wireless industrial control, built from a toolbox of short transmission intervals, configured grants, robust coding, duplication, preemption, and deterministic core handling. Network slicing and private network models let one infrastructure serve control, video, and sensor traffic with different guarantees, and TSN integration lets the 5G system sit inside a deterministic industrial Ethernet architecture. Successful designs start from application requirements (cycle time, survival time, availability, synchronization), check them against an end-to-end budget (TDD pattern, UPF placement, transport, device processing), treat the slice as a security zone with controlled conduits, and verify tail behavior by measurement. Headline figures show what the technology can do under defined conditions. Meeting an application's needs in a specific plant requires engineering and validation.

**Related Topics**

- 5G NR air interface: numerology, frame structure, and scheduling
- 5G core architecture and service-based interfaces
- Time-Sensitive Networking (IEEE 802.1) for industrial Ethernet
- Time synchronization with IEEE 1588 PTP and gPTP
- Private 5G network deployment and spectrum licensing
- Multi-access edge computing for industrial applications
- RedCap (NR-Light) and industrial IoT devices
- Wi-Fi 6/7 and other industrial wireless technologies
- OPC UA PubSub and TSN for converged industrial communication
- Functional safety over wireless networks (black channel, PROFIsafe, CIP Safety)
- Securing private 5G networks and IEC 62443 zone design
- NR positioning and indoor localization
- Open RAN and virtualized RAN for factories
- 5G-Advanced and 6G evolution for industrial automation