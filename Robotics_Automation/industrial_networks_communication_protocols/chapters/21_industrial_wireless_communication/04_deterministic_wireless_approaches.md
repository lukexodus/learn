## Deterministic Wireless Approaches


### Introduction

A communication system is **deterministic** when it delivers each message within a known, bounded time and with a known, bounded probability of loss, regardless of load from other traffic. Wired industrial networks achieve this through dedicated media and scheduled access. Examples are PROFINET IRT and Time-Sensitive Networking (TSN), the IEEE 802.1 toolset for bounded-latency Ethernet (time synchronization, time-aware shaping, redundancy, and per-stream policing).

Wireless links are inherently probabilistic. Signal strength fluctuates through fading, interference is often uncontrolled, and shared-medium contention (for example CSMA/CA, carrier-sense multiple access with collision avoidance, as used in Wi-Fi) produces unbounded backoff delays. Deterministic wireless therefore means **probabilistic determinism**: the latency bound $D$ is met with probability at least $1-\epsilon$, where $\epsilon$ is a very small residual failure probability such as $10^{-5}$ to $10^{-9}$.

Deterministic wireless is built by stacking techniques across layers:

- Physical layer: diversity, robust modulation and coding, and licensed or controlled spectrum.
- Medium access: scheduled, contention-free access.
- Network layer: redundancy and traffic shaping.
- Time: synchronization and centralized configuration.

This reference covers the metrics, the mathematics, the main technology families (TSCH-based sensor networks, IO-Link Wireless, scheduled Wi-Fi, 5G URLLC with TSN integration), redundancy, time synchronization, spectrum strategy, safety implications, and validation.

### Defining Determinism

| Metric | Definition | Typical Industrial Expression |
| --- | --- | --- |
| Latency bound $D$ | Maximum acceptable one-way or round-trip delay | Often equal to or less than the application cycle time |
| Jitter | Variation in delay between packets | Microseconds (wired motion) to milliseconds (wireless) |
| Reliability | Probability that a message is delivered within $D$ | $1-\epsilon$, for example 99.999% to 99.9999999% |
| Residual packet error rate (PER) | Fraction lost or late after all retransmissions | $10^{-5}$ to $10^{-9}$ |
| Survival time | Time the application can continue without a valid message before it fails or enters a safe state | Often $n$ times the cycle time |
| Communication service availability | Fraction of time the service meets its latency/reliability targets: $A=\frac{MTBF}{MTBF+MTTR}$ | 99.99% to 99.9999%+ |
| Time synchronization accuracy | Maximum clock error between devices | Microseconds to sub-microsecond |

**Hard vs. soft determinism.** Hard determinism means an absolute worst-case bound, which is achievable on dedicated wired links. Soft or probabilistic determinism means a bound with high probability, which is what wireless can offer. Applications must be designed for the probabilistic case, typically by defining the survival time and a fail-safe state.

**Indicative application classes** (application-specific values; verify against vendor and standards documents such as 3GPP TS 22.104):

| Application | Cycle / Latency | Reliability Target | Wireless Feasibility |
| --- | --- | --- | --- |
| Isochronous motion control | 0.1–1 ms | Extremely high | Not feasible with standard wireless; wired TSN/IRT |
| Closed-loop discrete control (PLC to I/O) | 1–10 ms | $10^{-6}$ to $10^{-9}$ | Possible with private 5G URLLC or scheduled proprietary radios, with careful design |
| Mobile robot (AGV/AMR) control | 5–20 ms [Inference] | $10^{-5}$ to $10^{-6}$ | Feasible with scheduled Wi-Fi or 5G |
| Wireless sensors/actuators (IO-Link Wireless) | ≈5 ms | $\approx 10^{-9}$ residual | Feasible, purpose-built |
| Closed-loop process control | 10–100 ms | $10^{-3}$ to $10^{-5}$ | Feasible (TSCH-based, WirelessHART-class networks at slower rates) |
| Monitoring and condition data | ≥100 ms | Best effort to $10^{-3}$ | Any wireless technology |

### Why Wireless Is Hard to Make Deterministic

- **Fading.** Multipath causes deep fades lasting from fractions of a millisecond to seconds. A link can be fine on average and still fail in a short window.
- **Interference.** Shared unlicensed spectrum (2.4, 5, and 6 GHz) is subject to co-channel and non-Wi-Fi interferers (Bluetooth, 802.15.4, microwave sources, neighboring networks).
- **Contention.** CSMA/CA and random backoff give statistical access delay. Collision probability grows with the number of contenders.
- **Retransmissions.** Retries restore reliability but add delay, so reliability and latency trade against each other.
- **Mobility.** Handover and roaming interrupt the data path unless seamless mechanisms are used.
- **Synchronization.** The air interface adds variable delay, and asymmetric uplink and downlink delays corrupt time-transfer protocols.
- **Opaque clients.** Many industrial clients are legacy devices with fixed behavior, which constrains what the network can enforce.

### Quantitative Foundations

#### Retransmission-based reliability

If each transmission attempt fails independently with probability $p$, the residual failure probability after $N$ attempts is $p^{N}$. To reach a target $\epsilon$:

$$N \ge \frac{\ln \epsilon}{\ln p}$$

The latency constraint limits the number of attempts that fit before the deadline:

$$N_{max} = \left\lfloor \frac{D - T_{fixed}}{T_{attempt}} \right\rfloor$$

where $T_{fixed}$ covers processing, scheduling alignment, and propagation, and $T_{attempt}$ is the time for one transmission plus feedback (acknowledgment). The design is feasible only if $N \le N_{max}$.

The independence assumption is optimistic. Fading and interference are correlated in time, so consecutive attempts on the same channel tend to fail together. This is the reason deterministic designs add **diversity** (frequency, spatial, link, or time) rather than relying on repetition alone.

#### Fading margin and diversity

For a flat Rayleigh fading channel, the instantaneous SNR $\gamma$ is exponentially distributed with mean $\bar\gamma$. The outage probability for threshold $\gamma_{th}$ with a single branch is:

$$P_{out} = 1 - e^{-\gamma_{th}/\bar\gamma} \approx \frac{\gamma_{th}}{\bar\gamma}$$

With $L$ independent branches and maximal-ratio combining, for $\gamma_{th}/\bar\gamma \ll 1$:

$$P_{out} \approx \frac{1}{L!}\left(\frac{\gamma_{th}}{\bar\gamma}\right)^{L}$$

The required fade margin, $10\log_{10}(\bar\gamma/\gamma_{th})$, for several outage targets:

| Outage Target $\epsilon$ | $L=1$ | $L=2$ | $L=4$ |
| --- | --- | --- | --- |
| $10^{-5}$ | 50.0 dB | 23.5 dB | 9.1 dB |
| $10^{-6}$ | 60.0 dB | 28.5 dB | 11.5 dB |

This is an idealized model (independent Rayleigh branches, ideal combining). Real industrial channels have correlated branches and often a line-of-sight (Rician) component, so measured margins differ. The takeaway is structural: **diversity converts impractical fade margins into practical ones**.

#### Finite-blocklength limits

Short control messages (tens of bytes) cannot approach Shannon capacity at very low error rates. For an AWGN channel with blocklength $n$ channel uses, the achievable rate at error probability $\epsilon$ is approximately:

$$R \approx C - \sqrt{\frac{V}{n}}\,Q^{-1}(\epsilon) + \frac{\log_2 n}{2n}$$

where $C=\log_2(1+\mathrm{SNR})$ is the capacity, $V$ is the channel dispersion, and $Q^{-1}$ is the inverse Gaussian tail function. The rate penalty grows as $n$ shrinks and $\epsilon$ decreases, which is why ultra-reliable short packets use low-rate coding, low-order modulation, and extra SNR margin.

#### Survival time and consecutive losses

If the application tolerates $n$ consecutive lost messages (survival time $\approx n \cdot T_{cycle}$), a failure requires $n+1$ consecutive losses. With independent per-message loss probability $p$, the per-cycle failure probability is approximately $p^{n+1}$.

**Example**

Take $p=10^{-3}$, $n=3$, and a 1 ms cycle (1000 cycles/s).

- Failure probability per cycle: $p^{4}=10^{-12}$
- Failure rate: $10^{-12}\times 1000 = 10^{-9}$ per second
- Mean time between failures: $10^{9}$ s ≈ 31.7 years

This holds only for independent losses. Bursty (correlated) losses make real figures much worse, so measured burst-length statistics matter more than the average PER.

### The Determinism Toolbox

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-labelledby="toolboxTitle">
<title id="toolboxTitle">Layered Determinism Toolbox for Wireless (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Layered Determinism Toolbox for Wireless (svg_diagram)</text>
<rect x="20" y="45" width="150" height="55" rx="6" fill="#4a6fa5" />
<text x="95" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Spectrum and PHY</text>
<rect x="175" y="45" width="605" height="55" rx="6" fill="#f3f6fb" stroke="#4a6fa5" />
<text x="188" y="68" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Licensed/local spectrum, antenna and frequency diversity, low-rate MCS, short-block coding,</text>
<text x="188" y="87" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">fade margin, MIMO, channel hopping with blacklisting</text>
<rect x="20" y="110" width="150" height="55" rx="6" fill="#3f8f5a" />
<text x="95" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Medium Access</text>
<rect x="175" y="110" width="605" height="55" rx="6" fill="#f2f9f4" stroke="#3f8f5a" />
<text x="188" y="133" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">TDMA slotframes (TSCH), scheduled UL/DL grants (5G configured grant), TWT / R-TWT service periods,</text>
<text x="188" y="152" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">polling (iPCF-style), admission control and bounded load</text>
<rect x="20" y="175" width="150" height="55" rx="6" fill="#c9822b" />
<text x="95" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Network</text>
<rect x="175" y="175" width="605" height="55" rx="6" fill="#fdf6ec" stroke="#c9822b" />
<text x="188" y="198" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Frame replication and elimination (FRER), PDCP duplication, multi-link operation, seamless roaming,</text>
<text x="188" y="217" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">TSN shaping and per-stream policing, QoS flows, slicing</text>
<rect x="20" y="240" width="150" height="55" rx="6" fill="#7b4fa3" />
<text x="95" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Time and Control</text>
<rect x="175" y="240" width="605" height="55" rx="6" fill="#f7f1fb" stroke="#7b4fa3" />
<text x="188" y="263" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">gPTP / 5G time distribution, centralized scheduling (CNC/CUC), survival-time and fail-safe design,</text>
<text x="188" y="282" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">continuous latency and loss monitoring</text>
<text x="400" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">No single layer provides determinism: each layer removes one source of variance</text>
</svg>

### Approach 1: Scheduled Access with Channel Hopping (TDMA/TSCH)

**Principle.** Time is divided into fixed slots. A central manager assigns each transmission a specific slot and frequency, so devices never contend. Channel hopping across the band gives frequency diversity against narrowband interference and fading.

#### TSCH (Time-Slotted Channel Hopping)

TSCH is a MAC mode defined in IEEE 802.15.4 (the 802.15.4e amendment, now part of the base standard). It is the foundation of WirelessHART and of the 6TiSCH architecture for IPv6 over TSCH.

- **Slotframe:** A repeating set of timeslots, with a typical industrial timeslot of about 10 ms.
- **Absolute Slot Number (ASN):** A counter of slots since network start, shared by all nodes through synchronization.
- **Channel hopping:** The channel for a transmission in a given cell is computed as

$$ch = \text{hop}\big[(ASN + o_{ch}) \bmod N_{hop}\big]$$

where $o_{ch}$ is the cell's channel offset and $N_{hop}$ is the hopping-sequence length. WirelessHART hops across 15 channels in the 2.4 GHz band, with per-link blacklisting of persistently poor channels.

- **Slot structure:** Each slot holds a transmit offset, the frame, a turnaround, and an acknowledgment, all with guard times. A maximum-size 802.15.4 frame (127-byte PSDU plus 6-byte PHY header) at 250 kbps occupies about $133\times 32\ \mu s = 4.256$ ms, so a 10 ms slot is dominated by frame time, guard times, and the acknowledgment.
- **Redundancy:** Dedicated and shared cells, multiple paths (graph routing), and scheduled retransmissions.

**Characteristics.** Contention-free and interference-resilient, with very low power consumption. Latencies are tens to hundreds of milliseconds across multiple hops, so these networks suit monitoring and slow process control, not fast motion control.

#### Related standards

| Technology | Basis | Notes |
| --- | --- | --- |
| WirelessHART (IEC 62591) | TSCH on 802.15.4, 2.4 GHz | TDMA with channel hopping, graph routing, centralized network manager |
| ISA100.11a (IEC 62734) | 802.15.4 PHY with its own MAC features | Flexible slot configuration, supports IPv6 through 6LoWPAN |
| 6TiSCH | TSCH with IPv6 (6LoWPAN, RPL) | IETF architecture, centralized or distributed scheduling |
| WIA-FA / WIA-PA (IEC 62948 / 62601) | Chinese factory and process automation standards | WIA-FA targets factory automation with TDMA and frequency diversity |
| IO-Link Wireless (IEC 61139-3) | Purpose-built 2.4 GHz radio for sensors and actuators | Cycle time on the order of 5 ms, frequency hopping with adaptive channel blacklisting, residual error targets near $10^{-9}$; verify against the current specification edition |

**Design considerations**

- Slot assignment and routing are computed by a central manager, so determinism depends on a healthy manager and on accurate synchronization. Check manager redundancy.
- Slot, hop, and cell counts bound the supported device count and update rates. Capacity planning is a scheduling problem.
- Coexistence with Wi-Fi in 2.4 GHz still matters. Hopping tolerates interference but suffers when Wi-Fi occupies much of the band, so plan Wi-Fi channels around the sensor network.

### Approach 2: Deterministic Wi-Fi

Standard Wi-Fi's contention-based access gives statistical latency. Several mechanisms move it toward bounded behavior.

#### Scheduling features in IEEE 802.11ax and 802.11be

- **OFDMA with trigger-based uplink (802.11ax):** The access point (AP) sends a Trigger frame that assigns Resource Units (RUs, sub-portions of the channel) to stations. Many small uplink packets are then sent together without contention.
- **Target Wake Time (TWT):** Stations and the AP negotiate wake schedules, reducing contention and giving predictable service times. The wake interval is $T_{wake}=M\cdot 2^{E}\ \mu s$, with mantissa $M$ and exponent $E$.
- **Restricted TWT (R-TWT, 802.11be):** The AP defines protected service periods for latency-sensitive traffic. Participating stations get prioritized access and non-participating stations are required to defer. This provides statistical, not hard, bounds.
- **Multi-Link Operation (MLO, 802.11be):** A multi-link device uses 2.4, 5, and 6 GHz links under one association. Traffic can be mapped to links by TID-to-Link Mapping, or duplicated across links, giving link diversity. [Inference] Duplication across two independently fading links lowers the effective loss probability, but the benefit depends on implementation and on how correlated the two links are.
- **Preamble puncturing and Multi-RU:** Interfered subchannels can be avoided without abandoning the whole channel.
- **Stream classification and QoS signaling:** Better identification of latency-sensitive flows. Support depends on vendor and client.

#### Polling-based and vendor-specific approaches

Some industrial products replace contention with AP-controlled polling. An example is Siemens' Industrial Point Coordination Function (iPCF), where the AP cyclically polls clients. Some vendors also offer seamless roaming through multi-radio or multi-AP techniques (for example Cisco URWB, formerly Fluidmesh). [Inference] These can give much tighter cycle and roaming times than standard Wi-Fi, but figures are vendor-stated and require client support, so verify with your own measurements.

#### TSN features over Wi-Fi

IEEE 802.1AS (gPTP) defines how time synchronization is carried over 802.11 using Timing Measurement or Fine Timing Measurement exchanges with timestamps taken at the antenna reference point. Mapping the 802.1Qbv gate schedule onto the shared wireless medium is an open design problem. [Inference] Practical deployments today combine TWT or R-TWT scheduling on the wireless hop with TSN shaping on the wired side, with end-to-end guarantees only statistical.

#### Wi-Fi 8 (IEEE 802.11bn, Ultra High Reliability)

The 802.11bn project targets reliability and tail latency (for example the 95th and 99th percentile rather than the average), improved roaming, and multi-AP coordination. [Unverified: draft contents, certification timeline, and final feature set may change.]

#### Characteristics and limits

- Unlicensed spectrum means external interferers cannot be controlled. Scheduling protects only against contention among cooperating devices.
- Benefits require both AP and client support for the optional features, which is vendor- and firmware-dependent.
- Wi-Fi suits cycle times in the tens of milliseconds, and is a poor fit below a few milliseconds.

### Approach 3: 5G URLLC and TSN Integration

5G New Radio (NR) is a scheduled, licensed-spectrum technology, and the base station (gNB) controls all radio resource allocation. This avoids contention by design. 3GPP Release 15 introduced the foundations for Ultra-Reliable Low-Latency Communication (URLLC), and later releases (16, 17, and onward) added industrial features.

#### Latency tools in NR

- **Flexible numerology.** Subcarrier spacing is $15\cdot 2^{\mu}$ kHz, and the slot duration is $1/2^{\mu}$ ms (1 ms at 15 kHz, 0.5 ms at 30 kHz, 0.25 ms at 60 kHz, 0.125 ms at 120 kHz). Wider spacing shortens slots and reduces latency.
- **Mini-slots (non-slot-based scheduling).** Transmissions can use as few as 2 OFDM symbols and start at any symbol, avoiding waiting for the next slot boundary.
- **Configured grant (grant-free uplink) and semi-persistent scheduling (SPS) in the downlink.** Resources are pre-assigned periodically, removing the scheduling-request and grant round trip. This is the key to deterministic uplink latency.
- **Pre-emption and cancellation.** Urgent transmissions can interrupt lower-priority traffic.
- **Fast HARQ (hybrid automatic repeat request) and K-repetitions.** Fast feedback and blind repetitions can be traded against spectral efficiency.
- **TDD pattern tuning.** In time-division duplex, uplink and downlink slots alternate in a fixed pattern. The wait for the next uplink opportunity is a dominant latency term. A downlink-heavy pattern such as one with a single uplink slot per 2.5 ms gives up to 2.5 ms of alignment wait, while patterns with more uplink slots (or a frequency-division duplex carrier) shorten it.

#### Reliability tools in NR

- **Low-spectral-efficiency MCS/CQI tables** targeting a block error rate on the order of $10^{-5}$.
- **PDCP duplication** (Packet Data Convergence Protocol) sends the same packet over two or more independent radio legs, using carrier aggregation or dual connectivity. If the legs fail independently, the loss probability multiplies.
- **Multi-TRP (multiple transmission and reception points)** and **dual connectivity** provide spatial and macro diversity.
- **Robust control channels** with high aggregation levels.
- **Delay-critical GBR QoS flows**, identified by 5QI values (for example the 82–90 range, see 3GPP TS 23.501), carry delay budgets and error-rate targets used for resource management.

The 3GPP Release 16 URLLC target is on the order of 1 ms user-plane latency with $10^{-5}$ reliability for small packets. Those figures are targets under defined conditions (specific numerology, load, and radio conditions), not guaranteed field behavior. Measured results vary with configuration and deployment.

#### Integration with TSN

3GPP Release 16 defined how the 5G system (5GS) can behave as a **logical TSN bridge**:

- **DS-TT (Device-Side TSN Translator)** at the user equipment side, and **NW-TT (Network-Side TSN Translator)** at the user plane function (UPF), form the bridge ports.
- A **TSN Application Function (TSN AF)** exchanges information with the TSN configuration entities (Centralized Network Configuration, CNC, and Centralized User Configuration, CUC), exposing bridge capabilities such as delay and ports.
- **TSC assistance information (TSCAI)** tells the RAN the periodicity, burst arrival time, and (in later releases) survival time of a flow, so the scheduler can align configured grants with traffic.
- **Time synchronization:** The 5GS can transport gPTP time as a time-aware system, with ingress and egress timestamping and residence-time correction. The 3GPP requirement for synchronization is on the order of 1 µs. Verify the exact value in the relevant specification.

```mermaid
flowchart LR
    CNC["TSN CNC / CUC"] --> AF["TSN AF"]
    AF --> CORE["SMF / PCF"]
    DEV["Field device"] --- DSTT
    subgraph BRIDGE["5GS as one logical TSN bridge"]
        DSTT["DS-TT"] --- UE["UE"] --- GNB["gNB"] --- UPF["UPF"] --- NWTT["NW-TT"]
    end
    NWTT --- SW["Wired TSN switch / PLC"]
    CORE -.-> GNB
```

Later releases (17, 18, and onward) extended industrial support with enhancements such as survival-time handling, improved synchronization resilience, and work on integration with IETF Deterministic Networking (DetNet). [Unverified: exact feature scope per release should be checked in the 3GPP specifications.] Evolution toward 6G is expected to extend determinism further. [Speculation]

#### Private 5G deployment considerations

- **Spectrum.** Dedicated or locally licensed spectrum removes external interference. Examples include campus licenses in the 3.7–3.8 GHz range in Germany, CBRS (3.55–3.7 GHz, coordinated by a Spectrum Access System) in the United States, and local 5G allocations in Japan and the United Kingdom. Availability and terms vary by country.
- **Core placement.** An on-premises user plane function avoids WAN latency and survives WAN outages.
- **Slicing and QoS.** Separate control-critical flows from bulk traffic through QoS flows or network slices, with admission control.
- **Device support.** Industrial 5G modules and TSN translators are less widely available than Wi-Fi hardware, so verify the capability matrix of the actual devices.

### Approach 4: Redundancy and Diversity

| Technique | Mechanism | Diversity Gained |
| --- | --- | --- |
| Frequency hopping / diversity | Each retry uses a different channel | Frequency |
| Antenna diversity / MIMO | Multiple antennas with combining | Spatial |
| Link duplication | Same packet sent over two radio links (dual-band, MLO, PDCP duplication) | Link / frequency |
| Macro diversity | Multiple APs or gNBs/TRPs serve one device | Spatial, handover robustness |
| Parallel network redundancy | Frame Replication and Elimination for Reliability (IEEE 802.1CB FRER), or PRP-style duplication across two independent wireless networks | Path |
| Time diversity | Repetitions or retransmissions spaced beyond the channel coherence time | Time |
| Network coding | Redundant coded packets across paths | Path |

**Design notes**

- Independence is what makes redundancy effective. Two links on adjacent channels from the same antenna mast share failure modes (blockage, power loss, interference). Separate them by frequency band, location, and power source where possible.
- FRER duplicates frames onto two paths and eliminates duplicates at the receiver using sequence numbers. It adds load and requires careful sequence-recovery windows.
- Duplication multiplies airtime use. Reserve it for the flows that need it.

### Approach 5: Time Synchronization

Scheduled access (TDMA slots, TWT, configured grants) and TSN gate schedules all depend on shared time.

**Mechanisms**

- **TSCH and IO-Link Wireless:** Time is carried in acknowledgments or beacons within the radio network.
- **Wi-Fi:** 802.1AS over 802.11 uses timestamps at the antenna reference plane (Timing Measurement or Fine Timing Measurement).
- **5G:** The 5GS distributes a reference time to UEs and can act as a time-aware system for gPTP domains.
- **GNSS** where available, as an alternative or backup source.

**Error sources.** A two-way time-transfer protocol estimates offset assuming symmetric path delay. The error from path asymmetry is:

$$\Delta t_{err} = \frac{d_{up} - d_{down}}{2}$$

Over wireless links, scheduling and queueing make uplink and downlink delays differ, so the protocol must use hardware timestamps at the radio interface and exclude variable queueing delay from the measured path. Synchronization errors translate directly into schedule misalignment and wasted guard time.

### Spectrum Strategy

| Option | Determinism Benefit | Considerations |
| --- | --- | --- |
| Licensed or locally licensed (private 5G) | Interference controlled by the operator | License cost, regulation, availability by country |
| Shared licensed (CBRS-style) | Coordination reduces, but does not remove, interference | Incumbent protection and tiered access |
| 6 GHz unlicensed (Wi-Fi 6E/7) | Clean, legacy-free spectrum | Regional rules, power classes, client support |
| 5 GHz unlicensed | More space than 2.4 GHz | Radar-driven DFS channel changes can interrupt service |
| 2.4 GHz unlicensed | Wide device ecosystem, used by purpose-built sensor radios | Crowded, so hopping and blacklisting are essential |
| 60 GHz and optical wireless (for example Li-Fi) | Highly localized, strong isolation between cells | Line-of-sight, short range [Inference] |

Controlling spectrum is often a larger determinism lever than any MAC feature, because it removes the dominant uncontrolled variable.

### Technology Comparison

| Attribute | TSCH (WirelessHART / 6TiSCH) | IO-Link Wireless | Scheduled Wi-Fi 6/7 | Private 5G NR URLLC |
| --- | --- | --- | --- | --- |
| Access method | TDMA with hopping | TDMA with hopping | Contention, TWT/R-TWT, OFDMA | Fully scheduled by the gNB |
| Spectrum | 2.4 GHz unlicensed | 2.4 GHz unlicensed | Unlicensed (2.4/5/6 GHz) | Licensed or local license |
| Typical latency | 10 ms to seconds | About 5 ms cycle | Tens of ms; lower with tuning [Inference] | A few ms; about 1 ms in tuned setups |
| Reliability approach | Hopping, redundant paths | Hopping, blacklisting, short cycles | Link diversity (MLO), margin, scheduling | PDCP duplication, multi-TRP, low-BLER MCS |
| Mobility | Limited | Limited (local sensor clusters) | Roaming (seamless with extensions) | Native handover |
| TSN integration | Not native | Not native | Time sync, partial scheduling alignment | Defined bridge model (3GPP Rel-16+) |
| Best fit | Process monitoring | Factory sensors/actuators | Mobile and flexible plant-floor traffic | Mobile control, robotics, tight cycles |
| Main risk | Low rate and high latency | Small ecosystem, short range | Interference in shared spectrum | Cost, device availability, TDD latency |

### End-to-End Latency Budgeting

An end-to-end deadline is a sum of per-stage delays, and the wireless hop adds a scheduling wait plus retransmissions:

$$D_{e2e} = T_{app} + T_{wired} + T_{sched} + N_{max}\,(T_{tx}+T_{fb}) + T_{dev}$$

where $T_{sched}$ is the maximum alignment wait for the next scheduled opportunity, $N_{max}$ is the number of attempts budgeted, $T_{tx}$ is the transmission time, $T_{fb}$ is the feedback turnaround, and $T_{dev}$ is device processing.

**Example**

Latency budget for a 10 ms control cycle (the deadline equals the cycle) using private 5G, where the controller reaches a mobile robot through a wired TSN network:

| Stage | Budget (ms) |
| --- | --- |
| Controller application processing | 0.50 |
| Wired TSN, 3 hops at about 0.05 ms | 0.15 |
| Radio scheduling wait (1 ms configured-grant period) | 1.00 |
| Radio attempts: $N_{max}=4$ at 0.5 ms each | 2.00 |
| Device processing | 0.50 |
| **Worst-case total** | **4.15** |

The 5.85 ms of slack leaves headroom for queueing, jitter, and a safety margin. If the application's survival time is two cycles, one lost message does not stop the process, and the radio budget can be reduced or the reliability target relaxed. This example uses assumed values. Real numbers must come from the chosen hardware and configuration.

### Technology Selection

```mermaid
flowchart TD
    A["Define deadline D, reliability target, cycle time, mobility"] --> B{"Cycle below about 1-2 ms or hard real-time safety loop?"}
    B -- Yes --> C["Keep on wired deterministic networking (TSN, PROFINET IRT); wireless only for non-critical paths"]
    B -- No --> D{"Mobility or wide-area coverage needed?"}
    D -- Yes --> E{"Licensed or local spectrum available?"}
    E -- Yes --> F["Private 5G NR: configured grant, PDCP duplication, tuned TDD, TSN bridge"]
    E -- No --> G["Wi-Fi 6/7 with TWT/R-TWT, link diversity, seamless roaming"]
    D -- No --> H{"Small payloads, sensors and actuators, 5-100 ms?"}
    H -- Yes --> I["IO-Link Wireless, WirelessHART, ISA100.11a, 6TiSCH"]
    H -- No --> G
```

### Functional Safety and Wireless

Safety protocols such as PROFIsafe, CIP Safety, and Fail Safe over EtherCAT (FSoE) follow the **black channel** principle. The safety layer detects corruption, loss, delay, repetition, and misordering end to end, so the transport (including wireless) is not itself safety-certified. The wireless link then affects only **availability**.

- The safety watchdog time must exceed the worst-case wireless latency plus the survival time, otherwise spurious safe-state trips occur.
- Frequent nuisance stops indicate that the wireless link does not meet the availability requirement, not that safety is compromised.
- Emergency-stop devices on wireless links should follow the safety standards applicable to the machine, and behavior varies by product and certification.
- Treat the wireless network as an untrusted access network under the IEC 62443 zones-and-conduits model, with authentication, encryption, and segmentation.

### Validation and Measurement

Determinism claims must be demonstrated, not assumed.

**Principles**

- Report percentiles (P99, P99.9, P99.99) and the maximum, not averages. Plot the latency CDF.
- Measure with one-way timestamps from synchronized clocks, or with round-trip loopback where one-way is impractical.
- Test under realistic load, interference, and mobility, including worst-case conditions (full racks, peak client count, roaming events).
- Measure loss **burst lengths**, because survival time depends on consecutive losses.
- Repeat across times of day and production states.

**Sample size.** To claim a loss probability below $\epsilon$ at 95% confidence when zero failures are observed, the "rule of three" gives roughly $n \ge -\ln(0.05)/\epsilon \approx 3/\epsilon$ packets. Very low targets cannot be proven by direct testing, so they rely on architecture (diversity, validated models) plus extended monitoring.

```bash
# Example: UDP latency/loss probe with a fixed 1 ms packet interval (Linux)
# Client side: 200-byte datagrams at 1000 packets/s for 60 s
iperf3 -c 192.0.2.10 -u -l 200 -b 1.6M -t 60 --get-server-output

# Example: timestamped ICMP probe at 10 ms intervals; gaps show interruptions
ping -D -i 0.01 192.0.2.10 | tee latency_probe.log
```

Standard ICMP probes and `iperf3` give coarse results. For microsecond-level evidence, use hardware timestamping, PTP-synchronized capture points, or dedicated test equipment.

### Hands-On: Planning Calculators

**Example**

Reliability planner: attempts needed for a residual error target and whether they fit the deadline (independent-loss assumption).

```python
import math

def attempts_needed(p, eps):
    # Smallest N with p**N <= eps; rounding avoids float artifacts at exact integers
    return math.ceil(round(math.log(eps) / math.log(p), 9))

def evaluate(p, eps, t_attempt_ms, t_fixed_ms, deadline_ms):
    n = attempts_needed(p, eps)
    latency = t_fixed_ms + n * t_attempt_ms
    return n, latency, latency <= deadline_ms

cases = [(0.1, 1e-6), (0.01, 1e-6), (0.1, 1e-9), (0.3, 1e-6), (0.3, 1e-9)]
print(f"{'p':>5} {'eps':>7} {'N':>3} {'latency_ms':>11} {'meets 5 ms':>11}")
for p, eps in cases:
    n, lat, ok = evaluate(p, eps, t_attempt_ms=0.5, t_fixed_ms=0.5, deadline_ms=5.0)
    print(f"{p:>5} {eps:>7.0e} {n:>3} {lat:>11.1f} {str(ok):>11}")
```

**Output**

```text
    p     eps   N  latency_ms  meets 5 ms
  0.1   1e-06   6         3.5        True
 0.01   1e-06   3         2.0        True
  0.1   1e-09   9         5.0        True
  0.3   1e-06  12         6.5       False
  0.3   1e-09  18         9.5       False
```

A poor link (per-attempt loss of 0.3) cannot reach the target within the deadline by repetition alone, which shows why diversity and SNR margin come first.

**Example**

Validation planner: packets required to demonstrate a residual loss target with zero observed failures at 95% confidence, and the test duration at 1000 packets/s.

```python
import math

def samples_for_confidence(eps, conf=0.95):
    return math.ceil(-math.log(1 - conf) / eps)

rate_hz = 1000
for eps in (1e-3, 1e-5, 1e-6, 1e-9):
    n = samples_for_confidence(eps)
    secs = n / rate_hz
    print(f"eps={eps:.0e}  samples={n:,}  time@1kHz={secs:,.1f} s ({secs/86400:.2f} days)")
```

**Output**

```text
eps=1e-03  samples=2,996  time@1kHz=3.0 s (0.00 days)
eps=1e-05  samples=299,574  time@1kHz=299.6 s (0.00 days)
eps=1e-06  samples=2,995,733  time@1kHz=2,995.7 s (0.03 days)
eps=1e-09  samples=2,995,732,274  time@1kHz=2,995,732.3 s (34.67 days)
```

### Common Pitfalls

- **Quoting averages.** A low mean latency says nothing about the tail that violates the deadline.
- **Assuming independent losses.** Fading and interference create bursts, so independent-loss calculations are optimistic.
- **Redundancy without independence.** Two links sharing the same antenna site, power supply, or frequency band fail together.
- **Ignoring TDD alignment.** The uplink wait in a TDD pattern can dominate latency.
- **Unlicensed spectrum for the strictest flows.** Scheduling cannot control external interferers.
- **Over-trusting vendor figures.** Latency and roaming numbers depend on configuration, load, and clients, so verify on the real system.
- **Unsynchronized or poorly synchronized clocks.** Schedules misalign and guard times grow.
- **Safety watchdog shorter than the wireless worst case.** This causes nuisance safe-state trips.
- **Testing too briefly.** Rare events appear only in long measurements across shifts and conditions.
- **Treating wireless as a drop-in wired replacement.** Applications must be designed for probabilistic delivery with defined survival time and fail-safe behavior.

**Key Points**

- Wireless determinism is probabilistic: the latency bound holds with probability $1-\epsilon$, so reliability, latency, and survival time must be specified together.
- Determinism is built in layers: controlled spectrum and diversity, contention-free scheduling, redundancy and shaping, and synchronized time with central configuration.
- Retransmissions alone do not deliver ultra-reliability because losses are correlated. Diversity in frequency, space, link, or time is the main tool, and it reduces the required fade margin dramatically (for example from 50 dB to about 23.5 dB for $10^{-5}$ outage with two independent branches in the idealized model).
- TSCH-based radios and IO-Link Wireless suit sensors and actuators, scheduled Wi-Fi suits flexible plant-floor traffic with tens-of-milliseconds tolerance, and private 5G NR with TSN integration targets mobile control with a few milliseconds of latency.
- Hard real-time loops with cycles near or below 1 ms remain on wired deterministic networks.
- Survival time converts the loss problem into a consecutive-loss problem, so burst statistics matter more than average PER.
- Validate with percentile latency, burst-loss statistics, and long-duration tests. Very low residual error targets cannot be proven by testing alone.

**Conclusion**

Deterministic wireless is achieved by removing sources of variance one layer at a time rather than by a single technology. Controlled or licensed spectrum limits interference, diversity protects against fading, scheduled access eliminates contention, synchronized time aligns schedules, and redundancy plus a defined survival time handle the residual failures. Purpose-built radios, scheduled Wi-Fi, and private 5G with TSN integration each occupy a different point on the latency, reliability, and mobility trade-off, and the choice follows from the application's deadline, residual error target, and spectrum situation. Claims of determinism must be backed by percentile-level and burst-level measurements under realistic conditions.

**Next Steps**

**Related Topics**

- Time-Sensitive Networking standards (802.1AS, 802.1Qbv, 802.1Qci, 802.1CB, 802.1Qcc)
- 3GPP URLLC features, 5QI definitions, and 5G TSN bridge architecture
- Private 5G network design: spectrum, core placement, and slicing
- Wi-Fi 7 Restricted TWT and Multi-Link Operation for latency-sensitive traffic
- Wi-Fi 8 (802.11bn) reliability features [Unverified: standardization schedule]
- IO-Link Wireless system architecture and coexistence planning
- 6TiSCH scheduling and IPv6 over TSCH
- Finite-blocklength information theory and short-packet coding
- Precision time protocol over wireless links and timestamp accuracy
- Functional safety over wireless: black channel, watchdog design, and IEC 61784-3
- Measurement methodology for tail latency and burst-loss analysis
- 6G deterministic networking research directions [Speculation]