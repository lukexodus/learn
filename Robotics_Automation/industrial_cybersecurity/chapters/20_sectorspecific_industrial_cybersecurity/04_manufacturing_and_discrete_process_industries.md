## Manufacturing and Discrete Process Industries


### Overview

Manufacturing spans both **discrete manufacturing** (producing distinct, countable units such as vehicles, electronics, or appliances through assembly and fabrication) and **batch or continuous process manufacturing** (producing goods through mixing, reaction, or continuous flow, such as chemicals, food and beverage, or pharmaceuticals). This sector differs from the other sectors covered so far in that it is generally not a single-site critical infrastructure asset in the same regulatory sense as a power plant or water utility; instead it comprises a vast, highly varied population of factories, each optimized for cost, throughput, and quality, and historically has had comparatively less mandatory cybersecurity regulation, though this is changing as manufacturing IP theft and ransomware-driven production stoppages have drawn increasing attention.

**Key Points**

- Discrete manufacturing (assembly lines, robotics, machining) and process manufacturing (chemical, food and beverage, pharmaceutical) share underlying automation technology but differ in control system type, batch versus continuous operation, and dominant risk drivers.
- Intellectual property theft (product designs, formulas, proprietary processes) is a uniquely prominent motive in this sector compared to sectors like electric power or water, where physical/safety impact dominates threat modeling.
- Ransomware-driven production downtime has become one of the most financially significant and frequently reported categories of OT-relevant incident across manufacturing broadly.
- Regulatory pressure is increasing, particularly for manufacturers supplying critical infrastructure sectors, defense, or food and pharmaceutical products, but a single unifying mandatory framework comparable to NERC CIP does not exist across manufacturing as a whole.

### Segment Overview

```mermaid
flowchart LR
    subgraph Discrete["Discrete Manufacturing"]
        D1["Automotive"]
        D2["Electronics"]
        D3["Machinery / Heavy Equipment"]
        D4["Aerospace and Defense"]
    end
    subgraph Process["Batch / Continuous Process Manufacturing"]
        P1["Chemicals"]
        P2["Food and Beverage"]
        P3["Pharmaceuticals"]
        P4["Pulp and Paper"]
    end
```

| Manufacturing Type | Characteristic | Typical Control Technology |
| --- | --- | --- |
| Discrete | Individual, countable units assembled from components | PLCs, robotics controllers, Manufacturing Execution Systems (MES), machine vision |
| Batch process | Products made in defined batches (a recipe executed over a bounded time) | DCS or hybrid PLC/DCS, batch control software (ISA-88 based) |
| Continuous process | Uninterrupted flow production (bulk chemicals, some food processing) | DCS, closely resembling oil and gas downstream or general chemical process control |

### Discrete Manufacturing Control Architecture

```mermaid
flowchart TD
    ERP["ERP / Business Systems"] --> MES["Manufacturing Execution System (MES)"]
    MES --> LINE1["Production Line Controller"]
    MES --> LINE2["Production Line Controller"]
    LINE1 --> PLC1["Station PLC"]
    LINE1 --> ROBOT1["Robot Controller"]
    LINE1 --> VISION1["Machine Vision System"]
    LINE2 --> PLC2["Station PLC"]
    LINE2 --> ROBOT2["Robot Controller"]
```

| Component | Function |
| --- | --- |
| Manufacturing Execution System (MES) | Coordinates production scheduling, work orders, quality tracking, and traceability between ERP and the shop floor |
| Programmable Logic Controllers (PLCs) | Control individual machines and stations (conveyors, presses, CNC machines) |
| Robot Controllers | Control industrial robots for welding, assembly, material handling, and increasingly collaborative tasks alongside human workers |
| Machine Vision Systems | Perform automated quality inspection, often networked and sometimes cloud-connected for analytics |
| Human-Machine Interfaces (HMIs) | Operator interaction at individual machines or lines |
| Programmable Automation Controllers (PACs) | Hybrid devices combining PLC-style control logic with more advanced computing capability |

**Key Points**

- MES sits at a boundary similar in concept to Level 3 in the Purdue model, coordinating between business systems (ERP) and shop-floor control, and is frequently the layer where IT and OT teams share responsibility.
- Industrial robots increasingly run on standard operating systems and network stacks, converging with IT-style vulnerabilities while retaining physical actuation capability, making their compromise a genuine safety concern for nearby personnel, particularly with collaborative robots operating without traditional safety cages.
- Machine vision and increasingly common Industrial Internet of Things (IIoT) sensors on discrete lines often have vendor cloud connectivity for predictive maintenance and analytics, extending the network boundary outward.

### Batch and Continuous Process Manufacturing Control Architecture

Batch process manufacturing (chemicals, pharmaceuticals, food and beverage) commonly follows the ISA-88 batch control model, which structures production as recipes composed of defined procedures, operations, and phases.

```mermaid
flowchart TD
    RECIPE["Master Recipe<br/>(ISA-88 structure)"] --> BATCH["Batch Management System"]
    BATCH --> DCS["DCS / Process Controllers"]
    DCS --> EQUIP["Reactors, Mixers, Tanks,<br/>Conveyors, Packaging Lines"]
    DCS --> SIS["Safety Instrumented System<br/>(where hazardous processes present)"]
```

| Component | Function |
| --- | --- |
| Master Recipe | Defines the formula, procedure, and equipment requirements for producing a specific product (ISA-88 concept) |
| Batch Management System | Sequences and tracks execution of recipes against specific equipment and batches, recording genealogy for traceability |
| DCS | Continuous regulatory control of process variables (temperature, pressure, flow, level) during batch or continuous operation |
| Safety Instrumented System | Independent protection layer for hazardous processes, structurally identical in principle to SIS use in oil and gas and other process industries |
| Historian | Records batch and process data, critical for quality, regulatory compliance (particularly pharmaceuticals and food), and troubleshooting |

**Key Points**

- Batch manufacturing's recipe-based structure creates a distinctive integrity concern: unauthorized modification of a master recipe (an ingredient quantity, a temperature setpoint, a hold time) can affect product safety and quality without necessarily triggering an obvious process alarm, particularly in food, beverage, and pharmaceutical production.
- Continuous process manufacturing (bulk chemicals, some food processing) closely resembles the general chemical and oil and gas downstream process control patterns, including similar SIS separation principles for hazardous processes.
- Pharmaceutical and food and beverage manufacturing operate under quality and regulatory regimes (such as Good Manufacturing Practice, GMP, and FDA oversight in relevant jurisdictions) that intersect with, but are distinct from, cybersecurity requirements, and data integrity concerns in these regulatory frameworks increasingly overlap with cybersecurity concerns around historian and batch record integrity.

### Sector-Specific Risk Drivers

#### Intellectual Property Theft

Unlike electric power or water, where safety and reliability dominate the threat model, manufacturing frequently faces a strong intellectual property theft motive, targeting:

- Product designs and CAD/engineering files
- Proprietary formulas and recipes (particularly food, beverage, chemical, and pharmaceutical)
- Manufacturing process parameters that represent significant competitive advantage or years of process optimization
- Quality and test data that could reveal design details

This motive shapes threat actor behavior differently than in safety-critical sectors: the attacker's goal is often stealthy, prolonged access and exfiltration, rather than immediate disruptive impact, though disruptive attacks (ransomware) remain highly prevalent as well.

#### Ransomware and Production Downtime

Manufacturing has been one of the most frequently affected sectors in public ransomware reporting in recent years, reflecting several structural factors:

- Just-in-time production models mean even short downtime has immediate, quantifiable financial impact, increasing pressure to pay ransoms or resolve incidents quickly.
- Flat or poorly segmented networks connecting business IT to MES and shop-floor PLCs allow ransomware to spread from a phishing-compromised office workstation into production-affecting systems.
- Many discrete manufacturing environments run commodity Windows-based HMIs, engineering workstations, and MES servers, exposing them to the same ransomware families that affect general IT.

#### Supply Chain Interdependency

Manufacturing is deeply embedded in multi-tier supply chains; a production stoppage at one supplier can cascade to downstream manufacturers (well documented in the automotive sector, for example, where just-in-time supply relationships mean a single-tier-two supplier incident can halt assembly lines at multiple original equipment manufacturers).

### Threat Landscape

| Threat Category | Example Concern |
| --- | --- |
| Ransomware on IT/MES/shop-floor systems | Direct production halt; one of the most commonly reported OT-relevant incident types across the sector |
| Intellectual property theft | Exfiltration of designs, formulas, or process parameters, often via prolonged, stealthy access |
| Supply chain compromise (software or hardware) | Malicious or vulnerable components in commonly used automation software, robot controllers, or IIoT devices |
| Insider threat | Departing employees or contractors with access to proprietary process data |
| Recipe or batch parameter manipulation | Particularly consequential in food, beverage, and pharmaceutical production, where it can affect product safety |
| Robot and machine safety compromise | Manipulation of robot controllers or safety-rated zones, especially relevant with increasing collaborative robot deployment |
| Third-party and vendor remote access abuse | Machine builders, system integrators, and equipment vendors commonly maintain remote access for maintenance and support |

### Protocols and Technologies

| Protocol/Technology | Typical Use | Security Characteristics |
| --- | --- | --- |
| EtherNet/IP (CIP) | Common in discrete manufacturing, particularly with Rockwell/Allen-Bradley equipment | Optional CIP Security available in newer implementations |
| PROFINET | Common in discrete and process manufacturing, particularly with Siemens equipment | Historically limited native security; depends on implementation |
| Modbus/TCP | Widely used across both discrete and process manufacturing for simpler devices | No native authentication |
| OPC UA | Increasingly used for MES-to-controller and IIoT data exchange | Supports authentication and encryption when configured |
| Foundation Fieldbus, HART, PROFIBUS | Field instrumentation, more common in process manufacturing | Limited native security, designed primarily for reliability |
| MQTT | Common in IIoT and edge analytics deployments for lightweight telemetry | Security depends entirely on implementation (TLS, authentication); base protocol has no built-in security |
| Vendor-proprietary robot protocols | Robot controller communication (varies significantly by manufacturer) | Security capability varies widely by vendor and generation of equipment |

### Security Architecture Patterns

```mermaid
flowchart TD
    subgraph Corp["Corporate IT"]
        ERPx["ERP"]
        EMAILx["Email / Office IT"]
    end
    DMZx["Industrial DMZ"]
    subgraph Site["Plant / Site Network"]
        MESx["MES"]
        HISTx["Historian"]
        EWSx["Engineering Workstations"]
    end
    subgraph Cell["Production Cell / Line"]
        PLCx["PLCs"]
        ROBOTx["Robot Controllers"]
        HMIx["HMIs"]
    end
    VENDOR["Vendor/Integrator<br/>Remote Access"]

    ERPx --- DMZx
    DMZx --> MESx
    MESx --> HISTx
    MESx --> EWSx
    MESx --> PLCx
    PLCx --> ROBOTx
    PLCx --> HMIx
    VENDOR -.->|"often direct to<br/>machine/line level"| PLCx
```

**Key Points**

- The MES-to-shop-floor boundary is frequently under-segmented compared to the IT-to-MES boundary, since production coordination naturally requires broad connectivity across lines and cells, making cell-level (or "micro-segmentation") isolation a common improvement opportunity.
- Machine builder and system integrator remote access is often provisioned per-machine or per-line at the time of commissioning and may persist, forgotten, long after installation, representing a durable and frequently overlooked access path.
- Multi-site manufacturers (multiple plants under one corporate umbrella) face an additional architectural challenge of maintaining consistent segmentation and monitoring standards across sites with different vintages of equipment and local IT/OT maturity.

### Applying General ICS Security Practices to the Sector

| General ICS Practice | Sector-Specific Application |
| --- | --- |
| Purdue model zones and conduits | Applied at the plant level; MES functions similarly to Level 3, with production cells or lines forming natural Level 2/1 zone boundaries |
| Behavioral baselining and anomaly detection | Effective for stable, repetitive discrete line traffic; batch process baselining must account for recipe-driven, time-varying normal patterns rather than a single static baseline |
| ICS penetration testing methodology | Robot controllers and safety-rated zones require particular care given physical safety implications for personnel working near or alongside equipment |
| Lab and digital twin environments | Widely used in discrete manufacturing for robot programming and line simulation even outside security contexts, making twin availability often better than in some other sectors |
| Tabletop exercises and OT drills | Scenarios commonly include ransomware affecting MES or shop-floor systems, and recipe/batch parameter tampering for process manufacturers |
| Purple teaming across IT/OT boundaries | Directly relevant given the frequent ransomware pattern of IT-to-shop-floor spread |
| Reporting and remediation prioritization | Consequence scoring must weigh production downtime cost, product safety and quality impact (especially food, beverage, pharmaceutical), personnel safety near robotics, and intellectual property exposure |

### Common Findings and Risk Areas in the Sector

- Flat networks connecting business IT directly to MES and shop-floor PLCs, enabling ransomware spread from a single phishing-compromised office workstation.
- Persistent, forgotten remote access provisioned by machine builders or system integrators at commissioning time.
- Shared or default credentials on robot controllers and HMIs across multiple identical production cells.
- Insufficient integrity controls on master recipes and batch parameters in food, beverage, and pharmaceutical production.
- Commodity Windows-based HMIs and engineering workstations running outdated, unpatched operating systems on the shop floor.
- IIoT sensors and machine vision systems with direct or loosely controlled cloud connectivity, bypassing plant network segmentation.
- Inconsistent security maturity across multiple plants within the same manufacturing organization.
- Limited monitoring or logging at the cell or line level, making incident scoping difficult after a ransomware or intrusion event.

### Best Practices Specific to the Sector

1. **Segment at the cell or line level, not only at the plant boundary.** Given how frequently ransomware spreads from IT into MES and then across shop-floor systems, internal micro-segmentation between production lines meaningfully limits blast radius.
2. **Inventory and review all vendor and machine-builder remote access**, closing or time-limiting connections left open since commissioning.
3. **Apply integrity controls to master recipes and batch parameters**, particularly in food, beverage, and pharmaceutical production where unauthorized changes have direct product safety and regulatory implications.
4. **Extend behavioral baselining to account for recipe-driven variability** in batch manufacturing, rather than expecting the same static-traffic assumptions that work well in continuous processes or discrete line polling.
5. **Treat robot controllers and safety-rated zones with the same active-testing caution applied to safety instrumented systems elsewhere**, given direct personnel safety implications, especially with collaborative robots.
6. **Patch and harden commodity Windows-based HMIs and engineering workstations on the shop floor** using the same discipline applied to office IT, adapted for OT change management constraints.
7. **Standardize security baselines across multi-site manufacturing organizations**, recognizing that inconsistent maturity between plants is a common and exploitable weak point.
8. **Include intellectual property protection explicitly in the threat model**, alongside availability and safety, given its prominence as a motive in this sector.
9. **Coordinate IT and OT incident response for ransomware scenarios specifically**, given how frequently this threat category manifests in manufacturing relative to other incident types.
10. **Involve production and quality teams in security exercises**, since a compromised recipe or batch parameter is as much a quality and regulatory compliance concern as a security incident.

**Conclusion**

Manufacturing spans discrete assembly and fabrication and batch or continuous process production, sharing core ICS technology and general security principles with other industrial sectors while facing distinctive risk drivers: intellectual property theft as a prominent motive, exceptionally high real-world prevalence of ransomware-driven production downtime, and, in food, beverage, and pharmaceutical production, recipe and batch parameter integrity concerns tied directly to product safety. The MES-to-shop-floor boundary and persistent vendor remote access are recurring architectural weak points across the sector. Applying general ICS practices such as network segmentation, behavioral baselining, careful robot and safety-zone testing, and coordinated IT/OT incident response, adapted to the specific structure of production lines, batch recipes, and multi-site operations, addresses the sector's most consequential and frequently realized risks.

**Related Topics**

- ISA-88 batch control model and recipe integrity
- Manufacturing Execution System (MES) security architecture
- Robot controller and collaborative robot safety-security intersection
- Ransomware response and segmentation for shop-floor networks
- Vendor and system integrator remote access lifecycle management
- Intellectual property protection in industrial environments
- Oil and gas upstream, midstream, and downstream
- Water and wastewater treatment systems
- Behavioral baselining and anomaly detection
- Purple teaming across IT and OT boundaries