## Standardization Roadmaps and Market Trends


Industrial communication evolves on two coupled timelines. The first is standardization: consensus-driven, multi-year work in bodies such as IEC, IEEE and vendor-led consortia. The second is market adoption: annual node installations shaped by vendor ecosystems, regional preferences, and machine lifecycles that often span a decade or more. This reference covers how standards are produced, what the current market data shows, where each major technology domain stands, and how to turn this into architecture decisions.

### Fundamentals of Standards-to-Market Dynamics

**Key Points**

- A standard is not a product. The usual path is: concept, project authorization, drafts, ballot, approval, conformance test specification, certified devices, and then installed base.
- Each stage can take years. The IEC/IEEE 60802 profile listing shows its first working draft (Draft 0.0) dated July 2018, and the project record shows IEEE approval in March 2026, about 7.7 years later. The clean IEC FDIS ballot closed on 2025-05-01 and IEEE SASB approval is dated 2026-03-20. [ieee802](https://1.ieee802.org/tsn/iec-ieee-60802/)
- Industrial automation has three standard types that coexist:
  - **De jure** standards (IEC, IEEE, ISO/IEC) with formal ballots.
  - **Consortium** specifications (ODVA, PI, OPC Foundation, EtherCAT Technology Group, CLPA) with conformance programs.
  - **De facto** conventions (for example, widely deployed Modbus).
- IEC 61158 and IEC 61784 already acknowledge multiple protocol families. IEC 61784 groups them into communication profile families (CPFs), for example CPF 2 (CIP), CPF 3 (PROFIBUS/PROFINET), CPF 8 (CC-Link) and CPF 12 (EtherCAT). Multi-protocol coexistence is therefore a design assumption, not an anomaly.

#### Key Standardization Bodies

| Body | Type | Relevant deliverables |
| --- | --- | --- |
| IEC (TC 65, SC 65C) | De jure | IEC 61158, IEC 61784, IEC 62443 (security), IEC/IEEE 60802 |
| IEEE 802.1 / 802.3 | De jure | TSN (802.1AS, Qbv, Qbu, Qci, CB, Qcc), single-pair Ethernet PHYs (802.3cg and others) |
| ISO/IEC JTC 1 | De jure | ISO/IEC 11801 cabling, MQTT (ISO/IEC 20922), Sparkplug (ISO/IEC 20237) |
| OPC Foundation | Consortium | OPC UA, OPC UA FX, companion specifications |
| ODVA | Consortium | EtherNet/IP, CIP, CIP Safety, CIP Security |
| PI (PROFIBUS & PROFINET International) | Consortium | PROFINET, PROFIBUS, PROFIsafe |
| EtherCAT Technology Group | Consortium | EtherCAT, Fail Safe over EtherCAT (FSoE) |
| CLPA | Consortium | CC-Link IE TSN |
| FieldComm Group | Consortium | HART, FDI |
| IO-Link Community | Consortium | IO-Link (IEC 61131-9), IO-Link Wireless |
| 3GPP / 5G-ACIA | Telecom / industry | 5G specifications and industrial requirements |
| IDTA | Industry association | Asset Administration Shell (IEC 63278) |

### Market Overview

HMS Networks publishes an annual estimate of the share of newly installed factory-automation nodes by network type. The 2026 study reports Industrial Ethernet at 79% of new nodes worldwide, up from 76% in 2025 and from 34% when the series began in 2015, with about 7.7% average annual growth in new nodes expected over five years. The analysis combines market insight, HMS internal data and stakeholder input. Because HMS is a gateway vendor and the method is estimate-based, treat the figures as informed estimates rather than audited census data [Inference]. [hms-networks](https://www.hms-networks.com/news/news-details/15-06-2026-annual-hms-report-2026)[processonline](https://www.processonline.com.au/content/industrial-networks-buses/article/the-accelerating-decline-of-fieldbus-as-ethernet-takes-over-601812032)

#### Industrial Ethernet Share of New Nodes

The 2023 report put Ethernet at 68%, up from 66% in 2022. The 2024 report gave 71%. The 2025 and 2026 values are 76% and 79% per the sources cited above. [pressflex](https://cdn765.pressflex.net/news/fullstory.php/aid/7359/.html)[computer-automation](https://www.computer-automation.de/industrial-communication/industrial-ethernet-dominates-491892.htm)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Industrial Ethernet Share of New Nodes by HMS Report Year (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" stroke="#cbd5e0" />
<text x="320" y="26" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a202c">Industrial Ethernet Share of New Nodes (svg_diagram)</text>
<line x1="60" y1="260" x2="620" y2="260" stroke="#4a5568" />
<line x1="60" y1="160" x2="620" y2="160" stroke="#e2e8f0" />
<line x1="60" y1="60" x2="620" y2="60" stroke="#e2e8f0" />
<text x="52" y="264" font-family="sans-serif" font-size="11" text-anchor="end" fill="#1a202c">0%</text>
<text x="52" y="164" font-family="sans-serif" font-size="11" text-anchor="end" fill="#1a202c">50%</text>
<text x="52" y="64" font-family="sans-serif" font-size="11" text-anchor="end" fill="#1a202c">100%</text>
<rect x="70" y="192" width="55" height="68" fill="#2b6cb0" />
<rect x="150" y="184" width="55" height="76" fill="#2b6cb0" />
<rect x="230" y="128" width="55" height="132" fill="#2b6cb0" />
<rect x="310" y="124" width="55" height="136" fill="#2b6cb0" />
<rect x="390" y="118" width="55" height="142" fill="#2b6cb0" />
<rect x="470" y="108" width="55" height="152" fill="#2b6cb0" />
<rect x="550" y="102" width="55" height="158" fill="#2b6cb0" />
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a202c">
<text x="97" y="186">34%</text><text x="177" y="178">38%</text><text x="257" y="122">66%</text><text x="337" y="118">68%</text><text x="417" y="112">71%</text><text x="497" y="102">76%</text><text x="577" y="96">79%</text>
<text x="97" y="278">2015</text><text x="177" y="278">2016</text><text x="257" y="278">2022</text><text x="337" y="278">2023</text><text x="417" y="278">2024</text><text x="497" y="278">2025</text><text x="577" y="278">2026</text>
</g>
<text x="320" y="304" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#4a5568">Source: HMS Networks annual reports (report years 2017-2021 omitted)</text>
</svg>

#### Protocol Shares Within New Nodes

In 2026, PROFINET leads at 30%, EtherNet/IP follows at 25% (23% in 2025), and EtherCAT reaches 20% (17% in 2025). [computer-automation](https://www.computer-automation.de/industrial-communication/market-analysis--industrial-networks-industrial-ethernet-reaches-79-.htm)

| Report year | Ethernet total | PROFINET | EtherNet/IP | EtherCAT |
| --- | --- | --- | --- | --- |
| 2022 | 66% | 17% | 17% | 11% |
| 2023 | 68% | 18% | 18% | 12% |
| 2024 | 71% | 23% | 21% | 16% |
| 2025 | 76% | 27% | 23% | 17% |
| 2026 | 79% | 30% | 25% | 20% |

Sources for the earlier rows are the HMS summaries for those report years. The listed 2026 protocol shares sum to 75%, against a 79% Ethernet total. The remaining points belong to other Ethernet protocols whose individual shares were not captured in the sources reviewed [Unverified].

#### Fieldbus and Wireless

PROFIBUS remains the largest fieldbus at 4%, down from 5% the previous year, and wireless technologies account for 7% of new installations. By subtraction, total fieldbus is roughly $1 - 0.79 - 0.07 = 0.14$ (about 14%) [Inference]. This residual fieldbus share, together with wireless and other categories, is what migration and consolidation are eroding. [computer-automation](https://www.computer-automation.de/industrial-communication/market-analysis--industrial-networks-industrial-ethernet-reaches-79-.htm)

#### Regional Patterns

Europe is led by PROFINET and EtherCAT, North America by EtherNet/IP (notably automotive and discrete manufacturing), and China shows continued growth for both PROFINET and EtherCAT. European activity is also strong around APL for process automation and single-pair Ethernet for sensor-level connectivity. HMS also notes that supply chains have normalized and inventories have largely been reduced. [Market Analysis: Industrial Networks +2](https://www.computer-automation.de/industrial-communication/market-analysis--industrial-networks-industrial-ethernet-reaches-79-.htm)

#### Quantitative View

Five-year growth of new-node volume at average rate $g$ compounds as:

$$N_{t+5} = N_t (1+g)^5$$

With $g = 0.077$, the multiplier is $(1.077)^5 \approx 1.449$. Annual new-node volume would therefore be about 45% higher after five years if the HMS expectation holds.

Share saturation can be sketched with a logistic model, where $S(t)$ is the Ethernet share and $L$ is an assumed ceiling:

$$S(t) = \frac{L}{1 + e^{-k(t - t_0)}}$$

The model implies that the log-odds $\ln\frac{S}{L-S}$ grow linearly in time. The share path therefore flattens as it approaches $L$, consistent with fieldbus decline entering what HMS describes as later stages of migration. The worked example later in this document applies this to the published data.

### Time-Sensitive Networking Roadmap

Time-Sensitive Networking (TSN) is a family of IEEE 802.1 and 802.3 standards that adds deterministic latency, time synchronization and reliability to standard Ethernet bridging.

#### Core Building Blocks

| Function | Standard | Role |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS-2020 | gPTP profile of IEEE 1588 |
| Scheduled traffic | IEEE 802.1Qbv | Time-aware shaper with gate control lists |
| Frame preemption | IEEE 802.1Qbu with IEEE 802.3br | Interrupts low-priority frames |
| Per-stream filtering and policing | IEEE 802.1Qci | Protects against faulty or malicious talkers |
| Seamless redundancy | IEEE 802.1CB | Frame replication and elimination (FRER) |
| Credit-based shaping | IEEE 802.1Qav | Bandwidth shaping for AV-style streams |
| Stream configuration | IEEE 802.1Qcc | Centralized model (CNC and CUC) |
| Link security | IEEE 802.1AE | MACsec |

The 2025 community status review lists the time-aware shaper, credit-based shaper, preemption, ingress filtering and redundancy standards as established building blocks. See the next sections for how the profile layer ties them together.

#### Why Blocking Time Matters

A non-preemptable maximum-size frame can delay a scheduled frame. Worst-case blocking time on a link of rate $R$ is:

$$t_{block} = \frac{(1522 + 20) \times 8}{R}$$

where 1522 bytes is the maximum tagged frame and 20 bytes covers preamble and inter-frame gap. This gives about 123.4 µs at 100 Mbit/s and 12.3 µs at 1 Gbit/s. Guard bands in Qbv schedules or frame preemption in Qbu reduce this cost, which is why link speed and preemption support matter for short control cycles.

#### IEC/IEEE 60802: The Industrial Profile

The profile selects features, options, configurations, defaults, protocols and procedures for bridges, end stations and LANs, and also specifies YANG modules for remote procedure calls and actions. The published document carries an Edition 1.0 date of 2026-06 and includes a profile conformance statement (PCS) clause. The PCS is the mechanism by which vendors declare which profile features a device supports. [ieee](https://standards.ieee.org/ieee/60802/12698)[technickenormy](https://www.technickenormy.cz/publicdoc/iec_previews/4265403.pdf)

**Key Points**

- The profile's purpose is multi-vendor interoperability on a shared TSN infrastructure. Different application protocols (PROFINET, EtherNet/IP, OPC UA and others) can then share one converged network.
- Publication does not equal ecosystem readiness. Conformance test specifications, certified silicon and switches, and engineering tools still follow the standard.
- The profile defines a set of TSN parameters for interoperability across industrial applications, while OPC UA FX specifies open middleware but has outlined its own TSN requirements, which has sparked an interoperability debate. Expect alignment work between the two documents to continue. [computer-automation](https://www.computer-automation.de/vernetzung/tsn-a-conference-2026---october-1--09-30-h--aligning-opc-ua-fx-with-iec-ieee-60802-tsn-profile-for-industrial-automation.htm)
- PROFINET and CC-Link IE TSN use TSN as a building block, whereas OPC UA FX treats the TSN network as a managed resource and aims for a unified solution up to the application layer. [computer-automation](https://www.computer-automation.de/vernetzung/tsn---der-status-quo-2025.htm)

TSN feature support, configuration tooling and interoperability behavior vary by vendor and firmware version. Validate against the vendor's PCS and perform multi-vendor tests before committing.

### OPC UA FX Roadmap

OPC UA FX (Field eXchange) extends OPC UA, the platform-independent client/server and publish/subscribe framework, down to field level for controller-to-controller and controller-to-device communication.

- The OPC Foundation has positioned FX as a harmonized solution for process and factory automation covering safety, motion and real-time. [controlglobal](https://www.controlglobal.com/network/industrial-networks/article/11291531/industry-standards-organizations-unite-behind-ethernet-apl)
- As of 2025, real-time communication based on OPC UA PubSub was expected to be fully standardized within the following years, and "FX-ready" devices already existed. [computer-automation](https://www.computer-automation.de/vernetzung/tsn---der-status-quo-2025.htm)
- The OPC Foundation and FieldComm Group are developing a single instrumentation device profile for FX that addresses safety (OPC UA Safety) and deterministic exchange over TSN where appropriate. [automationworld](https://automationworld.com/communication/article/22418629/3-big-industrial-networking-developments)
- Related semantic work includes companion specifications and the process-industry efforts around PA-DIM, NAMUR Open Architecture (NOA) and the Module Type Package (MTP) [Inference on how these will converge].

**Key Points**

- The central roadmap question is whether FX displaces, coexists with, or is carried alongside established real-time Ethernet protocols. Current vendor behavior suggests coexistence on shared TSN infrastructure is the near-term pattern [Speculation].
- Device availability, certification maturity and the TSN alignment issue above determine how fast FX appears in tenders.

### Single-Pair Ethernet and Ethernet-APL

Single-Pair Ethernet (SPE) carries Ethernet over one twisted pair, optionally with power. It targets sensors, actuators and field instruments.

| PHY | Standard | Typical role |
| --- | --- | --- |
| 10BASE-T1L | IEEE 802.3cg | Long reach (up to about 1000 m), basis for Ethernet-APL |
| 10BASE-T1S | IEEE 802.3cg | Short-reach multidrop with PLCA, sensor buses |
| 100BASE-T1 | IEEE 802.3bw | Short reach, automotive origin |
| 1000BASE-T1 | IEEE 802.3bp | Higher-speed short reach |

Connector and cabling work is handled in IEC 63171 and ISO/IEC 11801 families.

#### Ethernet-APL

Ethernet-APL is a 10 Mbit/s, two-wire, intrinsically safe physical layer, developed over almost four years by FieldComm Group, ODVA, OPC Foundation and PI, with 10BASE-T1L PHY chipsets brought to market in parallel. Its intrinsic-safety electrical parameters are defined in IEC TS 60079-47 (2-WISE). As a single physical layer it can carry EtherNet/IP, HART-IP, OPC UA, PROFINET or other higher-level protocols. [Specifications internationally standardized, conformance test plans implemented, first products released +2](https://www.controleng.com/advanced-physical-layer-project-for-ethernet-completed/)

**Adoption status.** ARC Advisory Group describes 2026 as the pilot-to-first-rollout phase, led by Europe (especially Germany), with mostly lighthouse projects and controlled expansions, and expects steady but uneven growth through 2030. [arcweb](https://www.arcweb.com/industry-best-practices/spec-site-where-ethernet-apl-adoption-stands-2026)

### Wireless and Cellular Roadmap

Wireless holds a steady but minor share of new nodes (about 7% in the 2026 data above). Standards activity is nonetheless intense.

| Technology | Standards | Industrial role |
| --- | --- | --- |
| 5G / 5G-Advanced | 3GPP Releases 15 to 19 | URLLC, private networks, 5G system integration as a TSN bridge |
| 6G | 3GPP Release 20 studies onward | Early study phase |
| Wi-Fi 6/6E/7 | IEEE 802.11ax, 802.11be | Mobile and flexible-cell connectivity |
| Wi-Fi 8 | IEEE 802.11bn (in development) | Targeting ultra-high reliability [Unverified timing] |
| WirelessHART, ISA100.11a | IEC 62591, IEC 62734 | Process monitoring |
| IO-Link Wireless | Extension of IEC 61131-9 | Sensor-level cable replacement |

**Key Points**

- Release 16 introduced the framework for integrating the 5G system with TSN, and the 5G-ACIA forum documents industrial requirements. Practical determinism depends on deployment design, spectrum and device support, so field results vary.
- Normative 6G work is expected in later releases, with commercial availability around 2030 [Speculation].

### Cybersecurity and Regulatory Roadmap

Regulation is now a driver of standardization, not a side topic.

| Instrument | Scope | Timing |
| --- | --- | --- |
| IEC 62443 series | Security for industrial automation and control systems, from process to component requirements | Established, continually extended |
| EU Cyber Resilience Act (Regulation (EU) 2024/2847) | Cybersecurity of products with digital elements | In force December 2024, reporting obligations from September 2026, main obligations from December 2027 |
| EU Machinery Regulation (EU) 2023/1230 | Machinery safety, including requirements affected by digital and cyber aspects | Applies from January 2027 |
| NIS2 Directive (EU) 2022/2555 | Operator and entity-level security | Member-state transposition varies |

Verify these dates and national transposition against the official texts before using them for compliance planning.

Protocol-level security is advancing in parallel: OPC UA's built-in security model, CIP Security for EtherNet/IP, security classes in PROFINET, and IEEE 802.1AE MACsec and IEEE 802.1X at the network layer. ARC advises designing cybersecurity in from the start (segmentation, access control, monitoring) as Ethernet extends closer to field instruments. [arcweb](https://www.arcweb.com/industry-best-practices/spec-site-where-ethernet-apl-adoption-stands-2026)

### Data, Semantics and Software-Defined Trends

- **Semantics:** OPC UA companion specifications, the Asset Administration Shell (IEC 63278), and process-industry models standardize meaning, not just transport.
- **IT/OT messaging:** MQTT (ISO/IEC 20922) with Sparkplug (ISO/IEC 20237) supports publish/subscribe data flow. The Unified Namespace is an architectural pattern built on it, not a standard [Inference on how widely it is adopted].
- **Software-defined automation:** virtualized controllers, containerized edge workloads and IEC 61499 function blocks decouple control logic from hardware. Standardization here is less mature than at the network layer [Inference].
- **Safety:** CIP Safety, PROFIsafe, FSoE and OPC UA Safety are converging in discussion on shared infrastructure, with safety protocols designed to run over any transport (black channel principle).

### Convergence Architecture

```mermaid
flowchart TB
    subgraph SEM["Semantics and Data"]
        S1["OPC UA information models"]
        S2["Asset Administration Shell"]
        S3["MQTT Sparkplug"]
    end
    subgraph APP["Real-Time Application Protocols"]
        A1["PROFINET"]
        A2["EtherNet/IP and CIP"]
        A3["EtherCAT"]
        A4["OPC UA FX and PubSub"]
        A5["CC-Link IE TSN"]
    end
    subgraph NET["Network Services"]
        N1["TSN profile IEC/IEEE 60802"]
        N2["Security IEC 62443, MACsec"]
    end
    subgraph PHY["Physical and Link Layer"]
        P1["IEEE 802.3 Ethernet"]
        P2["SPE and Ethernet-APL"]
        P3["5G and Wi-Fi"]
    end
    SEM --> APP
    APP --> NET
    NET --> PHY
```

The diagram shows the direction of convergence: the network and physical layers are being unified, while the application layer remains plural.

### Roadmap Timeline

```mermaid
timeline
    title Selected Standardization and Regulatory Milestones
    2018 : First IEC/IEEE 60802 working draft in July
    2019 : IEEE 802.3cg single-pair Ethernet at 10 Mbit/s
    2020 : IEEE 802.1AS-2020 revised time synchronization
    2021-2022 : Ethernet-APL specifications and conformance test plans released
    2024 : EU Cyber Resilience Act enters into force in December
    2025 : IEC FDIS ballot for 60802 closes in May
    2026 : IEEE approval of 60802 in March : IEC/IEEE 60802 Edition 1.0 in June : CRA reporting obligations begin in September
    2027 : EU Machinery Regulation applies in January : CRA main obligations apply in December
```

#### Technology Readiness Snapshot

| Domain | Standard status | Market status | Assessment |
| --- | --- | --- | --- |
| Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT) | Mature | Dominant (79% of new nodes) | Safe baseline |
| TSN profile (IEC/IEEE 60802) | Published | Early silicon and device ramp | Plan and pilot [Inference] |
| OPC UA FX | Specifications in progress | "FX-ready" devices, early adoption | Monitor, pilot |
| Ethernet-APL | Standardized | Early deployment | Targeted adoption |
| 5G for industrial control | Ongoing release evolution | Selective private networks | Use-case specific |
| EU cyber regulation | In force, phased | Compliance work starting | Mandatory for EU-bound products |

### Market Drivers and Constraints

**Key Points**

- **Fieldbus-to-Ethernet migration** continues as the main driver. The remaining installed fieldbus base creates a lasting gateway and retrofit market.
- **Consolidation:** the three leading Ethernet protocols account for most new nodes, with the 2026 data showing continued gains for all three.
- **Ecosystem gravity:** protocol choice follows controller vendors. PROFINET is tied to Siemens ecosystems, EtherNet/IP to Rockwell, EtherCAT to Beckhoff-style motion platforms, and CC-Link IE TSN to Mitsubishi in Asia [Inference on ecosystem alignment].
- **Data demand:** analytics, condition monitoring and energy reporting push OPC UA and MQTT adoption even where the real-time layer is unchanged.
- **Long lifecycles:** machines operate for many years, so protocol support must outlast individual standard cycles.
- **Constraints:** skills gaps for TSN engineering, immature multi-vendor tooling, and compliance costs from new regulation.

### Practical Examples

**Example**

Fit the logistic share model to the 2024 and 2026 published Ethernet shares, assuming a 95% ceiling (an assumption, not a sourced value), and project forward:

```python
import math

CEILING = 0.95  # assumed saturation level
observed = {2024: 0.71, 2025: 0.76, 2026: 0.79}

def logit(share):
    return math.log(share / (CEILING - share))

def inv_logit(z):
    odds = math.exp(z)
    return CEILING * odds / (1.0 + odds)

k = (logit(observed[2026]) - logit(observed[2024])) / 2.0
z0 = logit(observed[2024])

print(f"fitted growth rate k = {k:.4f} per year")
print("year  model  observed")
for year in range(2024, 2031):
    z = z0 + k * (year - 2024)
    obs = f"{observed[year] * 100:5.1f}%" if year in observed else "   n/a"
    print(f"{year}  {inv_logit(z) * 100:5.1f}%  {obs}")

g = 0.077
print(f"five-year node-volume multiplier: {(1 + g) ** 5:.3f}")
```

**Output**

```text
fitted growth rate k = 0.2561 per year
year  model  observed
2024   71.0%   71.0%
2025   75.3%   76.0%
2026   79.0%   79.0%
2027   82.1%     n/a
2028   84.7%     n/a
2029   86.8%     n/a
2030   88.6%     n/a
five-year node-volume multiplier: 1.449
```

The model reproduces the unused 2025 point within about 0.7 percentage points, which supports the shape. The 2027 to 2030 values are projections that depend heavily on the assumed ceiling [Speculation].

**Example**

Choosing a protocol stack by export region for a machine builder:

| Target market | Likely customer expectation | Implication |
| --- | --- | --- |
| Germany, Switzerland, wider Europe | PROFINET, EtherCAT | Certified PROFINET device, EtherCAT option for motion |
| North America | EtherNet/IP | CIP-conformant interface, CIP Security readiness |
| China | PROFINET, EtherCAT | Both interfaces, local certification requirements |
| Mixed global | All of the above | Use a multi-protocol communication module rather than separate hardware builds |

**Example**

A requirements fragment for a new line with a long service life:

```yaml
network_requirements:
  infrastructure:
    switches:
      time_sync: IEEE 802.1AS-2020
      scheduled_traffic: IEEE 802.1Qbv
      preemption: IEEE 802.1Qbu / 802.3br
      redundancy: IEEE 802.1CB or ring redundancy per vendor
      profile_declaration: IEC/IEEE 60802 PCS required
    uplink_speed: 1 Gbit/s minimum
  field_level:
    sensors: 10BASE-T1L / SPE where available
    process_areas: Ethernet-APL for hazardous zones
  application:
    real_time: one of PROFINET, EtherNet/IP, EtherCAT per controller platform
    data_access: OPC UA server on controller or gateway
  security:
    baseline: IEC 62443 zone and conduit model
    device_certification: IEC 62443-4-2 evidence requested
  validation:
    multivendor_interop_test: required before acceptance
```

Behavior of TSN-enabled devices may differ across vendors and firmware versions, so the validation item is not optional.

### Planning Guidance

1. Treat today's three leading Ethernet protocols as the baseline, and spend roadmap effort on infrastructure that is protocol-agnostic (TSN-capable switches, structured security zones).
2. Separate the real-time layer decision from the data layer decision. OPC UA and MQTT can be added without changing the control protocol.
3. Pilot new technologies (60802 profile features, OPC UA FX, Ethernet-APL) in contained projects before standardizing on them.
4. Track conformance and certification programs rather than specification publication dates alone.
5. Maintain a regulatory calendar, since cybersecurity obligations now affect product design schedules.

**Conclusion**

Industrial networking is in a late-migration, high-consolidation phase at the protocol level, with the three leading Ethernet protocols gaining share and fieldbus continuing its decline. The strategic activity is moving into convergence layers: the newly published IEC/IEEE 60802 TSN profile, OPC UA FX alignment, single-pair and APL physical layers, wireless evolution, and regulation-driven security. Standards publication, conformance programs and certified products progress at different speeds, so roadmaps should be read as probabilities rather than schedules, and the market figures above as estimates from a single vendor's analysis.

**Related Topics**

- IEEE 802.1Qcc centralized configuration (CNC and CUC) and YANG-based network management
- OPC UA PubSub over TSN and OPC UA Safety
- Ethernet-APL engineering: power classes, segment design and intrinsic safety
- IEC 62443 zone-and-conduit design and certification of components
- EU Cyber Resilience Act compliance for automation device makers
- 5G integration with TSN and private network deployment models
- Asset Administration Shell and Unified Namespace architectures
- Gateway design for brownfield fieldbus migration