## Transportation, Rail, and Maritime Systems


### Overview

Transportation control systems govern the safe movement of people and goods across rail networks, maritime vessels and ports, and broader transportation infrastructure (traffic control, aviation ground systems, and mass transit). This sector is distinguished by its reliance on **safety-critical, often internationally standardized signaling and navigation systems**, a mix of moving assets (trains, ships) and fixed infrastructure (signaling, port cranes, traffic control centers), and jurisdictional complexity, since vessels and, in some regions, rail systems routinely cross national and regulatory boundaries.

**Key Points**

- Rail signaling and train control systems are fail-safe by design (defaulting to a restrictive or stopped state on fault), which shapes how a cyber-induced fault manifests, typically as service disruption rather than direct collision, though this design assumption must not be taken as an absolute guarantee against all attack scenarios.
- Maritime systems combine vessel-based navigation and control (bridge systems, engine control) with shore-based port and terminal operations, each with distinct architectures and threat exposure.
- GPS and satellite navigation dependency is a cross-cutting vulnerability across rail, maritime, and broader transportation, since jamming or spoofing can affect positioning, timing, and, in maritime, collision avoidance systems.
- Regulatory frameworks vary significantly by mode and jurisdiction: rail and maritime each have their own international and national bodies, and requirements differ substantially between them and from sectors like electric power.

### Segment Overview

```mermaid
flowchart LR
    subgraph Rail["Rail Systems"]
        R1["Signaling and<br/>Interlocking"]
        R2["Train Control<br/>(ATP/ATC/CBTC)"]
        R3["Rail Operations Center"]
    end
    subgraph Maritime["Maritime Systems"]
        M1["Vessel Navigation<br/>and Bridge Systems"]
        M2["Vessel Engine and<br/>Cargo Control"]
        M3["Port and Terminal<br/>Operations"]
    end
    subgraph Broader["Broader Transportation"]
        T1["Traffic Management<br/>Systems"]
        T2["Mass Transit<br/>Operations"]
        T3["Aviation Ground<br/>Systems"]
    end
```

| Segment | Function | Typical Control Systems |
| --- | --- | --- |
| Rail signaling and interlocking | Ensures safe train separation and route setting | Interlocking systems, signaling PLCs, axle counters, track circuits |
| Train control | Enforces speed and movement authority limits | Automatic Train Protection (ATP), Automatic Train Control (ATC), Communications-Based Train Control (CBTC) |
| Rail operations center | Centralized monitoring and dispatch | SCADA-like dispatch systems, Centralized Traffic Control (CTC) |
| Vessel navigation | Positioning, route planning, collision avoidance | Electronic Chart Display and Information System (ECDIS), radar, Automatic Identification System (AIS), GPS/GNSS receivers |
| Vessel engine and cargo control | Propulsion, power management, cargo handling automation | Marine engine control systems, ballast and cargo control systems |
| Port and terminal operations | Cargo handling, container tracking, vessel scheduling | Terminal Operating Systems (TOS), crane control systems, gate automation |
| Traffic management | Road traffic signal and flow control | Traffic signal controllers, Intelligent Transportation Systems (ITS) |

### Rail Systems

#### Signaling and Train Control Architecture

```mermaid
flowchart TD
    OCC["Operations Control Center<br/>(CTC/Dispatch)"] --> COMMS["Communications Network<br/>(fiber, radio)"]
    COMMS --> INT1["Interlocking 1"]
    COMMS --> INT2["Interlocking 2"]
    INT1 --> SIG1["Signals / Points"]
    INT1 --> TC1["Track Circuits /<br/>Axle Counters"]
    COMMS --> ATP["Onboard ATP/ATC<br/>(train-borne equipment)"]
```

| Component | Function |
| --- | --- |
| Interlocking | Ensures only safe combinations of signal aspects and track switch (point) positions are set, preventing conflicting movements |
| Track circuits / axle counters | Detect train presence on a section of track, feeding interlocking logic |
| Automatic Train Protection (ATP) | Onboard and wayside system enforcing speed limits and stopping trains that exceed movement authority |
| Communications-Based Train Control (CBTC) | Modern signaling using continuous train-to-wayside digital communication (often radio-based) rather than fixed track circuits, common in mass transit/metro systems |
| European Train Control System (ETCS) / Positive Train Control (PTC) | Regional standardized train control and protection systems (ETCS in Europe and elsewhere; PTC mandated on much of the U.S. rail network) |
| Centralized Traffic Control (CTC) | Dispatcher-level system for route setting and traffic management across a rail network |

**Key Points**

- Rail signaling is designed around the **fail-safe principle**: any detected fault or loss of communication typically causes signals to default to a restrictive (stop) indication rather than a permissive one, which is a foundational safety design distinct from, but conceptually related to, the safety instrumented system philosophy in process industries.
- CBTC and similar modern systems rely on continuous digital communication (often Wi-Fi-based or proprietary radio) between trains and wayside equipment, introducing a wireless attack surface not present in older fixed-block, track-circuit-based signaling.
- Legacy signaling equipment, particularly relay-based interlockings, can have very long service lives (decades), similar to legacy PLCs and RTUs in other ICS sectors, and may have limited or no built-in cybersecurity features.
- PTC and ETCS deployments, being relatively modern and standards-driven, generally incorporate more security consideration than legacy signaling but still depend heavily on GPS/GNSS for positioning in many implementations.

#### Rail-Specific Risk Considerations

- **GPS/GNSS dependency:** Many modern train control and positioning systems rely on satellite navigation; jamming or spoofing could degrade positioning accuracy, though fail-safe design principles are intended to default to a safe state rather than an unsafe permissive one when positioning data becomes unreliable.
- **Wireless CBTC communication:** Radio-based train-to-wayside links used in CBTC deployments require the same rigor applied to any industrial wireless link, including authentication and interference resilience.
- **Operations center as a chokepoint:** Compromise of the Centralized Traffic Control or dispatch system, even without directly manipulating trackside safety equipment, can disrupt service extensively by disabling coordinated operation.
- **Freight versus passenger rail differences:** Freight rail networks often cover vast geography with many remote, unmonitored trackside locations, similar in character to oil and gas pipeline or electric transmission field assets, while urban transit systems have denser, more centrally monitored infrastructure.

### Maritime Systems

#### Vessel-Based Systems

```mermaid
flowchart TD
    subgraph Bridge["Bridge Systems (svg_diagram)"]
        ECDIS["ECDIS<br/>(Electronic Chart Display)"]
        RADAR["Radar"]
        AIS["AIS<br/>(Automatic Identification System)"]
        GPS_V["GPS/GNSS Receiver"]
        AUTOPILOT["Autopilot"]
    end
    subgraph Engine["Engine Room Systems"]
        ECS["Engine Control System"]
        PMS["Power Management System"]
    end
    subgraph Cargo["Cargo Systems"]
        BALLAST["Ballast Control"]
        CARGO_C["Cargo Monitoring/Control"]
    end
    SATCOM["Satellite Communication<br/>(shore connectivity)"]

    GPS_V --> ECDIS
    GPS_V --> AIS
    ECDIS --> AUTOPILOT
    RADAR --> AUTOPILOT
    SATCOM --> Bridge
    SATCOM --> Engine
```

| Component | Function |
| --- | --- |
| ECDIS (Electronic Chart Display and Information System) | Digital navigational charting, largely replacing paper charts on many vessels |
| AIS (Automatic Identification System) | Broadcasts and receives vessel identity, position, and course for collision avoidance and traffic monitoring |
| Radar | Detects nearby vessels, obstacles, and terrain |
| GPS/GNSS receivers | Provide position and precise timing, feeding ECDIS, AIS, and autopilot systems |
| Autopilot | Maintains course, integrated with navigation sensor data |
| Engine Control System | Manages propulsion machinery, increasingly computer-controlled on modern vessels |
| Power Management System | Manages electrical generation and distribution aboard the vessel |
| Ballast and Cargo Control | Manages vessel stability and cargo handling, safety-critical for vessel trim and stability |
| Satellite communication | Provides shore-based connectivity for operations, crew welfare, and increasingly remote diagnostics/maintenance |

**Key Points**

- **AIS integrity is a well-documented concern:** AIS was designed for collision avoidance and traffic monitoring, not security, and publicly documented research has demonstrated the ability to spoof or manipulate AIS data (false vessel positions, phantom vessels), which can affect situational awareness both aboard vessels and at shore-based vessel traffic monitoring centers.
- **GPS spoofing and jamming affecting navigation:** Publicly reported incidents in various regions have documented GPS interference affecting vessel positioning, underscoring the same satellite-navigation dependency risk seen in rail and other sectors.
- **Increasing vessel connectivity:** Modern vessels increasingly have satellite connectivity for remote monitoring, software updates, and crew internet access, extending the vessel's network boundary in ways historically atypical for maritime systems, and creating an IT/OT boundary aboard the ship analogous in concept to the industrial DMZ pattern used ashore.
- **Autonomous and remotely operated vessel technology** is an emerging area where cybersecurity has direct and immediate safety implications, since a compromised or degraded control link could directly affect vessel navigation without a human operator physically present to intervene.

#### Port and Terminal Operations

| Component | Function |
| --- | --- |
| Terminal Operating System (TOS) | Coordinates container tracking, yard planning, and vessel loading/unloading schedules |
| Crane Control Systems | Automated or semi-automated control of ship-to-shore and yard cranes |
| Gate Automation | Automated truck gate processing, often integrated with TOS and customs/security systems |
| Port Community Systems | Electronic data interchange between shipping lines, terminal operators, customs, and other port stakeholders |

**Key Points**

- Modern container terminals increasingly use highly automated or fully automated cranes and yard equipment, converging port operations technology with the general discrete manufacturing and robotics security concerns described for that sector.
- A TOS outage or compromise can halt cargo movement across an entire terminal, with cascading effects on shipping schedules and, at major ports, broader supply chain impact, similar in economic pattern to pipeline shutdowns in midstream oil and gas.
- Port systems sit at a complex multi-stakeholder boundary (terminal operator, shipping lines, customs, trucking companies), creating a broader and more heterogeneous trust boundary than is typical of a single-operator industrial site.

### Broader Transportation Systems

| Component | Function | Security Considerations |
| --- | --- | --- |
| Traffic signal controllers | Control road intersection signal timing | Often on municipal networks with variable security maturity; documented research has shown some legacy controllers vulnerable to unauthorized access |
| Intelligent Transportation Systems (ITS) | Broader traffic management, variable message signs, incident detection | Increasing connectivity and, in some deployments, vehicle-to-infrastructure communication |
| Mass transit operations (beyond rail signaling) | Fare collection, fleet management, passenger information systems | Fare and payment systems introduce IT-style data protection concerns layered on operational systems |
| Aviation ground systems | Airport ground control, baggage handling, ground support equipment | Distinct regulatory and operational environment from rail and maritime; generally governed by aviation-specific security frameworks |

### Regulatory and Governance Context

| Framework/Body | Relevance |
| --- | --- |
| International Maritime Organization (IMO) | Issued guidelines requiring maritime cyber risk management to be addressed within existing Safety Management Systems under the ISM Code; specific requirements and implementation dates should be verified against current IMO publications |
| International Association of Classification Societies and flag state requirements | Various class societies and flag states have issued or are developing cyber-related notations and requirements for vessels |
| Federal Railroad Administration (FRA) and equivalent bodies | Rail safety and, increasingly, cybersecurity oversight varies by country; U.S. rail has specific requirements tied to Positive Train Control and broader security directives |
| TSA (United States) | Has issued security directives applicable to certain surface transportation and rail owners/operators, in addition to its pipeline-sector role |
| Port facility security requirements | Many jurisdictions apply physical and, increasingly, cybersecurity requirements to port facilities under frameworks such as the International Ship and Port Facility Security (ISPS) Code, with cyber-specific extensions varying by jurisdiction |
| NIST and general ICS frameworks | Applied as general technical guidance across all transportation subsectors in the absence of a single mode-specific mandatory technical standard comparable to NERC CIP |

Specific regulatory requirements, applicability, and implementation timelines vary considerably across rail, maritime, and other transportation modes, and across jurisdictions; current status should be verified against the relevant regulatory body's published guidance rather than assumed, given the pace of development in this area.

### Threat Landscape

| Threat Category | Example Concern |
| --- | --- |
| GPS/GNSS jamming and spoofing | Affects rail positioning, vessel navigation, and AIS accuracy; documented in various regions across both rail and maritime contexts |
| AIS spoofing and manipulation | Falsified vessel identity, position, or phantom vessel injection affecting collision avoidance and traffic monitoring |
| Ransomware affecting operations centers or terminal systems | Can halt dispatch coordination (rail) or cargo handling (ports), with broad service and supply chain impact |
| Compromise of vessel connectivity (satellite links) | Increasing vessel internet and remote-monitoring connectivity expands the attack surface reaching bridge and engine systems |
| CBTC/wireless signaling interference | Jamming or unauthorized access to train-to-wayside wireless communication |
| Legacy signaling equipment vulnerabilities | Decades-old relay-based and early electronic interlocking systems with minimal built-in security |
| Insider or third-party access abuse | Contractors and system integrators servicing signaling, terminal automation, or vessel systems |
| Supply chain compromise | Malicious or vulnerable components in navigation, signaling, or terminal automation equipment |

### Security Architecture Patterns

```mermaid
flowchart TD
    subgraph Shore["Shore-Based / Operations Center"]
        OCCx["Operations Control<br/>(Rail CTC / Port TOS)"]
        ITx["Corporate IT"]
    end
    DMZv["DMZ / Boundary"]
    subgraph Field["Field / Vessel Systems"]
        SIGx["Signaling / Interlocking<br/>(rail)"]
        BRIDGEx["Bridge Systems<br/>(vessel)"]
        CRANEx["Crane Control<br/>(port)"]
    end
    SATx["Satellite / Radio<br/>Communication"]

    ITx --- DMZv
    DMZv --> OCCx
    OCCx --> SATx
    SATx --> SIGx
    SATx --> BRIDGEx
    OCCx --> CRANEx
```

**Key Points**

- The shore-to-vessel or center-to-field boundary in this sector often relies heavily on satellite or radio communication rather than dedicated fixed infrastructure, similar in character to the remote communications challenges seen in upstream oil and gas and electric distribution, but with the added complexity of genuinely mobile assets (moving trains and vessels) rather than fixed remote sites.
- Aboard a vessel, the boundary between bridge/engine OT systems and increasingly connected satellite communication and crew IT systems functions similarly in concept to an industrial DMZ, though maritime-specific implementation maturity varies considerably by vessel age and operator.
- Rail operations centers function analogously to a utility control center or pipeline control center, serving as the primary chokepoint and highest-value target for coordinated disruption.

### Applying General ICS Security Practices to the Sector

| General ICS Practice | Sector-Specific Application |
| --- | --- |
| Purdue model zones and conduits | Adapted for shore-to-field/vessel boundaries; signaling and interlocking systems form a highly safety-critical innermost zone analogous to Level 0/1 |
| Behavioral baselining and anomaly detection | Applicable to CTC/dispatch traffic and vessel system telemetry; AIS and GPS data streams are candidates for consistency and plausibility checking against known vessel or train behavior |
| ICS penetration testing methodology | Signaling, interlocking, and shipboard navigation/engine systems warrant the same live-testing avoidance applied to safety instrumented systems elsewhere, given direct life-safety consequence |
| Lab and digital twin environments | Signaling simulators and vessel bridge simulators, already used for training in this sector, provide a natural foundation for security testing environments |
| Tabletop exercises and OT drills | Scenarios commonly include GPS/AIS spoofing, operations center ransomware, and loss of signaling communication |
| Purple teaming across IT/OT boundaries | Relevant to the shore-based IT-to-operations-center boundary in both rail and maritime/port contexts |
| Reporting and remediation prioritization | Consequence scoring must weigh passenger and crew safety as the highest category, alongside service disruption and, for ports, cascading supply chain impact |

### Common Findings and Risk Areas in the Sector

- Legacy relay-based or early electronic signaling equipment with no meaningful built-in cybersecurity controls.
- Wireless CBTC and similar train-to-wayside communication links without robust authentication or interference monitoring.
- Vessel satellite communication systems bridging bridge/engine OT and crew IT/internet access without clear segmentation.
- AIS and GPS data consumed by navigation and dispatch systems without independent plausibility or consistency checking.
- Terminal Operating Systems and crane control networks flat or under-segmented from corporate IT.
- Inconsistent cybersecurity maturity across a fleet of vessels of varying age, or across a rail network's signaling equipment installed over many decades.
- Third-party signaling maintenance contractors and vessel system integrators with persistent remote access.
- Limited security monitoring capability on trains and vessels themselves, as mobile assets, compared to fixed shore-based or trackside infrastructure.

### Best Practices Specific to the Sector

1. **Do not rely solely on GPS/GNSS data without plausibility checks**, given documented jamming and spoofing incidents affecting both rail positioning and maritime navigation/AIS.
2. **Treat signaling, interlocking, and shipboard bridge/engine control systems with the same active-testing caution applied to safety instrumented systems**, validating findings via simulators or digital twins rather than live production testing.
3. **Segment vessel satellite/connectivity infrastructure from bridge and engine OT systems**, applying an industrial-DMZ-equivalent pattern aboard ship.
4. **Apply independent consistency checking to AIS data** where feasible, given its documented spoofability and its role in both navigation and shore-based vessel traffic monitoring.
5. **Prioritize security investment for legacy signaling equipment** based on realistic risk assessment, recognizing that full replacement is often infeasible in the near term and compensating controls (network isolation, monitoring) may be the primary mitigation for years.
6. **Manage third-party signaling and vessel system integrator remote access** with the same rigor applied to vendor access in other ICS sectors, including time-limited sessions and audit logging.
7. **Extend fleet-wide and network-wide security baselines** across vessels or signaling installations of varying age, similar to the multi-site consistency challenge described for manufacturing.
8. **Include GPS/AIS spoofing and operations-center ransomware scenarios in tabletop exercises**, given their documented real-world relevance across both rail and maritime contexts.
9. **Leverage existing training simulators (signaling simulators, bridge simulators) as a foundation for security testing environments**, extending their use consistent with digital twin testing practices.
10. **Track evolving mode-specific regulatory guidance (IMO, flag state, TSA, and national rail authorities) directly**, given the current pace of development and the differences in maturity and applicability across rail, maritime, and other transportation modes.

**Conclusion**

Transportation, rail, and maritime systems combine safety-critical, often internationally standardized control technology (signaling, interlocking, ECDIS, AIS) with the added complexity of genuinely mobile assets and heavy reliance on satellite-based positioning and communication. GPS/GNSS and AIS spoofing represent a well-documented, cross-cutting vulnerability distinctive to this sector, while ransomware affecting operations centers and terminal systems mirrors the disruptive impact patterns seen across other industrial sectors. Effective security here applies general ICS principles, particularly caution around active testing of safety-critical control systems and rigorous boundary segmentation, adapted to the sector's unique combination of legacy fixed infrastructure, modern wireless and satellite-dependent systems, and complex multi-stakeholder environments such as ports.

**Related Topics**

- GPS/GNSS spoofing and jamming resilience across sectors
- AIS data integrity and maritime navigation security
- Rail signaling and interlocking system security
- Communications-Based Train Control (CBTC) wireless security
- Port and terminal automation security (TOS, crane control)
- Vessel connectivity and shipboard IT/OT boundary security
- Manufacturing and discrete process industries (robotics and automation parallels)
- Electric power generation, transmission, and distribution (GPS timing dependency parallels)
- Tabletop exercises and OT specific drills
- Lab and digital twin environments for signaling and navigation systems