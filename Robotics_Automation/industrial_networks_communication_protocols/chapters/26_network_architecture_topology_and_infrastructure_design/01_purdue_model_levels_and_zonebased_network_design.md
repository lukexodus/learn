## Purdue Model Levels and Zone-Based Network Design


### Overview

The Purdue Enterprise Reference Architecture (PERA), commonly referred to simply as the **Purdue Model**, provides a hierarchical framework for structuring industrial control system (ICS) and enterprise network architecture into distinct levels based on function, criticality, and required isolation. Originally developed in the late 1980s/early 1990s as a general enterprise-control integration reference model, it has become the dominant conceptual framework underlying modern industrial network segmentation practice, including its explicit adoption within standards such as ISA/IEC 62443.

### The Purdue Model Level Structure

```mermaid
flowchart TB
    L5[Level 5: Enterprise Network]
    L4[Level 4: Site Business Planning and Logistics]
    DMZ[Industrial DMZ]
    L3[Level 3: Site Operations / Manufacturing Operations Management]
    L2[Level 2: Area Supervisory Control - HMI, Supervisory SCADA]
    L1[Level 1: Basic Control - PLCs, DCS Controllers, RTUs]
    L0[Level 0: Process / Physical Equipment - Sensors, Actuators]
    L5 --> L4
    L4 --> DMZ
    DMZ --> L3
    L3 --> L2
    L2 --> L1
    L1 --> L0
```

**Key Points**

- **Level 0 (Process)**: the physical equipment itself — sensors, actuators, motors, valves — representing the actual industrial process being measured and controlled, with no networking abstraction of its own beyond wiring to Level 1 devices
- **Level 1 (Basic Control)**: PLCs, DCS controllers, RTUs, and safety instrumented systems that directly interface with Level 0 field devices, executing the core control logic (reading sensors, driving actuators) in real time
- **Level 2 (Area Supervisory Control)**: HMIs, local SCADA/supervisory systems, and engineering workstations providing operator visibility and control over a specific process area or production line, typically communicating with Level 1 controllers via industrial protocols (Modbus, EtherNet/IP, PROFINET, DNP3, and others discussed throughout this domain)
- **Level 3 (Site Operations / Manufacturing Operations Management)**: plant-wide systems such as MES (Manufacturing Execution Systems), historians, and batch management systems that coordinate across multiple production areas within a single site, typically the highest level still considered part of the industrial control system domain proper
- **Level 4 (Site Business Planning and Logistics)**: site-level business systems (ERP interfaces, scheduling, site-level IT services) that require some data exchange with Level 3 systems but are administratively and functionally part of the IT domain rather than OT
- **Level 5 (Enterprise Network)**: corporate-wide IT systems, external connectivity, and enterprise applications, representing the outermost, least trusted layer relative to the OT environment when viewed from the process control perspective

### The Industrial DMZ: The Critical Boundary

```mermaid
flowchart LR
    L4[Level 4: Business Systems] -->|Firewall Rule Set A| DMZFW1[DMZ Firewall - IT Side]
    DMZFW1 --> DMZ[Industrial DMZ: Historian Replica, Patch Server, Jump Host]
    DMZ --> DMZFW2[DMZ Firewall - OT Side]
    DMZFW2 -->|Firewall Rule Set B| L3[Level 3: Site Operations]
```

**Key Points**

- The **Industrial DMZ**, positioned between Level 4 (IT/business) and Level 3 (OT/site operations), is widely regarded as the single most important architectural element in Purdue-based network design, ensuring that no direct traffic path exists between the enterprise IT network and the industrial control network — all data exchange instead passes through intermediary systems residing in the DMZ itself
- Common DMZ-resident systems include a **historian replica/mirror** (allowing IT-side business intelligence and reporting tools to query production data without direct access to the Level 3 historian itself), a **patch/antivirus definition distribution server** (allowing OT systems to receive security updates without direct internet or IT-network access), and a **jump host/bastion** for controlled remote access sessions into the OT environment
- Best practice calls for **separate firewall policies on each side of the DMZ** (distinct rule sets governing IT-to-DMZ traffic versus DMZ-to-OT traffic), so that no single firewall misconfiguration creates an unintended direct path spanning the entire IT-to-OT boundary — a defense-in-depth principle distinct from simply placing one firewall between two networks
- [Inference] The absence of a properly implemented industrial DMZ — for instance, a historian or HMI system with simultaneous direct connectivity to both the corporate network and the control network — is frequently cited in ICS security incident post-mortems and vulnerability assessments as a primary contributing architectural weakness, underscoring why this specific boundary receives particular design emphasis relative to other Purdue level transitions

### Traffic Flow Principles Across Levels

**Key Points**

- The general design principle is that traffic should flow between **adjacent levels only**, with any communication attempting to span multiple levels (e.g., a direct connection from Level 5 enterprise systems to a Level 1 PLC) treated as an architectural anti-pattern requiring justification and, where unavoidable, additional compensating controls
- **Unidirectional gateways/data diodes** are sometimes employed at the Level 3/Level 4 boundary or the DMZ itself for particularly high-security environments, physically enforcing that data can only flow from OT to IT (e.g., historian data for business reporting) and never in the reverse direction, eliminating an entire class of potential attack path regardless of any logical firewall rule configuration
- [Inference] Strict adjacent-level-only communication is an idealized design principle; in practice, some legitimate business needs (such as remote vendor support reaching a Level 1/2 device for troubleshooting) require carefully engineered, tightly scoped exceptions — typically implemented via the jump-host/bastion pattern routed through the DMZ rather than a direct, persistent connection spanning multiple levels

### Zone and Conduit Model (ISA/IEC 62443)

```mermaid
flowchart TB
    subgraph Zone1["Zone: Production Line A"]
        PLC1[PLC]
        HMI1[HMI]
    end
    subgraph Zone2["Zone: Production Line B"]
        PLC2[PLC]
        HMI2[HMI]
    end
    subgraph Zone3["Zone: Safety Instrumented System"]
        SIS[SIS Controller]
    end
    Conduit1[Conduit: Line A to Site Historian]
    Conduit2[Conduit: Line B to Site Historian]
    Zone1 --- Conduit1
    Zone2 --- Conduit2
    Conduit1 --> Historian[Site Historian - Level 3]
    Conduit2 --> Historian
```

**Key Points**

- **ISA/IEC 62443**, the dominant industrial automation cybersecurity standard family, formalizes the Purdue Model's level-based thinking into an explicit **Zone and Conduit model**: a **Zone** groups assets sharing common security requirements (e.g., a specific production line, a safety instrumented system, a DMZ), and a **Conduit** represents the defined, controlled communication path connecting zones, through which all inter-zone traffic must pass and against which specific security controls (firewalling, monitoring, encryption) are applied
- This zone/conduit approach allows security requirements to be defined and applied more granularly than a strict Purdue-level-only view — for example, a Safety Instrumented System (SIS) is commonly treated as its own distinct zone requiring stronger isolation than general Level 1 process control, even though both might nominally sit at a similar Purdue level, reflecting the SIS's distinct criticality and consequence-of-failure profile
- **Security Levels (SL 0-4)**, also defined within IEC 62443, express the target or achieved robustness of security controls for a given zone against increasingly capable threat actor classes, providing a structured way to document and justify why different zones within the same facility may warrant different control rigor

### Practical Implementation Considerations

**Key Points**

- **VLANs** are the most common practical mechanism for implementing Purdue-level and zone segmentation on shared physical switching infrastructure, with **Layer 3 switches or firewalls** enforcing the actual traffic control between VLANs according to the designed traffic flow policy
- **Network Access Control (NAC)** and managed switch port security (disabling unused ports, MAC address filtering/sticky MAC) provide additional physical-layer-adjacent controls preventing unauthorized device connection within a given zone, complementing the logical VLAN/firewall segmentation
- [Inference] Retrofitting a Purdue-model-aligned segmentation onto a legacy, historically flat industrial network is commonly cited as a substantial and often multi-year undertaking for established facilities, given the need to identify every existing communication flow (many undocumented or only tribal-knowledge-known) before segmentation rules can be safely implemented without breaking necessary production traffic — a practical challenge distinct from designing segmentation into a greenfield facility from the outset

### Relationship to Protocols and Architectures Covered Elsewhere in This Domain

**Key Points**

- The general OT/IT segmentation principles discussed for building automation network convergence, and the substation automation security considerations discussed for IEC 61850/DNP3/IEC 60870-5 environments, are specific domain applications of this same underlying Purdue Model / zone-and-conduit thinking, rather than separate, unrelated frameworks — a substation's station bus and process bus can be understood as Purdue Levels 1-2, with the substation's connection to a wider utility SCADA WAN representing a Level 2/3 boundary requiring its own DMZ-equivalent controls
- Similarly, the layered segmentation reference model discussed for building automation IT integration (field devices, BAS field controller network, supervisory/head-end, DMZ, corporate IT, external) directly mirrors the Purdue Level 0 through Level 5 structure applied to a building automation context rather than a traditional manufacturing/process plant

### Modern Critiques and Evolving Considerations

**Key Points**

- [Inference] The rise of cloud-connected industrial analytics, remote monitoring platforms, and Industrial IoT (IIoT) sensor deployments has introduced architectural patterns (direct sensor-to-cloud connectivity bypassing traditional Level 2/3 supervisory systems entirely) that some practitioners argue strain or partially bypass the strict hierarchical Purdue Model's original assumptions, prompting ongoing industry discussion about how to appropriately extend zone-and-conduit thinking to these newer connectivity patterns rather than treating the classical model as fully sufficient on its own for every modern architecture
- [Unverified] The specific consensus guidance for reconciling direct-to-cloud IIoT architectures with traditional Purdue-model segmentation continues to evolve across industry standards bodies and vendor best-practice publications, and current, topic-specific guidance should be consulted for greenfield designs incorporating substantial cloud-connected IIoT elements rather than relying solely on the classical model's original formulation

### Related Topics

- ISA/IEC 62443 Zone and Conduit Security Requirements in Depth
- Industrial DMZ Design Patterns and Reference Architectures
- Unidirectional Gateways and Data Diode Technology
- VLAN and Firewall Segmentation Implementation for OT Networks
- Remote Access Architecture for Industrial Control Systems
- Cloud-Connected IIoT Architecture and Purdue Model Reconciliation