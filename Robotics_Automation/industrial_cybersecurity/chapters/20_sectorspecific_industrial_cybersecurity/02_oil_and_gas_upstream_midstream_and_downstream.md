## Oil and Gas Upstream, Midstream, and Downstream


### Overview

The oil and gas sector spans three distinct operational segments, each with different physical processes, geographic characteristics, and control system architectures: **upstream** (exploration and production), **midstream** (transportation and storage), and **downstream** (refining and distribution to end markets). Unlike electric power, where the physical product cannot be stored, oil and gas systems have significant buffering capacity (tanks, pipeline linepack, storage caverns), which changes the availability calculus, but the sector introduces its own distinctive hazards: flammable and explosive materials, high-pressure systems, remote and unmanned facilities, and, in pipelines, extremely long linear assets spanning vast and often poorly monitored geography.

**Key Points**

- Each segment (upstream, midstream, downstream) has a different risk profile, asset density, and typical control architecture, so "oil and gas security" is not a single uniform practice.
- Remote, unmanned, and geographically dispersed assets (wellheads, pump stations, tank farms) are far more common here than in most other ICS sectors, creating distinctive physical and communications security challenges.
- Process safety and the potential for fire, explosion, and toxic release (particularly hydrogen sulfide in sour gas operations) make safety instrumented systems especially prominent throughout the sector.
- Pipeline midstream operations are subject to specific regulatory attention in several jurisdictions, notably TSA security directives in the United States following high-profile incidents.

### Segment Overview

```mermaid
flowchart LR
    U["Upstream<br/>(exploration, drilling,<br/>wellheads, production)"] --> M["Midstream<br/>(pipelines, compressor/pump<br/>stations, storage, terminals)"]
    M --> D["Downstream<br/>(refineries, petrochemical<br/>plants, distribution, retail)"]
```

| Segment | Function | Typical Control Systems |
| --- | --- | --- |
| Upstream | Locating and extracting crude oil and natural gas | Wellhead SCADA/RTU, drilling rig control systems, artificial lift control, gathering system SCADA |
| Midstream | Transporting and storing oil and gas between production and processing/consumption points | Pipeline SCADA, compressor and pump station control, tank farm and terminal automation, leak detection systems |
| Downstream | Refining crude into products and delivering them to market | Refinery DCS, process safety systems, terminal automation, retail fuel systems |

### Upstream Segment

#### Control Architecture

Upstream operations are characterized by a large number of geographically dispersed, often unmanned or minimally staffed sites (wellpads), each with relatively simple local control feeding into a centralized SCADA system.

| Component | Function |
| --- | --- |
| Wellhead RTU/PLC | Monitors and controls individual well parameters (pressure, flow, artificial lift equipment) |
| Artificial Lift Control | Manages pumping equipment (rod pumps, electric submersible pumps, gas lift) used to bring hydrocarbons to the surface once natural pressure declines |
| Gathering System SCADA | Aggregates data and control across many wellpads feeding into a central gathering point |
| Drilling Rig Control Systems | Control drilling parameters during active drilling operations; often vendor-managed and temporarily connected |
| Production Optimization Software | Analytics layered on production data, often cloud-connected for remote optimization |

#### Upstream-Specific Considerations

- **Remote communications:** Wellpads frequently rely on cellular, satellite, or private radio links rather than dedicated fiber, since many sites are in areas without existing telecommunications infrastructure. These links are often less monitored and can be easier to intercept or disrupt than wired connections.
- **Unmanned and minimally staffed sites:** Many wellpads have no permanent personnel, meaning physical tampering with an RTU or communication equipment may go unnoticed for extended periods.
- **Vendor and contractor connectivity:** Drilling contractors, well service companies, and artificial lift vendors frequently require temporary or ongoing remote access to equipment they service, creating a broad and sometimes poorly tracked third-party access surface.
- **Hydrogen sulfide (H2S) hazard:** In "sour" oil and gas fields, H2S gas detection and safety systems are critical; any compromise affecting gas detection or ventilation control has acute life-safety implications distinct from most other ICS sectors.
- **Scale and heterogeneity:** A single operator may manage thousands of wellpads with equipment from many vendors and vintages, making consistent security configuration and patching difficult.

### Midstream Segment

#### Pipeline SCADA Architecture

Pipeline systems move crude oil, refined products, or natural gas over long distances, monitored and controlled from a centralized control center.

```mermaid
flowchart TD
    CC["Pipeline Control Center<br/>(SCADA/HMI, Leak Detection)"] --> COMM["Communications Backbone<br/>(fiber, microwave, satellite, cellular)"]
    COMM --> PS1["Pump/Compressor Station 1<br/>(RTU, local control)"]
    COMM --> PS2["Pump/Compressor Station 2<br/>(RTU, local control)"]
    COMM --> VS["Valve Sites<br/>(remote-operated valves, RTU)"]
    COMM --> TF["Tank Farm / Terminal<br/>(tank gauging, custody transfer)"]
    PS1 --- Pipe1["Pipeline segment"]
    Pipe1 --- VS
    VS --- Pipe2["Pipeline segment"]
    Pipe2 --- PS2
```

| Component | Function |
| --- | --- |
| Pipeline Control Center SCADA | Centralized monitoring and control of the entire pipeline route |
| Pump Stations (liquid pipelines) | Maintain pressure and flow along the pipeline |
| Compressor Stations (gas pipelines) | Maintain gas pressure and flow |
| Remote-Operated Valves (ROVs) | Allow isolation of pipeline segments, critical for both operational control and emergency response |
| Leak Detection System (LDS) | Uses flow, pressure, and pattern analysis (or external sensing) to detect potential leaks |
| Tank Farms and Terminals | Storage and custody transfer points, often with independent automation for inventory and product quality |

#### Midstream-Specific Considerations

- **Geographic scale:** A single pipeline can span hundreds or thousands of kilometers, crossing multiple jurisdictions, making physical security and communications infrastructure protection a large-scale logistical challenge.
- **Leak detection integrity:** Leak detection systems rely on accurate, timely field data; manipulation of flow or pressure readings could mask a leak or trigger false shutdowns, with both safety/environmental and financial consequences.
- **Remote-operated valve security:** Unauthorized operation of a remote valve could cause pressure surges, service interruption, or, in extreme cases, contribute to a rupture; valve control commands are a high-consequence target.
- **Custody transfer measurement:** Fiscal and custody metering systems, where ownership of product transfers between parties, have financial integrity requirements in addition to operational and safety requirements.
- **Cross-border and multi-operator pipelines:** Shared or interconnected pipeline systems introduce coordination and trust-boundary considerations between operators, conceptually similar to ICCP links in the electric sector but generally less standardized.

#### Regulatory Context (Midstream, United States)

Following high-profile pipeline security incidents, the U.S. Transportation Security Administration (TSA) has issued security directives specifically applicable to pipeline operators, covering areas such as cybersecurity coordinator designation, incident reporting, vulnerability assessment, and contingency and recovery planning. Requirements have evolved since their initial issuance; current applicability, specific control requirements, and reporting timelines should be verified directly against TSA's current published guidance rather than assumed, since directives in this area have been revised multiple times.

### Downstream Segment

#### Refinery Control Architecture

Refineries are complex, continuous-process facilities and, from a control systems perspective, closely resemble the general process industry patterns described in broader ICS practice, but at very large scale and with intensive process safety requirements due to flammable and toxic materials.

| Component | Function |
| --- | --- |
| Distributed Control System (DCS) | Primary process control across refining units (distillation, cracking, reforming, treating) |
| Safety Instrumented Systems (SIS) | Independent layer of protection for fire, explosion, and toxic release prevention, separate from the DCS |
| Advanced Process Control (APC) | Optimization layer improving yield and efficiency, often with vendor cloud connectivity |
| Fire and Gas Detection Systems | Detect combustible gas, toxic gas, and fire conditions, tightly integrated with emergency shutdown systems |
| Emergency Shutdown System (ESD) | Brings the process, or specific units, to a safe state on detection of a hazardous condition |
| Terminal Automation Systems | Manage loading and unloading of refined products at terminals, often including custody transfer metering |

#### Downstream-Specific Considerations

- **Process safety criticality:** The consequence of a control system failure or compromise in a refinery can include fire, explosion, and toxic release, making the separation and integrity of safety instrumented systems especially critical; this is an environment where the general ICS principle that safety systems are excluded from active penetration testing is particularly firmly applied.
- **Large, complex site networks:** A single refinery can have tens of thousands of I/O points and hundreds of controllers, increasing the difficulty of maintaining an accurate asset inventory and consistent segmentation.
- **Petrochemical integration:** Many refineries are integrated with adjacent petrochemical plants, sharing utilities and sometimes network infrastructure, which can blur zone boundaries if not deliberately segmented.
- **Retail and distribution endpoints:** Downstream also includes fuel terminals and retail fueling infrastructure, which increasingly incorporate networked point-of-sale, payment, and inventory systems that bridge into more conventional IT security concerns (payment card data, for example) layered on top of OT concerns (tank gauging, dispenser control).

### Protocols and Technologies Across the Sector

| Protocol/Technology | Typical Use | Security Characteristics |
| --- | --- | --- |
| Modbus/TCP and Modbus/RTU | RTU and PLC communication, wellhead and pipeline field devices | No native authentication |
| DNP3 | Pipeline and midstream SCADA telemetry | Original specification unauthenticated; Secure Authentication extensions available |
| OPC Classic and OPC UA | Data exchange between control systems and historians/business applications | OPC UA supports authentication and encryption when configured; OPC Classic relies on DCOM with a broad attack surface |
| Proprietary radio and satellite telemetry | Remote wellpad and valve site communication | Varies widely by vendor; often limited native security, especially in older deployments |
| Cellular (private APN or public) | Remote site connectivity where wired infrastructure is unavailable | Security depends on APN configuration, VPN use, and carrier-side controls |
| Foundation Fieldbus, HART, PROFIBUS | Field instrumentation in refineries and processing facilities | Primarily designed for reliability and interoperability, with limited native security |

### Threat Landscape

| Threat Category | Example Concern |
| --- | --- |
| Ransomware affecting IT with OT-adjacent shutdown | A widely reported 2021 incident affecting a major U.S. pipeline operator's IT systems led to a precautionary shutdown of pipeline operations, illustrating how IT compromise alone can disrupt midstream delivery even without direct OT compromise |
| Manipulation of leak detection or valve control | Could mask a leak, cause unnecessary shutdowns, or contribute to unsafe pressure conditions |
| Compromise of remote wellpad or valve site equipment | Physical and communications exposure at unmanned sites increases opportunity for tampering |
| Attacks on safety instrumented systems | Documented malware families have specifically targeted safety systems in petrochemical facilities, motivating strict isolation and integrity controls for SIS |
| Supply chain compromise of vendor-managed equipment | Drilling, artificial lift, and specialty vendors often maintain remote access to equipment they service |
| Physical sabotage combined with cyber disruption | Long, exposed pipeline routes are inherently more accessible to physical interference than a contained plant site |
| Insider threat | Personnel or contractors with legitimate access across widely distributed assets |

Named incidents, attribution, and evolving threat actor capability in this sector should be checked against current public reporting and sector information-sharing sources, since this landscape develops over time.

### Security Architecture Patterns

```mermaid
flowchart TD
    subgraph HQ["Corporate / Control Center IT"]
        ERP["ERP, Business Systems"]
        HIST_C["Central Historian"]
    end
    DMZ["Industrial DMZ"]
    subgraph MID["Midstream SCADA (Control Center)"]
        SCADA["Pipeline SCADA/HMI"]
        LDS["Leak Detection System"]
    end
    COMMS["Field Communications Network<br/>(fiber/microwave/satellite/cellular)"]
    subgraph FIELD["Field Sites"]
        RTU_PS["Pump/Compressor Station RTU"]
        RTU_VS["Valve Site RTU"]
        RTU_WELL["Wellhead RTU"]
    end

    ERP --- DMZ
    HIST_C --- DMZ
    DMZ --> SCADA
    SCADA --> LDS
    SCADA --> COMMS
    COMMS --> RTU_PS
    COMMS --> RTU_VS
    COMMS --> RTU_WELL
```

**Key Points**

- The industrial DMZ concept applies between corporate IT and pipeline or refinery SCADA/DCS, following the same Purdue-model logic used across ICS sectors generally.
- The **field communications network** is a distinctive additional layer in upstream and midstream operations, extending trust and connectivity across vast geography using mixed media (fiber, microwave, satellite, cellular), and is itself a segment requiring dedicated security attention rather than being treated as an extension of the trusted control center network.
- In downstream refineries, the pattern more closely resembles a single large industrial site, similar in structure to general process-industry architecture, but scaled up significantly with intensive SIS separation.

### Applying General ICS Security Practices to the Sector

| General ICS Practice | Sector-Specific Application |
| --- | --- |
| Purdue model zones and conduits | Applied within refineries and pipeline control centers; extended conceptually to cover the field communications network in upstream/midstream |
| Behavioral baselining and anomaly detection | Well suited to pipeline SCADA (predictable polling patterns) and refinery DCS traffic; more challenging on variable-latency satellite/cellular links to remote wellpads |
| ICS penetration testing methodology | Especially constrained in refineries given SIS criticality; upstream wellhead testing must account for remote, sometimes unmanned, and hazardous-area (explosive atmosphere) equipment |
| Lab and digital twin environments | Used for pipeline SCADA and leak detection system validation, and for refinery DCS/SIS testing given the severe consequence of live testing |
| Tabletop exercises and OT drills | Scenarios commonly include pipeline shutdown decisions, wellpad communications loss, and refinery process safety events |
| Purple teaming across IT/OT boundaries | Directly informed by real-world incidents where IT compromise led to precautionary OT/pipeline shutdown |
| Reporting and remediation prioritization | Consequence scoring must weigh fire, explosion, and toxic release potential heavily, particularly in downstream and sour upstream/midstream operations |

### Common Findings and Risk Areas in the Sector

- Unauthenticated or weakly protected radio, satellite, or cellular links to remote wellpads and valve sites.
- Vendor and contractor remote access to wellhead or artificial lift equipment with limited utility oversight or session monitoring.
- Leak detection systems relying on field data with no independent integrity verification.
- Flat or under-segmented refinery networks bridging process control, business, and sometimes petrochemical or terminal systems.
- Safety instrumented systems with insufficient logical and physical separation from the DCS.
- Inconsistent asset inventories across thousands of geographically dispersed upstream sites.
- Aging RTUs and field equipment at remote sites with limited practical ability to patch or upgrade due to physical access difficulty.
- Terminal automation and retail fueling systems bridging OT (tank gauging, dispensers) and IT (payment, point-of-sale) concerns without clear ownership of the boundary.

### Best Practices Specific to the Sector

1. **Treat field communications networks (satellite, cellular, radio) as a distinct security domain** requiring dedicated encryption, authentication, and monitoring, not as a trusted extension of the control center network.
2. **Apply strict physical and logical separation to safety instrumented systems** in refineries and sour-service upstream/midstream facilities, consistent with general SIS isolation principles but with particular rigor given fire, explosion, and toxic release potential.
3. **Manage vendor and contractor remote access to remote wellhead and artificial lift equipment** with the same rigor applied to central control center access, including time-limited sessions and logging.
4. **Add integrity verification to leak detection data paths** where feasible, given the safety, environmental, and financial consequences of manipulated readings.
5. **Maintain an accurate, current asset inventory across geographically dispersed upstream assets**, recognizing this as harder than in a single-site facility and prioritizing it accordingly.
6. **Coordinate IT and pipeline/refinery incident response explicitly**, given the documented real-world pattern of IT-originated incidents forcing OT-side precautionary shutdowns.
7. **Align tabletop and drill scenarios with sector-realistic events**: pipeline shutdown decisions, wellpad communications loss, refinery process safety events, and terminal or retail system compromise.
8. **Track evolving pipeline-specific regulatory requirements (such as TSA security directives in the U.S.)** directly against current published guidance, given the pace of revision in this area.
9. **Extend segmentation discipline to terminal automation and retail systems** that bridge OT and payment/IT concerns.
10. **Participate in sector information sharing** relevant to oil and gas (such as the Oil and Natural Gas Information Sharing and Analysis Center, ONG-ISAC, in North America) for timely threat intelligence.

**Conclusion**

The oil and gas sector's three segments each present distinct control system architectures and risk profiles: upstream's remote, dispersed, often unmanned wellsites; midstream's long-distance pipeline SCADA and leak detection systems spanning vast and sometimes cross-jurisdictional geography; and downstream's large, complex, safety-critical refinery process control. Common threads across all three include reliance on remote and sometimes unmonitored communications infrastructure, intensive process safety requirements given flammable and toxic materials, and a documented real-world pattern where IT-side compromise can force operationally significant OT shutdowns even without direct control system exploitation. Effective security in this sector applies general ICS principles, adapted specifically to the sector's geographic scale, remote asset management challenges, and the acute safety consequences of failure.

**Related Topics**

- Safety instrumented systems in refining and petrochemical processes
- Pipeline SCADA and leak detection system security
- Remote and unmanned field site security (wellheads, valve sites)
- TSA pipeline security directives and regulatory compliance
- Vendor and third-party remote access management
- Field communications security (satellite, cellular, radio telemetry)
- Terminal automation and retail fueling system security
- Water and wastewater sector industrial cybersecurity
- Electric power generation, transmission, and distribution
- MITRE ATT&CK for ICS applied to oil and gas incidents