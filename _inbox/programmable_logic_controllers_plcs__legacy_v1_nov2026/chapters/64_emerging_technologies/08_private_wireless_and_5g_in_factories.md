## Private Wireless and 5G in Factories


### Introduction and Scope

Private wireless is a cellular or Wi-Fi network built for one enterprise site, such as a factory, warehouse, port, or mine. Its radio coverage, capacity, security, and data paths are controlled by the site owner or a managed-service partner. This reference focuses on **private 5G**, a fifth-generation cellular network (3GPP standards) dedicated to a site, and compares it with Wi-Fi and wired alternatives.

In a PLC (Programmable Logic Controller) environment, private 5G is a wireless replacement or complement for industrial Ethernet. It carries:

- Controller-to-I/O and controller-to-controller traffic where cabling is impractical (rotating or moving equipment).
- Mobile assets such as automated guided vehicles (AGVs), autonomous mobile robots (AMRs), and cranes.
- Supervisory data, machine vision streams, and condition-monitoring sensors.
- Operator devices such as tablets, AR headsets, and handhelds.

The topic spans these areas:

- Standards and capabilities (3GPP releases, URLLC, network slicing, TSN integration).
- Architecture and deployment models.
- Spectrum and regulation.
- Radio planning and capacity.
- Latency, reliability, and availability engineering.
- Integration with PLCs and industrial protocols.
- Security, functional safety boundaries, and operations.

> Behavioral note: spectrum rules, 3GPP release contents, device availability, and product features vary by country, release, and vendor, and change over time. Figures in this reference are typical or illustrative. Verify against the current standards, your national regulator, and vendor datasheets, and validate on site.

### Terminology

| Term | Meaning |
| --- | --- |
| **5GS** | The 5G System: user equipment, radio access network, and 5G core. |
| **UE** | User equipment: any device with a 5G modem (phone, industrial gateway, sensor module). |
| **gNB** | The 5G base station. It can be split into a Radio Unit (RU), Distributed Unit (DU), and Centralized Unit (CU). |
| **5GC** | The 5G Core, built from network functions such as AMF, SMF, UPF, UDM, AUSF, PCF, NRF, and NSSF. |
| **UPF** | User Plane Function. It forwards user traffic and connects the 5GS to the data network (for example the OT LAN). |
| **NPN** | Non-Public Network, the 3GPP term for a network intended for private use. |
| **SNPN** | Stand-alone NPN. It is operated by an NPN operator and does not rely on a public operator's network functions. It is identified by a PLMN ID plus a Network Identifier (NID). |
| **PNPN** | Public-network-integrated NPN. It uses a public operator's network, typically with slices or dedicated data network names (DNNs). |
| **URLLC** | Ultra-Reliable Low-Latency Communication, a 5G service category for demanding control traffic. |
| **eMBB / mMTC** | Enhanced Mobile Broadband / massive Machine-Type Communication. |
| **Network slice** | A logical network with its own resources and policies, identified by an S-NSSAI (slice type SST plus an optional slice differentiator SD). |
| **5QI** | 5G QoS Identifier, which selects a standardized QoS profile (delay budget, error rate, priority). |
| **TSN** | Time-Sensitive Networking: IEEE 802.1 standards that provide time synchronization and bounded-latency scheduling on Ethernet. |
| **MEC** | Multi-access Edge Computing: application hosting near the radio network. |
| **TDD** | Time-Division Duplex: uplink and downlink share one frequency and alternate in time. |
| **RedCap** | Reduced Capability NR devices (3GPP Release 17) with lower complexity and cost than full NR devices. |

### Why Private Wireless

**Drivers**

- Flexible layout: machines and lines can be reconfigured without recabling.
- Mobility: vehicles and robots roam across a large site without session loss.
- Control over performance: dedicated spectrum or managed resources reduce contention from unrelated users.
- Security and data sovereignty: authentication by SIM or certificate, and local user plane breakout, keep production data on site.
- Single converged network: voice, video, IoT, and control traffic share one managed infrastructure with differentiated QoS.
- Coverage of difficult environments: large metal-rich halls, outdoor yards, and mines.

**Costs and risks**

- Spectrum access, licensing, and planning effort.
- Specialist skills for radio planning, core operation, and lifecycle management.
- Immature or limited device ecosystem for some industrial interfaces.
- Dependence on a vendor ecosystem and support model.
- Wireless is probabilistic, so hard real-time cyclic control requires careful engineering and cannot replace safety-rated wired functions.

### Technology Comparison

| Aspect | Wired industrial Ethernet | Wi-Fi 6/6E/7 | Private 5G | Low-power wide-area (for example LoRaWAN) |
| --- | --- | --- | --- | --- |
| Access method | Dedicated cable | Contention-based with some scheduling (OFDMA) | Scheduled by base station | Mostly random access |
| Spectrum | None | Unlicensed | Licensed, shared-access, or unlicensed (NR-U) | Unlicensed |
| Mobility | None | Roaming between access points, with variable interruption | Handover designed in, with a mobility-interruption target near zero in advanced modes | Limited |
| Determinism | Highest | Best effort, improving with scheduling features | Scheduled, QoS-differentiated, tunable | Low |
| Authentication | Port security, 802.1X | WPA3, 802.1X | SIM or certificate-based, native | Network and application keys |
| Slicing and QoS | VLAN, TSN | Access categories, limited | Slices, 5QI flows | None |
| Typical role | Fixed control backbone | Mobile and flexible connectivity | Mobile control, AGVs, wireless I/O, high device density | Low-rate sensing |
| Planning effort | Cabling | Moderate | Higher (RF, core, spectrum) | Low |

> The wireless choice is rarely exclusive. Many plants use wired connections for safety and fixed hard real-time control, Wi-Fi for general mobility, and private 5G where determinism, mobility, security, or density justify it.

### Standards Foundation

| 3GPP release | Industrial relevance (summary) |
| --- | --- |
| Release 15 | First 5G NR specification: standalone and non-standalone modes, flexible numerology, mini-slots, basic URLLC features. |
| Release 16 | URLLC enhancements, 5G integration with TSN (5GS as a virtual TSN bridge), 5G LAN-type services, Non-Public Networks (SNPN and PNPN), NR-U (unlicensed), industrial IoT features, positioning, and low-interruption handover. |
| Release 17 | RedCap devices, further IIoT and URLLC enhancements, NPN enhancements, positioning enhancements, and NR above 52.6 GHz. |
| Release 18 and later | 5G-Advanced: further enhancements to latency, reliability, mobility, positioning, and energy efficiency [Unverified: exact feature availability in products varies, and later release content should be checked against current 3GPP documents]. |

Key specifications and bodies:

- **3GPP TS 22.104:** service requirements for cyber-physical control applications in vertical domains.
- **3GPP TS 23.501 / 23.502:** 5G system architecture and procedures, including NPN, slicing, and TSN integration.
- **3GPP TS 33.501:** 5G security architecture.
- **3GPP TS 38.300 / 38.306:** NR overall description and UE capabilities.
- **3GPP TR 38.901:** channel models, including indoor factory (InF) scenarios.
- **5G-ACIA:** the 5G Alliance for Connected Industries and Automation, which publishes industrial requirements and integration guidance.
- **IEC 62443:** the industrial cybersecurity series.
- **IEC/IEEE 60802:** the TSN profile for industrial automation.

Device and network products implement only a subset of a release's features at any time. Check feature-level support, not the release number alone.

### Reference Architecture

The architectural principle for factory deployments is to **keep the user plane and the core's essential functions on site**. That keeps latency low and lets production continue if the wide-area link or an operator service is unavailable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img">

<title>Private 5G Deployment Models (svg_diagram)</title>

<rect width="780" height="340" fill="`#ffffff`" />

<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Private 5G Deployment Models (svg_diagram)</text>

<text x="215" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Standalone SNPN</text>

<text x="425" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Hybrid (local UPF)</text>

<text x="635" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Slice on public network</text>

<text x="20" y="123" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#333333`">Radio</text>

<text x="20" y="173" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#333333`">Control plane</text>

<text x="20" y="223" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#333333`">User plane</text>

<text x="20" y="273" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#333333`">Spectrum</text>

<rect x="115" y="100" width="200" height="40" rx="6" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="215" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Enterprise gNBs on site</text>

<rect x="115" y="150" width="200" height="40" rx="6" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="215" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">On-site 5G core</text>

<rect x="115" y="200" width="200" height="40" rx="6" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="215" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">On-site UPF</text>

<rect x="115" y="250" width="200" height="40" rx="6" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="215" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Local or shared licence</text>

<rect x="325" y="100" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="425" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator radio on site</text>

<rect x="325" y="150" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="425" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator core</text>

<rect x="325" y="200" width="200" height="40" rx="6" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="425" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">On-site UPF breakout</text>

<rect x="325" y="250" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="425" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator spectrum</text>

<rect x="535" y="100" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="635" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Public or indoor radio</text>

<rect x="535" y="150" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="635" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator core</text>

<rect x="535" y="200" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="635" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator-hosted UPF</text>

<rect x="535" y="250" width="200" height="40" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="635" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Operator spectrum</text>

<rect x="115" y="312" width="14" height="14" fill="`#e8f4ea`" stroke="`#2e7d32`" stroke-width="2" />

<text x="136" y="324" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Owned or controlled by the enterprise</text>

<rect x="395" y="312" width="14" height="14" fill="`#e3f2fd`" stroke="`#1565c0`" stroke-width="2" />

<text x="416" y="324" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Owned or operated by a mobile operator</text>

</svg>

```mermaid
flowchart TB
    subgraph FIELD["Field and Machine Level"]
        PLC["PLC"]
        RIO["Remote I/O"]
        AGV["AGV and AMR fleet"]
        CAM["Machine vision"]
        SENS["IoT sensors"]
    end
    subgraph UEL["Device Connectivity"]
        CPE["Industrial 5G gateway - Ethernet to 5G"]
        MOD["Embedded 5G modules"]
    end
    subgraph RAN["Radio Access Network"]
        RU["Radio units - indoor and outdoor"]
        DU["DU and CU - gNB"]
        SYNC["PTP grandmaster and GNSS"]
    end
    subgraph CORE["On-site 5G Core"]
        AMF["AMF - access and mobility"]
        SMF["SMF - sessions"]
        UPF["UPF - local breakout"]
        UDM["UDM, AUSF - subscriber and auth"]
        PCF["PCF, NSSF - policy and slicing"]
    end
    subgraph OT["OT and Edge"]
        SW["Industrial switch - firewall"]
        SCADA["SCADA and HMI"]
        EDGE["Edge compute - MEC, vision AI"]
        HIST["Historian"]
    end
    subgraph IT["Enterprise and Cloud"]
        MES["MES and ERP"]
        CLOUD["Cloud analytics and management"]
    end
    PLC --- CPE
    RIO --- CPE
    CAM --- CPE
    AGV --- MOD
    SENS --- MOD
    CPE -. "radio link" .- RU
    MOD -. "radio link" .- RU
    RU --- DU
    SYNC --- DU
    DU --- AMF
    DU --- UPF
    AMF --- SMF
    SMF --- UPF
    AMF --- UDM
    SMF --- PCF
    UPF --- SW
    SW --- SCADA
    SW --- EDGE
    SW --- HIST
    SW -. "controlled conduit" .-> MES
    HIST --> CLOUD
```

### Deployment Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Standalone SNPN, on-site core** | Enterprise or integrator runs RAN and core on site, using locally licensed or shared-access spectrum. | Maximum control, local autonomy, data stays on site. | Highest operational responsibility and skill requirement. |
| **Managed private network** | A vendor or operator designs, deploys, and operates the same on-site equipment as a service. | Faster start, outsourced operations. | Contractual dependence, support and change-control processes must be agreed. |
| **Hybrid: operator RAN and spectrum with local UPF** | Operator provides radio and core control. A local UPF keeps user traffic on site. | Uses operator spectrum, low latency for local traffic. | Control-plane dependence on the operator, and the loss of the operator link may affect new sessions. |
| **Slice on public network (PNPN)** | Dedicated slice or DNN on the public network, with no on-site equipment beyond devices. | Lowest capex, fast rollout. | Least control over latency, availability, and data location. |
| **Neutral host or shared infrastructure** | Multiple tenants share infrastructure. | Cost sharing in large campuses or ports. | Requires clear slicing, isolation, and SLA arrangements. |

```mermaid
flowchart TD
    A["Wireless requirement"] --> B{"Deterministic latency and data kept on site?"}
    B -->|No| C["Slice on public network or Wi-Fi"]
    B -->|Yes| D{"Must keep running if WAN or operator fails?"}
    D -->|Yes| E["Standalone SNPN with on-site core"]
    D -->|No| F{"Own spectrum or licence available?"}
    F -->|Yes| E
    F -->|No| G["Hybrid: operator radio with local UPF"]
    E --> H{"In-house RF and core skills?"}
    H -->|No| I["Managed private network service"]
    H -->|Yes| J["Self-operated private network"]
    G --> K["Define SLA, failure modes, and escalation with operator"]
    I --> K
    J --> L["Plan RF, core redundancy, security, operations"]
    K --> L
```

### Spectrum and Regulation

Spectrum availability is the first gating item. Models differ by country, so confirm current rules with the national regulator.

| Access model | Typical examples (verify current rules) | Notes |
| --- | --- | --- |
| Dedicated local licence | Local industrial licences in several European countries, local 5G licences in Japan | Predictable interference environment, administrative cost. |
| Tiered shared access | US CBRS in the 3.55 to 3.7 GHz range (band n48), managed by a Spectrum Access System | No guaranteed protection from higher-tier users, and incumbent protection can change channel availability. |
| Shared-access licence from the regulator | UK Shared Access licences (several bands) | Local, low-cost, scope limited to the licensed area and power. |
| Leased from a mobile operator | Contractual local use of operator spectrum | Operator-defined terms and exit options. |
| Unlicensed (NR-U) | 5 GHz and 6 GHz bands where permitted | Contention and regulatory power limits apply, so determinism is weaker. |

Frequently used NR bands for industrial private networks are in the 3.3 to 4.2 GHz mid-band (for example n77 and n78), 2.3 GHz, 2.6 GHz, and in some regions mmWave bands such as 26 and 28 GHz. Mid-band offers the best balance of coverage and capacity. mmWave offers very high capacity but short range and a strong need for line of sight.

Coexistence matters. In TDD systems, adjacent networks with different uplink/downlink patterns can cause severe cross-link interference, so frame structure choices may need to align with neighboring networks [Inference: the required coordination depends on band and local rules].

### Radio Fundamentals for Planning

#### Numerology and Slot Timing

NR uses scalable subcarrier spacing (SCS):

$$\Delta f = 15 \cdot 2^{\mu}\ \text{kHz}, \qquad T_{slot} = \frac{1}{2^{\mu}}\ \text{ms}$$

where $\mu$ is the numerology index. For mid-band TDD at $\mu=1$, the SCS is 30 kHz and a slot lasts 0.5 ms (14 OFDM symbols). Shorter slots reduce scheduling granularity delay. A slot can also be subdivided by mini-slot scheduling (2, 4, or 7 symbol allocations) for lower latency.

#### TDD Frame Pattern

The uplink/downlink pattern decides capacity direction and latency. Industrial traffic (camera streams, sensor data, PLC outputs from field devices) is often uplink-heavy, unlike consumer traffic.

| Pattern (30 kHz SCS) | Period | Special-slot split (DL:Guard:UL symbols) | DL share | UL share | Guard share |
| --- | --- | --- | --- | --- | --- |
| DDDSU | 2.5 ms | 6:4:4 | 68.6% | 25.7% | 5.7% |
| DSUUU | 2.5 ms | 6:4:4 | 28.6% | 65.7% | 5.7% |

**Calculation (DDDSU):** a period has 5 slots of 14 symbols, so 70 symbols. DL symbols are $3 \times 14 + 6 = 48$ (68.6%). UL symbols are $1 \times 14 + 4 = 18$ (25.7%). Guard symbols are 4 (5.7%).

With a single uplink slot every 2.5 ms, a device that has just missed its uplink opportunity may wait up to roughly 2.5 ms before transmitting. Uplink-rich patterns, shorter periods, and configured-grant (pre-allocated) uplink resources reduce this wait. The trade-off is lower downlink capacity.

#### Peak Rate Estimation

3GPP TS 38.306 gives the approximate peak data rate:

$$R \approx \nu \cdot Q_m \cdot f \cdot R_{max} \cdot \frac{12 \cdot N_{PRB}}{T_s}\cdot(1-OH)$$

where $\nu$ is the number of MIMO layers, $Q_m$ is bits per modulation symbol, $f$ is a scaling factor (1 for the common case), $R_{max}=948/1024$, $N_{PRB}$ is the number of resource blocks, $T_s = \frac{10^{-3}}{14 \cdot 2^{\mu}}$ s is the average symbol duration, and $OH$ is the overhead fraction (about 0.14 for FR1 downlink and 0.08 for FR1 uplink).

**Example:** 100 MHz at 30 kHz SCS has $N_{PRB}=273$ and $T_s = 35.71\ \mu s$, so $12 N_{PRB}/T_s \approx 91.7 \times 10^{6}$.

- Downlink with 4 layers and 256-QAM ($Q_m=8$): $R \approx 4 \cdot 8 \cdot 0.9258 \cdot 91.7\times10^{6} \cdot 0.86 \approx 2.34$ Gb/s of instantaneous rate. DDDSU applies a downlink share of 68.6%, which gives about 1.60 Gb/s average.
- Uplink with 1 layer and 64-QAM ($Q_m=6$): $R \approx 1 \cdot 6 \cdot 0.9258 \cdot 91.7\times10^{6} \cdot 0.92 \approx 469$ Mb/s of instantaneous rate. DDDSU gives about 120 Mb/s average, and DSUUU gives about 308 Mb/s.

These are theoretical ceilings. Real throughput is lower because of channel conditions, device capability, scheduling, and shared users. Many industrial devices have fewer antennas and layers than the example assumes.

#### Path Loss and Coverage

Free-space path loss with distance $d$ in km and frequency $f$ in MHz:

$$FSPL = 20\log_{10}(d) + 20\log_{10}(f) + 32.44\ \text{dB}$$

At 3800 MHz and 100 m, $FSPL = -20 + 71.60 + 32.44 \approx 84.0$ dB. Factories add obstruction loss from machines, racking, and walls, so a log-distance model is used for first-pass estimates:

$$PL(d) = PL(1\,\text{m}) + 10\,n\log_{10}(d)$$

where $n$ is the path-loss exponent ($n=2$ in free space, commonly higher in cluttered indoor industrial halls). 3GPP TR 38.901 defines factory channel models (sparse or dense clutter, low or high base station height) for more rigorous planning. A site survey followed by a predictive tool and a measured validation is the normal process.

#### Link Budget

$$MAPL = P_{tx} + G_{tx} + G_{rx} - S_{rx} - M_{shadow} - L_{other}$$

where $MAPL$ is maximum allowable path loss, $P_{tx}$ is transmit power, $G_{tx}$ and $G_{rx}$ are antenna gains, $S_{rx}$ is receiver sensitivity, $M_{shadow}$ is the shadow-fading margin, and $L_{other}$ covers body loss, penetration, and similar losses. Receiver sensitivity follows from thermal noise:

$$S_{rx} = -174 + 10\log_{10}(B) + NF + SINR_{req}\ \ [\text{dBm}]$$

where $B$ is bandwidth in Hz, $NF$ is the receiver noise figure, and $SINR_{req}$ is the required signal-to-interference-plus-noise ratio for the target modulation and coding.

#### Capacity Upper Bound

Shannon's bound gives a theoretical ceiling per link:

$$C = B\log_2(1+SINR)$$

For $B=100$ MHz and $SINR=20$ dB (a linear ratio of 100), $C \approx 100\times10^6 \cdot 6.66 \approx 666$ Mb/s. Practical systems achieve a fraction of this.

### Quality of Service, Slicing, and Latency

#### QoS Model

5G assigns traffic to **QoS flows** within a PDU session. Each flow maps to a 5QI that defines a packet delay budget, packet error rate, priority, and whether bandwidth is guaranteed.

| Category | Typical use | Notes |
| --- | --- | --- |
| Non-GBR (for example the default best-effort 5QI 9) | HMI, web, logging | No guaranteed bit rate. |
| GBR | Video, continuous streams | Reserves resources. |
| Delay-critical GBR | Discrete automation and similar control traffic (for example 5QI 82 and 83) | Delay budgets of roughly 10 ms in the standardized tables. Confirm values in the current TS 23.501 table. |

Policy is applied by the PCF, and flows are mapped from packet filters (IP 5-tuple or Ethernet fields) to QoS rules in the UE and UPF.

#### Network Slicing

Slices let one physical network offer isolated service profiles.

| Slice (example SST) | Typical content | Characteristics |
| --- | --- | --- |
| eMBB-type (SST 1) | Video, AR, bulk data | High throughput, moderate latency. |
| URLLC-type (SST 2) | PLC and I/O traffic, motion-related signals | Low latency, high reliability, reserved resources. |
| MIoT-type (SST 3) | Sensors | Many devices, low rate. |

Slices can be separated by dedicated radio resource shares, separate UPFs, and separate DNNs mapped to separate VLANs or VRFs toward the OT network.

#### Latency Budget

For a request-response loop between a device and a controller:

$$T_{loop} = t_{dev} + t_{UL} + t_{RAN} + t_{UPF} + t_{N6} + t_{app} + t_{DL}' + t_{dev}' + J_{max} \le T_{deadline}$$

where $t_{dev}$ is device processing, $t_{UL}$ and $t_{DL}$ are uplink and downlink air-interface delays (including scheduling wait), $t_{RAN}$ is gNB and transport processing, $t_{UPF}$ is user-plane forwarding, $t_{N6}$ is the OT-side switching delay, $t_{app}$ is the controller processing time, and $J_{max}$ is the worst-case jitter margin.

**Illustrative budget (round trip):**

| Component | Delay (ms) |
| --- | --- |
| UE application and modem | 0.3 |
| Uplink air interface, including scheduling | 1.5 |
| gNB and transport | 0.4 |
| UPF | 0.2 |
| N6 switching | 0.1 |
| PLC task | 1.0 |
| Return path switching and UPF | 0.3 |
| gNB return | 0.4 |
| Downlink air interface | 1.2 |
| UE modem and application | 0.3 |
| **Subtotal** | **5.7** |
| Jitter margin | 2.0 |
| **Total** | **7.7** |

Against a 10 ms deadline, the margin is 2.3 ms. These numbers are illustrative and depend on configuration, load, and devices, so measure them on the actual system.

### Reliability and Availability

Reliability at the packet level and availability at the system level are different quantities.

**Packet level:** if packets are lost independently with probability $p$, the probability that $k$ consecutive cycles fail is approximately:

$$P_k \approx p^k$$

A control application tolerates a limited number of missed cycles, called the **survival time**, for example a watchdog or data-hold factor $k$ times the update interval.

**System level:** availability of a component is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent redundant paths:

$$A_{parallel} = 1 - (1-A_1)(1-A_2)$$

**Example:** two independent paths with $A_1 = A_2 = 0.999$ give $A_{parallel} = 1 - 0.001^2 = 0.999999$ (about 31.5 seconds of expected downtime per year). Independence is rarely perfect, because shared power, shared radio environment, or a common core produces correlated failures.

Redundancy options for private 5G:

- Overlapping gNB coverage so that a failed radio unit does not create a hole.
- Dual connectivity or PDCP duplication, where the same packet is sent over two radio legs to reduce loss and handover impact.
- Redundant UPF and core with failover.
- Dual-attached devices (two modems on independent cells or networks) with a redundancy protocol at the application level.
- Redundant transport, power, and synchronization sources.

### Integrating With PLCs and Industrial Protocols

#### PDU Session Types

| Type | Description | Use |
| --- | --- | --- |
| IPv4 / IPv6 / IPv4v6 | IP connectivity | Most OT protocols over IP (OPC UA, MQTT, Modbus TCP). |
| Ethernet | The 5GS transports Ethernet frames, presenting the system as a layer-2 segment | Layer-2 industrial protocols and "5G LAN" scenarios, subject to product support. |
| Unstructured | Raw payload | Special cases. |

An industrial 5G gateway typically connects to PLCs or I/O through an Ethernet port and acts as the UE for the connected devices. Some gateways bridge a whole Ethernet segment, and others route IP.

#### Protocol Suitability

| Protocol | Over 5G | Considerations |
| --- | --- | --- |
| OPC UA (client/server) | Works well over IP | TCP-based, tolerant of moderate latency, and a good first protocol for wireless. |
| OPC UA PubSub | Works over UDP or MQTT, and over TSN-aware networks | Check multicast handling and timing requirements. |
| MQTT / Sparkplug | Works well | Broker placement affects latency and availability. |
| Modbus TCP | Works | Low rate, use timeouts and retry tuning. |
| PROFINET RT | Possible with an Ethernet-capable 5G connection | Depends on layer-2 transparency, update interval, and watchdog settings. |
| EtherNet/IP | Possible | Implicit I/O uses UDP with multicast, so verify multicast delivery and IGMP behavior. |
| EtherCAT and other very short cycle, hardware-timed protocols | Generally unsuitable as a direct over-the-air bus | Sub-millisecond cycles with on-the-fly frame processing exceed what a scheduled cellular link guarantees. Use the cell link between segments or controllers instead. |
| Safety protocols (PROFIsafe, CIP Safety, FSoE) | Possible only with the black-channel principle and device certification | See the functional safety section. |

[Inference] Whether a specific PLC and gateway pair meets an application's timing is product- and configuration-dependent. Perform a timing proof with the exact devices.

#### Time Synchronization and TSN Integration

Release 16 defines how the 5GS can act as one or more **virtual TSN bridges**:

- **DS-TT** (Device-Side TSN Translator) at the UE side and **NW-TT** (Network-Side TSN Translator) at the UPF side translate between TSN features and the 5GS.
- A **TSN Application Function (AF)** interacts with the TSN centralized network configuration to schedule streams.
- The 5GS can distribute a time reference (gPTP) so that devices on either side share a common time base.
- **Time-Sensitive Communication Assistance Information (TSCAI)** describes traffic periodicity so that the RAN can schedule resources ahead of arrival.

Typical industrial synchronization targets are in the microsecond range, for example 1 µs for demanding applications per 5G-ACIA discussion [Unverified: confirm per application]. Product support for the full TSN-integration feature set varies, so verify at the feature level.

For the radio network itself, TDD operation requires tight phase synchronization among base stations, commonly within about ±1.5 µs. Indoors, GNSS may be unavailable, so use a PTP grandmaster fed by a roof-mounted GNSS receiver, plus holdover capability.

#### Mobility and AGVs

- Handover between cells uses Xn (inter-gNB) or N2 procedures. Basic handover has a short interruption. Release 16 added Dual Active Protocol Stack (DAPS) handover to approach zero interruption where supported.
- AGV fleets benefit from overlapping coverage, tuned handover thresholds, and testing along the actual routes.
- Fleet management and navigation software typically use IP protocols (MQTT, REST, ROS 2 over DDS) and should tolerate brief delay spikes.
- Positioning using 5G reference signals (Release 16 and later) provides complementary location data. Achievable accuracy depends strongly on the environment and equipment [Inference].

#### Industrial Device Ecosystem

Not all industrial endpoints are native 5G. The typical connection options are:

- Native 5G modules inside machines, robots, and sensors.
- External industrial 5G gateways with Ethernet ports for PLCs and I/O.
- RedCap devices for mid-rate sensors, wearables, and cameras with lower cost and power than full-capability devices.

### Security

Apply IEC 62443 zones-and-conduits thinking to the cellular domain.

| Layer | Controls |
| --- | --- |
| Subscriber identity | SIM, eSIM, or credential-based authentication. SNPN scenarios can use EAP-based methods with certificates. Private key provisioning and lifecycle processes must be controlled. |
| Over-the-air | 5G-AKA or EAP authentication, ciphering and integrity protection of signaling, ciphering of user data, and optional user-plane integrity protection. Enable strong algorithms, avoid null ciphering in production. |
| Identity privacy | The subscriber permanent identifier (SUPI) is concealed on the air interface as a SUCI. |
| Core | Hardened hosts, restricted network function interfaces (service-based architecture uses mutual TLS and OAuth 2.0), segregated management network, and role-based access control. |
| User plane | Firewall at the UPF-to-OT boundary (N6), DNN-to-VLAN segregation, deny-by-default rules between slices and between the cellular domain and critical OT zones. |
| Devices | Inventory of every UE, SIM binding to device (IMEI lock) where appropriate, and quarantine of unknown devices. |
| Operations | Patch management, backup of configuration and subscriber data, logging to a central system, intrusion detection on N6, and physical protection of radio equipment. |
| Supply chain | Vendor security assurance, software provenance, and update signing. |

Network identification matters. A test or internal PLMN code (the 999 mobile country code is reserved for internal use) must not be used where it could interfere with public networks, and production identity assignment follows national regulator rules.

### Functional Safety Boundary

Safety functions (emergency stop, safe torque off, light curtains, safety interlocks) are governed by standards such as IEC 61508, IEC 61511 for the process industry, and ISO 13849 and IEC 62061 for machinery. Wireless links can carry safety communication only through the **black channel** principle with certified safety protocol stacks (for example PROFIsafe or CIP Safety), which detect errors, delay, and loss. The safety function then reacts by moving to a safe state. This requires the wireless performance to stay within the safety function's response-time budget and a documented analysis. Practical guidance:

- Keep emergency-stop circuits hardwired unless a certified, risk-assessed wireless safety solution is used.
- The safe state on communication loss must not depend on the wireless network functioning.
- Treat private 5G as a non-safe transport and certify the safety function end to end, not the network alone.

### Planning and Rollout Process

```mermaid
flowchart LR
    A["Requirements: use cases, latency, reliability, devices"] --> B["Site survey: layout, materials, interference"]
    B --> C["Spectrum and licence decision"]
    C --> D["RF design: coverage and capacity prediction"]
    D --> E["Architecture: core, UPF, slices, redundancy"]
    E --> F["Security and OT integration design"]
    F --> G["Lab proof with real PLCs and devices"]
    G --> H["Pilot on a non-critical area"]
    H --> I["Measurement and tuning"]
    I --> J["Staged production rollout"]
    J --> K["Operations: monitoring, change control, lifecycle"]
    I -->|fails targets| D
    G -->|fails timing| E
```

**Requirement capture template**

| Question | Why it matters |
| --- | --- |
| What are the cycle times, deadlines, and survival times of each application? | Defines slice, scheduling, and frame-structure requirements. |
| Uplink or downlink dominant? | Drives the TDD pattern. |
| How many devices, and what data rates? | Drives cell count and core sizing. |
| What must keep working if the WAN or core fails? | Decides on-site core and redundancy. |
| Which devices are native 5G and which need gateways? | Determines device cost and integration effort. |
| What coverage areas, including outdoors and metal-rich zones? | Drives radio unit placement. |
| Which safety functions are involved? | Defines the wireless boundary. |
| Who operates the network? | Decides on managed service or in-house skills. |

### Worked Example 1: Link Budget and Cell Count Calculator

This script estimates the uplink-limited cell range and the number of cells for a floor area. It uses the log-distance model described earlier, with assumed parameters.

```python
#!/usr/bin/env python3
"""Uplink-limited coverage estimate for an indoor factory small cell.
Illustrative first-pass model only. Validate with a site survey."""
import math

# ---- Assumptions (adjust to your equipment and site) ----
FREQ_MHZ = 3800.0        # carrier frequency
UE_TX_DBM = 23.0         # UE transmit power
UE_GAIN_DBI = 0.0
GNB_GAIN_DBI = 5.0
BW_HZ = 20e6             # uplink bandwidth allocated to a device
GNB_NF_DB = 5.0          # base station noise figure
SINR_REQ_DB = 5.0        # required SINR for target MCS
SHADOW_MARGIN_DB = 8.0
OTHER_LOSS_DB = 3.0      # body, penetration, connector losses
PATHLOSS_EXP = 3.0       # cluttered indoor industrial environment
FLOOR_AREA_M2 = 120000.0
USABLE_AREA_FRACTION = 0.6   # allowance for overlap and edge effects

# ---- Calculation ----
fspl_1m = 20 * math.log10(FREQ_MHZ) + 32.44 - 60.0     # dB at 1 m
noise_dbm = -174.0 + 10 * math.log10(BW_HZ) + GNB_NF_DB
sensitivity_dbm = noise_dbm + SINR_REQ_DB
mapl_db = (UE_TX_DBM + UE_GAIN_DBI + GNB_GAIN_DBI
           - sensitivity_dbm - SHADOW_MARGIN_DB - OTHER_LOSS_DB)
range_m = 10 ** ((mapl_db - fspl_1m) / (10 * PATHLOSS_EXP))
cell_area = math.pi * range_m ** 2
cells = math.ceil(FLOOR_AREA_M2 / (cell_area * USABLE_AREA_FRACTION))

print(f"FSPL at 1 m (dB): {fspl_1m:.2f}")
print(f"Thermal noise (dBm): {noise_dbm:.2f}")
print(f"Receiver sensitivity (dBm): {sensitivity_dbm:.2f}")
print(f"Max allowable path loss (dB): {mapl_db:.2f}")
print(f"Max range (m): {range_m:.1f}")
print(f"Circular coverage area (thousand m2): {cell_area / 1000:.1f}")
print(f"Minimum cells (coverage only, "
      f"{USABLE_AREA_FRACTION:.0%} usable area): {cells}")
```

**Output** (computed from the stated assumptions):

```text
FSPL at 1 m (dB): 44.04
Thermal noise (dBm): -95.99
Receiver sensitivity (dBm): -90.99
Max allowable path loss (dB): 107.99
Max range (m): 135.5
Circular coverage area (thousand m2): 57.6
Minimum cells (coverage only, 60% usable area): 4
```

The result is a coverage-only minimum. Capacity (number of devices and offered traffic), redundancy overlap, line-of-sight obstructions, and uplink-limited AGV routes usually raise the cell count. Treat the output as an input to a proper predictive RF design.

### Worked Example 2: Illustrative Core Configuration

The following snippets show the shape of an open-source 5G core configuration (Open5GS-style YAML) with a dedicated data network name and two slices. They are a lab and learning example. Parameter names and structure differ across versions and products, so check the documentation of the release you use.

```yaml
# amf.yaml (excerpt) - access and mobility, slice support
amf:
  ngap:
    server:
      - address: 10.10.0.10          # N2 interface toward gNBs
  guami:
    - plmn_id: { mcc: 999, mnc: 70 }  # internal-use test PLMN only
      amf_id: { region: 2, set: 1 }
  tai:
    - plmn_id: { mcc: 999, mnc: 70 }
      tac: 1
  plmn_support:
    - plmn_id: { mcc: 999, mnc: 70 }
      s_nssai:
        - sst: 1                     # eMBB-type slice (video, HMI)
        - sst: 2                     # URLLC-type slice (control traffic)
  security:
    integrity_order: [ NIA2, NIA1 ]  # no null integrity
    ciphering_order: [ NEA2, NEA1 ]  # no null ciphering
```

```yaml
# upf.yaml (excerpt) - local user plane breakout
upf:
  pfcp:
    server:
      - address: 10.10.0.20          # N4 toward SMF
  gtpu:
    server:
      - address: 10.10.0.20          # N3 toward gNBs
  session:
    - subnet: 10.45.0.0/16
      gateway: 10.45.0.1
      dnn: factory                   # mapped to an OT VLAN by the host network
```

Subscriber provisioning (placeholders only; use the secure provisioning process of your vendor):

```bash
open5gs-dbctl add <IMSI> <K_32_HEX> <OPC_32_HEX>
```

**Design notes**

- The UPF N6 side connects to an OT-facing interface through a firewall. The DNN `factory` maps to a dedicated VLAN or VRF, so cellular devices can reach only the OT zones that policy allows.
- Never reuse documentation or demo keys in production. Generate keys and OPc values per SIM, store them in a protected system, and control their lifecycle.
- Disable null ciphering and integrity algorithms except for controlled lab tests.
- A production core needs redundancy, monitoring, backups, and licensed or supported software.

### Worked Example 3: Survival Time and Update Cycle

**Scenario:** a PROFINET-style I/O connection runs across a private 5G link with a 16 ms update cycle and a data-hold (watchdog) factor of 3, so the application tolerates two consecutive missed updates and trips on the third. The watchdog time is $16 \times 3 = 48$ ms.

If packet losses were independent with per-cycle loss probability $p$, the expected time to a watchdog trip is:

$$MTTF \approx \frac{1}{N_{cycles/h}\cdot p^{k}}, \qquad N_{cycles/h} = \frac{3600}{T_{cycle}}$$

```python
#!/usr/bin/env python3
"""Expected time to watchdog trip under an independent-loss assumption."""

def mttf_hours(cycle_s, loss_prob, hold_factor):
    cycles_per_hour = 3600.0 / cycle_s
    trip_prob_per_cycle = loss_prob ** hold_factor
    return 1.0 / (cycles_per_hour * trip_prob_per_cycle)

CYCLE_S = 0.016   # 16 ms update interval
HOLD = 3          # trips on the 3rd consecutive loss

for p in (1e-2, 1e-3, 1e-4):
    print(f"p={p:.0e}  MTTF={mttf_hours(CYCLE_S, p, HOLD):,.1f} h")
```

**Output:**

```text
p=1e-02  MTTF=4.4 h
p=1e-03  MTTF=4,444.4 h
p=1e-04  MTTF=4,444,444.4 h
```

At $p = 10^{-3}$, the expected interval between trips is roughly 4,444 hours, about 185 days. At $p = 10^{-2}$ the line would trip several times per shift. Real wireless losses are bursty and correlated (fades, handovers, interference), so the independence assumption is optimistic [Inference]. Use measured loss and delay distributions, not averages, and set watchdog factors from measured worst-case burst lengths plus margin.

### Worked Example 4: Acceptance Measurements

Run these from a laptop or device connected through the 5G gateway to a measurement host on the OT side. Adjust addresses and rates to your design.

Latency distribution with a small-packet probe every 10 ms (the interval needs root privileges):

```bash
sudo ping -i 0.01 -c 20000 -s 64 10.20.0.50 | tail -n 3
```

**Output** (illustrative, deployment dependent):

```text
--- 10.20.0.50 ping statistics ---
20000 packets transmitted, 20000 received, 0% packet loss, time 200411ms
rtt min/avg/max/mdev = 3.912/5.208/17.640/1.103 ms
```

Uplink UDP stream rate and loss with iperf3 (server on the OT side):

```bash
# On the OT-side host
iperf3 -s

# On the device behind the 5G gateway: 20 Mb/s UDP uplink for 5 minutes
iperf3 -c 10.20.0.50 -u -b 20M -t 300 -l 1200 --get-server-output
```

**Reading the results:** look at the maximum and the 99.9th and 99.999th percentile latency, the lost-packet count, and jitter, not the mean. An application with a 10 ms deadline fails on the tail, not on the average. Repeat the tests:

- At different times of day and under full production load, including interfering equipment (welding, drives, other wireless).
- Along AGV routes with handovers.
- During planned failure tests (radio unit off, core failover, backhaul disconnect).
- For hours or days for the highest-criticality applications.

### Worked Example 5: Device Attach and Session Setup

```mermaid
sequenceDiagram
    participant UE as Industrial 5G gateway (UE)
    participant GNB as gNB
    participant AMF as AMF
    participant AUSF as AUSF and UDM
    participant SMF as SMF
    participant UPF as UPF
    participant PLC as PLC on OT network
    UE->>GNB: Random access and RRC setup
    GNB->>AMF: Initial UE message (registration request, SUCI, requested slice)
    AMF->>AUSF: Authentication request
    AUSF-->>AMF: Authentication vector
    AMF->>UE: Authentication challenge
    UE-->>AMF: Response
    AMF->>UE: Security mode command, registration accept (allowed slices)
    UE->>AMF: PDU session request (DNN factory, S-NSSAI URLLC-type)
    AMF->>SMF: Create session context
    SMF->>UPF: Session establishment (N4), QoS rules
    SMF-->>AMF: Session accepted
    AMF-->>GNB: Resource setup (QoS flows)
    GNB-->>UE: RRC reconfiguration with QoS flows
    UE->>UPF: User traffic
    UPF->>PLC: Forwarded to the OT network
```

### Operations and Monitoring

| Domain | Key indicators |
| --- | --- |
| Radio | RSRP, RSRQ, SINR, BLER, uplink and downlink PRB utilization, interference level, handover success rate and interruption time. |
| Core | Registration and session success rate, UPF throughput and packet drops, signaling load, resource utilization. |
| Service | One-way and round-trip latency percentiles, jitter, packet loss, cycle-time violations in the PLC, watchdog events. |
| Devices | Attach state, signal quality, firmware version, SIM state. |
| Synchronization | PTP offset, holdover state, GNSS status. |
| Security | Authentication failures, unknown devices, N6 firewall hits, configuration changes. |

Define alarm thresholds from the application's tolerances, with trend monitoring to catch slow degradation (for example rising interference). Keep a radio-environment baseline taken at commissioning to compare against later. Correlate PLC diagnostics (I/O device failures, cycle jitter) with network events during troubleshooting.

### Business Case

A simple payback estimate:

$$T_{payback} = \frac{C_{capex}}{S_{annual} - C_{opex}}$$

where $C_{capex}$ is the upfront investment (radio, core, devices, integration, survey), $S_{annual}$ is the annual benefit (reduced cabling and rework, higher AGV utilization, reduced downtime, avoided separate networks), and $C_{opex}$ is annual running cost (support, spectrum fees, operations staff). Include device replacement or gateway costs and the cost of delays in a limited device ecosystem. Compare against upgraded Wi-Fi and wired alternatives for each use case on its own.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Occasional large latency spikes on a cyclic link | Uplink scheduling wait, interference, or handover | Use configured-grant uplink, adjust the TDD pattern, improve cell overlap, tune handover parameters. |
| Poor uplink throughput for cameras | Downlink-heavy TDD pattern | Use an uplink-oriented pattern after checking neighbor and regulatory constraints. |
| PLC watchdog trips after handover | Short interruption or reordering exceeds the survival time | Enable low-interruption handover where supported, increase the data-hold factor within process tolerance, add dual connectivity. |
| Multicast-based protocol fails across the 5G link | Multicast not forwarded or filtered by the gateway or UPF | Verify multicast and IGMP handling, or use unicast alternatives. |
| Layer-2 protocol does not pass | IP-only PDU session or gateway in routed mode | Use an Ethernet PDU session or a bridging gateway where supported, and test the exact protocol. |
| Coverage holes behind racking or machinery | Predictive model ignored clutter | Add radio units, change antenna placement, validate with measurement. |
| Interference from adjacent networks | Mismatched TDD patterns or poor synchronization | Align frame structure and phase synchronization, coordinate with neighbors. |
| Time offset between cells | PTP or GNSS fault | Monitor offset, use a holdover-capable grandmaster, install redundant sync sources. |
| Production stops during a WAN outage | Core or licensing dependent on a remote site | Use an on-site core, local license servers, and test WAN-down behavior. |
| Unauthorized device attached | Weak SIM provisioning or lifecycle control | Enforce SIM-to-device binding, inventory, and quarantine procedures. |
| Capacity shortfall after rollout | Underestimated device count or traffic growth | Plan headroom, monitor PRB utilization, and reserve slice resources. |
| Vendor ecosystem gaps | Device lacks the required release feature | Verify features at the product level during procurement, and plan gateway-based workarounds. |

### Best Practices

- Start from application requirements (cycle time, deadline, survival time, reliability), and select technology per use case.
- Keep the user plane and essential core functions on site for control applications, and design for operation without the WAN.
- Keep emergency-stop and other safety functions hardwired unless a certified wireless safety design exists.
- Choose the TDD pattern deliberately, and validate it against neighboring networks and regulatory limits.
- Plan synchronization (PTP with GNSS and holdover) as a first-class element.
- Segment with slices, DNNs, VLANs or VRFs, and a firewall at the user-plane boundary, following IEC 62443 concepts.
- Prove timing with the real PLCs, gateways, and protocols in a lab before rollout, and test tail latency and burst loss, not averages.
- Provide redundancy at radio, core, transport, power, and (where needed) device level, and test every failure mode.
- Verify device and network feature support at the feature level and not just by release number.
- Document operations: monitoring, change control, patching, backups, SIM lifecycle, and vendor escalation.
- Pilot on a non-critical area first and keep a wired fallback during early operation.

**Key Points**

- Private 5G delivers scheduled, secure, mobile-capable wireless connectivity for factories, and complements wired and Wi-Fi networks rather than replacing them everywhere.
- Deployment ranges from fully on-site standalone SNPNs to slices on public networks. Control, autonomy, and latency improve as more of the radio, core, and user plane are located on site.
- Spectrum access is the first gating decision, and rules vary by country and band.
- Performance depends on engineering choices: numerology, TDD pattern, configured grants, cell placement, QoS flows, and slicing.
- 3GPP Release 16 and later add URLLC, NPN, 5G LAN, and TSN integration, but product support differs, so verify features individually.
- Design for the tail: latency percentiles, burst losses, handover interruptions, and watchdog settings decide whether control applications run reliably.
- Safety functions use certified protocols over a black channel or remain hardwired, and the wireless network is not itself a safety device.
- Security spans SIM and credential management, over-the-air protection, core hardening, and OT boundary firewalls.

**Conclusion**

Private 5G gives industrial operators a wireless network with defined QoS, built-in authentication, native mobility, and the option to keep all data on site. Its value is greatest where mobility, flexibility, device density, or hard-to-cable environments make wired or best-effort wireless solutions inadequate. Success depends on disciplined requirements capture, careful spectrum and radio planning, measured validation against real PLC behavior, and well-defined operations and security. Teams that treat private 5G as an engineered extension of the OT network, with clear safety boundaries and tested failure modes, can adopt it incrementally without compromising control reliability.

**Related Topics**

- 3GPP Release 16, 17, and 18 industrial features (URLLC, NPN, RedCap, positioning)
- 5G-TSN integration: DS-TT, NW-TT, TSN AF, and TSCAI
- Time-Sensitive Networking and IEC/IEEE 60802 profiles
- OPC UA FX and OPC UA PubSub over wireless networks
- RF planning, channel models (TR 38.901), and site survey methods
- Spectrum regulation and shared-access models (CBRS, local licences)
- Network slicing design and policy control
- Multi-access edge computing for machine vision and robotics
- Wi-Fi 6E and Wi-Fi 7 for industrial use and coexistence with 5G
- IEC 62443 security zones and conduits for cellular networks
- Wireless functional safety and the black channel principle
- AGV and AMR fleet connectivity and handover tuning
- Open-source 5G core and RAN for lab validation (Open5GS, srsRAN, OpenAirInterface)
- Industrial 5G gateways and PLC protocol integration (PROFINET, EtherNet/IP, Modbus TCP)