## Process Industries (Oil and Gas, Chemical, Pharma)


Process industries transform materials through chemical, physical or biological steps. They run continuously or in batches, often in hazardous areas, and are subject to strict safety and regulatory control. Their networks must carry measurements, control commands, safety signals, asset-health data and compliance records for plants whose control systems live for decades. This reference covers the sector characteristics that shape network design, the protocol landscape (analog, HART, fieldbus, Ethernet-APL, SCADA protocols, OPC UA), hazardous-area and safety constraints, open-architecture initiatives, sector-specific patterns for oil and gas, chemical and pharmaceutical plants, security and compliance, and worked calculations.

### Sector Characteristics and Network Implications

#### What Differs from Discrete Manufacturing

| Aspect | Process industries | Network consequence |
| --- | --- | --- |
| Product flow | Continuous or batch material flow | Loops run for years without stopping, so online maintenance and redundancy dominate |
| Dominant signals | Analog measurements (pressure, temperature, flow, level, analysis) and valve positions | Large numbers of analog and device-health points per plant |
| Timing | Control loops typically in the 100 ms to seconds range, fast loops tens of milliseconds | Determinism is needed, but microsecond synchronization is rare outside rotating machinery |
| Environment | Explosive atmospheres, corrosive media, outdoor and offshore sites | Intrinsic safety, long cable runs, ruggedized equipment |
| Lifecycle | Control systems often run 20 to 30 years or more [Unverified typical range] | Migration paths, backward compatibility and vendor independence matter |
| Safety | Dedicated safety instrumented systems (SIS) | Safety networks separated from basic control, with strict change control |
| Regulation | Process safety rules, environmental limits, and in pharma, GxP data integrity | Records, audit trails and validated change control are network requirements |

#### Sector Profiles

| Sector | Typical assets | Dominant concerns |
| --- | --- | --- |
| Oil and gas upstream | Wellheads, remote RTUs (remote terminal units), flow computers, artificial lift controllers | Remote communications, low power, report-by-exception |
| Oil and gas midstream | Pipelines, compressor and pump stations, terminals | SCADA reliability, leak detection timing, link redundancy, regulatory security guidance |
| Oil and gas downstream | Refineries, petrochemical units | Large DCS and SIS installations, hazardous areas, asset health data |
| Offshore | Platforms and floating production units | Integrated control and safety systems, satellite or radio backhaul, space and weight limits |
| Chemical | Reactors, distillation, utilities, modular units | High hazard, SIL-rated loops, large I/O counts, plant modularity |
| Pharma and biotech | Bioreactors, purification, formulation, fill-finish, packaging | Batch records, GMP validation, data integrity, cleanroom constraints |

### Process Control Fundamentals

**Core building blocks**

- **DCS (distributed control system):** controllers, I/O and operator stations engineered as one integrated system, dominant in large continuous plants.
- **PLC (programmable logic controller):** common for skids, packaged equipment and smaller plants, often integrated into a DCS or SCADA.
- **SIS (safety instrumented system):** independent controllers and sensors that bring the process to a safe state. Defined by IEC 61511 for the process sector, built on the generic IEC 61508.
- **SCADA (supervisory control and data acquisition):** geographically distributed monitoring and control, typical for pipelines, wells and utilities.
- **Historian and asset management:** time-series storage and device health/configuration tools.

**Loop timing rule of thumb.** A common heuristic chooses the controller sample period no larger than about one tenth of the process time constant $\tau$:

$$T_s \le \frac{\tau}{10}$$

For $\tau = 5$ s, $T_s \le 0.5$ s. This is a heuristic, not a standard, and fast loops (compressor anti-surge, for example) need much shorter periods [Inference on typical values].

**Alarm management** follows ISA-18.2 (IEC 62682). Network and communication faults should surface as classified alarms, not floods of device-level messages.

### Reference Architecture

```mermaid
flowchart TB
    subgraph FIELD["Field Level"]
        SENS["Transmitters and analyzers"]
        VALV["Valves and positioners"]
        SKID["Packaged skids"]
    end
    subgraph CTRL["Control Level"]
        DCS["DCS or PLC controllers"]
        SIS["Safety instrumented system"]
    end
    subgraph OPS["Operations Level"]
        HMI["Operator stations"]
        ENG["Engineering and asset management"]
    end
    subgraph SITE["Site Level"]
        HIST["Historian"]
        MES["MES, batch records, LIMS"]
    end
    DMZ["IDMZ: firewalls, data diodes, brokers"]
    ENT["Enterprise IT and cloud"]
    NOA["NOA monitoring and optimization channel"]
    SENS --> DCS
    VALV --> DCS
    SKID --> DCS
    SENS --> SIS
    DCS --> HMI
    DCS --> ENG
    HMI --> HIST
    HIST --> DMZ
    MES --> DMZ
    DMZ --> ENT
    SENS -.-> NOA
    NOA -.-> DMZ
```

**Design principles**

- The control network carries real-time traffic between controllers, I/O and operator stations, usually redundant and tightly managed.
- The SIS network (or hardwired signals) is separate from basic control, so a fault or compromise of one does not defeat the other.
- Plant data leaves through an industrial demilitarized zone (IDMZ) using firewalls, brokers or unidirectional gateways. The ISA-95 / IEC 62264 hierarchy is the common reference for these layers.
- The dotted path represents the NAMUR Open Architecture (NOA) monitoring channel described below, which reads field data without touching the control path.

### Field Communication Technologies

#### Analog and HART

The 4–20 mA loop carries one analog value, with 4 mA as a live zero so a broken wire is distinguishable from a zero reading. HART (Highway Addressable Remote Transducer) superimposes a 1.2 kbit/s FSK digital signal (1200 Hz and 2200 Hz tones) on the same pair, adding configuration, diagnostics and secondary variables without disturbing the analog value. HART-IP carries HART data over Ethernet, and WirelessHART (IEC 62591) is a 2.4 GHz IEEE 802.15.4-based mesh used mostly for monitoring.

#### Fieldbus

| Technology | Standard | Speed and medium | Notes |
| --- | --- | --- | --- |
| FOUNDATION Fieldbus H1 | IEC 61158 Type 1 | 31.25 kbit/s, bus-powered twisted pair | Function blocks can run control in devices; HSE is the Ethernet backbone |
| PROFIBUS PA | IEC 61158 Type 3 | 31.25 kbit/s, bus-powered (MBP) | Coupled to PROFIBUS DP; common in European process plants |
| Modbus RTU / TCP | De facto | Serial or Ethernet | Very common on skids and packaged equipment |
| EtherNet/IP | ODVA / CIP | Ethernet | Used in North American process and hybrid plants |
| PROFINET | PI | Ethernet | Process variants include system redundancy models (S2, R1, R2) |

Device integration relies on FDI (Field Device Integration, IEC 62769), FDT/DTM (IEC 62453) and EDDL (IEC 61804-3), which describe devices so engineering and asset tools can configure them regardless of vendor.

#### Ethernet-APL

Ethernet-APL (Advanced Physical Layer) brings Ethernet to field instruments over two wires. It carries power and data on the same pair, uses the 10BASE-T1L physical layer (IEEE 802.3cg), reaches up to 10 Mbit/s over cables of up to about 1 km, and defines explosion protection through IEC TS 60079-47 (2-WISE, two-wire intrinsically safe Ethernet). It can carry several higher-layer protocols, and its intrinsically safe configurations are suitable for Zone 0, Zone 20 or Division 1 installations. ODVA offers conformance testing for EtherNet/IP devices on Ethernet-APL, and standards organizations have pointed to PA-DIM (the Process Automation Device Information Model) as a way to integrate across protocols for NOA.

**Adoption.** ARC Advisory Group describes Ethernet-APL as having moved to early deployment, in a pilot-to-first-rollout phase led by Europe (especially Germany), with mostly lighthouse projects and staged expansions, and expects steady but uneven growth through 2030. BASF and Procter & Gamble have reported internal tests demonstrating suitability for process applications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Ethernet-APL Field Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" stroke="#cbd5e0" />
<text x="380" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a202c">Ethernet-APL Field Topology (svg_diagram)</text>
<rect x="20" y="110" width="120" height="60" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="80" y="136" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Control System</text>
<text x="80" y="153" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">DCS or PLC</text>
<line x1="140" y1="140" x2="180" y2="140" stroke="#4a5568" stroke-width="2" />
<text x="160" y="128" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#4a5568">Ethernet</text>
<rect x="180" y="110" width="120" height="60" rx="6" fill="#fffaf0" stroke="#c05621" />
<text x="240" y="136" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">APL Power Switch</text>
<text x="240" y="153" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Safe area or Zone 2</text>
<line x1="300" y1="140" x2="460" y2="140" stroke="#4a5568" stroke-width="3" />
<text x="380" y="126" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Trunk (up to ~1 km)</text>
<rect x="460" y="110" width="120" height="60" rx="6" fill="#fffaf0" stroke="#c05621" />
<text x="520" y="136" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">APL Field Switch</text>
<text x="520" y="153" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Field enclosure</text>
<line x1="580" y1="125" x2="650" y2="60" stroke="#4a5568" stroke-width="2" />
<line x1="580" y1="140" x2="650" y2="140" stroke="#4a5568" stroke-width="2" />
<line x1="580" y1="155" x2="650" y2="220" stroke="#4a5568" stroke-width="2" />
<text x="618" y="88" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#4a5568">Spur</text>
<text x="615" y="132" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#4a5568">Spur</text>
<text x="618" y="196" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#4a5568">Spur</text>
<rect x="650" y="38" width="100" height="44" rx="6" fill="#f0fff4" stroke="#2f855a" />
<text x="700" y="57" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Transmitter</text>
<text x="700" y="73" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Zone 0 or 1</text>
<rect x="650" y="118" width="100" height="44" rx="6" fill="#f0fff4" stroke="#2f855a" />
<text x="700" y="137" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Flow Meter</text>
<text x="700" y="153" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Hazardous area</text>
<rect x="650" y="198" width="100" height="44" rx="6" fill="#f0fff4" stroke="#2f855a" />
<text x="700" y="217" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Positioner</text>
<text x="700" y="233" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Valve control</text>
<text x="380" y="280" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#4a5568">Power and data share one pair; PROFINET, EtherNet/IP, HART-IP or OPC UA run on top</text>
</svg>

**Key Points**

- Ethernet-APL's 10 Mbit/s is 320 times the 31.25 kbit/s of H1 or PA ($10\times10^{6} / 31250 = 320$), which makes rich device diagnostics, parameterization and firmware handling practical.
- Because the field is end-to-end Ethernet, security design extends to field switches and instruments. An equipment vendor's guidance notes that this brings new IT/OT security challenges.
- Mixed installations are normal for years: APL segments sit alongside HART, PA and H1, so gateways and consistent device descriptions matter.

#### SCADA and Telemetry Protocols

| Protocol | Typical use | Notes |
| --- | --- | --- |
| Modbus RTU / TCP | Skids, RTUs, flow computers | Simple, widely supported, no built-in security |
| DNP3 (IEEE 1815) | Oil and gas pipelines, water and power utilities | Supports event reporting and time-stamped data |
| IEC 60870-5-101 / 104 | Some pipelines and utility SCADA | Serial (101) and TCP/IP (104) variants |
| OPC UA | Server-to-server and system integration | Information models, security, publish/subscribe |
| MQTT with Sparkplug | Edge-to-cloud and report-by-exception telemetry | Lightweight, suits constrained links |

#### Wireless

| Technology | Role |
| --- | --- |
| WirelessHART (IEC 62591), ISA100.11a (IEC 62734) | Plant monitoring with battery-powered devices, rarely for closed-loop control |
| Wi-Fi and mesh | Mobile workers, inspection, localized coverage |
| Private LTE and 5G | Site-wide coverage for mobile and monitoring use cases; adoption varies [Inference] |
| LoRaWAN, LTE-M, NB-IoT | Low-rate remote sensing such as tank levels and wellsite points |
| Satellite (GEO, LEO) and microwave | Backhaul from remote and offshore sites |

### Hazardous Areas and Intrinsic Safety

Electrical equipment in explosive atmospheres must not ignite them. Areas are classified by how likely a hazardous atmosphere is.

| Zone (IEC/ATEX) | Meaning | Typical network equipment approach |
| --- | --- | --- |
| Zone 0 | Explosive gas present continuously or for long periods | Intrinsically safe circuits only (Ex ia) |
| Zone 1 | Likely during normal operation | Intrinsic safety (Ex ib), flameproof (Ex d), increased safety (Ex e) |
| Zone 2 | Unlikely, short duration | Type n and others, field switches in suitable enclosures |
| Zone 20, 21, 22 | Combustible dust equivalents | Dust-rated protection |

In North American practice, Class/Division classification (for example Class I, Division 1) plays the equivalent role. Intrinsic safety limits the energy a circuit can deliver. For H1 and PA fieldbuses, the FISCO model (IEC 60079-27) simplifies segment approval, and for APL, 2-WISE (IEC TS 60079-47) fills the same role. Fiber optics avoid electrical ignition sources but have their own optical-power limits (IEC 60079-28).

### Functional Safety and the Network

IEC 61511 defines safety integrity levels (SIL 1 to 4) by the allowed probability of failure on demand. For a simple single-channel (1oo1) safety function with dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_I$:

$$PFD_{avg} \approx \frac{\lambda_{DU} T_I}{2}$$

For a 1oo2 architecture with common-cause factor $\beta$:

$$PFD_{avg} \approx \frac{(\lambda_{DU} T_I)^2}{3} + \beta \frac{\lambda_{DU} T_I}{2}$$

These are simplified formulas, and real calculations follow IEC 61508 and 61511 methods and vendor data. Network-related practices:

- Keep SIS networks logically and physically separate from basic control networks, and tightly control engineering access.
- Safety protocols over standard networks (for example PROFIsafe, or safety variants of fieldbuses) use the black-channel principle, where the safety layer detects transport errors with CRCs, counters and watchdogs.
- Many plants still use hardwired signals for the highest-integrity trips because they are simple to verify.

### Open Architecture Initiatives

#### NAMUR Open Architecture (NOA)

NOA, described in NAMUR Recommendation NE 175, extends the automation architecture with a second channel for monitoring and optimization without changing the existing control system. It focuses on cyclic data about device status and process quality, and NAMUR recommends OPC UA for the interface. Beckhoff describes NOA as providing secure end-to-end data acquisition through a second channel with no changes to the core process control, and the ODVA commitments to PA-DIM support its integration across protocols. Bayer has presented a NOA implementation in brownfield and greenfield use. The design benefit is that valuable device data (HART and diagnostic information often trapped in the control layer) reaches analytics without risking control integrity.

#### Module Type Package (MTP)

MTP is a manufacturer-independent standard (VDI/VDE/NAMUR 2658) for describing process modules so they can be integrated into a plant as modular units. Each module (Process Equipment Assembly, or PEA) provides a description of its services and interface, and a process orchestration layer coordinates them like a recipe execution system.

#### O-PAS

The Open Process Automation Standard (O-PAS) from the Open Process Automation Forum (OPAF) is a "standard of standards" aiming at interoperability among devices and hardware, portability of information among software, and configurability of hardware independent of the software. Part 1 of O-PAS references IEC 62264 (ISA-95) among others. OPAF, NAMUR and ZVEI have collaborated since the OPA and MTP initiatives began, and a demonstration showed an O-PAS architecture integrated with MTP, with a single distributed node running the orchestration layer and coordinating MTP process modules. Combining these standards offers a path for gradual brownfield transition and for integrating package units into larger control systems.

#### OPC UA FX for Instrumentation

The OPC Foundation and FieldComm Group have begun developing an interoperable interface between PLCs or DCSs and instrumentation devices such as transmitters and actuators. The planned OPC UA FX instrumentation device profile covers safety based on OPC UA Safety, and deterministic data exchange using TSN where appropriate. As of this writing, availability and conformance programs are still evolving, so verify the current status before specifying [Inference].

### Oil and Gas Networks

#### Upstream and Remote Sites

Wellsite RTUs and flow computers collect measurements and run local control (for example plunger lift or artificial lift). Typical design points:

- Limited power (solar and battery) favors low-power radios, efficient protocols and report-by-exception.
- Backhaul options include licensed UHF radio, cellular (including LTE-M and NB-IoT), VSAT and LEO satellite, often with a primary and a backup path.
- Local data buffering with time stamps protects against link outages.
- Polling protocols such as Modbus suffer from satellite latency. If $N$ RTUs are polled sequentially over a link with round-trip time $RTT$, the minimum cycle is $N \times RTT$, so geostationary links (about 0.6 s round trip) favor parallel sessions or event-driven reporting.

#### Midstream and Pipelines

Pipeline SCADA monitors pressures, flows, valve states and compressor data over long distances. Key aspects:

- **Leak detection** (computational pipeline monitoring, API 1130 and related recommended practices) depends on consistent, time-aligned data, so time synchronization and data quality flags matter.
- **Link redundancy** typically combines fiber, microwave and satellite or cellular backup.
- **Compressor and turbine controls** run fast local loops that must not depend on the wide-area link.
- **Security guidance** includes API 1164 for pipeline SCADA, and regulators in some countries have issued mandatory cybersecurity directives for pipeline operators, which drive segmentation, monitoring and incident response requirements [verify current requirements].

#### Refining and Petrochemical

Large DCS and SIS installations dominate, with thousands of analog points, HART multiplexers or HART-enabled I/O collecting device diagnostics, and WirelessHART for monitoring points that are costly to wire. Ethernet-APL pilots and NOA data channels are the main modernization themes.

#### Offshore Platforms

Offshore units use an integrated control and safety system (ICSS) covering process control, emergency shutdown and fire and gas detection, with tightly segregated safety functions. Space, weight, cable cost and remote support needs favor fiber backbones, and satellite or radio backhaul supports onshore operations centers. Remote access must be controlled because it connects a hazardous, hard-to-reach site to external support networks.

### Chemical Plant Networks

Chemical plants combine continuous and batch units with high hazard potential:

- **Large I/O counts and SIL-rated loops:** many loops carry SIL 1 to 3 safety functions, with both basic control and SIS relying on diverse instruments.
- **Batch control:** follows ISA-88 (IEC 61512), described below.
- **Modular plants:** MTP-based modules allow faster capacity changes and product campaigns, which makes standardized module interfaces (OPC UA) and orchestration layers central to network design.
- **Migration:** aging DCS and I/O systems are replaced in phases, often with Ethernet-based remote I/O and electronic marshalling to reduce wiring changes.
- **Utilities and tank farms:** often use Modbus-based or PLC-based systems integrated into the DCS through gateways or OPC UA.

### Pharmaceutical and Biotech Networks

#### Batch Control and Records

ISA-88 (IEC 61512) structures batch control with a physical model (enterprise, site, area, process cell, unit, equipment module, control module) and a procedural model (procedure, unit procedure, operation, phase). Recipes are separated from equipment, so one plant can produce many products.

```mermaid
flowchart TB
    subgraph PHYS["ISA-88 Physical Model"]
        E["Enterprise"] --> S["Site"]
        S --> A["Area"]
        A --> PC["Process Cell"]
        PC --> U["Unit (for example bioreactor)"]
        U --> EM["Equipment Module"]
        EM --> CM["Control Module"]
    end
    subgraph PROC["ISA-88 Procedural Model"]
        P["Procedure"] --> UP["Unit Procedure"]
        UP --> O["Operation"]
        O --> PH["Phase"]
    end
    PH -. "executes on" .-> EM
```

Batch data flows into a manufacturing execution system and electronic batch record (eBR), and plant systems feed laboratory and quality systems (LIMS, QMS). ISA-95 (IEC 62264) defines the exchange between these layers.

#### Regulation and Data Integrity

Relevant frameworks include 21 CFR Part 11 (electronic records and signatures), EU GMP Annex 11 (computerised systems), GAMP 5 (risk-based validation guidance) and ALCOA+ data integrity principles (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring and available).

The European Commission has published revisions of GMP Chapter 4 (documentation), Annex 11 and a new Annex 22 on artificial intelligence for public consultation. According to the consultation summaries, the revised Annex 11 strengthens lifecycle management of computerised systems, applies quality risk management throughout, and tightens controls for data integrity, audit trails, electronic signatures and system security. Annex 22 addresses AI models used in GMP-relevant decisions, with oversight that includes change control, performance monitoring and human review where needed. Commentary on the drafts says data integrity requirements themselves remain unchanged, and describes the Annex 11 draft as expanding from five sections to 17 chapters. These are drafts and consultation material, so verify the final adopted texts before basing a design on them.

**Network implications**

- **Qualification and change control:** network equipment and configuration of validated systems are placed under change control, with risk-based qualification (installation and operational qualification) and documented recovery tests.
- **Segmentation:** the validated process-control network is separated from corporate IT, with defined and logged conduits.
- **Time synchronization:** audit trails depend on trustworthy time, so use a controlled time source (for example redundant NTP servers synchronized to a traceable reference) and monitor drift.
- **Identity and access:** unique user identities, role-based access and electronic signatures extend to network devices, remote access and engineering tools.
- **Supplier and cloud oversight:** cloud-hosted analytics or remote services need supplier agreements, data flow documentation and security controls aligned with the revised Annex 11 expectations.
- **AI-assisted analytics:** models that influence GMP decisions follow the AI-specific governance expected by Annex 22 drafts, including defined intended use and validation.

#### Physical and Equipment Considerations

- Cleanroom cabling needs sealed penetrations and cleanable enclosures, and washdown areas call for appropriately rated components.
- Single-use and skid-based equipment arrives with vendor PLCs, so integration through standard interfaces such as OPC UA reduces custom drivers and re-validation effort.
- Process analytical technology (PAT) instruments (spectroscopy and others) send high-volume data that needs time alignment with batch events.
- Environmental monitoring uses fixed and wireless sensors, and wireless devices need validated coverage and alarm handling.
- Serialization and packaging lines behave like discrete lines, with line, site and enterprise tiers feeding track-and-trace systems.

### Data Integration and Analytics

- **Historians** collect time-series data from controllers through OPC UA or native interfaces, and provide context to analytics.
- **Asset management** uses FDI/FDT and device diagnostics to support condition-based maintenance. NOA makes this data accessible without modifying the control layer.
- **Advanced process control and digital twins** need consistent tag naming and data models, and OPC UA companion specifications and PA-DIM provide semantic structure.
- **Edge-to-cloud:** MQTT with Sparkplug or OPC UA publish/subscribe move data through the IDMZ. Keep the control path independent of cloud availability.
- **Remote operations centers** consume plant data and sometimes send setpoints, which raises authorization, latency and fail-safe requirements.

### Cybersecurity

| Topic | Relevance |
| --- | --- |
| IEC 62443 | Zones, conduits, security levels, secure development |
| NIST SP 800-82 | Guidance for industrial control system security |
| API 1164 | Pipeline SCADA security |
| NIS2 and similar regulation | Energy, chemicals and pharmaceutical manufacturing are among covered sectors in the EU; scope varies by member state [verify] |
| Pharma regulation | Draft Annex 11 revisions strengthen system security expectations |

Public incidents illustrate the stakes. The 2017 Triton/Trisis malware targeted a safety instrumented system at a petrochemical facility, which underlines the need to protect SIS engineering access. The 2021 Colonial Pipeline ransomware incident led to a pipeline shutdown after an IT-side compromise, which underlines dependencies between business systems and operations.

**Practical controls**

- Segment control, safety, site and enterprise networks, with an IDMZ between them.
- Place SIS engineering workstations on restricted paths, and use hardware key switches or equivalent protections where available.
- Use unidirectional gateways or strictly controlled brokers for monitoring channels such as NOA.
- Control vendor and remote access through managed gateways with approval and logging.
- Maintain asset inventories, configuration backups and patch procedures coordinated with turnaround and shutdown windows.
- For Ethernet-APL and other end-to-end Ethernet in the field, extend monitoring and port security to field switches.

### Availability and Redundancy

- **Controllers:** hot-standby pairs with bumpless transfer, or fault-tolerant platforms.
- **Networks:** redundant rings or dual independent networks (PRP and HSR from IEC 62439-3 for zero recovery time, rings with fast recovery for others), plus redundant uplinks.
- **I/O and power:** redundant power supplies fed from separate sources, and redundant or hot-swappable I/O.
- **Field:** dual-path HART or fieldbus segments for critical measurements where justified.

For two independent redundant elements, each with availability $A$:

$$A_{pair} = 1 - (1 - A)^2$$

This ignores common-cause failures and imperfect switchover, so real systems perform worse than the formula suggests.

### Case Studies

The cases below are representative reference architectures, not reports on specific plants.

#### Case 1: Refinery Process Unit

| Subsystem | Typical approach | Rationale |
| --- | --- | --- |
| Basic control | Redundant DCS controllers on a redundant control network | Continuous operation |
| Safety | Separate SIS with independent I/O, often with hardwired trips for critical functions | Independence and verifiability |
| Field devices | 4–20 mA/HART, PROFIBUS PA or FOUNDATION Fieldbus H1 segments, WirelessHART for added monitoring | Reuse of installed base, selective wireless |
| Device health data | NOA channel through an OPC UA gateway | Analytics without touching control |
| New expansions | Ethernet-APL pilot segments | Higher bandwidth and simpler diagnostics |
| Security | Zoned architecture with IDMZ, restricted SIS engineering | Defense in depth |

#### Case 2: Remote Wellpad and Pipeline SCADA

- RTUs on each wellpad communicate over cellular with satellite backup, using DNP3 or MQTT report-by-exception.
- Local buffering holds time-stamped events during outages.
- Polling cycles are designed against link latency (see worked example).
- Pipeline control center applications use redundant servers, with leak detection fed by time-aligned data.
- Security uses VPN or private APNs, strict access control and logging, aligned with API 1164 and applicable regulations.

#### Case 3: Modular Chemical Plant

- Process modules from several suppliers each carry their own controller and expose an MTP description and an OPC UA interface.
- An orchestration layer sequences module services according to the recipe.
- The plant network is segmented per module, with controlled conduits to the orchestration layer.
- Benefits include faster reconfiguration, and challenges include consistent module engineering, versioning and testing of module interfaces. Treat the benefits as design goals that depend on supplier conformance [Inference].

#### Case 4: Biologics Facility

- Bioreactor and purification skids run vendor PLCs integrated into a site DCS or batch system through OPC UA.
- ISA-88 recipes execute on units, with batch events and process data captured in the historian and eBR with synchronized time stamps.
- The validated network is segmented, under change control, and monitored.
- Environmental monitoring runs on validated wired and wireless sensors, with alarms integrated into quality workflows.
- Data integrity controls (audit trails, e-signatures, backup and restore tests) follow GxP expectations, with cloud analytics governed by supplier oversight and AI governance policies.

### Design and Commissioning Methodology

1. **Classify hazardous areas** and fix the protection concepts for each zone before selecting network technologies.
2. **Define control and safety boundaries**, including which functions stay hardwired.
3. **Select field technologies per area:** HART and analog for retained instruments, PA or H1 for existing segments, Ethernet-APL for new instrumentation where devices and engineering support are available.
4. **Design the control network:** redundancy, segment sizing, time synchronization.
5. **Plan data egress:** NOA channel, historian, IDMZ, and which data flows are one-way.
6. **Plan security:** zones, conduits, remote access, SIS protection.
7. **Plan validation and documentation** (pharma): qualification protocols, change control, audit-trail requirements.
8. **Factory and site acceptance tests:** include failover tests (controller, switch, link), loop checks and communication fault injection.
9. **Operate:** configuration backups, patch windows, spare strategy and periodic proof tests.

#### Troubleshooting Guide

| Symptom | Likely causes | First checks |
| --- | --- | --- |
| Intermittent fieldbus segment errors | Termination, shielding, power or cable damage | Segment power and signal quality diagnostics |
| HART values missing in asset tools | Multiplexer or I/O configuration, device description mismatch | I/O channel HART setting, device description version |
| Controller failover causes process upset | Non-bumpless transfer, network switchover delay | Synchronization status, redundancy diagnostics |
| SCADA data gaps from remote sites | Link outage without buffering, polling too slow | RTU buffer settings, polling cycle versus link latency |
| Historian time-stamp discrepancies | Unsynchronized clocks | Time source health, NTP configuration |
| Audit-trail gaps (pharma) | Missing logging configuration, unsynchronized time, uncontrolled change | Logging settings, change records |
| Unexpected traffic between zones | Misconfigured firewall rule or bridged interface | Conduit rules, traffic captures |

### Worked Examples

**Example**

A script covering sampling period, safety integrity, redundancy availability, Ethernet-APL versus H1 data rate, and satellite polling cycle:

```python
import math

# 1. Controller sample period heuristic (tau/10)
tau_s = 5.0
print(f"Max sample period for {tau_s:.1f} s time constant (tau/10): {tau_s / 10:.2f} s")

# 2. Simplified PFDavg calculations
lam_du = 2e-6          # dangerous undetected failure rate per hour (assumed)
ti_h = 8760.0          # proof-test interval, 1 year
beta = 0.05            # common-cause factor (assumed)

def sil_band(pfd):
    if 1e-5 <= pfd < 1e-4:
        return "SIL 4"
    if 1e-4 <= pfd < 1e-3:
        return "SIL 3"
    if 1e-3 <= pfd < 1e-2:
        return "SIL 2"
    if 1e-2 <= pfd < 1e-1:
        return "SIL 1"
    return "outside bands"

pfd_1oo1 = lam_du * ti_h / 2
pfd_1oo2_ind = (lam_du * ti_h) ** 2 / 3
pfd_1oo2 = pfd_1oo2_ind + beta * lam_du * ti_h / 2
print(f"1oo1 PFDavg: {pfd_1oo1:.2e} ({sil_band(pfd_1oo1)})")
print(f"1oo2 PFDavg, no common cause: {pfd_1oo2_ind:.2e} ({sil_band(pfd_1oo2_ind)})")
print(f"1oo2 PFDavg, beta 5%: {pfd_1oo2:.2e} ({sil_band(pfd_1oo2)})")

# 3. Availability of single vs redundant pair
a = 0.999
down_single_h = (1 - a) * 8760
a_pair = 1 - (1 - a) ** 2
down_pair_s = (1 - a_pair) * 8760 * 3600
print(f"Single unit downtime: {down_single_h:.2f} h/year")
print(f"Redundant pair downtime (ideal): {down_pair_s:.1f} s/year")

# 4. Ethernet-APL vs H1 rate and ideal transfer of a 512 KiB firmware image
h1_bps = 31_250
apl_bps = 10_000_000
bits = 512 * 1024 * 8
print(f"APL / H1 rate ratio: {apl_bps / h1_bps:.0f}")
print(f"Ideal transfer, H1: {bits / h1_bps:.1f} s; APL: {bits / apl_bps:.1f} s")

# 5. Sequential polling cycle over satellite links
n_rtu = 50
for name, rtt in (("GEO", 0.6), ("LEO", 0.05)):
    print(f"{name} sequential polling of {n_rtu} RTUs: {n_rtu * rtt:.1f} s per cycle")
print(f"GEO with 5 parallel sessions: {n_rtu * 0.6 / 5:.1f} s per cycle")
```

**Output**

```text
Max sample period for 5.0 s time constant (tau/10): 0.50 s
1oo1 PFDavg: 8.76e-03 (SIL 2)
1oo2 PFDavg, no common cause: 1.02e-04 (SIL 3)
1oo2 PFDavg, beta 5%: 5.40e-04 (SIL 3)
Single unit downtime: 8.76 h/year
Redundant pair downtime (ideal): 31.5 s/year
APL / H1 rate ratio: 320
Ideal transfer, H1: 134.2 s; APL: 0.4 s
GEO sequential polling of 50 RTUs: 30.0 s per cycle
LEO sequential polling of 50 RTUs: 2.5 s per cycle
GEO with 5 parallel sessions: 6.0 s per cycle
```

The failure rate, common-cause factor and round-trip times are assumptions chosen for illustration, so substitute vendor data and measured values. The result shows that common-cause failure dominates a redundant safety architecture, and that the transfer time and polling figures ignore protocol overhead, so real times are longer [Unverified for specific devices].

**Example**

A zone and conduit specification fragment for a pharmaceutical process area:

```yaml
zones:
  - name: process_control
    assets: [batch_controllers, bioreactor_skids, hmi_servers]
    validated: true
    time_source: ntp_redundant_traceable
  - name: site_operations
    assets: [historian, mes_ebr, lims_interface]
    validated: true
  - name: idmz
    assets: [broker, remote_access_gateway, patch_staging]

conduits:
  - from: process_control
    to: site_operations
    protocols: [opc_ua]
    direction: bidirectional_controlled
    logging: required
  - from: site_operations
    to: idmz
    protocols: [mqtt_tls]
    direction: outbound_only

change_control:
  network_changes: formal_change_request
  risk_assessment: required
  post_change_verification: required
audit:
  retain_logs_per_gmp_policy: true
  clock_drift_alarm_ms: 500   # example threshold, set per policy
```

Thresholds and retention rules follow the site's quality system, so the values here are examples.

### Trends

- **Ethernet-APL rollout:** growing device availability and engineering support, with adoption starting in pilots and brownfield expansions.
- **NOA and PA-DIM:** more monitoring and optimization data extracted through secure second channels.
- **Modular and orchestrated plants:** MTP and O-PAS-based concepts for flexible capacity, with maturity varying by supplier.
- **Software-defined and virtualized control:** a continuing evolution in process automation, with verification of determinism and availability still a deciding factor [Speculation on pace].
- **OPC UA FX instrumentation profiles:** a path toward controller-to-device interoperability for instrumentation.
- **Private wireless and remote operations:** wider coverage and centralized monitoring, with security and latency as gating factors.
- **Regulatory evolution:** revised GMP expectations for computerised systems and AI in pharma, and expanding sector cybersecurity regulation.

**Conclusion**

Process-industry networks balance four forces: continuous availability, hazardous-area and functional-safety constraints, long asset lifecycles, and growing demand for data. Established technologies (4–20 mA/HART, PROFIBUS PA, FOUNDATION Fieldbus H1, Modbus and DNP3 SCADA) remain deeply installed, while Ethernet-APL, NOA, MTP and OPC UA add bandwidth, openness and modularity without forcing wholesale replacement. Sector differences matter: oil and gas stress remote links and pipeline security, chemical plants stress hazard and modularity, and pharmaceutical plants stress validated systems and data integrity. Successful designs separate control, safety and data paths, quantify availability and safety targets rather than assuming them, and treat security and compliance as design inputs from the start.

**Related Topics**

- Ethernet-APL engineering: power classes, spur design and intrinsic safety verification
- FDI and FDT device integration and asset management workflows
- IEC 61511 safety lifecycle and SIS network design
- NAMUR Open Architecture implementation and unidirectional gateway design
- Module Type Package engineering and process orchestration layers
- O-PAS architecture and distributed control nodes
- Pipeline SCADA communications, leak detection data requirements and API 1164
- ISA-88 batch control and electronic batch record integration
- GxP validation of control networks, EU GMP Annex 11 and Annex 22
- Private 5G and WirelessHART for plant monitoring