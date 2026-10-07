## Water and Wastewater Treatment Systems


### Overview

The water and wastewater sector operates the control systems that treat, distribute, and collect the water supply and sewage for communities. It is distinguished from other industrial sectors by a combination of factors that together create a uniquely challenging security posture: direct public health consequence from process manipulation (contamination of drinking water), a very large number of small, often severely under-resourced utilities, widespread use of chemical dosing systems with acute toxicity potential, and, in many jurisdictions, minimal mandatory cybersecurity regulation compared to sectors such as electric power.

**Key Points**

- Unlike most industrial sectors, a successful attack on water treatment can directly and immediately endanger public health through contamination, not only through process or equipment damage.
- The sector is extremely fragmented: many countries have thousands of separate water utilities, ranging from large metropolitan systems with mature security programs to small rural systems operated by a handful of staff with no dedicated cybersecurity function.
- Chemical dosing (chlorine, fluoride, sodium hydroxide, and others) is a defining process control function with direct safety and public health stakes, making it a frequent focus of both real-world incidents and regulatory attention.
- Regulatory frameworks in this sector are generally less prescriptive and less uniformly enforced than NERC CIP in electric power, though this varies by jurisdiction and continues to evolve.

### Segment Overview

```mermaid
flowchart LR
    S["Source Water<br/>(rivers, reservoirs, groundwater)"] --> WT["Water Treatment Plant<br/>(intake, treatment, disinfection)"]
    WT --> DIST["Distribution System<br/>(pumping, storage tanks, network)"]
    DIST --> CUST["Customers<br/>(residential, commercial, industrial)"]
    CUST --> COL["Wastewater Collection<br/>(sewer network, lift stations)"]
    COL --> WWT["Wastewater Treatment Plant<br/>(treatment, disinfection)"]
    WWT --> REC["Receiving Water Body<br/>(river, ocean, reuse)"]
```

| Component | Function | Typical Control Systems |
| --- | --- | --- |
| Source water intake | Draws raw water from rivers, reservoirs, or wells | SCADA/PLC-based intake control |
| Water treatment plant | Removes contaminants and disinfects drinking water | PLC/DCS-based process control, chemical dosing systems |
| Distribution system | Moves treated water to customers via pumping and storage | SCADA for pump stations, tanks, and pressure zones |
| Wastewater collection | Gathers sewage from customers via gravity and pumped systems | Lift station SCADA/RTU |
| Wastewater treatment plant | Treats sewage before discharge or reuse | PLC/DCS-based process control, similar structure to water treatment |

### Water Treatment Process Control

#### Core Treatment Stages and Associated Control Points

| Stage | Purpose | Control/Monitoring Function |
| --- | --- | --- |
| Coagulation and flocculation | Aggregates suspended particles for removal | Chemical dosing control (coagulants) |
| Sedimentation | Settles out aggregated particles | Level and flow monitoring |
| Filtration | Removes remaining particulates | Filter backwash control, turbidity monitoring |
| Disinfection | Kills pathogens | Chlorine, chloramine, ozone, or UV dosing control |
| pH adjustment | Maintains water chemistry within safe and effective ranges | Chemical dosing control (acid/base) |
| Fluoridation (where practiced) | Adds fluoride for dental health, per local policy | Chemical dosing control |
| Finished water monitoring | Confirms water meets quality standards before distribution | Online analyzers (chlorine residual, turbidity, pH) feeding SCADA |

#### Chemical Dosing Systems: A Defining Risk Area

Chemical dosing control is the process function most directly tied to public health and safety in this sector, and has been the specific target in several publicly reported real-world incidents.

```mermaid
flowchart TD
    SP["Setpoint<br/>(e.g., chlorine target ppm)"] --> PLC["PLC/Dosing Controller"]
    PLC --> PUMP["Chemical Metering Pump"]
    PUMP --> PROC["Treatment Process"]
    PROC --> SENSOR["Online Analyzer<br/>(residual chlorine sensor)"]
    SENSOR --> PLC
    SENSOR --> HMI["HMI/SCADA<br/>(operator display and alarm)"]
```

**Key Points**

- Dosing setpoints are typically configured through an HMI, often remotely accessible to allow small utilities with limited on-site staff to adjust operations after hours.
- A manipulated setpoint (for example, drastically increasing a chemical dose) can be a direct path to a public health hazard, distinct from most other ICS sectors where a compromised setpoint more commonly threatens equipment or production rather than immediate public safety.
- Independent physical or procedural safeguards (operator monitoring, physical dosing limits, downstream water quality sampling) are important compensating controls precisely because the electronic control path alone should not be the only barrier against an unsafe dose.
- A widely reported 2021 incident at a Florida water treatment facility, in which a remote access tool was used to briefly increase a sodium hydroxide setpoint before an operator noticed and reverted it, is a frequently cited illustration of both the risk and the value of operator vigilance as a last line of defense; specifics of any particular incident should be verified against current public reporting rather than assumed from general familiarity.

### Distribution and Collection System Control

| Component | Function |
| --- | --- |
| Pump stations | Maintain pressure and move water through the distribution network |
| Storage tanks and reservoirs | Buffer supply and maintain pressure; level monitored and controlled via SCADA |
| Pressure zone management | Maintains appropriate pressure across topographically varied service areas |
| Lift stations (wastewater) | Pump sewage where gravity flow is insufficient; common failure point requiring reliable monitoring |
| SCADA telemetry (often radio or cellular) | Connects geographically dispersed pump stations, tanks, and lift stations to a central control room, similar in pattern to pipeline midstream telemetry in oil and gas |

**Key Points**

- Distribution and collection assets are often widely dispersed across a service territory, similar in character to upstream oil and gas wellpads or electric distribution substations, and frequently rely on radio or cellular telemetry rather than dedicated fiber.
- Loss of visibility or control over lift stations can cause sewage overflows with environmental and public health consequences, even without any direct manipulation of chemical dosing.
- Storage tank level manipulation could cause either service interruption (tank run-dry) or overflow, and can also mask or exacerbate a water quality problem if it affects blending or retention time.

### Protocols and Technologies

| Protocol/Technology | Typical Use | Security Characteristics |
| --- | --- | --- |
| Modbus/TCP and Modbus/RTU | PLC and RTU communication at treatment plants and remote sites | No native authentication |
| DNP3 | SCADA telemetry to remote pump stations, tanks, and lift stations | Original specification unauthenticated; Secure Authentication extensions exist but adoption varies widely by utility size |
| OPC and OPC UA | Data exchange between SCADA and business or reporting systems | OPC UA supports authentication and encryption when configured |
| Radio telemetry (licensed or unlicensed) | Common for connecting dispersed pump stations and tanks, especially in smaller or rural utilities | Frequently limited native security in legacy deployments |
| Cellular (public or private APN) | Increasingly used for remote site connectivity, including small utility SCADA | Security depends on APN configuration and use of VPN or equivalent controls |
| Remote access/remote desktop tools | Commonly used by small utility staff and contractors to adjust HMI settings after hours | A frequent focus of real-world incidents when deployed without multi-factor authentication or session restriction |

### Threat Landscape

| Threat Category | Example Concern |
| --- | --- |
| Direct public health targeting via chemical dosing | Manipulation of disinfection or pH-adjustment chemical setpoints |
| Remote access abuse | Weakly secured remote desktop or VPN tools used by small utility staff and contractors, frequently cited as an initial access vector in reported incidents |
| Ransomware affecting SCADA or business systems | Can force manual operation or degrade situational awareness, similar to patterns seen in other sectors |
| Loss of visibility at remote pump/lift stations | Could mask developing failures leading to service interruption or sewage overflow |
| Insider or disgruntled former employee access | Small utility environments with limited access review processes are a documented area of concern |
| Physical tampering at unmonitored remote sites | Similar to upstream oil and gas wellpads and electric distribution field equipment |
| Resource constraints amplifying all of the above | Many utilities lack dedicated security staff, making baseline hygiene (patching, access review, MFA) inconsistent |

### Regulatory and Governance Context

| Framework/Body | Relevance |
| --- | --- |
| America's Water Infrastructure Act (AWIA), United States | Requires risk and resilience assessments and emergency response plans for certain community water systems |
| EPA guidance (United States) | Provides cybersecurity guidance for water and wastewater utilities; specific mandatory cybersecurity program requirements have been subject to legal and regulatory developments that should be checked against current EPA guidance |
| Sector-specific ISACs | The Water Information Sharing and Analysis Center (WaterISAC) provides threat intelligence and guidance specific to the sector in the United States |
| NIST SP 800-82 and general ICS frameworks | Applied as general guidance in the absence of a sector-specific mandatory technical standard comparable to NERC CIP |
| Jurisdiction-specific regulation outside the U.S. | Varies significantly by country; some jurisdictions include water utilities under broader critical infrastructure or essential-service cybersecurity regulations (for example, under NIS2 in the EU) |

**Key Points**

- Compared to electric power's NERC CIP, water sector cybersecurity regulation has historically been less prescriptive and, in some jurisdictions, primarily guidance-based rather than mandatory with enforcement penalties, though this landscape is evolving and should be checked against current regulatory status.
- The extreme range in utility size (from serving a few hundred customers to several million) means a single regulatory approach struggles to fit all operators equally well, a recurring policy challenge specific to this sector's structure.

### Security Architecture Patterns

```mermaid
flowchart TD
    subgraph HQ["Utility Business Office"]
        ERP["Billing / Business Systems"]
        EMAIL["Email / General IT"]
    end
    DMZ["Industrial DMZ<br/>(where implemented)"]
    subgraph Plant["Treatment Plant"]
        SCADA["Plant SCADA/HMI"]
        DOSE["Chemical Dosing PLC"]
        HIST["Plant Historian"]
    end
    TELEM["Remote Telemetry<br/>(radio/cellular)"]
    subgraph Remote["Remote Sites"]
        PUMP["Pump Stations"]
        TANK["Storage Tanks"]
        LIFT["Lift Stations"]
    end
    REMOTE_ACCESS["Remote Access Tool<br/>(vendor/staff, after-hours)"]

    ERP --- DMZ
    DMZ --> SCADA
    SCADA --> DOSE
    SCADA --- HIST
    SCADA --> TELEM
    TELEM --> PUMP
    TELEM --> TANK
    TELEM --> LIFT
    REMOTE_ACCESS -.->|"often direct to HMI,<br/>frequently under-secured"| SCADA
```

**Key Points**

- Many small and mid-sized utilities lack a formal industrial DMZ, and the boundary between business IT and plant SCADA may be poorly defined or absent, a pattern less common in more mature sectors like electric power.
- The remote access path used for after-hours staff and vendor convenience is disproportionately represented in publicly reported water sector incidents relative to its role in other sectors' incident histories, making it a priority control point.
- Chemical dosing control, sitting directly behind plant SCADA, deserves the same segmentation and access scrutiny given to any high-consequence control point in other sectors, such as safety instrumented systems in oil and gas or protective relays in electric power.

### Applying General ICS Security Practices to the Sector

| General ICS Practice | Sector-Specific Application |
| --- | --- |
| Purdue model zones and conduits | Aspirational for many utilities; smaller systems often need to build basic segmentation before more advanced zone/conduit modeling is practical |
| Behavioral baselining and anomaly detection | Well suited to stable dosing and telemetry polling patterns; resource constraints at small utilities often limit adoption to larger systems or shared regional services |
| ICS penetration testing methodology | Chemical dosing systems and any function with direct public health impact are strong candidates for the general principle of avoiding live active exploitation, tested via lab replicas instead |
| Lab and digital twin environments | Valuable for dosing control logic validation given the severity of a live testing mistake; less commonly available to small utilities due to cost |
| Tabletop exercises and OT drills | Scenarios commonly center on chemical dosing manipulation, remote access abuse, and loss of visibility at remote sites; increasingly encouraged or required under frameworks like AWIA risk assessments |
| Purple teaming across IT/OT boundaries | Applicable primarily to larger utilities with a defined IT/OT boundary and mature security operations |
| Reporting and remediation prioritization | Consequence scoring must weigh direct public health impact as the highest category, often above equipment or production loss |

### Common Findings and Risk Areas in the Sector

- Remote access tools (remote desktop, VPN, or vendor-installed software) protected only by a single shared password, without multi-factor authentication.
- Internet-facing HMI or SCADA interfaces, sometimes discoverable via public search engines for exposed devices, particularly at smaller utilities.
- Absent or minimal network segmentation between business IT and plant SCADA.
- Chemical dosing setpoints adjustable remotely with no independent alerting on out-of-range changes.
- Default or unchanged vendor credentials on PLCs, HMIs, and RTUs.
- Limited or no logging of remote access sessions, hampering incident investigation.
- Inconsistent patching due to limited IT/OT staff capacity, especially common at small and rural utilities.
- Reliance on informal knowledge (a single operator's familiarity with the system) rather than documented procedures, creating both a security and a continuity risk.
- Shared accounts across multiple staff and contractors, complicating access accountability.

### Best Practices Specific to the Sector

1. **Prioritize securing remote access above most other controls**, given its outsized role in reported incidents: require multi-factor authentication, unique accounts, session logging, and disable access when not actively needed rather than leaving it persistently open.
2. **Treat chemical dosing control as the sector's highest-consequence function**, applying the strongest available segmentation, access control, and independent alerting to any path capable of changing a dosing setpoint.
3. **Maintain independent physical or procedural safeguards for dosing**, so that a compromised electronic setpoint is not the sole barrier against an unsafe dose (for example, operator monitoring practices and downstream water quality sampling).
4. **Build basic network segmentation first** at utilities without an existing industrial DMZ, rather than attempting a full Purdue-model implementation immediately; incremental improvement is more realistic given typical resource constraints.
5. **Remove or restrict internet-facing HMI and SCADA interfaces**, verifying exposure using external scanning or search-engine reconnaissance techniques as part of routine security review.
6. **Leverage shared or regional resources** where individual utility budgets cannot support dedicated security staff: shared SOC services, WaterISAC threat intelligence, and state or regional assistance programs common in some jurisdictions.
7. **Conduct risk and resilience assessments and emergency response planning** consistent with applicable requirements (such as AWIA in the United States), and use these as the basis for prioritizing security investment.
8. **Include chemical dosing manipulation scenarios in tabletop exercises**, given both the documented real-world precedent and the acute public health stakes.
9. **Document operational knowledge formally** rather than relying on institutional memory held by a small number of staff, supporting both security and operational continuity.
10. **Verify current regulatory expectations directly**, since mandatory cybersecurity requirements for this sector have been the subject of ongoing legal and regulatory development in several jurisdictions and should not be assumed static.

**Conclusion**

Water and wastewater treatment systems present a distinctive combination within industrial cybersecurity: direct and immediate public health consequence from process manipulation, particularly through chemical dosing control, combined with a highly fragmented sector where resource constraints at small and rural utilities are often the dominant practical challenge rather than sophisticated threat actor capability alone. Remote access security and chemical dosing protection stand out as the two highest-priority control areas given the pattern seen in publicly reported incidents. Applying general ICS security principles, network segmentation, baselining, careful testing, and exercises, remains valid in this sector, but must be adapted to the reality that many operators lack the dedicated security resources common in more mature sectors like electric power, making pragmatic, prioritized, and often shared or externally supported approaches especially important.

**Related Topics**

- Remote access security for small and resource-constrained utilities
- Chemical dosing control system security and independent safeguards
- America's Water Infrastructure Act (AWIA) risk and resilience assessments
- WaterISAC and sector-specific threat intelligence sharing
- Electric power generation, transmission, and distribution
- Oil and gas upstream, midstream, and downstream
- Behavioral baselining and anomaly detection
- Tabletop exercises and OT specific drills
- Network segmentation for resource-constrained OT environments
- Safety instrumented systems and independent protection layers across sectors