## Control over 5G and Wireless Networks


### Overview

A **Wireless Networked Control System (WNCS)** is a feedback control system in which at least one link of the loop (sensor-to-controller, controller-to-actuator, or controller-to-controller) is carried by a radio channel. Unlike a wired industrial Ethernet or fieldbus link, a radio link is **stochastic**: its delay, error rate, and availability vary with propagation conditions, interference, mobility, and traffic load.

**5G** (fifth-generation mobile technology, standardized by 3GPP as New Radio, NR, plus the 5G Core, 5GC) is the first cellular generation with explicit design targets for industrial control through its **Ultra-Reliable Low-Latency Communication (URLLC)** service category, its integration with **Time-Sensitive Networking (TSN, a set of IEEE 802.1 standards providing deterministic Ethernet)**, and its **Non-Public Network (NPN)** deployment models for factories. Other wireless technologies relevant to control include Wi-Fi 6/6E/7, IEEE 802.15.4-based industrial mesh networks (WirelessHART, ISA100.11a, 6TiSCH), Bluetooth Low Energy, and IO-Link Wireless.

**Key Points**

- Wireless links convert the control problem into one of **control under random delay, jitter, and packet loss**; stability and performance depend on the **statistics** of loss (especially burstiness), not only on the average loss rate.
- 5G provides a **QoS-managed, licensed-spectrum, scheduled** radio with mechanisms (configured grants, packet duplication, mini-slots, TSN integration) to support cycle times from roughly 1–2 ms upward. Fast servo loops (sub-millisecond) remain wired or local.
- Practical architectures keep **fast loops local** and use wireless for supervisory control, mobile assets, coordinated motion, and tolerant loops, with **explicit survival-time handling** and local fallback.
- Functional safety over wireless relies on the **black channel principle**: the safety protocol assumes the network is untrusted and detects every error through sequence numbers, CRCs, and watchdogs.
- Claims about reliability (for example $10^{-5}$ packet error rate) must be **statistically validated** with enough samples and under realistic radio conditions.

---

### Motivation and Challenges

#### Why Control over Wireless

- **Mobility:** automated guided vehicles (AGVs), autonomous mobile robots (AMRs), cranes, drones, and tool carriers cannot be tethered.
- **Rotating and moving machinery:** slip rings and cable carriers wear out; wireless eliminates them.
- **Reconfigurable production:** plug-and-produce cells and lot-size-one manufacturing require frequent re-layout; cabling is a major cost and delay.
- **Retrofit and harsh environments:** adding sensing and actuation to brownfield plants without trenching or conduit.
- **Dense sensing:** large numbers of low-cost sensors for condition monitoring and process optimization.

#### Core Challenges

- Time-varying **path loss, shadowing, and small-scale fading**, particularly in metal-rich industrial halls with multipath reflections.
- **Interference** from co-located radios (in unlicensed bands), machinery (arc welding, motors), and neighboring cells.
- **Mobility effects:** Doppler, handover interruption, and changing coverage.
- **Random access and scheduling delay:** contention (CSMA/CA in Wi-Fi) or request-grant cycles (cellular).
- **Clock synchronization** across wireless nodes for time-stamped control.
- **Security** of an over-the-air medium that is physically accessible to attackers.

---

### Wireless Channel and Link Behavior

#### Path Loss and Fading

A common large-scale model is the log-distance path loss with shadowing:

$$PL(d) = PL(d_0) + 10 n \log_{10}\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the path loss exponent (roughly 2 in free space, typically larger with obstruction), $d_0$ a reference distance, and $X_\sigma$ a zero-mean Gaussian shadowing term in dB.

For small-scale Rayleigh fading with mean received SNR $\bar{\gamma}$, the instantaneous SNR $\gamma$ is exponentially distributed, and the outage probability for threshold $\gamma_{th}$ is:

$$P_{out} = P(\gamma < \gamma_{th}) = 1 - e^{-\gamma_{th}/\bar{\gamma}} \approx \frac{\gamma_{th}}{\bar{\gamma}} \quad (\bar{\gamma} \gg \gamma_{th})$$

Outage decays only **inversely** with SNR on a single branch. With $L$ independent diversity branches, outage falls approximately as $\bar{\gamma}^{-L}$. This is why high-reliability wireless relies on **diversity**: spatial (multiple antennas, multiple transmission points), frequency (multiple carriers), time (repetition), and link-level (multi-connectivity, packet duplication).

#### Short Packets and Finite Blocklength

Control messages are typically tens to hundreds of bytes. For short blocks of $n$ channel uses, the achievable rate at error probability $\epsilon$ is approximated (normal approximation) by:

$$R^*(n,\epsilon) \approx C - \sqrt{\frac{V}{n}}\, Q^{-1}(\epsilon)$$

where $C$ is the channel capacity, $V$ the channel dispersion, and $Q^{-1}$ the inverse Gaussian Q-function. The consequence is that **ultra-high reliability with short packets costs a significant rate or SNR penalty**, which URLLC link adaptation accommodates by using conservative modulation and coding.

#### From Radio Errors to Packet Delay and Loss

With Hybrid ARQ (HARQ), a failed transmission is retried after a HARQ round-trip time. If each attempt fails independently with probability $p$, then the residual error after $K$ attempts is approximately $p^K$, while the worst-case delay grows with $K$ times the HARQ round-trip time. Real fading is time-correlated, so independent-attempt estimates are **optimistic**; the actual residual error is higher when retransmissions fall inside the same fade.

---

### Wireless Technologies for Control

| Technology | Typical latency / cycle | Reliability characteristics | Spectrum | Mobility | Typical use |
| --- | --- | --- | --- | --- | --- |
| 5G NR (URLLC, private network) | ~1–10 ms end-to-end typical for industrial setups; cycle times from ~1–2 ms upward | Scheduled, QoS-managed; very high reliability targets with redundancy | Licensed or local licensed (e.g., n78, n77, CBRS in the US, local industrial licenses in several countries) | Good, with handover | Mobile robots, coordinated motion, wireless I/O, remote operation |
| Wi-Fi 6/6E/7 | ~ms to tens of ms; tail latency depends on contention | Contention-based; improved by OFDMA, target wake time, and Wi-Fi 7 multi-link operation | Unlicensed 2.4/5/6 GHz | Moderate (roaming) | Mobile HMI, supervisory control, tolerant loops |
| IEEE 802.15.4 TSCH (WirelessHART, ISA100.11a, 6TiSCH) | Update periods typically from hundreds of ms to seconds | Time-slotted channel hopping gives good robustness for slow loops | 2.4 GHz ISM | Low | Process monitoring, slow regulatory loops |
| IO-Link Wireless | Cycle times on the order of milliseconds | Designed for high reliability in a cell | 2.4 GHz ISM | Limited (cell-based) | Sensor/actuator level in factory automation |
| Bluetooth LE | Tens of ms or more | Best-effort with some scheduling | 2.4 GHz ISM | Moderate | Configuration, non-critical sensing |
| LoRaWAN / NB-IoT / LTE-M | Seconds or longer | Low data rate, long range | ISM or licensed | Varies | Slow telemetry; not for closed-loop control |
| NR sidelink (PC5) | Low latency device-to-device | Scheduled or autonomous resource selection | Licensed or ITS band | High | Vehicle and AGV coordination without infrastructure |

The figures above are representative orders of magnitude; the actual performance of a given system depends on equipment, configuration, interference, and load.

---

### The 5G System for Control

#### Architecture Essentials

- **User Equipment (UE):** the device or industrial gateway (CPE) with a 5G modem, with SIM/eSIM credentials.
- **gNB (Radio Access Network):** may be split into a Central Unit (CU), Distributed Unit (DU), and Radio Unit (RU).
- **5G Core (5GC):** a service-based architecture with network functions, including the **AMF** (access and mobility management), **SMF** (session management), **UPF** (user plane function, which forwards user data and can be placed on the plant premises for **local breakout**), **PCF** (policy control), **UDM** (subscriber data), **NEF** (network exposure), and **NRF** (function discovery).
- **Deployment modes:** Non-Standalone (NSA, which relies on an LTE anchor) versus **Standalone (SA)** with a 5G core. URLLC and TSN integration features require SA.

#### Non-Public Networks (NPN)

- **Standalone NPN (SNPN):** a fully isolated network operated by the enterprise (or a service provider on its behalf), with its own identifiers and credentials.
- **Public Network Integrated NPN (PNI-NPN):** a slice or dedicated data network on a public operator's network.
- Trade-offs: SNPN gives maximum control, data locality, and independence from WAN outages; PNI-NPN reduces the operational burden but depends on operator capabilities and agreements.

#### QoS Framework and Slicing

5G organizes traffic into **QoS flows**, identified by a QoS Flow Identifier (QFI) and associated with a **5G QoS Identifier (5QI)** that maps to parameters such as packet delay budget (PDB), packet error rate (PER), and maximum data burst volume (MDBV). Resource types are Guaranteed Bit Rate (GBR), non-GBR, and **delay-critical GBR**, the last of which is intended for control traffic. Packet filters (traffic flow templates) map IP flows (for example by address and port) to QoS flows.

Typical delay-critical GBR entries include 5QI values 82, 83, 85, and 86 for discrete automation, electricity distribution, and similar applications, with packet delay budgets of a few to about ten milliseconds and PERs of $10^{-4}$ to $10^{-5}$. [Unverified: exact 5QI parameter values should be confirmed against the current release of 3GPP TS 23.501.]

**Network slicing** uses a Single Network Slice Selection Assistance Information (S-NSSAI) to separate logical networks (for example a control slice, a video slice, and a best-effort slice) with different resource guarantees and isolation.

#### Release Roadmap Relevant to Control

| 3GPP Release | Approximate period | Relevant content |
| --- | --- | --- |
| Rel-15 | 2018–2019 | First NR specification, SA/NSA, numerology, mini-slots, configured grant basics |
| Rel-16 | 2020 | URLLC enhancements, Industrial IoT, TSN integration (5GS as a logical bridge), NPN, NR-U (unlicensed), enhanced positioning, NR sidelink |
| Rel-17 | 2022 | Reduced Capability (RedCap) devices, further IIoT/URLLC enhancements, enhanced timing resiliency, sidelink enhancements |
| Rel-18 | 2024 | Start of "5G-Advanced": enhanced RedCap, time-sensitive communication enhancements, mobility enhancements, AI/ML in the RAN, integration of IETF DetNet |
| Rel-19 and later | 2025+ | Continued 5G-Advanced; study of 6G in subsequent releases |

[Inference: dates are approximate and feature lists are summarized; consult the 3GPP release descriptions for exact scope.]

#### URLLC Radio Mechanisms

- **Flexible numerology:** subcarrier spacing $\Delta f = 15 \cdot 2^{\mu}$ kHz with slot duration $1/2^{\mu}$ ms (14 OFDM symbols per slot). Higher spacing shortens slots, e.g., 30 kHz gives 0.5 ms slots and 60 kHz gives 0.25 ms slots (subject to frequency range and band support).
- **Mini-slots / non-slot-based scheduling:** transmissions of 2, 4, or 7 OFDM symbols allow transmission without waiting for slot boundaries.
- **Configured grant (grant-free) uplink and semi-persistent scheduling (SPS) downlink:** pre-allocated periodic resources remove the scheduling request and grant exchange, which is the dominant uplink latency component for sporadic or periodic control traffic.
- **Low-BLER MCS and CQI tables:** link adaptation targeting block error rates down to $10^{-5}$.
- **Downlink pre-emption and uplink cancellation:** urgent traffic can pre-empt ongoing lower-priority transmissions.
- **Repetitions and enhanced HARQ:** repeated transmission of the same transport block, and sub-slot HARQ feedback for faster retransmissions.
- **Compact DCI and enhanced PDCCH monitoring:** reducing control-channel overhead and latency.
- **Packet duplication and multi-connectivity:** PDCP-layer duplication over multiple legs (carrier aggregation or dual connectivity), and redundant user-plane paths using dual PDU sessions via separate UPFs, giving path diversity.
- **3GPP target values:** the original IMT-2020/NR requirements cite approximately 1 ms user-plane latency for URLLC and 99.999% reliability for small packets, which are **design targets**; achieved performance varies with configuration, load, and deployment.

#### TSN Integration

In 3GPP Rel-16 and later, the 5G system can behave as a **logical TSN bridge**:

- **Device-side TSN Translator (DS-TT)** at the UE/CPE and **network-side TSN Translator (NW-TT)** at the UPF present Ethernet ports to the wired TSN domain.
- A **TSN Application Function (TSN AF)** interacts with the TSN **Centralized Network Configuration (CNC)** (per the IEEE 802.1Qcc centralized model) to expose bridge capabilities and receive stream configuration.
- The 5G system acts as a **time-aware system** for IEEE 802.1AS (gPTP) time synchronization, with residence time compensation across the bridge. Time distribution over the air interface uses broadcast or dedicated RRC signaling from the gNB, with sub-microsecond to microsecond-level accuracy targets in the standard.
- **Time-sensitive communication assistance information (TSCAI)** informs the RAN of traffic periodicity and burst arrival time so that the scheduler can pre-allocate resources.
- The **Ethernet PDU session type** carries Layer 2 traffic directly, which is useful for PROFINET and other Layer 2 industrial protocols.

#### Positioning, Mobility, and Reduced Capability Devices

- **Positioning:** NR positioning (time-difference and angle-based methods) targets sub-meter to decimeter-level accuracy in industrial scenarios; useful for AGV navigation support.
- **Mobility:** Dual Active Protocol Stack (DAPS) handover and conditional handover aim to reduce handover interruption (targeting near-zero interruption), but control designs must still tolerate residual gaps.
- **RedCap (reduced capability) devices:** lower-complexity 5G devices (narrower bandwidth, fewer antennas) for sensors, wearables, and actuators in the mid-range between eMBB and low-power wide-area IoT.
- **NR sidelink:** direct UE-to-UE communication, usable when infrastructure is unavailable or when minimal latency between peers is needed.

#### Private 5G Reference Architecture

```mermaid
flowchart LR
    subgraph OT["Plant floor"]
        PLC["PLC / virtual PLC"]
        IO["Remote I/O and drives"]
        AGV["AGV / robot with 5G UE"]
        SAF["Safety controller"]
    end
    subgraph CPE["Industrial 5G gateway"]
        DSTT["CPE with DS-TT Ethernet ports"]
    end
    subgraph RAN["5G RAN"]
        RU1["Radio unit A"]
        RU2["Radio unit B"]
        GNB["gNB DU and CU"]
    end
    subgraph CORE["On-premises 5G core"]
        AMF["AMF"]
        SMF["SMF"]
        UPF["UPF with NW-TT and local breakout"]
        PCF["PCF policy and QoS rules"]
    end
    subgraph EDGE["Edge compute"]
        VCTL["Virtual controller"]
        INF["Inference runtime"]
    end
    CLOUD["Cloud and IT systems"]
    PLC --> DSTT
    IO --> DSTT
    DSTT -.->|"NR radio"| RU1
    AGV -.->|"NR radio"| RU1
    AGV -.->|"NR radio"| RU2
    RU1 --> GNB
    RU2 --> GNB
    GNB --> AMF
    GNB --> UPF
    AMF --> SMF
    SMF --> UPF
    PCF --> SMF
    UPF --> VCTL
    UPF --> INF
    UPF --> CLOUD
    SAF -->|"safe stop path"| IO
```

---

### Latency Anatomy of a 5G Control Message

The uplink latency of a control message is dominated by **waiting for transmission opportunities**. With dynamic scheduling, the UE must send a scheduling request, wait for an uplink grant, and then transmit. A configured grant skips these steps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" aria-label="Uplink timeline comparison">
<rect width="780" height="300" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Uplink Latency: Dynamic Grant vs Configured Grant (svg_diagram)</text>
<text x="390" y="42" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Illustrative timeline at 30 kHz subcarrier spacing (0.5 ms slots); real values are implementation dependent</text>

<text x="12" y="105" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#111827`">Dynamic grant</text>

<rect x="150" y="80" width="100" height="40" fill="`#e5e7eb`" stroke="`#6b7280`" />

<text x="200" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">Wait for SR slot</text>

<rect x="250" y="80" width="100" height="40" fill="`#fde68a`" stroke="`#b45309`" />

<text x="300" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">SR sent</text>

<rect x="350" y="80" width="100" height="40" fill="`#fecaca`" stroke="`#b91c1c`" />

<text x="400" y="98" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">gNB processing</text>

<text x="400" y="111" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">and grant DCI</text>

<rect x="450" y="80" width="100" height="40" fill="`#fed7aa`" stroke="`#c2410c`" />

<text x="500" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">UE preparation</text>

<rect x="550" y="80" width="100" height="40" fill="`#bbf7d0`" stroke="`#15803d`" />

<text x="600" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">PUSCH data</text>

<rect x="650" y="80" width="50" height="40" fill="`#bfdbfe`" stroke="`#1d4ed8`" />

<text x="675" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">Decode</text>

<text x="710" y="104" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#111827`">~2.75 ms</text>

<text x="12" y="185" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#111827`">Configured grant</text>

<rect x="150" y="160" width="50" height="40" fill="`#e5e7eb`" stroke="`#6b7280`" />

<text x="175" y="177" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">Wait</text>

<text x="175" y="190" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">(avg)</text>

<rect x="200" y="160" width="100" height="40" fill="`#bbf7d0`" stroke="`#15803d`" />

<text x="250" y="184" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">PUSCH data</text>

<rect x="300" y="160" width="50" height="40" fill="`#bfdbfe`" stroke="`#1d4ed8`" />

<text x="325" y="184" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111827`">Decode</text>

<text x="360" y="184" font-family="sans-serif" font-size="12" font-weight="bold" fill="`#111827`">~1.0 ms</text>

<line x1="150" y1="230" x2="750" y2="230" stroke="#374151" stroke-width="1.5" />
<line x1="150" y1="225" x2="150" y2="235" stroke="#374151" />
<line x1="350" y1="225" x2="350" y2="235" stroke="#374151" />
<line x1="550" y1="225" x2="550" y2="235" stroke="#374151" />
<line x1="750" y1="225" x2="750" y2="235" stroke="#374151" />
<text x="150" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">0 ms</text>
<text x="350" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">1 ms</text>
<text x="550" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">2 ms</text>
<text x="750" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">3 ms</text>
<text x="450" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">One-way uplink time, excluding retransmissions and core/transport delay</text>
</svg>

**Latency contributors (illustrative, standalone private 5G with local UPF)**

| Component | Dynamic grant uplink (ms) | Configured grant uplink (ms) |
| --- | --- | --- |
| Wait for transmit opportunity | 0.25–0.5 | 0–0.5 |
| Scheduling request, grant, UE preparation | ~1.0–1.5 | 0 |
| Data transmission (mini-slot to slot) | 0.07–0.5 | 0.07–0.5 |
| gNB reception and processing | 0.2–0.3 | 0.2–0.3 |
| Transport and local UPF | 0.1–0.5 | 0.1–0.5 |
| Each HARQ retransmission (if needed) | +~1–2 | +~1–2 |

[Inference: ranges are representative and depend heavily on vendor implementation, TDD pattern, processing capability, and load.] Round-trip application latencies of several milliseconds to about ten milliseconds are commonly reported for industrial private 5G deployments, with tail latency and rare outliers being the critical quantities for control.

#### TDD Frame Configuration

In Time-Division Duplex (TDD) bands such as n78, the downlink/uplink slot pattern directly affects latency and capacity. A downlink-heavy pattern such as DDDSU (three downlink slots, one special, one uplink) at 30 kHz has a 2.5 ms period with a single uplink slot, so uplink opportunities occur every 2.5 ms (average wait about 1.25 ms for a random arrival). Industrial deployments are typically **uplink-heavy** (sensor data, video), so patterns with more uplink slots (for example DSUUU) reduce uplink waiting at the expense of downlink capacity. Synchronizing TDD patterns across neighboring cells and operators avoids cross-link interference.

---

### Control-Theoretic Treatment

#### Channel Models for Analysis

- **Bernoulli (i.i.d.) loss:** each packet is lost independently with probability $\epsilon$. Simple but optimistic for fading channels.
- **Gilbert–Elliott (two-state Markov) channel:** a "good" state with loss probability $\epsilon_G$ and a "bad" state with loss probability $\epsilon_B$, with transition probabilities $p_{gb}$ (good to bad) and $p_{bg}$ (bad to good). The stationary probability of the bad state is:

$$\pi_B = \frac{p_{gb}}{p_{gb} + p_{bg}}$$

the mean burst (bad-state sojourn) length is $1/p_{bg}$ packets, and the average loss is $(1-\pi_B)\epsilon_G + \pi_B \epsilon_B$.

- **Weakly hard $(m,K)$ model:** at most $m$ packets are lost in any window of $K$ consecutive packets. This is the natural way to express a requirement derived from a plant's tolerance, and it can be verified in switched-system analysis.
- **Delay models:** bounded random delay with a known distribution, or Markov-modulated delay.

#### Mean-Square Stability under Packet Loss

Consider the unstable scalar plant $x_{k+1} = a x_k + b u_k + w_k$ with $|a| > 1$, noise variance $\sigma^2$, and state feedback $u_k = -K x_k$ with a deadbeat gain $K = a/b$. Suppose a lost control packet results in **zero input** (the actuator applies nothing).

- **Bernoulli loss with probability $\epsilon$:** when a packet is received, $x_{k+1} = w_k$; when lost, $x_{k+1} = a x_k + w_k$. Then:

$$E[x_{k+1}^2] = \sigma^2 + \epsilon a^2 E[x_k^2]$$

The system is mean-square stable if and only if:

$$\epsilon\, a^2 < 1 \quad\Rightarrow\quad \epsilon < \frac{1}{a^2}$$

with steady-state variance $\sigma^2 / (1 - \epsilon a^2)$.

- **Gilbert–Elliott loss with $\epsilon_G = 0$ and $\epsilon_B = 1$** (loss only in the bad state): the second-moment recursion has spectral radius $(1-p_{bg})\,a^2$, so mean-square stability requires:

$$(1 - p_{bg})\, a^2 < 1 \quad\Rightarrow\quad p_{bg} > 1 - \frac{1}{a^2}$$

equivalently, the **mean burst length $1/p_{bg}$ must be below $1/(1-1/a^2)$**.

**Example (analytical):** With $a = 1.2$ ($a^2 = 1.44$):

| Loss model | Condition | Result |
| --- | --- | --- |
| Bernoulli, $\epsilon = 0.30$ | $\epsilon a^2 = 0.432 < 1$ | Stable; steady-state variance $\approx 1.76\,\sigma^2$ |
| Bernoulli, $\epsilon = 0.60$ | $\epsilon a^2 = 0.864 < 1$ | Stable but poorly damped; variance $\approx 7.35\,\sigma^2$ |
| Bernoulli, $\epsilon = 0.75$ | $\epsilon a^2 = 1.08 > 1$ | Mean-square unstable |
| Gilbert–Elliott, same 30% average loss, mean burst length 5 ($p_{bg} = 0.2$) | $(1-0.2)\cdot 1.44 = 1.152 > 1$ | **Mean-square unstable** |

The last row illustrates the central lesson: **the same average loss rate can be benign or destabilizing depending on burstiness**. Radio fades and handover interruptions produce bursts, so loss statistics must be characterized as run-length distributions, not only as a PER.

#### Estimation with Intermittent Observations

For Kalman filtering with measurements arriving with probability $\lambda$ (Bernoulli), the expected error covariance remains bounded only if $\lambda$ exceeds a critical value. For the scalar system $x_{k+1} = a x_k + w_k$, $y_k = c x_k + v_k$ with $|a| > 1$, the boundedness condition is:

$$\lambda > 1 - \frac{1}{a^2}$$

For vector systems the critical probability depends on the unstable eigenvalues and observability structure, and in general lies between bounds expressed in terms of the largest unstable eigenvalue.

#### Data-Rate Constraint

Stabilizing an unstable linear system over a rate-limited channel requires an average rate (bits per sample) exceeding the sum of the logarithms of the unstable eigenvalue magnitudes:

$$R > \sum_{|\lambda_i| \ge 1} \log_2 |\lambda_i|$$

This bound is relevant to bandwidth-limited wireless links, narrowband IoT devices, and quantized control.

#### Age of Information

For monitoring and estimation, the **Age of Information (AoI)** $\Delta(t) = t - u(t)$, where $u(t)$ is the generation time of the freshest received update, is often more relevant than delay. For an M/M/1 FCFS queue with arrival rate $\lambda$, service rate $\mu$, and utilization $\rho = \lambda/\mu$, the average age is:

$$\bar{\Delta} = \frac{1}{\mu}\left(1 + \frac{1}{\rho} + \frac{\rho^2}{1-\rho}\right)$$

Age is minimized at an intermediate utilization: sending too infrequently makes data stale, while sending too frequently builds queues. For control, this motivates sending the **freshest** sample and discarding stale queued ones (last-come-first-served or "drop old" policies).

#### Survival Time

3GPP service requirements for cyber-physical control applications (TS 22.104) define **survival time** as the time an application can continue without receiving an anticipated message. It is the communication-layer counterpart of the $(m,K)$ tolerance: if the transfer interval is $T$ and the survival time is $T_s$, the application tolerates about $\lfloor T_s/T \rfloor$ consecutive missed messages before it must enter a safe state. The related quantity **communication service availability** is the fraction of time the service meets its requirements.

---

### Compensation and Co-Design Techniques

- **Hold, zero, or predict:** on loss, the actuator holds the last input, applies zero, or applies a model-based prediction. Zero-input is safer for open-loop-unstable plants only when paired with a short survival time; holding can destabilize.
- **Sequence transmission with model predictive control (MPC):** the controller sends a block of predicted future inputs, and the actuator-side buffer applies the next element when a packet is lost. The horizon must exceed the longest expected outage (including handover gaps). (MPC is a control method that solves a constrained optimization over a finite prediction horizon at each step.)
- **State prediction / Smith-type compensation:** the controller predicts the plant state over the known or estimated delay. It is sensitive to model error and delay jitter.
- **Playout (de-jitter) buffering:** a buffer at the actuator holds each command until a fixed time after generation (using synchronized clocks), converting variable delay into a constant delay equal to the chosen buffer depth, trading latency for determinism.
- **Event-triggered and self-triggered transmission:** transmit only when a state-error condition is violated, reducing channel load and interference. A minimum inter-event time must be guaranteed.
- **Adaptive sampling and control based on link quality:** the controller reduces bandwidth demands, lowers the control gain, or switches to a more conservative law when reported link quality degrades.
- **Error-aware scheduling:** when multiple control loops share the radio resource, allocate transmission opportunities in proportion to the *value of the information* (for example, the estimation error or state deviation of each loop) rather than round robin.
- **Redundancy:** PDCP duplication, multi-connectivity, redundant gateways, and application-level dual paths (with sequence-number deduplication).
- **Local autonomy:** partition the control law so that the fast stabilizing loop runs on the device or a nearby controller, while the wireless link carries slower set-points or corrections.
- **Time-stamped control:** all messages carry generation time and validity; the receiver discards expired ones. This requires synchronized clocks (gPTP/PTP).

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: link quality below threshold or latency percentile exceeded
    Degraded --> Nominal: quality restored for hold-off time
    Degraded --> LocalAutonomy: consecutive misses exceed survival time
    Nominal --> LocalAutonomy: link lost
    LocalAutonomy --> Degraded: link restored and bumpless handover
    LocalAutonomy --> SafeStop: autonomy limit reached or fault
    Degraded --> SafeStop: safety watchdog trip
    SafeStop --> LocalAutonomy: operator reset and checks passed
```

In the **Nominal** mode the remote controller is fully authoritative; in **Degraded** mode gains and speeds are reduced and predictive buffers are used; in **LocalAutonomy** only the device-resident controller acts within pre-approved bounds; **SafeStop** brings the machine to a defined safe state.

---

### Mobility and Handover

- **Handover interruption** appears to the control loop as a burst loss or a delay spike; its duration must be below the survival time and the prediction horizon.
- **Mitigations:** DAPS handover, conditional handover, dual connectivity during mobility, overlapping cell coverage with sufficient margin, and predictive handover based on route knowledge (AGV paths are known in advance, so handover points can be planned and tested).
- **UPF and anchor relocation:** a change of user-plane anchor can alter the path and delay to the edge application; session and service continuity features should be validated.
- **Roaming and cell planning for AGVs:** use consistent TDD patterns, appropriate overlap, and neighbor lists; verify handover behavior at every path segment, including speed variations.

---

### Functional Safety over Wireless

Safety protocols for industrial networks (for example PROFIsafe, CIP Safety, Fail Safe over EtherCAT) follow the **black channel principle**: the transmission medium is not assumed to be safe, and the safety layer itself detects corruption, loss, repetition, reordering, insertion, delay, and masquerade through CRCs, sequence numbers, time expectation (watchdog), and connection authentication (standardized in the IEC 61784-3 family of functional safety communication profiles).

Timing implications for wireless:

- The safety watchdog time $T_{wd}$ must exceed the worst-case message delay plus the tolerated number of consecutive lost cycles:

$$T_{wd} \ge n_{miss}\, T_{cycle} + \tau_{max}$$

- Setting $T_{wd}$ too tight causes **spurious trips** (availability loss), while setting it too loose lengthens the **safety reaction time** (and thus the required safety distance).
- Wireless emergency stops and enabling devices are widely used with dedicated safety-certified radios; safety over general-purpose 5G or Wi-Fi is possible when the safety protocol and the measured wireless statistics together satisfy the required Safety Integrity Level (SIL) / Performance Level (PL) with margin. Certification and approval remain the responsibility of the system integrator and notified body.

---

### Security

- **Authentication and keys:** 5G uses 5G-AKA or EAP-AKA' for primary authentication, with the subscriber identifier concealed as a SUCI. Standalone NPNs can use dedicated credential provisioning; slice-specific authentication (NSSAA) provides secondary authentication per slice.
- **Protection of traffic:** ciphering and integrity protection on the control plane; user-plane ciphering and (optional, device-dependent) integrity protection. End-to-end application-layer security (for example OPC UA SignAndEncrypt, TLS/DTLS) remains necessary because the 5G protection terminates at the network.
- **Radio-layer threats:** jamming and interference (denial of service), rogue base stations, and eavesdropping. Mitigations include frequency diversity, interference monitoring, RF spectrum monitoring, and physical access control.
- **Segmentation:** follow IEC 62443 zones and conduits; the UPF and firewalling segment the 5G domain from the control network and IT/cloud.
- **SIM/eSIM lifecycle:** manage device credentials, revocation, and replacement of compromised devices.
- **Updates:** signed firmware and configuration for UEs and gNBs.

---

### Deployment and RF Planning

1. **Requirements capture:** per application class, determine cycle time, end-to-end latency, jitter tolerance, reliability, survival time, message size, number of devices, and mobility pattern.
2. **Site survey and propagation measurement:** metallic structures, moving machinery, and storage racks reshape the channel; measurements or ray-tracing validate coverage.
3. **Spectrum:** local licensed or shared spectrum for industrial use is available in several regions; check national regulations. Evaluate co-channel interference from neighbors.
4. **Radio design:** cell placement, antenna type and height, indoor/outdoor mix, redundancy (overlapping coverage), and TDD pattern selection.
5. **Core and edge placement:** an on-premises UPF with local breakout and edge compute minimizes transport delay and keeps data on site.
6. **Policy:** define QoS flows, 5QI assignments, packet filters, and slices; reserve resources for control flows.
7. **Integration with OT:** TSN configuration, PLC network mapping, IP addressing, VLANs, time-synchronization architecture.
8. **Operations:** monitoring of radio KPIs, latency percentiles, and handover statistics; change management for RAN parameters.

---

### Testing and Validation

#### Measuring and Statistics

- Use **hardware timestamping** and synchronized clocks for one-way delay measurement (TWAMP-style or custom probes with PTP).
- Report **percentiles (p99, p99.9, p99.99) and maxima**, and **run-length statistics** of consecutive losses, not only averages.
- **Sample size for reliability claims:** to demonstrate with 95% confidence that PER is below $p$ when zero failures are observed, roughly $N \approx 3/p$ packets are needed (the "rule of three"). For $p = 10^{-5}$ this is about $3 \times 10^{5}$ packets (about 5 minutes at 1 kHz); for $p = 10^{-6}$ it is about $3 \times 10^{6}$ packets (about 50 minutes at 1 kHz). Tests must cover representative conditions (load, mobility, interference), otherwise the result does not generalize.

#### Network Emulation for Closed-Loop Tests

Linux `netem` can inject delay, jitter, and loss, including a Gilbert–Elliott model, in front of a control application. The command below is an example; check the syntax in the `tc-netem` manual page for the installed version of iproute2.

```bash
# Bursty loss (Gilbert-Elliott) with 4 ms +/- 1 ms delay
sudo tc qdisc add dev eth0 root netem delay 4ms 1ms \
    loss gemodel 1% 10% 70% 0.1%

# Remove the emulation
sudo tc qdisc del dev eth0 root
```

Pair emulation with **hardware-in-the-loop** or real-time plant simulation to measure control performance (for example integral absolute error) versus loss burst length, and to verify mode transitions and safe-stop behavior. Field trials then confirm the real radio environment.

---

### Implementation Examples

#### Example 1: Monte Carlo Check of Loss Statistics (Python)

This script reproduces the analytical stability results for the scalar unstable plant with zero-input on loss. Behavior of the sampled variance near the stability boundary is slow to converge and heavy-tailed, so results there vary between runs.

```python
import numpy as np

rng = np.random.default_rng(1)


def bernoulli_losses(n, eps):
    return rng.random(n) < eps


def gilbert_elliott_losses(n, p_gb, p_bg, eps_g=0.0, eps_b=1.0):
    """Return a boolean array: True = packet lost."""
    lost = np.empty(n, dtype=bool)
    bad = False
    for i in range(n):
        lost[i] = rng.random() < (eps_b if bad else eps_g)
        if bad:
            if rng.random() < p_bg:
                bad = False
        else:
            if rng.random() < p_gb:
                bad = True
    return lost


def mean_square_state(a, loss_seq_fn, steps=400, trials=2000, sigma=1.0):
    """x_{k+1} = a*x_k - (a if received else 0)*x_k + w_k  (deadbeat gain, b = 1)."""
    acc = 0.0
    for _ in range(trials):
        lost = loss_seq_fn(steps)
        x = 0.0
        for k in range(steps):
            applied = 0.0 if lost[k] else a * x
            x = a * x - applied + sigma * rng.standard_normal()
        acc += x * x
    return acc / trials


a = 1.2
for eps in (0.10, 0.30, 0.60, 0.75):
    ms = mean_square_state(a, lambda n: bernoulli_losses(n, eps))
    theory = 1.0 / (1.0 - eps * a * a) if eps * a * a < 1 else float("inf")
    print(f"Bernoulli eps={eps:.2f}  sim E[x^2]={ms:10.3f}  theory={theory:8.3f}")

# Same ~30% average loss, but bursty: mean burst length 5  (p_bg = 0.2)
p_bg = 0.2
pi_b = 0.3
p_gb = pi_b * p_bg / (1 - pi_b)
ms = mean_square_state(a, lambda n: gilbert_elliott_losses(n, p_gb, p_bg))
print(f"Gilbert-Elliott avg loss ~0.30, burst 5  sim E[x^2]={ms:.3e}  (condition: {(1-p_bg)*a*a:.3f} > 1)")
```

**Output (expected qualitative behavior):** For the Bernoulli cases with $\epsilon = 0.10$ and $0.30$, the simulated variance is close to the theoretical $1.17\sigma^2$ and $1.76\sigma^2$. For $\epsilon = 0.60$ the value is near $7.35\sigma^2$ but noisy. For $\epsilon = 0.75$ the variance grows without bound with the number of steps. For the bursty channel with the same 30% average loss, the variance grows to very large values, because $(1-p_{bg})a^2 = 1.152 > 1$.

#### Example 2: Wireless-Aware Actuator Receiver (Python)

This receiver discards duplicate, out-of-order, and expired commands, holds the last command during the survival window, and then ramps toward a safe value. It is a simplified illustration: a production implementation runs on a real-time OS thread with a compiled language, uses hardware timestamping, handles sequence-number wrap-around, and is validated against a safety concept.

```python
import socket
import struct
import time

# sequence (uint32), generation time in seconds on a synchronized clock,
# command value, validity (time-to-live) in seconds
PKT = struct.Struct("!Iddd")


class WirelessActuatorRx:
    def __init__(self, port, u_safe=0.0, survival_misses=3, decay=0.8):
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock.bind(("0.0.0.0", port))
        self.sock.setblocking(False)
        self.u_safe = u_safe
        self.survival_misses = survival_misses   # cycles tolerated before ramping to safe
        self.decay = decay
        self.last_seq = -1
        self.u = u_safe
        self.misses = 0

    def _drain(self, now_wall):
        fresh = None
        while True:
            try:
                data, _ = self.sock.recvfrom(PKT.size)
            except BlockingIOError:
                break
            if len(data) != PKT.size:
                continue
            seq, t_gen, u, ttl = PKT.unpack(data)
            if seq <= self.last_seq:
                continue                      # duplicate (e.g., redundant path) or reordered
            self.last_seq = seq
            if now_wall - t_gen > ttl:
                continue                      # expired: too old to be useful
            fresh = u                         # keep the newest valid command
        return fresh

    def step(self, now_wall):
        fresh = self._drain(now_wall)
        if fresh is not None:
            self.u, self.misses = fresh, 0
        else:
            self.misses += 1
            if self.misses > self.survival_misses:
                # beyond survival time: ramp toward the safe value
                self.u = self.u_safe + self.decay * (self.u - self.u_safe)
        return self.u


def run(rx, apply_output, period_s):
    next_t = time.monotonic()
    while True:
        apply_output(rx.step(time.time()))    # wall clock must be PTP-synchronized
        next_t += period_s
        time.sleep(max(0.0, next_t - time.monotonic()))
```

On the sender side, mark control packets with the DSCP/port that the 5G packet filter maps to the delay-critical QoS flow, and use hardware timestamps and real-time scheduling (for example `SCHED_FIFO`) for transmit timing.

---

### Worked Examples

**Example 1: AGV survival-time analysis**

An AGV receives velocity commands every $T = 10$ ms and travels at $v = 1.5$ m/s. The application's survival time is $T_s = 30$ ms (three missed commands).

- Distance traveled during the survival time: $1.5 \times 0.030 = 0.045$ m (4.5 cm).
- If packet losses were independent with PER $p = 10^{-3}$, the probability that three consecutive packets are lost starting at a given cycle is $p^3 = 10^{-9}$. With 100 messages per second, the event rate is about $10^{-7}$ per second, i.e., roughly one violation per $10^{7}$ s (about 116 days).
- Real fading and handover create **correlated** losses, so the actual rate may be orders of magnitude higher. The design must therefore be validated using measured run-length statistics, and the vehicle must have a local safe-stop that does not depend on the network.

**Example 2: Selecting a placement for three loops**

| Loop | Required cycle | Wireless suitability |
| --- | --- | --- |
| Servo current/velocity loop | 50 µs–1 ms | Keep local (drive/PLC); wireless unsuitable |
| Coordinated conveyor synchronization | ~2–10 ms | Possible over private 5G with TSN integration or configured grants, with careful validation |
| Tank temperature regulation | 1 s | Suitable for WirelessHART / TSCH, Wi-Fi, or 5G |

**Example 3: Data-rate check**

A plant with one unstable pole at $\lambda = 2$ requires more than $\log_2 2 = 1$ bit per sample to be stabilized over a rate-limited link. If a sensor reports at 100 samples per second, the channel must deliver more than 100 bit/s of effective control information, which is easily met by 5G but may be a real constraint for very-low-power-wide-area links with duty-cycle limits.

---

### Design Methodology

1. **Classify each loop** by dynamics (delay margin, bandwidth, instability), safety criticality, and mobility.
2. **Quantify the communication requirements:** latency percentile, jitter, PER, maximum run length of losses (survival time), message size, update rate.
3. **Choose technology and configuration:** private 5G SA with local UPF for demanding mobile or multi-device control; Wi-Fi or TSCH for tolerant loops; wired for fast servo loops.
4. **Choose the control strategy:** local stabilization, plus sequence transmission, event-triggering, or prediction for the wireless portion.
5. **Define the degradation hierarchy** (Nominal, Degraded, Local autonomy, Safe stop) and the bumpless transfer rules.
6. **Specify QoS:** 5QI selection, configured grants, TSCAI, duplication, slice isolation, TDD pattern.
7. **Secure the stack** (radio, core, application layers) and segment the network.
8. **Validate statistically** with emulation, hardware-in-the-loop, and field measurement over representative conditions; re-validate after every RAN or application change.
9. **Operate and monitor** with continuous latency/loss telemetry and alarms on run-length violations.

**Common Pitfalls**

- Designing from the **average** latency or PER instead of tails and burst lengths.
- Assuming independent losses when fading, handover, and interference produce correlated bursts.
- Forgetting that **uplink scheduling** (request-grant) adds a large latency unless configured grants or SPS are used.
- Sharing the control QoS flow with video or bulk traffic without strict resource isolation.
- Mismatched TDD patterns between neighboring cells or networks, creating cross-link interference.
- Not synchronizing clocks, which invalidates time-stamp-based validity logic.
- Treating the radio as the whole path: edge compute scheduling, containers, and transport delay also contribute to tails.
- Claiming reliability without enough samples or without testing under mobility and interference.
- Relying on 5G integrity protection alone, rather than end-to-end application-layer security and a safety protocol.
- Allowing the control authority to remain in a remote controller when the link is lost, without local fallback.

**Conclusion**

Control over 5G and other wireless networks is a joint problem of communication and control: the radio determines the distribution of delay and loss, and the control design must be robust to that distribution. 5G's URLLC features, configured grants, packet duplication, TSN integration, and local deployment models make wireless feasible for demanding industrial loops, but the guarantees are statistical and implementation dependent. Successful systems keep fast stabilization local, use wireless for mobile and flexible functions, characterize losses by burst structure, enforce survival-time-based degradation and safe states, secure every layer, and validate reliability with sufficient data under realistic conditions.

---

### Related Topics

**Related Topics**

- 3GPP TS 22.104 service requirements for cyber-physical control applications and 5G-ACIA industrial 5G white papers
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS, 802.1CB, 802.1Qcc) and its integration with 5G
- OPC UA PubSub and OPC UA FX over wireless and TSN
- Network slicing, QoS flows, and policy control for industrial traffic
- Multi-access edge computing and placement of the UPF and controllers
- Weakly hard real-time systems and $(m,K)$-firm control analysis
- Switched and Markov jump linear system stability for networked control
- Event-triggered and self-triggered control over wireless channels
- Age of Information and freshness-oriented scheduling
- Communication-control co-design and wireless resource scheduling
- Functional safety communication profiles and the black channel principle
- Wi-Fi 7 (multi-link operation, restricted target wake time) for industrial use
- WirelessHART, ISA100.11a, and 6TiSCH industrial mesh networks
- NR sidelink and vehicle/AGV coordination
- RF planning, interference management, and spectrum options for private networks
- Industrial cybersecurity for wireless (IEC 62443, 5G security architecture)
- 6G research directions for control (joint communication and sensing, AI-native air interface)