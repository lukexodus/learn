## 5G and 6G in Manufacturing


### Overview

Fifth-generation (5G) mobile networks, specified by the **3rd Generation Partnership Project (3GPP)**, are being adopted in factories as a wireless complement to wired industrial Ethernet. They offer high capacity, mobility without hand-over gaps, licensed or locally licensed spectrum, built-in authentication, and deterministic-leaning quality-of-service (QoS) mechanisms. **6G**, the next generation, is currently in standardization. It targets tighter determinism, native sensing, AI-native networks, and higher frequency ranges.

Where this fits in industrial networking:

- **Wired fieldbus and industrial Ethernet** (PROFINET, EtherNet/IP, EtherCAT, TSN) remain the reference for the tightest control loops.
- **Wi-Fi and proprietary wireless** have served mobile and flexible applications, but unlicensed spectrum brings interference and uncontrolled contention.
- **5G (and later 6G)** targets a unified, centrally managed wireless fabric that carries control, video, telemetry, and mobile-asset traffic, and can interwork with Time-Sensitive Networking (TSN).

**Key Points**

- 5G is not a single technology. The relevant capabilities arrive through 3GPP **Releases** (16, 17, 18 and later), so the release supported by the radio, core, and devices determines what is possible.
- Manufacturing deployments are usually **private (non-public) networks** with an on-premises core and user plane, not the public mobile network.
- The industrial value lies in integrating 5G as a **logical Ethernet or TSN bridge**, so existing PLCs, drives, and protocols (PROFINET, EtherNet/IP, OPC UA) run over it with controlled QoS.
- Latency and reliability numbers in field deployments depend on the TDD configuration, scheduler settings, radio conditions, and device quality. They must be measured, not assumed from headline targets.
- 6G specifications are still under development, and first commercial 6G is generally expected around 2030. Manufacturers should plan an architecture that evolves from 5G-Advanced to 6G rather than waiting for it.

### Cellular Primer for OT Engineers

| Term | Meaning |
| --- | --- |
| **NR (New Radio)** | The 5G air interface, based on OFDM with flexible numerology |
| **gNB** | The 5G base station (split into central unit CU, distributed unit DU, and radio unit RU in many designs) |
| **UE** | User equipment: the device-side 5G modem (a CPE, a module in a PLC, an AGV modem) |
| **5GC** | The 5G core. Key functions: AMF (access and mobility), SMF (session management), UPF (user plane function), PCF (policy), UDM and AUSF (subscriber data and authentication) |
| **PDU session** | A UE-to-data-network connection. Session types include IPv4, IPv6, and **Ethernet**, which carries Layer 2 frames |
| **QoS flow** | The unit of traffic differentiation inside a PDU session, identified by a 5G QoS Identifier (5QI) |
| **Network slice** | A logical network with its own resources and policies, identified by S-NSSAI (including a slice/service type) |
| **eMBB, URLLC, mMTC** | The three original 5G service categories: enhanced mobile broadband, ultra-reliable low-latency communication, massive machine-type communication |
| **RedCap (reduced capability)** | A lower-complexity NR device class for mid-range IoT such as industrial sensors and wearables |
| **5G-Advanced** | The evolution phase starting with 3GPP Release 18, with continued improvements before 6G |

#### Numerology and Slot Timing

NR uses a subcarrier spacing of $15 \times 2^{\mu}$ kHz, and the slot duration shrinks accordingly:

$$T_{slot} = \frac{1}{2^{\mu}}\ \text{ms}$$

| $\mu$ | Subcarrier spacing | Slot duration | Typical use |
| --- | --- | --- | --- |
| 0 | 15 kHz | 1 ms | Low bands |
| 1 | 30 kHz | 0.5 ms | Mid-band (around 3.5 GHz), most private networks |
| 2 | 60 kHz | 0.25 ms | Mid and high band |
| 3 | 120 kHz | 0.125 ms | Millimeter wave |

Shorter slots reduce scheduling granularity, but the achievable end-to-end latency also depends on the **TDD pattern** (the sequence of downlink, uplink, and special slots), grant procedures, retransmissions, and processing time.

#### Spectrum Options for Factories

| Option | Examples | Notes |
| --- | --- | --- |
| **Local or dedicated licenses** | Local industrial licenses in the 3.7 to 3.8 GHz range and millimeter-wave bands in some countries, local 5G licensing in Japan, shared access licenses in the UK | The enterprise controls interference and planning. Availability and rules vary by country |
| **Shared or lightly licensed** | Shared spectrum frameworks such as the US CBRS band | Coexistence rules and spectrum access systems apply |
| **Operator spectrum** | Network slice or hybrid private network on the public operator's spectrum | Lower setup effort, less local control |
| **Unlicensed NR (NR-U)** | 5 and 6 GHz unlicensed bands | Contention-based, so less suitable for tightly deterministic traffic |

Regulations change, so confirm current rules with the national regulator before planning.

### 3GPP Release Roadmap Relevant to Industry

| Release | Industrial relevance (summary) |
| --- | --- |
| **Rel-15** | First 5G NR and 5G core, foundations for eMBB and initial URLLC |
| **Rel-16** | Industrial IoT and URLLC enhancements, integration of the 5G system as a TSN bridge, Ethernet PDU sessions, 5G LAN-type services, time synchronization support, non-public network (NPN) specification, NR-U, positioning |
| **Rel-17** | RedCap devices, further IIoT and URLLC enhancements, improved time synchronization, NPN enhancements, sidelink improvements |
| **Rel-18** | Start of 5G-Advanced: AI/ML for the RAN, MIMO and mobility enhancements, RedCap evolution, further NPN and time-sensitive capabilities |
| **Rel-19 / Rel-20** | Continued 5G-Advanced evolution, plus preparatory studies for 6G, including integrated sensing and communication (ISAC) and AI/ML for the NG-RAN |
| **Rel-21 onward** | Planned first normative 6G specifications |

[Inference] The exact feature list per release is long, and vendor products implement only subsets. Verify supported features per product against the vendor's 3GPP release statement and conformance documentation.

### Industrial Requirements and Use Cases

3GPP service requirements for cyber-physical control applications (specified in TS 22.104) and industry groups such as 5G-ACIA describe typical needs.

| Use case | Typical cycle or latency need | Reliability need | Notes |
| --- | --- | --- | --- |
| **Motion control** (printing machines, packaging) | Sub-millisecond to a few ms cycles | Extremely high, with very low tolerated message loss | The hardest class. Usually wired TSN or fieldbus today |
| **Machine control, PLC-to-I/O** | Roughly 1 to 10 ms cycles | High | Candidate for URLLC-tuned private 5G, with limits |
| **Mobile robots and AGVs** | 10 ms-class cycles for control, higher for fleet coordination | High | Strong 5G fit due to mobility and seamless handover |
| **Closed-loop process control** | 10 ms to 100 ms | High | Often feasible over private 5G |
| **Machine vision and inspection** | Latency tolerant, high uplink throughput | Medium | Uplink capacity and TDD pattern are the constraint |
| **Augmented reality maintenance and remote assistance** | Motion-to-photon latency in the tens of ms | Medium | eMBB plus edge compute |
| **Condition monitoring** | Seconds, many devices | Medium | RedCap and NB-IoT-class devices |
| **Tool and asset tracking, indoor positioning** | Hundreds of ms | Medium | 3GPP positioning features and complementary technologies |
| **Wireless safety functions** (emergency stop, safe zones) | Safety-layer dependent | Very high | Uses a black channel safety protocol over the wireless link, with certified endpoints |

[Inference] Today, most production 5G in manufacturing is used for mobile assets, video and vision, wireless sensors, and non-time-critical control. Deterministic cyclic control over 5G is mostly at pilot or limited deployment stage. Individual plants differ.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 490" width="760" height="490" role="img" aria-labelledby="fiveGFactoryTitle">
<title id="fiveGFactoryTitle">Private 5G Factory Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="490" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Private 5G Factory Architecture (svg_diagram)</text>

<text x="115" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Shop Floor Devices</text>

<text x="380" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Radio Access Network</text>

<text x="645" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">On-Premises Core and Edge</text>

<rect x="20" y="65" width="190" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="115" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">PLC or I/O with 5G modem</text>
<text x="115" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Ethernet PDU session, DS-TT</text>
<rect x="20" y="137" width="190" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="115" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">AGVs and mobile robots</text>
<text x="115" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Seamless mobility across cells</text>
<rect x="20" y="209" width="190" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="115" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Cameras and sensors</text>
<text x="115" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">RedCap or eMBB devices</text>
<rect x="20" y="281" width="190" height="62" fill="#e6f4ea" stroke="#1e8e3e" />
<text x="115" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">AR headsets and tablets</text>
<text x="115" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">High throughput, low jitter</text>
<rect x="285" y="65" width="190" height="110" fill="#fff4e5" stroke="#e08a00" />
<text x="380" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Indoor and outdoor</text>
<text x="380" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">radio units and small cells</text>
<text x="380" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">TDD pattern tuned for traffic</text>
<text x="380" y="151" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Multipath-rich metal environment</text>
<rect x="285" y="185" width="190" height="70" fill="#fff4e5" stroke="#e08a00" />
<text x="380" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">gNB central and distributed</text>
<text x="380" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">units, fronthaul, grandmaster</text>
<rect x="285" y="265" width="190" height="78" fill="#fff4e5" stroke="#e08a00" />
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Spectrum</text>
<text x="380" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Local license, shared, or</text>
<text x="380" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">operator spectrum</text>
<rect x="550" y="65" width="190" height="75" fill="#e8f0fe" stroke="#3367d6" />
<text x="645" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">5G core: AMF, SMF,</text>
<text x="645" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">UPF, PCF, UDM</text>
<text x="645" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Local breakout for low latency</text>
<rect x="550" y="150" width="190" height="65" fill="#e8f0fe" stroke="#3367d6" />
<text x="645" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TSN integration functions</text>
<text x="645" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">NW-TT, TSN AF, time sync</text>
<rect x="550" y="225" width="190" height="75" fill="#e8f0fe" stroke="#3367d6" />
<text x="645" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Edge compute platform</text>
<text x="645" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Virtual PLC, vision AI,</text>
<text x="645" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">SCADA, historian</text>
<rect x="550" y="310" width="190" height="60" fill="#e8f0fe" stroke="#3367d6" />
<text x="645" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Identity and SIM management</text>
<text x="645" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Authentication, slice policy</text>
<line x1="210" y1="96" x2="283" y2="96" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="168" x2="283" y2="130" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="240" x2="283" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="210" y1="312" x2="283" y2="165" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="247" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">NR</text>
<line x1="475" y1="220" x2="548" y2="110" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="520" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">N2, N3</text>
<rect x="20" y="395" width="350" height="80" fill="#f1f3f4" stroke="#5f6368" />
<text x="195" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Wired OT Network</text>
<text x="195" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">PROFINET, EtherNet/IP, EtherCAT, OPC UA, wired TSN</text>
<text x="195" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Reached through the UPF N6 interface and firewall</text>
<rect x="390" y="395" width="350" height="80" fill="#f1f3f4" stroke="#5f6368" />
<text x="565" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">IDMZ, IT, and Cloud</text>
<text x="565" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">MES, analytics, slice orchestration, optional roaming</text>
<text x="565" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Conduits controlled per IEC 62443 zones</text>
<line x1="645" y1="370" x2="565" y2="393" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="300" x2="260" y2="393" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

### Deployment Models

| Model | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| **Public network service** | Devices use the operator's public 5G | Lowest effort | Little control over latency, availability, and data locality |
| **Public-network-integrated NPN (PNI-NPN)** | The operator provides a dedicated slice or closed-access group for the factory, possibly with an on-site user plane | Operator manages the network, some isolation | Dependence on operator roadmap and SLA |
| **Standalone NPN (SNPN)** | The factory owns the RAN and core, with its own network identity and subscriber database | Full control, data stays on-site, independent of operator outages | The enterprise (or its integrator) operates a mobile network |
| **Hybrid** | Local user plane and edge on site, control plane partly operator-managed | Balance of control and operations effort | More complex integration and roaming design |

### Integrating 5G with Industrial Ethernet and TSN

#### 5G System as a Logical TSN Bridge

3GPP Release 16 defines how the 5G system presents itself to the wired network as one or more **TSN bridges**. Ethernet frames are carried in Ethernet-type PDU sessions, and translator functions adapt TSN features at the edges:

- **DS-TT (device-side TSN translator):** attached to the UE, interfaces to the device's Ethernet port.
- **NW-TT (network-side TSN translator):** attached to the UPF, interfaces to the wired TSN network.
- **TSN AF (application function):** interacts with the TSN control plane (a centralized network configuration, CNC) and the 5G policy functions to translate TSN stream requirements into 5G QoS configuration.

```mermaid
flowchart LR
    subgraph DEV["Device side"]
        D["Industrial device or PLC with Ethernet port"] --> DS["DS-TT"]
    end
    DS --> UE["5G UE"]
    UE -->|"NR air interface"| G["gNB"]
    G -->|"N3 user plane"| U["UPF with NW-TT"]
    U --> SW["Wired TSN switch"]
    SW --> C["Controller or PLC"]
    CNC["CNC (TSN control plane)"] -.-> AF["TSN AF"]
    AF -.-> PCF["PCF"]
    PCF -.-> SMF["SMF"]
    SMF -.-> U
    GM["5G system clock and grandmaster"] -.-> G
    GM -.-> UE
```

#### Running Industrial Protocols over 5G

| Protocol | Transport considerations over 5G | Practical notes |
| --- | --- | --- |
| **PROFINET RT** | Layer 2 (EtherType 0x8892) | Needs an Ethernet PDU session or an Ethernet-bridging gateway. Choose update intervals with margin for wireless jitter, and set the data hold factor to cover survival time. DCP discovery broadcasts must be supported by the Ethernet bridging function |
| **PROFINET IRT** | Hardware-slotted timing | Not carried over 5G in the same way, and generally stays wired |
| **EtherNet/IP** | UDP and TCP over IP, multicast for implicit I/O | Use an IP PDU session or an Ethernet PDU session. Consider unicast I/O connections or multicast handling in the UPF. The RPI and connection timeout multiplier must match wireless behavior |
| **Modbus TCP** | TCP port 502 | Tolerant, works over a standard IP session |
| **OPC UA client/server** | TCP, TLS | Suitable. Plan for reconnect behavior across mobility events |
| **OPC UA PubSub** | UDP multicast or MQTT/AMQP broker based | Broker-based PubSub is simpler over cellular. TSN-based PubSub needs a TSN-integrated path |
| **MQTT / Sparkplug B** | TCP, TLS | Well matched to cellular and edge brokers |
| **EtherCAT** | Layer 2, on-the-fly processing | Not designed for wireless transport. Typically wired |

**Timeout design.** Industrial protocols watch for missing cyclic data. For a connection with update interval $T_{upd}$ and a data hold or timeout multiplier $m$, the loss detection time is:

$$T_{detect} = m \times T_{upd}$$

For example, EtherNet/IP uses an RPI together with a connection timeout multiplier, and PROFINET uses a data hold factor times the update interval. The wireless link's worst-case outage (for example, during a handover or deep fade) must be well below $T_{detect}$, and $T_{detect}$ must be within the application's survival time.

### Latency, Reliability, and Capacity Engineering

#### Latency Budget

The one-way latency of an application packet decomposes as:

$$L_{E2E} = L_{dev} + L_{UE} + L_{RAN} + L_{TN} + L_{UPF} + L_{app}$$

where $L_{dev}$ is the device stack, $L_{UE}$ the modem processing, $L_{RAN}$ the radio scheduling, transmission, and retransmission delay, $L_{TN}$ the transport network, $L_{UPF}$ the user plane function, and $L_{app}$ the server-side processing.

| Component | Main drivers |
| --- | --- |
| $L_{RAN}$ | Slot length, TDD pattern, scheduling-request and grant delay in the uplink, configured grants, HARQ retransmissions, channel quality |
| $L_{TN}$ | Fronthaul and backhaul distance, switching, queuing |
| $L_{UPF}$ | UPF placement (on-premises versus remote), packet processing path |
| $L_{app}$ | Edge application processing, container networking |

[Inference] A well-tuned private network with an on-site user plane can achieve low single-digit to roughly 10 ms one-way latencies for typical industrial traffic, while sub-millisecond end-to-end latency is generally not achievable in current commercial deployments. Results depend on vendor, configuration, and radio conditions, so verify by measurement.

#### TDD Pattern Effects

In TDD, uplink opportunities occur only in specific slots. At 30 kHz subcarrier spacing ($T_{slot} = 0.5$ ms), a common downlink-heavy pattern of three downlink slots, one special slot, and one uplink slot (often written DDDSU) repeats every 2.5 ms. A periodic uplink message that misses its uplink slot waits for the next one, which adds delay and jitter of up to the pattern period.

| Pattern idea | Effect |
| --- | --- |
| Downlink-heavy (DDDSU) | High downlink capacity, uplink limited to one slot per period. Poor for uplink video and sensor-heavy factories |
| Uplink-heavy (for example, DSUUU) | More uplink capacity and shorter uplink waiting time, lower downlink capacity |
| Shorter pattern period | Less waiting, but more overhead from guard and switching periods |
| Configured grants / semi-persistent scheduling | Pre-allocated uplink resources remove the scheduling-request round trip for periodic traffic |
| Mini-slot scheduling | Shorter transmission durations for small packets |

#### Reliability

For $k$ independent transmission attempts (including HARQ retransmissions or duplicated transmissions across paths), each failing with probability $p$, the residual error probability is:

$$P_{res} = p^{k}$$

With $p = 10^{-3}$ and $k = 3$, $P_{res} = 10^{-9}$. This assumes independent failures. Real fading and blockage are correlated, so the actual residual loss is higher, and multi-path or multi-connectivity designs aim to restore independence.

**Survival time.** The survival time $t_s$ is the time an application can continue without receiving an expected message. For a periodic stream with cycle time $T_{cycle}$, the maximum number of consecutive messages that may be lost is:

$$n_{max} = \left\lfloor \frac{t_s}{T_{cycle}} \right\rfloor - 1$$

With $T_{cycle} = 4$ ms and $t_s = 12$ ms, $n_{max} = 2$. Meeting this requirement depends on loss *burst length*, not just on the average loss rate.

#### Propagation and Band Choice

Free-space path loss grows with frequency:

$$\text{FSPL(dB)} = 20\log_{10}(d) + 20\log_{10}(f) + 20\log_{10}\left(\frac{4\pi}{c}\right)$$

Moving from 3.7 GHz to 28 GHz at the same distance adds $20\log_{10}(28/3.7) \approx 17.6$ dB of loss, so millimeter-wave cells are much smaller and need line of sight, which is why mid-band spectrum dominates factory deployments. Factory halls are also multipath-rich (metal surfaces, moving machinery, cranes), which affects coverage planning.

#### Capacity Planning

Aggregate uplink demand for $N$ devices with per-device rate $r_i$:

$$R_{UL,total} = \sum_{i=1}^{N} r_i \le \eta \cdot C_{UL}$$

where $C_{UL}$ is the cell's uplink capacity (determined by bandwidth, MIMO layers, modulation, and the TDD uplink share), and $\eta$ is a utilization margin below 1 (commonly 0.5 to 0.7 to leave headroom for retransmissions and bursts). Machine vision and video are the usual drivers.

### Quality of Service and Network Slicing

QoS in 5G is expressed through QoS flows classified by a 5QI, with parameters such as packet delay budget (PDB), packet error rate (PER), and guaranteed or non-guaranteed bit rate.

| 5QI example | Resource type | Intended traffic (per 3GPP standardized mapping) |
| --- | --- | --- |
| 82 | Delay-critical guaranteed bit rate | Discrete automation with small packets |
| 83 | Delay-critical guaranteed bit rate | Discrete automation with larger packets |
| 9 | Non-guaranteed bit rate | Default best-effort data |

[Unverified] The exact PDB, PER, and burst-size values for each 5QI are defined in 3GPP TS 23.501 and can change between versions. Confirm them in the current specification.

**Slicing in a factory**

- One slice or QoS profile for **deterministic control** (small packets, strict delay budget, guaranteed bit rate).
- One for **video and vision** (high uplink throughput).
- One for **massive sensors** and telemetry (many devices, relaxed latency).
- One for **IT and guest** access, isolated from the OT slice.

Slices map naturally to IEC 62443 **zones**, with the user plane, firewall rules, and policy functions acting as **conduits**.

### Time Synchronization over 5G

Many industrial applications need a shared time base across devices (coordinated motion, time-stamped data, TSN scheduling). The 5G system can distribute time to devices so that the wireless link behaves like a time-aware bridge. Typical options:

| Approach | Description |
| --- | --- |
| **5G system as a time-aware transport** | The gNB and UE carry a reference time, and the DS-TT and NW-TT present the 5G system as an IEEE 802.1AS (gPTP) compatible bridge, compensating for the radio's residence time |
| **Direct 5G time distribution** | Time reference delivered to the UE through broadcast signaling and used to drive the device's clock |
| **External grandmaster over the user plane** | A PTP grandmaster located in the wired network, with packets crossing the 5G link. Accuracy is limited by the link's asymmetry and jitter |

The achievable synchronization accuracy depends on release, implementation, and radio conditions, and requirements range from the microsecond class downward. Validate against the application's actual tolerance.

### Edge Computing and UPF Placement

Placing a **UPF and application platform on-site** keeps traffic local, removes backhaul latency, and keeps data in the factory. Typical edge workloads:

- Virtualized PLC and soft controllers (see the real-time hosting considerations of the platform).
- Machine vision and AI inference.
- SCADA, historian, and MES connectors.
- Digital twin synchronization.

The path from device to edge application is then:

$$L_{path} = L_{UE} + L_{RAN} + L_{local\_UPF} + L_{edge\_app}$$

with no wide-area transport term. Containerized edge workloads must attach to the user plane through the N6 interface with the correct VLAN or interface mapping, and must follow the same segmentation and hardening practice as other OT workloads.

### Device and Terminal Considerations

| Device type | Description |
| --- | --- |
| **5G CPE / industrial gateway** | Ethernet-to-5G bridge for existing equipment. Supports Ethernet PDU sessions when needed |
| **5G module in a controller or drive** | Native wireless interface integrated into the product |
| **RedCap device** | Lower cost, lower power, mid-range throughput, for sensors, wearables, and cameras |
| **Mobile platforms** | AGV and AMR modems with multiple antennas and dual-SIM or multi-connectivity options |

Selection factors: supported 3GPP release and bands, Ethernet PDU session and TSN translator support, antenna design (placement on metal machinery), industrial temperature and EMC ratings, SIM/eSIM provisioning for a private network, and firmware update support.

### Security

| Aspect | Mechanism |
| --- | --- |
| **Subscriber authentication** | 5G AKA, or EAP-based methods (such as EAP-TLS) for non-public networks, with a private subscriber database |
| **Identity privacy** | Concealed subscriber identifier (SUCI) so the permanent identity is not sent in clear over the air |
| **Radio and signaling protection** | Ciphering and integrity protection of control-plane signaling, ciphering of user plane, with optional user-plane integrity protection |
| **Slice and policy isolation** | Separate slices, policy-based access to data networks, per-slice firewalls |
| **Network edge** | Firewall and inspection at the UPF N6 interface, IEC 62443 zone and conduit modeling |
| **SIM and key lifecycle** | Controlled provisioning, eSIM, revocation procedures |
| **Operations** | Hardened management plane, authenticated and logged administration, patching of core and RAN software |

Wireless access adds RF-level threats (jamming, rogue base stations). A private network with licensed or local spectrum reduces unauthorized contention but does not remove the need to plan for them.

### Planning, Deployment, and Acceptance Testing

**Workflow**

1. Define applications, device counts, traffic profiles, latency, reliability, and survival time per application.
2. Choose the spectrum, deployment model (SNPN, PNI-NPN, hybrid), and TDD configuration.
3. Perform an RF site survey and propagation modeling (metal, moving machinery, ceiling height), then place radio units and antennas.
4. Design core and UPF placement, N6 connectivity, VLAN and IP plan, and firewalling.
5. Integrate with the OT network: Ethernet PDU sessions or gateways, time sync, TSN configuration where used.
6. Pilot on a non-critical line with the real devices and protocols.
7. Acceptance test against defined KPIs under realistic load and mobility, and monitor during operation.

**Acceptance KPIs**

| KPI | Measurement approach |
| --- | --- |
| One-way latency distribution (median, high percentiles, maximum) | Time-synchronized probes or hardware timestamping |
| Packet loss and loss burst length | Long-duration cyclic traffic with sequence numbers |
| Jitter | Inter-arrival variation of cyclic packets |
| Throughput (uplink and downlink) | Multi-device load tests |
| Handover interruption time | Moving device tests across cells |
| Time synchronization error | Reference measurement against an independent clock |
| Coverage and signal quality | RF survey tools and device logs |

#### Example: Evaluating Cyclic-Traffic Measurements

```bash
# Quick RTT sample (round trip includes both directions, not one-way latency)
ping -i 0.002 -c 100000 -s 64 192.168.50.10 | tail -n 3
```

```python
import csv
from itertools import groupby

CYCLE_MS     = 4.0     # application cycle time
SURVIVAL_MS  = 12.0    # survival time of the application
DEADLINE_MS  = 6.0     # per-message latency bound

# CSV columns: seq, owd_ms  (empty owd_ms means the packet was lost)
lat = []
with open("owd_samples.csv") as f:
    for row in csv.DictReader(f):
        v = row["owd_ms"].strip()
        lat.append(None if v == "" else float(v))

delivered = sorted(x for x in lat if x is not None)

def pct(p):
    idx = min(len(delivered) - 1, int(p / 100.0 * len(delivered)))
    return delivered[idx]

bad = [(x is None) or (x > DEADLINE_MS) for x in lat]       # lost or late
max_run = max((len(list(g)) for k, g in groupby(bad) if k), default=0)
n_max = int(SURVIVAL_MS // CYCLE_MS) - 1                     # tolerable consecutive failures

print(f"p50={pct(50):.2f} ms  p99={pct(99):.2f} ms  "
      f"p99.99={pct(99.99):.2f} ms  max={delivered[-1]:.2f} ms")
print(f"late-or-lost ratio = {sum(bad)/len(lat):.2e}")
print(f"longest failure burst = {max_run} cycles, tolerated = {n_max} -> "
      f"{'PASS' if max_run <= n_max else 'FAIL'}")
```

**Output (illustrative format)**

```text
p50=3.10 ms  p99=4.85 ms  p99.99=7.90 ms  max=11.40 ms
late-or-lost ratio = 3.40e-04
longest failure burst = 2 cycles, tolerated = 2 -> PASS
```

This evaluation emphasizes tail latency and burst length, which determine whether cyclic industrial traffic survives, rather than averages.

### 5G, Wi-Fi, and Wired Compared

| Aspect | Wired industrial Ethernet / TSN | Wi-Fi (6/6E/7) | Private 5G |
| --- | --- | --- | --- |
| Determinism | Highest, especially with TSN or hardware-scheduled fieldbus | Improving with scheduled access features, contention-based by default | Scheduled access, tunable, below wired for the tightest loops |
| Mobility | None (fixed cables) | Roaming possible, handover gaps can occur | Designed for seamless mobility |
| Spectrum control | Not applicable | Shared unlicensed, interference possible | Licensed or locally licensed, planned |
| Coverage | Per cable run | Many access points for large areas | Larger cell radius, fewer sites |
| Security | Physical and port-based | WPA3 and enterprise authentication | SIM-based authentication, slicing |
| Operational model | Familiar to OT | Familiar to IT | Telecom-style core and RAN skills needed |
| Cost and effort | Cabling cost, rigid | Low entry cost | Higher setup and operations effort |

### Moving Toward 6G

#### Standardization Status and Timeline

6G is being specified by 3GPP in stages. Release 20 contains the study phase for 6G, including a study of 6G scenarios and requirements and a study of the 6G radio interface, running in parallel with 5G-Advanced work. Release 21 marks the formal start of normative 6G work and is expected to deliver the first official 6G technical specifications, aligned with the submission requirements of IMT-2030. At a June 2026 meeting in Singapore, 3GPP agreed the dates for finalizing the 6G specifications, with the Release 21 work spanning from March 2027 to the end of 2028. Commercial 6G deployments are anticipated around 2030. The 3GPP SA1 study on 6G service requirements has been completed, with its technical report approved in March 2026. [Rel-20 Planning and Progress in TSG SA +3](https://www.3gpp.org/news-events/3gpp-news/sa-rel20)

Dates can move, and the standards status should be rechecked before basing plans on it.

#### ITU Vision (IMT-2030)

The ITU-R framework for IMT-2030 (Recommendation M.2160) extends the three 5G usage scenarios and adds new ones:

| Usage scenario | Relevance to manufacturing |
| --- | --- |
| **Immersive communication** | AR/VR assisted work, remote operation, digital twin interaction |
| **Massive communication** | Very dense sensor and tag deployments |
| **Hyper-reliable and low-latency communication (HRLLC)** | Evolution of URLLC for tighter wireless control loops |
| **Ubiquitous connectivity** | Coverage of outdoor yards, ports, mines, and remote sites |
| **Artificial intelligence and communication** | Distributed AI, network-assisted learning and inference |
| **Integrated sensing and communication (ISAC)** | Radar-like sensing using the communication network |

[Unverified] Indicative IMT-2030 capability ranges discussed in M.2160 include latency targets in the 0.1 to 1 ms range, reliability in the range of 1 − 10⁻⁵ to 1 − 10⁻⁷, and centimeter-level positioning accuracy. These are target ranges for the framework, not guaranteed product performance, and the Recommendation text should be consulted for exact values.

#### Candidate 6G Technologies and Their Industrial Meaning

| Technology | Description | Manufacturing relevance |
| --- | --- | --- |
| **ISAC** | The network senses objects, motion, and positions using its own radio signals | Presence and collision detection, person and AGV tracking, material flow sensing without extra sensors. A 5G-Advanced study of ISAC for NR is already part of Release 20 |
| **Upper mid-band spectrum (about 7 to 24 GHz)** | A range between today's mid-band and millimeter wave, studied for 6G channel modeling since Release 19 | A candidate balance between capacity and coverage for indoor industrial cells |
| **Sub-THz and very high frequency bands** | Exploratory, above 100 GHz | Ultra-high-capacity short-range links, still research-stage |
| **AI-native air interface and network** | Machine learning for channel estimation, scheduling, resource management, and network operations. Release 20 includes an AI/ML for NG-RAN phase 3 study | Adaptive optimization of deterministic traffic, predictive handover |
| **Extreme MIMO and distributed MIMO (cell-free)** | Many antennas or distributed access points cooperating | More uniform coverage in reflective factory halls, higher reliability |
| **Reconfigurable intelligent surfaces (RIS)** | Passive or semi-passive surfaces that steer reflections | Fill coverage gaps behind machinery [Speculation: practical economics in factories remain to be shown] |
| **Deterministic, time-aware wireless** | Native support for scheduled, bounded-latency flows | Wireless extension of TSN-class behavior |
| **Ambient IoT** | Battery-free or energy-harvesting devices backscattering signals | Low-cost tags for asset tracking and inventory |
| **Native in-network computing** | Compute resources integrated into the network | Closer-to-device inference and control offload |
| **Post-quantum and enhanced security** | New cryptographic algorithms, stronger trust models | Longevity of factory-installed devices |
| **Energy efficiency and sustainability** | Lower network power consumption | Fits plant sustainability goals |

#### What 6G Could Change for Industrial Networks

- **Wireless closer to wired determinism:** [Speculation] bounded latency and higher reliability may let more cyclic control move to wireless, although hard real-time motion control will probably remain a wired or hybrid domain for the foreseeable future.
- **Sensing as a network service:** location, movement, and environment awareness available without dedicated sensors, which affects safety zones and logistics.
- **AI-driven operations:** self-optimizing networks that adapt to production patterns and radio changes.
- **Convergence with TSN and OPC UA:** common information models and time-aware transport across wired and wireless.
- **Longer device lifetimes:** factory equipment lives for decades, so forward and backward compatibility with 5G is a design factor. The 3GPP work includes studying how 6G standalone operation with carrier aggregation can support migration from 5G.

### Migration Roadmap

```mermaid
flowchart TD
    A["Define application requirements: cycle, survival time, throughput"] --> B{"Requirement class"}
    B -->|"Tolerant: tens of ms or more"| C["Standard private 5G QoS flow, IP sessions"]
    B -->|"Firm: roughly 4 to 20 ms"| D["Private 5G with local UPF, tuned TDD, configured grants, Ethernet PDU sessions"]
    B -->|"Hard: below about 2 ms"| E["Keep wired TSN or fieldbus, revisit with 5G-Advanced and 6G"]
    C --> F["Pilot, measure, accept"]
    D --> F
    E --> G["Hybrid: wired for control, wireless for mobile assets"]
    F --> H["Operate: monitor KPIs, patch, evolve to 5G-Advanced"]
    G --> H
    H --> I["Plan 6G readiness: spectrum, edge platform, ISAC use cases, device lifecycle"]
```

| Horizon | Actions |
| --- | --- |
| **Now** | Deploy or pilot private 5G for mobile assets, video, wireless sensors, and tolerant control. Build measurement capability and OT/telecom skills. Choose products with a stated 3GPP release roadmap |
| **Near term (5G-Advanced)** | Adopt RedCap devices, improved time synchronization, and enhanced NPN features as products mature. Evaluate AI-assisted network optimization |
| **Preparing for 6G** | Keep the architecture modular (on-site core and edge, slice-based policy, open interfaces). Track 3GPP Release 21 progress and spectrum decisions. Identify sensing and AI use cases to trial early |
| **6G era** | Introduce 6G radio where it brings measurable value, with interworking against the existing 5G base. Keep critical control paths on proven technology until validated |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying on headline URLLC numbers | Field results fall short of the control requirement | Define KPIs per application, then measure on the real system |
| Ignoring TDD pattern effects | Uplink delay and jitter for periodic sensor traffic | Match the TDD pattern to traffic, use configured grants |
| Centralized UPF far from the plant | Excess latency and external data exposure | On-site UPF and edge compute |
| Treating averages as sufficient | Burst losses violate survival time | Analyze tail latency and loss burst length |
| Poor RF planning in metal halls | Coverage holes, multipath fading | Site survey, antenna placement, validation under machine motion |
| Device support gaps (release, Ethernet PDU, TSN translators) | Protocols cannot be carried as designed | Check device and core feature lists early |
| Protocol timeouts not matched to wireless behavior | Spurious connection drops | Tune update intervals, data hold factors, RPI and timeout multipliers |
| Flat network behind the UPF | Lateral movement risk | Zones and conduits, firewall at N6, per-slice policies |
| Skills gap | Operational problems after commissioning | Joint OT and telecom operations model, vendor support |
| Assuming 6G will fix present needs | Delayed benefits | Deploy 5G-Advanced now, design for evolution |

### Conclusion

5G brings managed wireless connectivity into the factory, with scheduled access, local spectrum control, seamless mobility, and integration paths to industrial Ethernet and TSN. Its strongest current fit is mobile assets, vision and video, wireless sensing, and control with moderate timing needs, while the tightest motion-control loops stay wired. Success depends on engineering for the application's survival time and tail latency: choosing the deployment model, placing the user plane on-site, tuning TDD and scheduling, matching protocol timeouts, and validating by measurement. 6G, with Release 21 expected to define the first 6G specifications and commercial service around 2030, adds sensing, AI-native operation, and new spectrum on top of that foundation. A modular, standards-based private network architecture prepares a plant to adopt those capabilities incrementally.

### Related Topics

**Related Topics**

- 3GPP Release 16 to 20 Industrial IoT Features
- Time-Sensitive Networking (TSN) and 5G-TSN Integration
- Ethernet PDU Sessions and 5G LAN
- Private 5G Network Design and Spectrum Licensing
- Network Slicing and QoS Flows for Industrial Traffic
- Multi-access Edge Computing and Virtual PLCs
- RedCap and Massive IoT Devices
- 5G Positioning and Indoor Localization
- Wireless Functional Safety and the Black Channel Principle
- IEC 62443 Zones and Conduits for Cellular Networks
- Integrated Sensing and Communication (ISAC)
- AI-Native Networks and AI/ML for the RAN
- IMT-2030 Requirements and 6G Spectrum
- Wi-Fi 6/7 and 5G Coexistence in Factories