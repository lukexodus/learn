## URLLC and Network Slicing


### Scope and Definitions

Industrial robotics and automation often need wireless links that are fast and also *predictably* fast and reliable. **URLLC** (Ultra-Reliable Low-Latency Communication) is the 5G service category aimed at that need. **Network slicing** is the mechanism for running URLLC alongside bulk traffic (video, software updates, telemetry) on one physical network without the bulk traffic breaking the control traffic's guarantees.

| Term | Meaning |
| --- | --- |
| **URLLC** | 5G service category (with eMBB and mMTC) targeting very low latency and very high reliability for small, often periodic packets |
| **5GC / UPF** | 5G Core, a service-based set of network functions, and its User Plane Function, the data-plane gateway that forwards user traffic and enforces QoS |
| **Network slice** | A logical end-to-end network (RAN, core, transport) with its own resources, policies, and isolation, serving one class of traffic or tenant |
| **S-NSSAI** | Single Network Slice Selection Assistance Information: a Slice/Service Type (SST, 8 bits) plus an optional Slice Differentiator (SD, 24 bits) that identifies a slice |
| **NSSAI** | A set of S-NSSAIs (configured, requested, allowed, or subscribed) |
| **5QI** | 5G QoS Identifier, a standardized label for a QoS Flow's delay, loss, and priority characteristics |
| **PDB / PER** | Packet Delay Budget and Packet Error Rate: the delay and loss targets attached to a 5QI |
| **MDBV** | Maximum Data Burst Volume, the burst size a delay-critical flow must be able to deliver within the PDB |
| **URSP** | UE Route Selection Policy, rules telling a device which PDU session or slice each application's traffic must use |
| **Configured grant** | Pre-allocated periodic uplink resources that let a device transmit without first requesting and receiving a grant |
| **HARQ** | Hybrid Automatic Repeat Request, fast physical-layer retransmission with soft combining |
| **Survival time** | How long an application tolerates not receiving an expected message before it enters a fault state |
| **TSC / TSN** | Time-Sensitive Communication in 5G, and IEEE Time-Sensitive Networking, the wired deterministic Ethernet standards family |
| **SNPN / PNI-NPN** | Standalone non-public network (own core and identity) and public-network-integrated non-public network (uses operator infrastructure with isolation) |

**Key Points**

- URLLC is a **set of engineering trade-offs**, not a default property of 5G. Latency and reliability are bought with spectrum efficiency, capacity, and deployment effort.
- Slicing requires the **5G Core** (standalone operation). Non-standalone 5G on an LTE core and 4G networks cannot provide slices in the 3GPP sense. LTE offers dedicated core networks and QCI-based bearers, which are coarser.
- A slice is only as good as its **weakest isolated layer**. Isolation must hold in the RAN scheduler, the core, and the transport.
- URLLC and slicing do not make a link safety-rated. Safety functions require a certified protocol with a black-channel design and an independently monitored timeout.

### Requirements and Service Metrics

#### Reference Targets

The ITU-R IMT-2020 framework and 3GPP TR 38.913 define URLLC design targets. The widely quoted ones are:

| Target | Value |
| --- | --- |
| User-plane latency (radio, one way) | 1 ms per direction in the ITU requirement, with a 0.5 ms design objective in 3GPP |
| Reliability | 99.999 percent success for a 32-byte packet within 1 ms at the radio interface |
| Control-plane latency | 20 ms (10 ms encouraged) |

These are *radio-interface design targets under favorable conditions*. Commercial end-to-end latency is typically higher once device processing, core, transport, and application time are added [Unverified: vendor and configuration dependent, measure on the target equipment].

#### Industrial Application Requirements

3GPP service requirements for factories (TS 22.104 and TS 22.261) describe application classes. The figures below are representative orders of magnitude [Unverified: confirm exact values in the specification release in use].

| Application | Cycle / period | End-to-end latency | Communication service availability | Typical packet size |
| --- | --- | --- | --- | --- |
| Closed-loop motion control (printing, packaging) | 0.5 to 2 ms | Below the cycle time | 99.9999 to 99.999999 percent | 20 to 50 bytes |
| Mobile robot control (AMR/AGV coordination) | 10 to 50 ms | 10 to 50 ms | 99.99 to 99.9999 percent | 40 to 250 bytes |
| Remote control of machines | 10 to 100 ms | 10 to 100 ms | 99.99 to 99.9999 percent | 100 to 1000 bytes |
| Process monitoring | 100 ms to seconds | up to about 100 ms | 99.9 to 99.99 percent | up to a few hundred bytes |
| Condition monitoring video | Streaming | Up to a few hundred ms | 99.9 percent | High-rate, large frames |

Hard motion control at sub-millisecond cycles remains the most demanding case. Most mobile-robot traffic sits in a relaxed band, for which a well-configured private 5G network with a low-latency QoS flow is often enough.

#### Metric Definitions

**Reliability** is the probability that a message is delivered *within its deadline* $D$, so a late packet counts as a lost one:

$$\mathcal{R} = P(L \le D)$$

**Communication service availability** is the fraction of time the service meets its performance targets:

$$A = \frac{T_{\text{up}}}{T_{\text{up}} + T_{\text{down}}}$$

Allowed annual downtime for common targets (365-day year):

| Availability | Allowed downtime per year |
| --- | --- |
| 99.99 percent | about 52.6 minutes |
| 99.999 percent | about 5.3 minutes |
| 99.9999 percent | about 31.5 seconds |

**Survival time.** If the application cycle is $T_c$ and the survival time is $T_s$, the application tolerates this many consecutive lost messages:

$$n_s = \left\lfloor \frac{T_s}{T_c} \right\rfloor$$

Reliability can then be specified against *burst* loss instead of single-message loss. Under an independence assumption, the probability that $n_s + 1$ consecutive messages are all lost is approximately $p^{\,n_s+1}$.

**Example**

Cycle $T_c = 2$ ms, survival time $T_s = 10$ ms, so $n_s = 5$. Per-message loss probability $p = 10^{-2}$. The chance of a survival-time violation starting at a given message is about $p^{6} = 10^{-12}$. At 500 messages per second there are $3600/0.002 = 1.8\times10^{6}$ messages per hour, giving roughly $1.8\times10^{-6}$ violations per hour under independence.

Real wireless losses are **correlated** (a fade, an interference burst, or a handover hits consecutive messages), so this figure is a lower bound on risk. Measuring the *longest run of consecutive misses* is more informative than the average loss rate.

**Key Points**

- Always state a requirement as *deadline, reliability, packet size, period, survival time, and availability*. "Low latency" alone is untestable.
- Latency is a distribution. Reliability targets such as $10^{-5}$ are statements about the **far tail**.

### Radio Layer Enablers for URLLC

#### Numerology and TDD Refresher

5G NR (New Radio) scales its subcarrier spacing as $\Delta f = 15\cdot 2^{\mu}$ kHz, giving a slot duration of $T_{\text{slot}} = 2^{-\mu}$ ms (14 OFDM symbols per slot). At $\mu=1$ (30 kHz, the common mid-band choice) a slot is 0.5 ms, and at $\mu=2$ (60 kHz) it is 0.25 ms.

Mid-band private networks usually use TDD (Time Division Duplex), where one carrier alternates between downlink and uplink slots. A repeating pattern such as DDDSU (three downlink slots, one special slot, one uplink slot) offers an uplink opportunity only once per pattern period.

#### Feature Summary

| Feature | Mechanism | Benefit | Cost |
| --- | --- | --- | --- |
| **Higher subcarrier spacing** ($\mu=2$) | Shorter slots and symbols | Smaller alignment and transmission delay | Shorter cyclic prefix, less delay-spread tolerance, device support varies |
| **Mini-slots** (2, 4, or 7 symbols) | Transmission may start at any symbol, not only at a slot boundary | Removes wait for the slot edge | More control-channel monitoring |
| **Configured grant (Type 1 / Type 2)** | Periodic pre-reserved uplink resources, no scheduling request round trip | Removes request-and-grant latency for periodic uplink traffic | Reserved resources are wasted when idle |
| **DL pre-emption / UL cancellation** | Urgent traffic overwrites already-scheduled lower-priority transmissions, with an indication to the affected device | Protects URLLC from queuing behind large eMBB transfers | Reduces eMBB throughput and efficiency |
| **Low-BLER link adaptation** | Target a block error rate near $10^{-5}$ (low-spectral-efficiency CQI and MCS tables) instead of the usual $10^{-1}$ | Fewer retransmissions, tighter tails | Lower spectral efficiency, so more resources per bit |
| **Repetitions** | The same transport block is sent $K$ times (slot-based, or mini-slot Type B in Release 16) | Improves reliability without waiting for feedback | Resource use multiplied by $K$ |
| **Fast HARQ** | UE processing capability 2, shorter HARQ-ACK timing, sub-slot feedback, multiple HARQ-ACKs per slot | Shortens the retransmission loop | Needs UE support, more uplink control overhead |
| **Spatial and cell diversity** | Multiple receive antennas, multi-TRP transmission, PDCP duplication over two carriers or cells | Decorrelates fading and blockage | Resources, additional radios, tighter planning |
| **Robust control channel** | Compact DCI formats, higher aggregation levels for the PDCCH | Control-channel errors also need to meet the target | Lower control capacity |

Release 16 contributed most URLLC and industrial IoT enhancements (PUSCH mini-slot repetitions, multiple configured grants, uplink cancellation, intra-UE prioritization, TSN support). Later releases extended them. Product support lags the specification, so verify each feature per vendor and device [Unverified].

#### Uplink Latency Budget

For the radio interface, the first-attempt uplink latency decomposes as:

$$L_{\text{air}} \approx T_{\text{align}} + T_{\text{tx}} + T_{\text{proc}} + n_{\text{retx}}\cdot T_{\text{HARQ}}$$

Here $T_{\text{align}}$ is the wait for the next uplink opportunity, $T_{\text{tx}}$ is the transmission duration, $T_{\text{proc}}$ is gNB receive processing, and $T_{\text{HARQ}}$ is the retransmission round trip. In TDD, **$T_{\text{align}}$ is bounded by the interval between uplink occasions**, so the TDD pattern often dominates the latency:

| Pattern (illustrative, $\mu=1$) | Interval between UL occasions | Worst-case alignment wait |
| --- | --- | --- |
| DDDSU | 2.5 ms | about 2.5 ms |
| DDSU (shorter period) | 2 ms | about 2 ms |
| Alternating D and U slots | 1 ms | about 1 ms |
| FDD (uplink every slot) | 0.5 ms | about 0.5 ms |

**Example**

Mini-slot of 4 symbols at 30 kHz: $T_{\text{tx}} \approx 4 \times 35.7\ \mu s \approx 0.14$ ms. With an uplink occasion every 1 ms, $T_{\text{align,max}} \approx 1$ ms. Assuming $T_{\text{proc}} \approx 0.25$ ms:

$$L_{\text{air,first}} \approx 1 + 0.14 + 0.25 \approx 1.4\ \text{ms}$$

A retransmission adds another $T_{\text{HARQ}}$ (about 1 ms or more in TDD, since the feedback and the new grant must wait for downlink and uplink slots). Sub-millisecond one-way uplink latency therefore implies *a single attempt* with very low error probability, which is why robust MCS and repetition are used. Shorter patterns lower the worst-case wait but increase guard-period overhead.

**Key Points**

- Private TDD networks in mid-band spectrum face a structural trade-off: the uplink-heavy robot traffic wants frequent uplink slots, while a short pattern period costs overhead and reduces downlink capacity.
- Frame structure, grant configuration, and device capability must be chosen together. Isolated feature enabling rarely reaches the target.

#### Reliability Mathematics

**Retransmissions within a deadline.** If the first transmission completes after $L_1$ and each retransmission cycle takes $T_{\text{HARQ}}$, the number of attempts that fit before the deadline $D$ is:

$$N_{\max} = 1 + \left\lfloor \frac{D - L_1}{T_{\text{HARQ}}} \right\rfloor$$

If each attempt fails independently with probability $p$, the residual error is $p^{N_{\max}}$. HARQ soft combining makes later attempts more likely to succeed, so independence is conservative for combining but optimistic for correlated fades.

**Why diversity matters: Rayleigh fading outage.** For a single-branch Rayleigh channel with mean SNR $\bar\gamma$, the outage probability at threshold $\gamma_{th}$ is $1-e^{-x}\approx x$ with $x=\gamma_{th}/\bar\gamma$. For $L$ independent diversity branches with maximal-ratio combining:

$$P_{\text{out}} \approx \frac{1}{L!}\left(\frac{\gamma_{th}}{\bar\gamma}\right)^{L}$$

**Example**

Target outage $10^{-5}$ per transmission:

| Branches $L$ | Required SNR margin $\bar\gamma/\gamma_{th}$ |
| --- | --- |
| 1 | about 50 dB |
| 2 | about 23.5 dB |
| 4 | about 9.1 dB |

A single link needs an impractical fade margin, while four independent branches need a modest one. This is the physical reason URLLC relies on antenna diversity, multi-TRP transmission, and duplication across carriers. The formula assumes independent Rayleigh fading. Industrial multipath is richer in some places and more correlated in others, so field measurement is required [Inference].

#### Capacity Cost of Reliability

URLLC capacity is small. Robust modulation lowers the bits per resource element, TDD limits the uplink slot share, and repetition multiplies resource use. The planner below sizes the resource blocks needed.

**Example**

```python
import math

def max_transmissions(deadline_ms, first_ms, harq_rtt_ms):
    if deadline_ms < first_ms:
        return 0
    return 1 + math.floor((deadline_ms - first_ms) / harq_rtt_ms)

def residual_error(p_first, n_tx):
    return p_first ** n_tx            # independent attempts, no combining gain

def prbs_needed(rate_bps, bits_per_re, overhead, ul_fraction, mu, repetitions=1):
    per_prb_slot = 12 * 14 * bits_per_re * (1 - overhead)   # bits per PRB per slot
    slots_per_s = 1000 * 2 ** mu * ul_fraction               # uplink slots per second
    per_prb_bps = per_prb_slot * slots_per_s / repetitions
    return math.ceil(rate_bps / per_prb_bps)

n = max_transmissions(deadline_ms=4.0, first_ms=1.5, harq_rtt_ms=1.0)
print(f"n_tx={n} residual={residual_error(1e-2, n):.1e}")
for k in (1, 2):
    print(f"PRBs for 1 Mbps, K={k}: {prbs_needed(1e6, 0.6, 0.14, 0.3, 1, k)}")
```

**Output**

```text
n_tx=3 residual=1.0e-06
PRBs for 1 Mbps, K=1: 20
PRBs for 1 Mbps, K=2: 39
```

The assumptions are QPSK at a code rate near 0.3 (about 0.6 bits per resource element), 14 percent overhead, 30 percent of slots available for uplink, and 30 kHz spacing. One PRB then carries about 52 kbps, so one 273-PRB, 100 MHz carrier supports roughly $273\times52{,}012/400{,}000 \approx 35$ devices each sending 100 bytes every 2 ms (400 kbps). Small, frequent, reliable packets consume far more resources than their bit rate suggests, because control overhead and robust coding dominate [Inference: first-order estimate, real schedulers differ].

### Core, Transport, and QoS for URLLC

#### Delay-Critical QoS Flows

5G QoS is organized as **QoS Flows** inside a **PDU session**. Each flow carries a 5QI. The delay-critical GBR (guaranteed bit rate) class is intended for URLLC. The values below follow 3GPP TS 23.501 defaults [Unverified: confirm against the specification release in use].

| 5QI | Resource type | PDB | PER | MDBV | Intended use |
| --- | --- | --- | --- | --- | --- |
| 80 | Non-GBR | 10 ms | $10^{-6}$ | n/a | Low-latency eMBB, augmented reality |
| 81 | Delay-critical GBR | 5 ms | $10^{-5}$ | 160 B | Remote control |
| 82 | Delay-critical GBR | 10 ms | $10^{-4}$ | 255 B | Discrete automation |
| 83 | Delay-critical GBR | 10 ms | $10^{-4}$ | 1354 B | Discrete automation |
| 84 | Delay-critical GBR | 30 ms | $10^{-5}$ | 1354 B | Intelligent transport systems |
| 85 | Delay-critical GBR | 5 ms | $10^{-5}$ | 255 B | Electricity distribution |

The PDB is measured between the UE and the UPF's N6 interface. The radio-side budget is the PDB minus the core-network portion, so a **UPF on site** leaves almost the whole budget for the air interface. Tighter targets than the standardized 5QIs can use operator-defined (non-standardized) 5QIs.

#### On-Site User Plane and Edge

The path from device to application includes the radio, the RAN-to-core transport, the UPF, and the edge server:

$$L_{\text{e2e}} = L_{\text{device}} + L_{\text{air}} + L_{\text{RAN}} + L_{\text{transport}} + L_{\text{UPF}} + L_{\text{app}}$$

Placing the UPF and the control applications at the plant (Multi-access Edge Computing) removes tens of milliseconds of WAN transport that no radio optimization can recover.

#### Redundancy

- **PDCP duplication** (RAN level): the same packet over two carriers or cells.
- **Redundant PDU sessions** (core level): two PDU sessions on separate user-plane paths (and ideally separate UPFs and N3 tunnels) with the application or a gateway merging duplicates.
- **Dual radio paths** (system level): independent cellular and Wi-Fi or wired paths with sequence-number deduplication.

If paths fail independently with probability $q$ each, $k$ paths give $q^{k}$. Shared interference, shared core functions, and common power sources create correlation, so the independent estimate is an optimistic bound.

#### Time-Sensitive Networking Integration

Time-Sensitive Networking is the IEEE 802.1 family for deterministic Ethernet: 802.1AS (gPTP time synchronization), 802.1Qbv (scheduled traffic gates), and 802.1CB (frame replication and elimination). Release 16 specifies the 5G System as a **logical TSN bridge**:

- **NW-TT and DS-TT:** network-side and device-side TSN translators at the two edges of the 5G System.
- **TSN Application Function:** interworks with the TSN's centralized network configuration, reporting bridge delays and receiving stream requirements.
- **TSC assistance information:** traffic period and burst arrival time passed to the RAN so that it can pre-schedule resources.
- **Time distribution:** the 5G clock is made available to devices and translated into gPTP.

Commercial support is still partial, so validate each capability against product documentation and testing [Unverified].

### Network Slicing Fundamentals

#### Concept

A slice combines *what the traffic needs* (a service profile) with *what the network allocates* (resources, functions, policy). Several slices share one physical infrastructure, and each behaves as an independent network from the tenant's perspective.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" role="img" aria-labelledby="sl1">
<title id="sl1">Slice Resource Partitioning and Data Paths (svg_diagram)</title>
<rect x="1" y="1" width="898" height="348" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Slice Resource Partitioning and Data Paths (svg_diagram)</text>
<text x="30" y="50" font-family="sans-serif" font-size="12" fill="#111111">Radio resources on one TDD carrier (illustrative shares of 273 PRBs)</text>
<rect x="30" y="60" width="168" height="50" fill="#c6e3c6" stroke="#2f855a" />
<text x="114" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">URLLC</text>
<text x="114" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dedicated 20%</text>
<rect x="198" y="60" width="42" height="50" fill="#f7d9a8" stroke="#c05621" />
<text x="219" y="90" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">mMTC</text>
<rect x="240" y="60" width="336" height="50" fill="#c9dcf3" stroke="#2b6cb0" />
<text x="408" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">eMBB</text>
<text x="408" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">guaranteed minimum 40%</text>
<rect x="576" y="60" width="294" height="50" fill="#fff5c2" stroke="#b7791f" />
<text x="723" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Shared pool 35%</text>
<text x="723" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">priority allocation, URLLC may pre-empt</text>
<text x="30" y="128" font-family="sans-serif" font-size="11" fill="#444444">Dedicated shares are never lent out. The shared pool is allocated by priority.</text>
<rect x="30" y="145" width="200" height="40" rx="6" fill="#c6e3c6" stroke="#2f855a" />
<text x="130" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">URLLC slice (SST 2)</text>
<rect x="330" y="145" width="200" height="40" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="430" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">On-site UPF</text>
<rect x="630" y="145" width="200" height="40" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="730" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Edge control applications</text>
<line x1="230" y1="165" x2="330" y2="165" stroke="#333333" stroke-width="2" />
<line x1="530" y1="165" x2="630" y2="165" stroke="#333333" stroke-width="2" />
<rect x="30" y="205" width="200" height="40" rx="6" fill="#c9dcf3" stroke="#2b6cb0" />
<text x="130" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">eMBB slice (SST 1)</text>
<rect x="330" y="205" width="200" height="40" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="430" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plant UPF</text>
<rect x="630" y="205" width="200" height="40" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="730" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Video and analytics</text>
<line x1="230" y1="225" x2="330" y2="225" stroke="#333333" stroke-width="2" />
<line x1="530" y1="225" x2="630" y2="225" stroke="#333333" stroke-width="2" />
<rect x="30" y="265" width="200" height="40" rx="6" fill="#f7d9a8" stroke="#c05621" />
<text x="130" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">mMTC slice (SST 3)</text>
<rect x="330" y="265" width="200" height="40" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="430" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plant UPF</text>
<rect x="630" y="265" width="200" height="40" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="730" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">IoT platform</text>
<line x1="230" y1="285" x2="330" y2="285" stroke="#333333" stroke-width="2" />
<line x1="530" y1="285" x2="630" y2="285" stroke="#333333" stroke-width="2" />
<text x="450" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">One radio network, three logical networks with separate resource shares, user-plane paths, and policies.</text>
</svg>

#### Slice Identification and Selection

An S-NSSAI has two fields: the **SST** (service type) and an optional **SD** that distinguishes slices of the same type, for example one per tenant or per production line. Standardized SST values include 1 (eMBB), 2 (URLLC), 3 (massive IoT), and 4 (V2X). Later releases add further values, for example high-performance machine-type communication [Unverified: check the current table in TS 23.501].

| NSSAI type | Meaning |
| --- | --- |
| **Subscribed S-NSSAIs** | Slices the subscription (held in the subscriber database) entitles the device to |
| **Configured NSSAI** | Slices provisioned to the device for a network |
| **Requested NSSAI** | Slices the device asks for during registration |
| **Allowed NSSAI** | Slices the network confirms for use in the current registration area |

A device can be registered to a limited number of slices at once (up to eight in the Allowed NSSAI), and each PDU session belongs to exactly one S-NSSAI.

```mermaid
sequenceDiagram
    participant U as Robot UE
    participant G as gNB
    participant A as AMF
    participant N as NSSF
    participant S as SMF
    participant P as PCF
    participant F as UPF
    U->>G: RRC setup with Requested NSSAI
    G->>A: Initial UE Message (Requested NSSAI, N2)
    A->>A: Check subscribed S-NSSAIs from subscriber data
    A->>N: Slice selection request (if this AMF cannot serve all slices)
    N-->>A: Allowed NSSAI and target AMF set
    A-->>U: Registration Accept with Allowed NSSAI
    U->>A: PDU Session Establishment Request (S-NSSAI, DNN)
    A->>S: Create session context (SMF selected for this slice)
    S->>P: Policy request (QoS rules, 5QI, GBR)
    P-->>S: Policy decision
    S->>F: N4 session establishment (packet detection and QoS enforcement rules)
    S-->>A: Session response
    A->>G: PDU Session Resource Setup (QoS flows)
    G-->>U: RRC Reconfiguration (data radio bearers mapped to QoS flows)
```

#### Mapping Applications to Slices (URSP)

The **UE Route Selection Policy** is delivered by the policy function to the device. Each rule has:

- A **traffic descriptor**: application identifier, destination IP or FQDN, DNN, connection capabilities.
- One or more **route selection descriptors**, ordered by precedence: S-NSSAI, DNN, session type, session and service continuity mode.

The device evaluates a new traffic flow against these rules and sends it over a matching PDU session, establishing one if none exists. A robot controller on a UE with URSP support can therefore send control commands through the URLLC slice and camera streams through the eMBB slice with no application changes. Many industrial modules and gateways do not yet expose URSP, in which case traffic is steered by routing across multiple PDU sessions (see the configuration examples below) [Unverified: device and modem support varies].

#### Dimensions of Isolation

| Layer | Mechanism | Strength |
| --- | --- | --- |
| **RAN scheduler** | Per-slice resource ratios (minimum, maximum, dedicated PRB shares), per-slice priority, admission control | Resource isolation. The most variable across vendors |
| **Radio hardware** | Separate carriers, cells, or radios per slice | Strongest isolation, highest cost |
| **Core functions** | Dedicated SMF and UPF instances per slice, separate subscriber and policy configuration | Functional and fault isolation |
| **Transport** | VLANs or VRFs, segment routing, hard-isolated bandwidth where required | Prevents backhaul congestion crossing slices |
| **Management** | Separate role-based access and lifecycle per slice | Operational isolation |
| **Security** | Per-slice authentication (network slice-specific authentication and authorization via EAP), firewalling at the slice's N6 edge | Limits cross-slice access |

Three isolation levels are common vocabulary: **logical** (policy only), **resource** (guaranteed shares), and **physical** (dedicated infrastructure). A slice sharing a RAN scheduler with an overloaded eMBB slice has *no* real latency guarantee unless the scheduler enforces priorities and reservations. Always verify how the vendor implements RAN slicing before depending on it [Unverified].

**Key Points**

- Slicing divides a shared resource pool, so total capacity does not grow. Guaranteed shares reduce statistical multiplexing gain.
- Dedicated shares protect the URLLC slice but waste capacity when idle. A mixed scheme (small dedicated share plus priority and pre-emption in a shared pool) is a common compromise.

### Slice Design for Robotics and Automation

#### Example Slice Templates

| Slice | SST (SD illustrative) | QoS | User plane | Radio treatment | Typical traffic |
| --- | --- | --- | --- | --- | --- |
| **Control** | 2 (SD 000001) | Delay-critical GBR (5QI 81/82), small PDB | On-site UPF, edge application | Dedicated PRB share, configured grants, low-BLER MCS, high priority | Motion and fleet commands, state feedback |
| **Perception** | 1 (SD 000002) | Non-GBR or GBR with moderate delay | On-site UPF | Guaranteed minimum plus shared pool | Camera and lidar upload, map exchange |
| **Telemetry and maintenance** | 3 (SD 000003) | Non-GBR, relaxed delay | UPF with cloud uplink | Low priority, scheduled windows | Diagnostics, software updates, logs |

Note the separation of *control* from *perception*: video traffic is large and bursty, and it is the most likely cause of queuing delay for small control packets sharing a resource pool.

#### Vendor-Neutral Slice Template

Below is an illustrative, tool-agnostic description of the information a slice order should capture. The attributes loosely follow the GSMA Generic Network Slice Template concept, and the format is not a real API.

```yaml
slice:
  name: amr-control
  s_nssai: { sst: 2, sd: "000001" }
  service_profile:
    qos: { five_qi: 82, packet_delay_budget_ms: 10, packet_error_rate: 1e-4, max_burst_bytes: 255 }
    reliability_target: 0.99999
    availability_target: 0.99999
    survival_time_ms: 10
    ue_density_per_cell: 30
    uplink_rate_per_ue_kbps: 400
  placement:
    upf: on_site
    edge_application: plant_edge_cluster
    redundancy: dual_pdu_session
  radio:
    prb_policy: { dedicated_pct: 20, max_pct: 40 }
    preemption: allowed
  isolation: resource          # logical | resource | physical
  security: { slice_authentication: eap_tls, n6_firewall: required }
  assurance:
    kpis: [delay_p99_ms, packet_loss_ratio, consecutive_loss_max, availability]
    alarm_on: { delay_p99_ms: ">8", availability: "<0.99999" }
```

#### Sizing Procedure

1. Quantify each slice's flows: packet size, period, deadline, reliability, survival time, device count, and mobility pattern.
2. Compute per-flow uplink and downlink rates, then required resource blocks using the robust MCS, repetition factor, and TDD slot share of the planned configuration (see the planner above).
3. Add headroom for retransmissions, control overhead, and peak simultaneous activity. Keep utilization of the dedicated share well below saturation, since queuing delay rises sharply near saturation. In a simple M/M/1 approximation (bursty traffic is worse), mean time in system $W = 1/(\mu-\lambda)$ diverges as the arrival rate $\lambda$ approaches the service rate $\mu$.
4. Choose dedicated versus shared resource shares per slice and define pre-emption rules.
5. Validate the plan by testing with representative devices and loads.

### Slice Management and Assurance

#### Management Model

3GPP defines a slice management hierarchy (TS 28.531 and TS 28.541):

| Function | Role |
| --- | --- |
| **Communication Service Management Function (CSMF)** | Translates the business need (service requirements) into slice requirements |
| **Network Slice Management Function (NSMF)** | Manages the slice instance end to end |
| **Network Slice Subnet Management Function (NSSMF)** | Manages the slice's parts per domain (RAN, core, transport) |

The GSMA Generic Slice Template (GST, GSMA NG.116) defines a common attribute set (latency, availability, isolation, throughput, device density, and so on), which is instantiated as a Network Slice Type (NEST) for a specific offering. Using such templates reduces ambiguity between the enterprise and the network provider.

#### Closed-Loop Assurance

Provisioning a slice is not enough. The service level has to be monitored and enforced continuously.

```mermaid
flowchart TD
    A["Service requirements and SLA (GST attributes)"] --> B["Slice template and instantiation"]
    B --> C["Monitoring: RAN counters, UPF statistics, active probes, device reports"]
    C --> D["Analytics: slice KPIs, load and anomaly detection (for example NWDAF)"]
    D --> E{"SLA at risk?"}
    E -- No --> C
    E -- Yes --> F["Decide action: adjust PRB ratios, scale or move UPF, change priority, admit or reject flows"]
    F --> G["Apply change through slice management"]
    G --> C
```

**Key slice KPIs:** packet delay percentiles (p99, p99.9, p99.999) per slice, packet loss and the *longest consecutive-loss run*, slice availability, resource share utilization (dedicated and shared), admission rejections, handover interruption, and UPF CPU and queue statistics.

Active probing from a representative device is essential. Network-side counters alone cannot show the application-level latency that the robot experiences.

### Configuration Examples

The following snippets show the shape of the configuration in open-source and lab tools. Key names and syntax change across versions and products, so treat them as illustrative [Unverified: consult the documentation of the exact version].

**Example (core slice support, Open5GS-style AMF configuration)**

```yaml
amf:
  plmn_support:
    - plmn_id: { mcc: 999, mnc: 70 }     # test PLMN, not valid for production
      s_nssai:
        - sst: 1
        - sst: 2
          sd: 000001
```

**Example (test UE with two slices, UERANSIM-style)**

```yaml
configured-nssai:
  - sst: 1
  - sst: 2
    sd: 0x000001
default-nssai:
  - sst: 1
sessions:
  - type: 'IPv4'
    apn: 'internet'
    slice: { sst: 1 }
  - type: 'IPv4'
    apn: 'control'
    slice: { sst: 2, sd: 0x000001 }
```

**Example (steering traffic across PDU sessions on a Linux gateway)**

Where the modem exposes each PDU session as a separate network interface, policy routing steers control traffic to the URLLC session:

```bash
# Interface names and the way sessions are exposed depend on the modem and driver
ip addr show wwan0      # PDU session on the URLLC slice
ip addr show wwan1      # PDU session on the eMBB slice

# Control subnet at the edge via the URLLC interface, everything else via eMBB
ip route add 10.100.0.0/24 dev wwan0
ip route add default dev wwan1 metric 200

# Keep MTU consistent (cellular MTU is often below 1500)
ip link set dev wwan0 mtu 1400
```

For middleware that discovers peers with multicast (for example DDS, the Data Distribution Service used by ROS 2), cellular links generally do not carry multicast between devices. Use unicast discovery through a discovery server or static peers placed on the edge host behind the URLLC UPF, so that discovery traffic also uses the low-latency path.

### Validation and Measurement

#### How Many Samples Are Needed

To observe at least $k$ samples beyond the $p$-quantile of a latency distribution:

$$n \ge \frac{k}{1-p}$$

For $p=0.99999$ and $k=100$, $n \ge 10^{7}$ samples. At 500 messages per second that is 20,000 s, about 5.6 hours.

To claim a failure probability below $\epsilon$ at 95 percent confidence after observing **zero** failures, the "rule of three" gives:

$$n \gtrsim \frac{\ln(1/0.05)}{\epsilon} \approx \frac{3}{\epsilon}$$

For $\epsilon = 10^{-6}$ that is about $3\times10^{6}$ error-free messages (about 1.7 hours at 500 Hz). Short tests cannot support five-nines claims.

#### Measurement Method

1. Synchronize the sender and receiver clocks (PTP, or measure round-trip time if one-way timestamps are unavailable and the path is symmetric [Inference]).
2. Send timestamped packets at the application's real period and size on the slice's PDU session, in an **open-loop** schedule (a fixed schedule independent of replies).
3. Log every sequence number so that loss, lateness, and burst structure are all visible.
4. Test under the full load of the other slices, with mobility across cell boundaries, and during fault injection (backhaul loss, core restart, GNSS holdover).

**Example (deadline-miss and burst analysis)**

```python
# analyze.py: input CSV columns seq,t_send_ns,t_recv_ns (t_recv_ns empty if never received)
import csv
import sys

import numpy as np

DEADLINE_US = 4000.0

def load(path):
    seqs, lat = [], {}
    with open(path) as f:
        for row in csv.DictReader(f):
            s = int(row["seq"])
            seqs.append(s)
            if row["t_recv_ns"]:
                lat[s] = (int(row["t_recv_ns"]) - int(row["t_send_ns"])) / 1e3
    return sorted(seqs), lat

seqs, lat = load(sys.argv[1])
missed = [(s not in lat) or (lat[s] > DEADLINE_US) for s in seqs]

longest = run = 0
for m in missed:
    run = run + 1 if m else 0
    longest = max(longest, run)

arr = np.array([lat[s] for s in seqs if s in lat])
p50, p99, p999, p9999 = np.percentile(arr, [50, 99, 99.9, 99.99])
print(f"messages={len(seqs)} received={len(arr)} lost={len(seqs)-len(arr)}")
print(f"deadline_miss_ratio={sum(missed)/len(seqs):.2e} longest_miss_run={longest}")
print(f"latency us p50={p50:.0f} p99={p99:.0f} p99.9={p999:.0f} p99.99={p9999:.0f} max={arr.max():.0f}")
```

**Output**

The format below shows the shape of the result. The values are placeholders, not measurements:

```text
messages=XXXXXXXX received=XXXXXXXX lost=XXX
deadline_miss_ratio=X.XXe-XX longest_miss_run=X
latency us p50=XXXX p99=XXXX p99.9=XXXX p99.99=XXXX max=XXXXX
```

Compare `longest_miss_run` with the application's survival-time allowance $n_s$. A network with an excellent mean and a long miss run still violates the requirement.

### Application Resilience and Safety Boundary

- **Local autonomy:** navigation, obstacle avoidance, and safe-stop behavior run on the robot. The network supplies goals and supervision.
- **Watchdogs:** the command watchdog timeout should exceed the measured tail of interruptions:

$$T_{\text{watchdog}} \ge T_{\text{interrupt},\,p99.99} + T_{\text{margin}}$$

- **Stale-data protection:** use message lifespans and shallow queues so that a command delayed by a congestion event is dropped instead of replayed.
- **Degradation policy:** define behavior when the slice is unavailable or the SLA is violated (reduce speed, hold position, fall back to a secondary link).
- **Safety:** wireless safety functions (an emergency stop, for instance) require a certified safety protocol with a black-channel principle, where the protocol detects corruption, delay, and loss end to end irrespective of the underlying transport. A URLLC slice improves availability but does not replace safety certification.

### Common Pitfalls

- **Assuming 5G equals URLLC:** URLLC performance requires standalone operation, a suitable TDD or FDD configuration, configured grants, robust link adaptation, capable devices, and on-site user-plane placement.
- **Ignoring the uplink and TDD pattern:** the pattern sets the worst-case alignment wait and the uplink capacity.
- **Evaluating only the mean latency:** the far tail, and the longest run of consecutive misses, are what break control loops.
- **Believing in slice isolation without testing it:** run the URLLC test while the eMBB slice is saturated, and confirm that the scheduler enforces the shares.
- **Over-reserving dedicated resources:** idle reservations strand capacity. Use priority and pre-emption in a shared pool where the guarantee allows.
- **Counting on peak datasheet values:** published latency figures are best-case laboratory numbers.
- **Device mismatch:** modules and gateways may lack the required bands, standalone mode, URLLC features, multiple PDU sessions, or URSP support.
- **Single points of failure:** a single UPF, core instance, or backhaul link can bring down every slice. Plan redundancy for the user plane and for GNSS or PTP timing.
- **Neglecting the end-to-end path:** edge compute, firewall, and application scheduling delays often outweigh the radio latency.
- **Treating independence as given:** redundancy and reliability estimates based on independent failures are optimistic when paths share interference, power, or core functions.
- **Safety function on a general-purpose slice:** certified safety communication remains separate.

**Conclusion**

URLLC and network slicing together let a private 5G network carry deterministic-style control traffic alongside bulk data. URLLC is achieved by combining radio features (short slots, configured grants, low-BLER link adaptation, repetition, diversity), an on-site user plane, and delay-critical QoS flows. Slicing then keeps those guarantees by partitioning radio, core, and transport resources and by mapping applications to the right slice through policy. The result depends on quantified requirements (deadline, reliability, survival time, availability), a capacity plan that accounts for the high resource cost of reliability, verified scheduler isolation, closed-loop monitoring of tail latency, and long, statistically sound measurement. The robot's software must still tolerate link degradation, and safety functions must stay on certified channels.

**Next Steps**

- Translate each robot data flow into a requirement record (period, packet size, deadline, reliability, survival time) and map it to a slice template.
- Choose the TDD pattern and grant configuration against the uplink-latency and capacity budget, and verify device support for the required features.
- Build a lab slice with an on-site UPF, then run multi-hour open-loop tests with a saturated eMBB slice and measure the tail, the longest miss run, and handover behavior.
- Define slice assurance: KPIs, alarm thresholds, escalation, and the degradation behavior of the robot fleet.

**Related Topics**

- RAN scheduling, pre-emption, and per-slice resource ratios
- 5G logical TSN bridge, gPTP time distribution, and stream configuration
- Multi-access Edge Computing placement and UPF selection
- Network slice-specific authentication and per-slice security zoning
- NWDAF analytics and closed-loop slice automation
- GSMA Generic Network Slice Template and slice SLA design
- Redundant PDU sessions and application-level duplicate elimination
- Wireless safety communication and black-channel protocols
- Time synchronization (GNSS holdover, PTP) for TDD networks
- Statistical testing of rare events and tail latency