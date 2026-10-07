## 5G-TSN Integration


### Overview

5G-TSN integration is the set of 3GPP mechanisms (introduced in Release 16 and extended in later releases) that let a 5G System (5GS) appear to an IEEE 802.1 Time-Sensitive Networking (TSN) network as a standard Ethernet bridge. Wired TSN gives deterministic, bounded-latency Layer 2 transport. The 5GS adds wireless mobility, flexible deployment, and a wide-area-capable access network. Together they allow time-critical industrial traffic (motion control, PLC-to-IO, closed-loop control) to cross a wireless segment under a single, centrally planned configuration.

**Key Points**

- The 5GS is modeled as one or more **logical 802.1Q bridges** (one per UPF). Its ports are the **Network-side TSN Translator (NW-TT)** ports at the UPF and the **Device-side TSN Translator (DS-TT)** ports at the UE.
- Configuration follows the **fully centralized model of IEEE 802.1Qcc**. The CNC (Centralized Network Configuration) sees the 5GS bridge and configures it through a **TSN Application Function (TSN AF)**, which in Release 17 and later is realized by the **TSCTSF**.
- **Time synchronization** is handled by treating the 5GS as an IEEE 802.1AS (gPTP) time-aware system: ingress timestamps, residence-time correction, and a 5G internal clock distributed to the UE through RAN signaling.
- **Deterministic forwarding** is achieved by mapping TSN streams to 5G QoS flows (delay-critical GBR 5QIs) and giving the gNB **TSC Assistance Information (TSCAI)** so it can pre-allocate radio resources (configured grants or semi-persistent scheduling) aligned to traffic arrival times.
- **Reliability** relies on NR URLLC features (PDCP duplication, robust MCS, HARQ enhancements) and on redundant paths for IEEE 802.1CB FRER.
- Wireless latency is a **bounded-with-high-probability** quantity, not a hard physical guarantee, so integrated designs must budget for jitter and retransmissions. Actual behavior varies by 3GPP release, vendor implementation, RF conditions, and configuration.

### Foundations

#### Time-Sensitive Networking Standards

TSN is a family of IEEE 802.1 and 802.3 amendments that add time synchronization, scheduled forwarding, policing, and redundancy to Ethernet.

| Standard | Function | Role in 5G-TSN integration |
| --- | --- | --- |
| IEEE 802.1AS (gPTP) | Time synchronization profile of IEEE 1588 for bridged LANs | 5GS acts as a time-aware relay and transports sync information |
| IEEE 802.1Qbv | Time-Aware Shaper (gate control lists) | Applied at TT egress ports. The gNB scheduler is aligned to the same cycle through TSCAI |
| IEEE 802.1Qbu / 802.3br | Frame preemption | No MAC-level equivalent in the 5GS. Radio-level preemption exists instead (DL pre-emption indication, UL cancellation) |
| IEEE 802.1Qci | Per-Stream Filtering and Policing (PSFP) | Policing is realized by QoS flow enforcement (GFBR/MFBR) in the UPF/gNB. TT-level PSFP is implementation dependent |
| IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) | Carried transparently end to end. The 5GS can supply redundant paths |
| IEEE 802.1Qcc | Stream reservation enhancements and configuration models (CUC/CNC) | Defines the control interface the 5GS bridge must serve |
| IEEE 802.1Qav (CBS), 802.1Qch (CQF), 802.1Qcr (ATS) | Shaping and queuing alternatives | Mapped to traffic class and QoS flow treatment where supported |
| IEC/IEEE 60802 | TSN profile for industrial automation | Target profile for factory-floor TSN. It selects and constrains the above standards |

**Refresher, Centralized Network Configuration (CNC) and Centralized User Configuration (CUC):** the CUC collects talker and listener stream requirements (interval, frame size, latency) from applications. The CNC computes paths and schedules and configures every bridge.

#### 5G System Building Blocks

- **UE**: user equipment. In industrial deployments it is usually a 5G modem or gateway that hosts the DS-TT and exposes an Ethernet port to the field device.
- **gNB**: the NR base station. It owns the radio scheduler and applies QoS flow to data radio bearer (DRB) mapping.
- **UPF**: the User Plane Function. It terminates N3 (from gNB) and N6 (to the data network). For Ethernet PDU sessions it behaves as a Layer 2 forwarder.
- **SMF, AMF, PCF**: session management, access and mobility management, and policy control. The PCF generates PCC rules that bind QoS to flows.
- **QoS flow and 5QI**: the 5G QoS Identifier selects standardized characteristics (resource type, priority, packet delay budget (PDB), packet error rate (PER), maximum data burst volume (MDBV)).
- **Ethernet PDU session type**: a PDU session that carries Ethernet frames rather than IP packets. It is the substrate for TSN traffic.

### Integration Architecture

#### The 5GS as a Virtual Bridge

From the viewpoint of the CNC, the entire chain UE, gNB, UPF behaves like a single bridge. Internal 5G details (radio, tunnels, core functions) are hidden. Only bridge-level properties are exposed: bridge ID, ports, per-port-pair delays, and capabilities.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="900" height="480" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>5GS as a Virtual TSN Bridge (svg_diagram)</title>
<rect width="900" height="480" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">5GS as a Virtual TSN Bridge (svg_diagram)</text>
<rect x="50" y="50" width="130" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="115" y="77" text-anchor="middle" fill="#111111">CUC</text>
<rect x="240" y="50" width="130" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="305" y="77" text-anchor="middle" fill="#111111">CNC</text>
<rect x="430" y="50" width="150" height="44" rx="6" fill="#fff4e5" stroke="#b45309" />
<text x="505" y="77" text-anchor="middle" fill="#111111">TSN AF / TSCTSF</text>
<rect x="650" y="50" width="110" height="44" rx="6" fill="#fff4e5" stroke="#b45309" />
<text x="705" y="77" text-anchor="middle" fill="#111111">PCF</text>
<line x1="180" y1="72" x2="240" y2="72" stroke="#333333" stroke-width="1.5" />
<text x="210" y="64" text-anchor="middle" font-size="11" fill="#333333">UNI</text>
<line x1="370" y1="72" x2="430" y2="72" stroke="#333333" stroke-width="1.5" />
<text x="400" y="64" text-anchor="middle" font-size="11" fill="#333333">YANG</text>
<line x1="580" y1="72" x2="650" y2="72" stroke="#333333" stroke-width="1.5" />
<text x="615" y="64" text-anchor="middle" font-size="11" fill="#333333">Npcf</text>
<rect x="30" y="150" width="840" height="240" rx="10" fill="#f8fafc" stroke="#475569" stroke-width="2" stroke-dasharray="8 5" />
<text x="45" y="172" fill="#111111" font-weight="bold">5GS bridge (logical 802.1Q bridge, one per UPF)</text>
<rect x="60" y="230" width="150" height="80" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="135" y="266" text-anchor="middle" fill="#111111">UE + DS-TT</text>
<text x="135" y="286" text-anchor="middle" font-size="11" fill="#333333">device-side translator</text>
<rect x="300" y="230" width="120" height="80" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="360" y="266" text-anchor="middle" fill="#111111">gNB</text>
<text x="360" y="286" text-anchor="middle" font-size="11" fill="#333333">scheduler: CG / SPS</text>
<rect x="500" y="230" width="150" height="80" rx="6" fill="#e6f4ea" stroke="#15803d" />
<text x="575" y="266" text-anchor="middle" fill="#111111">UPF + NW-TT</text>
<text x="575" y="286" text-anchor="middle" font-size="11" fill="#333333">network-side translator</text>
<rect x="690" y="190" width="130" height="40" rx="6" fill="#fff4e5" stroke="#b45309" />
<text x="755" y="215" text-anchor="middle" fill="#111111">SMF</text>
<line x1="210" y1="270" x2="300" y2="270" stroke="#333333" stroke-width="1.5" />
<text x="255" y="262" text-anchor="middle" font-size="11" fill="#333333">Uu</text>
<line x1="420" y1="270" x2="500" y2="270" stroke="#333333" stroke-width="1.5" />
<text x="460" y="262" text-anchor="middle" font-size="11" fill="#333333">N3</text>
<line x1="705" y1="94" x2="705" y2="190" stroke="#333333" stroke-width="1.5" />
<text x="715" y="140" font-size="11" fill="#333333">N7</text>
<line x1="710" y1="230" x2="650" y2="262" stroke="#333333" stroke-width="1.5" />
<text x="690" y="258" font-size="11" fill="#333333">N4</text>
<rect x="60" y="410" width="150" height="44" rx="6" fill="#fde8e8" stroke="#b91c1c" />
<text x="135" y="437" text-anchor="middle" fill="#111111">TSN end station</text>
<rect x="500" y="410" width="150" height="44" rx="6" fill="#fde8e8" stroke="#b91c1c" />
<text x="575" y="437" text-anchor="middle" fill="#111111">TSN bridge / PLC</text>
<line x1="135" y1="310" x2="135" y2="410" stroke="#333333" stroke-width="1.5" />
<text x="145" y="365" font-size="11" fill="#333333">Ethernet port</text>
<line x1="575" y1="310" x2="575" y2="410" stroke="#333333" stroke-width="1.5" />
<text x="585" y="365" font-size="11" fill="#333333">N6 Ethernet</text>
<text x="450" y="472" text-anchor="middle" font-size="11" fill="#333333">TSN AF translates Qcc configuration into PCC rules, TSCAI and TT port settings</text>
</svg>

#### Component Roles

| Component | Role |
| --- | --- |
| **DS-TT** | Ethernet port toward the field device. Handles gPTP timestamping and egress/ingress port behavior at the UE side |
| **NW-TT** | Ethernet port(s) at the UPF toward the TSN network. Timestamps ingress and egress of time-sync frames |
| **TSN AF** (Rel-16) / **TSCTSF** (Rel-17 and later) | Talks to the CNC (outside 3GPP scope, typically NETCONF/YANG). Converts Qcc stream and schedule information into 5G policy and assistance information. Reports bridge capabilities to the CNC |
| **PCF** | Creates PCC rules for TSC flows, sets 5QI/GFBR/MFBR, passes TSCAI toward the SMF |
| **SMF** | Establishes QoS flows, provisions the UPF over N4, signals TSCAI to the gNB via the AMF over N2, and carries port and bridge management containers |
| **UPF** | Ethernet forwarding with MAC learning, NW-TT hosting, QoS enforcement |
| **gNB** | Radio scheduling aligned to burst arrival time and periodicity |

Port and bridge management between TSN AF and the TTs travels in **Port Management Information Containers (PMIC)** and **Bridge Management Information Container (BMIC)**, relayed through PCF, SMF, and N4. This is how CNC-originated port configuration reaches the translators.

### Configuration Models

IEEE 802.1Qcc defines three models:

| Model | Description | 5GS support |
| --- | --- | --- |
| Fully centralized | CUC and CNC configure end stations and bridges | **Supported**. This is the 3GPP reference model |
| Centralized network / distributed user | CNC plus peer-to-peer stream signaling from end stations | Not the primary 3GPP model |
| Fully distributed | Protocol-based stream reservation (e.g., SRP) | Not supported as an integration model |

**Example: abbreviated stream request and derived 5G parameters**

The following JSON is illustrative. Field names follow 802.1Qcc YANG conventions but are abbreviated and not guaranteed schema-valid.

```json
{
  "stream-id": "00-11-22-33-44-55:00-01",
  "talker": {
    "data-frame-specification": {
      "destination-mac": "01-00-5E-00-00-01",
      "vlan-id": 100,
      "pcp": 6
    },
    "traffic-specification": {
      "interval": { "numerator": 1, "denominator": 500 },
      "max-frames-per-interval": 1,
      "max-frame-size": 128,
      "time-aware": {
        "earliest-transmit-offset": 100000,
        "latest-transmit-offset": 300000,
        "jitter": 0
      }
    },
    "user-to-network-requirements": { "num-seamless-trees": 1, "max-latency": 6000000 }
  }
}
```

Interval is $1/500\ \text{s} = 2\ \text{ms}$ and times are in nanoseconds. The TSN AF derives:

- **Periodicity**: 2 ms.
- **Burst size (MDBV)**: about 128 bytes plus Ethernet/VLAN overhead.
- **GFBR**: $\frac{128 \times 8\ \text{bit}}{2\ \text{ms}} = 512\ \text{kbit/s}$ (payload only).
- **Burst arrival time (BAT)**: derived from the transmit offsets, converted from the TSN working-domain time to 5G system time.
- **Flow direction**: uplink or downlink depending on whether the talker sits behind the DS-TT or on the NW-TT side.

### The 5GS Bridge Model

#### Ports and Identity

- Each UPF supporting TSN hosts one logical bridge with a **bridge ID** (MAC-based).
- **NW-TT ports** correspond to N6 Ethernet interfaces. **DS-TT ports** correspond to the Ethernet port of each UE (one port per PDU session).
- The bridge learns MAC addresses at the UPF. Local switching between DS-TT ports of the same UPF is possible.

#### Bridge Delay Reporting

The CNC needs per-port-pair, per-traffic-class delay bounds to compute schedules. The 5GS reports them following the 802.1Qcc delay model (independent and dependent delay min/max, plus propagation delay).

$$D_{5GS}^{max} = D_{DS\text{-}TT}^{max} + D_{PDB} + D_{NW\text{-}TT}^{max}$$

- $D_{DS\text{-}TT}$: UE-DS-TT residence time, reported by the UE when a PDU session is established.
- $D_{PDB}$: packet delay budget of the QoS flow mapped to that traffic class. It is an upper bound between UE and UPF, not an average.
- $D_{NW\text{-}TT}$: NW-TT residence time.
- The frame-length-dependent delay component is generally small or not meaningful for the wireless segment. How it is reported is implementation specific.

Because the PDB is a statistical bound (a fraction of packets, bounded by PER, may exceed it), the CNC treats the 5GS bridge as a bridge with a larger, noisier delay than a wired switch.

#### Traffic Classes

Ethernet PCP/VLAN priorities are mapped to traffic classes at the TT ports, and each class is associated with one or more QoS flows. Time-critical classes map to delay-critical GBR flows. Best-effort classes map to non-GBR flows. The set of classes that can be supported depends on the number of QoS flows provisioned per UE.

### Time Synchronization

#### Concepts

- **Time-aware system**: an IEEE 802.1AS node. The 5GS acts as one: gPTP frames enter at one TT and leave at the other, with accumulated residence time added to the correction field.
- **5G system clock**: a clock inside the 5GS, distributed to gNBs and, via RRC signaling, to UEs. It is separate from the TSN working-domain time. A gPTP grandmaster can be outside the 5GS (the typical case) or the 5GS can provide time (Release 17 and later).
- **Working domain vs. 5G domain**: the 5GS maintains the 5G time domain internally. Each gPTP domain (identified by its domain number) is carried transparently. The TSN AF handles any offset between domains when it translates schedules.

#### Time Distribution Path

```mermaid
flowchart TD
    subgraph TSN["TSN working domain"]
        GM["gPTP Grandmaster"]
        EP["End station gPTP slave"]
    end
    subgraph FIVEGS["5G system"]
        GMC["5G system clock"]
        NWTT["NW-TT"]
        GNB["gNB"]
        UEDS["UE + DS-TT"]
    end
    GM -->|"1. Sync / Follow_Up"| NWTT
    NWTT -->|"2. frame + ingress timestamp over user plane"| UEDS
    UEDS -->|"3. Sync / Follow_Up with updated correctionField"| EP
    GMC -->|"5G time reference"| NWTT
    GMC -->|"5G time reference"| GNB
    GNB -->|"SIB9 or RRC DLInformationTransfer ReferenceTimeInfo"| UEDS
```

#### Procedure

1. The NW-TT receives a gPTP Sync/Follow_Up from the grandmaster and records the ingress timestamp $t_{in}$ on the 5G clock.
2. The frame is forwarded through the 5GS user plane to the UE, carrying $t_{in}$ (it is not forwarded as ordinary data. The TT terminates and regenerates gPTP messages).
3. The DS-TT records egress timestamp $t_{out}$ on its UE-local clock, which is synchronized to the 5G clock via RRC reference time.
4. The DS-TT computes the **residence time** and updates the correction field, scaled by the rate ratio between the grandmaster and the local clock:

$$CF_{out} = CF_{in} + (t_{out} - t_{in}) \cdot r$$

where $r$ is the cumulative rate ratio.

5. Peer-delay measurements (Pdelay) are link-local and terminate at each TT port toward the attached Ethernet device. They are not tunneled over the radio.

#### RAN Time Distribution

- The gNB conveys the 5G reference time via **SIB9** (broadcast) or **unicast RRC** (`DLInformationTransfer`) using `ReferenceTimeInfo`, with a resolution of 10 ns plus an uncertainty field (TS 38.331).
- The UE compensates for propagation delay using the **timing advance (TA)**, approximating one-way delay as half of the TA, excluding the fixed offset $N_{TA,offset}$:

$$T_c = \frac{1}{480000 \times 4096}\ \text{s} \approx 0.509\ \text{ns}, \qquad \hat{d}_{prop} \approx \frac{N_{TA} \cdot T_c}{2}$$

#### Accuracy Budget

Industrial work domains commonly specify a **1 µs** end-to-end synchronization budget (TS 22.104 lists use cases and targets). The 5GS typically consumes a large fraction of it. Commonly cited design targets for the 5GS contribution are in the range of several hundred nanoseconds (for example ≈900 ns for early releases and tighter figures for later enhancements) [Unverified: confirm exact targets and release for the specific TS 22.104 / RAN requirements you design against].

$$\epsilon_{total} = \epsilon_{GM} + \sum_{i=1}^{N} \epsilon_{hop,i} + \epsilon_{5GS} \le 1\ \mu s$$

**Example: correction field and propagation estimate**

```python
TC_NS = 1e9 / (480_000 * 4096)   # NR basic time unit in ns (~0.5086)

def residence_correction(t_in_ns, t_out_ns, rate_ratio, cf_in_ns=0.0):
    return cf_in_ns + (t_out_ns - t_in_ns) * rate_ratio

def propagation_ns_from_ta(n_ta):
    return (n_ta * TC_NS) / 2

cf = residence_correction(1_000_000_000, 1_003_500_000, 1.0000005)
d = propagation_ns_from_ta(2048)
print(f"correctionField += {cf:.2f} ns")
print(f"UE propagation estimate = {d:.1f} ns (~{d * 0.2998:.0f} m)")
```

**Output**



```
correctionField += 3500001.75 ns
UE propagation estimate = 520.8 ns (~156 m)
```

#### Release Evolution of Time Sync

- **Release 16**: 5GS as a gPTP time-aware system. 5G clock distribution via SIB9 or RRC.
- **Release 17**: TSCTSF introduced. Support for the 5GS as an external time source (grandmaster role) toward devices, multiple time domains, and improved RAN-level accuracy.
- **Release 18 and later (5G-Advanced)**: further resiliency and accuracy refinements [Unverified: check the current TS 23.501/38.331 releases for exact feature scope].

### Deterministic Data Plane

#### QoS Mapping

TSN streams are mapped to QoS flows via PCC rules that carry Ethernet packet filters (destination MAC, VLAN ID, PCP, EtherType). Time-critical streams use the **delay-critical GBR** resource type.

| 5QI | Example service | PDB | PER | MDBV |
| --- | --- | --- | --- | --- |
| 82 | Discrete automation | 10 ms | $10^{-4}$ | 255 B |
| 83 | Discrete automation | 10 ms | $10^{-4}$ | 1354 B |
| 84 | Intelligent transport | 30 ms | $10^{-5}$ | 1354 B |
| 85 | Electricity distribution (high voltage) | 5 ms | $10^{-5}$ | 255 B |

Standardized 5QIs have relatively large PDBs compared with sub-millisecond industrial cycles. Operators can define **operator-specific 5QIs** (values 128–254) with tighter PDB/PER targets to match the application. Later releases added further standardized delay-critical 5QIs; consult TS 23.501 for the current table.

#### TSC Assistance Information (TSCAI)

TSCAI tells the gNB about the periodic, deterministic nature of a flow so it can schedule proactively instead of reactively:

| Parameter | Meaning |
| --- | --- |
| Flow direction | Uplink or downlink |
| Periodicity | Time between bursts |
| Burst Arrival Time (BAT) | Arrival of the first packet of a burst at the gNB (DL) or at the UE (UL), referenced to 5G time |
| Survival time (Rel-17) | How long the application tolerates missing messages before it enters a failure state |

```json
{
  "tscai": {
    "flowDirection": "UPLINK",
    "periodicity_us": 2000,
    "burstArrivalTime_offset_us": 100,
    "survivalTime_ms": 6
  }
}
```

This is an illustrative structure. The real encoding is defined by the NGAP/NR specifications.

#### RAN Features That Support Determinism

| Feature | Benefit |
| --- | --- |
| Flexible numerology: $T_{slot} = \frac{1\ \text{ms}}{2^{\mu}}$ (0.5 ms at 30 kHz, 0.25 ms at 60 kHz) | Shorter slots reduce scheduling and transmission latency |
| Mini-slots (2, 4, or 7 symbols) | Transmission can start between slot boundaries (a 2-symbol mini-slot at 30 kHz is about 71 µs) |
| Configured grant (Type 1 RRC-configured, Type 2 DCI-activated) | Removes the scheduling request/grant exchange for uplink. Multiple active configurations per bandwidth part allow several streams |
| Semi-persistent scheduling (DL) | Periodic downlink allocation aligned to the stream period |
| PDCP duplication (up to 4 legs with CA/DC) | Spatial/frequency diversity for reliability |
| Low-BLER CQI/MCS tables | Link adaptation toward $10^{-5}$ block error targets |
| Sub-slot HARQ-ACK, PDCCH enhancements | Faster feedback and retransmission turnaround |
| Intra-UE prioritization and preemption | High-priority data preempts lower-priority uplink or downlink transmissions |
| Ethernet Header Compression (EHC) in PDCP (Rel-16) | Reduces overhead for small periodic Ethernet frames |
| TDD pattern design | UL slot density sets the lower bound on UL latency. Patterns with infrequent UL slots (for example one UL slot per 2.5 ms) cannot serve 1 ms cycles [Inference: depends on the pattern and numerology chosen] |

#### TSN Feature to 5GS Feature Mapping

| TSN capability | 5GS realization |
| --- | --- |
| Time-aware shaping (802.1Qbv) | TT egress scheduling plus BAT-aligned radio scheduling via TSCAI |
| Per-stream policing (802.1Qci) | GFBR/MFBR enforcement per QoS flow. TT-level PSFP is optional and implementation-specific |
| Frame preemption (802.1Qbu) | Radio-level preemption mechanisms, not Ethernet frame preemption |
| Redundancy (802.1CB) | Dual PDU sessions or N3/N9 redundant transmission, with R-TAG carried transparently |
| Stream reservation/config (802.1Qcc) | TSN AF/TSCTSF to PCF/SMF to gNB |
| Time sync (802.1AS) | 5G clock plus TT timestamping, residence-time correction |

### Reliability and Redundancy

- **Radio level**: PDCP duplication, carrier aggregation or dual connectivity legs, conservative MCS, HARQ with fast turnaround.
- **Transport level**: Release 16 defined redundant transmission on N3/N9 (duplicate GTP-U tunnels) as well as two independent PDU sessions through separate UPF/gNB paths.
- **End-to-end TSN level**: IEEE 802.1CB FRER replicates streams at the talker or first FRER-capable bridge and eliminates duplicates at the listener. The 5GS carries the sequence information (R-TAG) as normal Ethernet payload. For true path diversity, replicas must use independent 5G paths, otherwise a single radio fading event can drop both copies.
- **Survival time**: when the application tolerates $n$ consecutive losses, the 5GS can trade resource use against reliability (for example enabling duplication only when needed).

### Ethernet PDU Sessions and Forwarding

- The PDU session carries Ethernet frames between the DS-TT and the NW-TT/UPF. There is no IP address assignment at the 5G level.
- The UPF learns source MACs per PDU session (DS-TT port) and forwards frames toward the matching port. Unknown or broadcast frames follow the bridge flooding rules.
- **5G LAN / VN group communication** is an alternative to full TSN bridging: devices in a virtual network group communicate at Layer 2 through the UPF (N19 between UPFs where needed) without CNC involvement.

### Stream Setup Procedure

```mermaid
sequenceDiagram
    autonumber
    participant CUC
    participant CNC
    participant AF as TSN AF / TSCTSF
    participant PCF
    participant SMF
    participant GNB as gNB
    participant UE as UE + DS-TT
    participant UPF as UPF + NW-TT
    UE->>SMF: PDU session establishment (Ethernet) with DS-TT info
    SMF->>PCF: Bridge and port info (PMIC/BMIC)
    PCF->>AF: Report 5GS bridge capabilities and delays
    AF->>CNC: Report bridge (ports, traffic classes, delays)
    CUC->>CNC: Stream requirements (interval, size, max latency)
    CNC->>AF: Per-bridge configuration (schedule, stream filters)
    AF->>PCF: QoS and TSC requirements per stream
    PCF->>SMF: PCC rules (5QI, GFBR, MFBR, TSCAI)
    SMF->>UPF: N4 rules (QoS enforcement, TT port settings)
    SMF->>GNB: QoS flow setup with TSCAI via AMF
    GNB->>UE: RRC reconfiguration (DRB, configured grant or SPS)
    GNB-->>SMF: Resource admission result
    AF-->>CNC: Configuration status
```

Admission can fail at the gNB if radio capacity cannot satisfy the aggregate GFBR and timing demands. The failure is reported upward so the CNC can re-plan.

### Latency Budgeting

**End-to-end latency** across a mixed wired/wireless path is the sum of per-hop bounds:

$$D_{e2e}^{max} = \sum_{i} D_{i}^{max}, \qquad J_{e2e} = D_{e2e}^{max} - D_{e2e}^{min}$$

with the 5GS segment contributing the residence times of both translators plus the PDB of the mapped QoS flow.

**Example: checking streams against a path budget**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Hop:
    name: str
    d_min_us: float
    d_max_us: float

def five_gs_bridge(dstt, nwtt, pdb_min_us, pdb_max_us):
    return Hop("5GS-bridge",
               dstt.d_min_us + pdb_min_us + nwtt.d_min_us,
               dstt.d_max_us + pdb_max_us + nwtt.d_max_us)

def evaluate(name, hops, max_latency_us, max_jitter_us):
    lo = sum(h.d_min_us for h in hops)
    hi = sum(h.d_max_us for h in hops)
    jitter = hi - lo
    margin = max_latency_us - hi
    ok = hi <= max_latency_us and jitter <= max_jitter_us
    print(f"{name}: window [{lo:.0f}, {hi:.0f}] us, jitter {jitter:.0f} us, "
          f"margin {margin:.0f} us -> {'PASS' if ok else 'FAIL'}")

talker = Hop("talker-nic", 10, 50)
sw1    = Hop("tsn-switch-1", 5, 25)
sw2    = Hop("tsn-switch-2", 5, 25)
lstn   = Hop("listener-nic", 10, 50)
dstt   = Hop("ue-dstt", 20, 100)
nwtt   = Hop("nwtt", 10, 50)

# Standard-like flow: PDB 4 ms
b1 = five_gs_bridge(dstt, nwtt, 800, 4000)
path1 = [talker, sw1, b1, sw2, lstn]
evaluate("S1",  path1, max_latency_us=6000, max_jitter_us=4000)
evaluate("S2",  path1, max_latency_us=2000, max_jitter_us=500)

# Operator-specific 5QI with PDB 1 ms
b2 = five_gs_bridge(dstt, nwtt, 400, 1000)
path2 = [talker, sw1, b2, sw2, lstn]
evaluate("S2b", path2, max_latency_us=2000, max_jitter_us=1000)
```

**Output**



```
S1: window [860, 4300] us, jitter 3440 us, margin 1700 us -> PASS
S2: window [860, 4300] us, jitter 3440 us, margin -2300 us -> FAIL
S2b: window [460, 1300] us, jitter 840 us, margin 700 us -> PASS
```

The numbers are illustrative. Real values depend on the radio configuration, load, and implementation.

### Reference TSN Endpoint on Linux

A Linux end station or test node can emulate TSN talkers/listeners with `linuxptp` (gPTP) and the `taprio` qdisc (802.1Qbv). Requirements and options vary by NIC and kernel.

```bash
# gPTP (802.1AS) on the Ethernet port facing the DS-TT or the TSN network
ptp4l -i eth0 -f /usr/share/doc/linuxptp/configs/gPTP.cfg -m

# Align the system clock (taprio uses CLOCK_TAI)
phc2sys -s eth0 -c CLOCK_REALTIME --step_threshold=1 -w -m

# Time-aware shaper: 3 traffic classes, 1 ms cycle
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 3 \
  map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
  queues 1@0 1@1 2@2 \
  base-time 1000000000 \
  sched-entry S 01 300000 \
  sched-entry S 02 300000 \
  sched-entry S 04 400000 \
  clockid CLOCK_TAI
```

For a stream traversing the 5GS, the shaping cycle on the Linux node should be aligned to the BAT derived by the TSN AF, otherwise bursts arrive away from the pre-allocated radio resources and incur scheduling delay.

### Deployment Models

| Model | Description | Notes |
| --- | --- | --- |
| **Standalone Non-Public Network (SNPN)** | Private 5G network, fully isolated and operated by the factory | Full control over UPF placement, TSN AF, and radio configuration |
| **Public-network-integrated NPN (PNI-NPN)** | Private slice/DNN on an operator network | Requires the operator to expose TSN features and an on-prem UPF |
| **On-premises UPF with local breakout** | UPF and NW-TT located on the plant network | Keeps N3/N6 latency low and aligns the bridge with the plant TSN domain |

**Typical design checklist**

- Place the UPF/NW-TT on-premises next to the TSN backbone.
- Pick a TDD pattern and numerology based on the shortest application cycle.
- Provision operator-specific 5QIs when standardized PDBs are too loose.
- Use a TSN grandmaster (or 5GS-as-grandmaster mode) with holdover appropriate for the plant.
- Reserve spectrum and capacity for deterministic flows so best-effort traffic cannot starve them.

### Security

- **Radio and core**: 5G-AKA or EAP-based primary authentication, NAS/AS ciphering and integrity protection.
- **Secondary authentication**: for Ethernet PDU sessions, the DN-AAA (EAP) can authenticate the PDU session toward the data network.
- **Device-level**: IEEE 802.1X and MACsec (IEEE 802.1AE) can be applied to field devices behind the DS-TT. MACsec encapsulation adds overhead and can affect TSN timing, so it must be included in the delay budget.
- **Management plane**: protect the CNC/TSN AF interface (NETCONF over SSH/TLS) and restrict PMIC/BMIC exposure.
- **Time security**: time distribution is an attack surface. Use authenticated sources and monitor sync quality.

### Mobility

- Within a single UPF/bridge, handovers between gNBs are transparent to the bridge topology. **DAPS handover** (Release 16) reduces interruption to near zero for supported UEs.
- Handover or UPF relocation across bridges changes the bridge identity and invalidates the CNC schedule [Inference: re-planning is generally required].
- Time-sync continuity across handover depends on the UE maintaining the 5G reference time with acceptable accuracy.
- Moving devices (AGVs, AMRs) usually use TSC with relaxed timing or application-level survival time, because radio conditions vary with position.

### Industrial Protocol Considerations

| Protocol | Consideration over 5G-TSN |
| --- | --- |
| PROFINET (RT/IRT) | IRT relies on hardware scheduling that cannot cross a wireless hop unchanged. PROFINET over TSN can use scheduled streams, and RT classes with watchdog tolerances map better to wireless |
| OPC UA FX (over TSN) | Publisher/subscriber cyclic messages map naturally to periodic QoS flows. Message timing windows should be consistent with the BAT |
| EtherNet/IP, CC-Link IE TSN | TSN-based variants can be bridged. Cycle times and watchdog counters must tolerate bounded wireless jitter |
| gPTP-dependent applications | Verify the synchronization budget end to end, including residence correction in the 5GS |

Watchdog parameters (the number of tolerated missed cycles) should be tuned using the 5GS survival time and expected radio loss behavior.

### Challenges and Limitations

| Challenge | Impact | Mitigation |
| --- | --- | --- |
| Statistical latency bound | PDB is a bound with a PER, not a hard guarantee | Redundancy (PDCP duplication, FRER), conservative MCS, survival-time-aware watchdogs |
| Time sync accuracy | Wireless contributes hundreds of ns, consuming much of the budget | Short sync intervals, boundary-style design, Release 17+ enhancements, holdover clocks |
| Asymmetric UL/DL | TDD pattern and scheduling differ per direction | Plan UL and DL separately, design TDD patterns for the cycle time |
| Schedule alignment | Misaligned BAT adds scheduling delay | Align talker cycles to TSCAI, use configured grants/SPS |
| No Ethernet frame preemption | Large frames can block small ones | Radio-level preemption, frame size limits, traffic class separation |
| Capability variance | TT features (Qbv, Qci) differ by vendor | Conformance testing, explicit TT capability reporting |
| Resource admission limits | Radio capacity limits the number of deterministic flows | Capacity planning, admission control feedback to the CNC |
| Configuration complexity | Two management domains (3GPP and IEEE) | Automation via TSN AF/TSCTSF, standardized YANG models |

### Validation and Troubleshooting

- **Synchronization**: capture gPTP (EtherType 0x88F7) with hardware timestamping analyzers and verify correction field growth across the 5GS. Monitor offset from master and path delay.
- **Latency/jitter**: use hardware-timestamped traffic generators (not software timers) to measure one-way delay and jitter distribution, including tail percentiles ($99.99\%$ and beyond).
- **Schedule alignment**: compare packet arrival timestamps at the gNB interface against BAT and configured grant occasions.
- **Reliability**: log lost and late frames per stream, and correlate them with RF metrics (SINR, BLER, retransmission counts).
- **Common failure patterns**: mismatched time domains between TSN and 5G, PDB larger than the cycle time, TDD pattern with too few UL slots, MTU or VLAN-tag handling differences at the TT, and CNC schedules computed from bridge delays that the radio cannot meet under load.

Behavior varies by vendor, 3GPP release, and radio environment, so validate on the target hardware and configuration.

**Conclusion**

5G-TSN integration lets wireless links participate in a centrally managed TSN network. The 5GS is exposed as a logical bridge, it is configured through a TSN AF/TSCTSF that translates 802.1Qcc requests into 5G policy and scheduling information, and it carries gPTP time through TT timestamping and RAN reference-time distribution. Success depends on treating the radio segment as a statistically bounded hop: set realistic bridge delays, align application cycles to burst arrival times, provision tighter 5QIs where needed, and add redundancy and survival-time-aware application tolerances. Time synchronization accuracy and UL/DL timing design are the main constraints for demanding motion-control use cases.

**Related Topics**

- IEEE 802.1AS-2020 multiple time domains and hot-standby grandmasters
- IEEE 802.1Qbv gate control list synthesis and CNC scheduling algorithms
- IEC/IEEE 60802 industrial TSN profile
- IEEE 802.1CB FRER design over multi-path wireless topologies
- NR URLLC and Industrial IoT features (configured grants, PDCP duplication, TDD pattern design)
- 5G non-public networks (SNPN and PNI-NPN) architecture
- TSCTSF service interfaces and Network Exposure Function (NEF) APIs for time-sensitive communication
- 5G-ACIA reference architectures and industrial use-case requirements (TS 22.104)
- OPC UA FX over TSN and PROFINET over TSN
- DetNet (IETF) integration with 5GS and TSN
- 5G time synchronization in the RAN (boundary-clock-like designs, holdover, sync monitoring)
- Wireless TSN alternatives (Wi-Fi 6/7 TSN features, IEEE 802.11be time-sensitive extensions)