## Zones, Conduits, and Security Level Vectors


### Overview

Zones, conduits, and security level vectors form the core methodology of IEC 62443-3-2 for segmenting an industrial network and assigning risk-appropriate security requirements to each segment. Rather than treating an entire facility as a single security domain requiring uniform protection, this methodology divides the system into logical groupings (zones) connected by controlled communication pathways (conduits), each assigned a security level target expressed across multiple dimensions (the security level vector). This approach directly informs practical network architecture decisions—where firewalls are placed, which traffic is permitted between segments, and how much security investment is justified in each part of the facility.

### Zones

**Key Points**

- A **zone** is a grouping of logical or physical assets that share common security requirements, typically based on factors such as function, criticality, consequence of compromise, physical location, or regulatory scope.
- Zone boundaries are not arbitrary network segments; they should reflect genuine differences in risk and required protection—assets within a zone are expected to share a common security level target, while assets warranting different protection levels belong in different zones.
- **Nested/hierarchical zones**: a large zone can contain sub-zones with more specific requirements—for example, a plant-wide "control system" zone might contain a more tightly restricted "safety system" sub-zone reflecting the higher consequence of compromise for safety-related assets.
- Typical zone examples in an industrial facility include: the Enterprise/IT zone, the Industrial DMZ, a Site Operations/SCADA zone, individual Process/Cell zones (often corresponding to Purdue Model Levels 0–2), and a dedicated Safety Instrumented System zone.

```mermaid
flowchart TD
    subgraph Enterprise_Zone [Enterprise/IT Zone]
        ERP[ERP/Business Systems]
    end
    subgraph IDMZ_Zone [Industrial DMZ]
        HIST[Historian Replica]
    end
    subgraph Ops_Zone [Site Operations Zone]
        SCADA[SCADA/HMI Servers]
    end
    subgraph Process_Zone [Process/Cell Zone]
        PLC[PLCs, I/O]
    end
    subgraph Safety_Zone [Safety Instrumented System Zone]
        SIS[Safety Controllers]
    end
    Enterprise_Zone --- IDMZ_Zone
    IDMZ_Zone --- Ops_Zone
    Ops_Zone --- Process_Zone
    Process_Zone --- Safety_Zone
```

### Conduits

**Key Points**

- A **conduit** is the communication pathway connecting two zones (or connecting a zone to something outside the system boundary entirely), and represents the specific point where inter-zone traffic must be controlled, filtered, and monitored.
- Conduits are where security controls are concentrated: firewalls, protocol-aware filtering (allowing only specific industrial protocol function codes), intrusion detection, and logging are typically applied at conduit boundaries rather than uniformly throughout a zone's interior.
- A conduit's required security level is generally driven by the higher-risk zone it connects to; a conduit between a low-criticality zone and a high-criticality zone must be controlled to a standard reflecting the more sensitive zone's protection needs, since the conduit represents a potential path for compromise to propagate into that zone.
- Multiple conduits can exist between the same pair of zones for different traffic types (e.g., a data-historian replication conduit and a separate remote-access conduit between the OT network and the IDMZ), each potentially warranting different specific controls appropriate to its function.

### Security Level Vectors

**Key Points**

- Rather than a single overall number, IEC 62443 expresses security requirements as a **vector** across seven Foundational Requirements (FRs), allowing differentiated protection levels for different security dimensions within the same zone:

| Foundational Requirement (FR) | Focus |
| --- | --- |
| FR 1 – Identification and Authentication Control | Verifying the identity of users, devices, and software |
| FR 2 – Use Control | Enforcing authorized privileges for identified entities |
| FR 3 – System Integrity | Protecting against unauthorized modification of data/system |
| FR 4 – Data Confidentiality | Protecting information from unauthorized disclosure |
| FR 5 – Restricted Data Flow | Segmenting the system to limit unnecessary data flow |
| FR 6 – Timely Response to Events | Detecting and responding to security violations |
| FR 7 – Resource Availability | Ensuring the system remains available and functional |

- A **security level vector** (SL-V) expresses a target or achieved level (0–4) for each of these seven FRs independently, e.g., a zone might have SL 3 for Use Control and System Integrity, but only SL 1 for Data Confidentiality, reflecting that not every dimension of security carries equal importance for every zone.
- This vector approach avoids the inefficiency of forcing a single overall security level onto every requirement dimension, allowing security investment to be targeted where the actual risk and consequence analysis indicates it matters most for that specific zone.

### The Three Security Level Types

**Key Points**

- **SL-Target (SL-T)**: the security level a zone or conduit is required to achieve, determined through the risk assessment process based on the consequence of compromise and threat exposure for that zone.
- **SL-Achieved (SL-A)**: the security level the zone or conduit actually provides once implemented, verified, and validated—the real-world outcome of the deployed architecture and controls.
- **SL-Capability (SL-C)**: the security level a specific product or component is inherently capable of supporting under proper configuration, independent of how it is actually deployed—a component's SL-C is a ceiling on what SL-A can be achieved using that component within a given zone.
- The relationship between these three is central to the standard's practical application: if SL-Achieved falls short of SL-Target for any FR, this represents a documented gap requiring remediation (additional controls, compensating measures, or component replacement) or a formally accepted residual risk.

```mermaid
flowchart LR
    SLT[SL-Target<br/>Required by risk assessment] -->|Compared against| SLA[SL-Achieved<br/>Actual deployed protection]
    SLC[SL-Capability<br/>Component's inherent ceiling] -->|Constrains| SLA
    SLA -->|Gap identified| REMEDIATE[Remediation or Accepted Risk]
```

### Risk Assessment Process Feeding Zone/Conduit Design

**Key Points**

- IEC 62443-3-2 describes a risk assessment methodology that begins with identifying the system under consideration, partitioning it into candidate zones and conduits, and then conducting both a high-level (initial cybersecurity) risk assessment and, where warranted, a detailed risk assessment for zones identified as higher risk.
- The risk assessment considers likelihood and consequence of compromise for each zone, informing the SL-Target assignment—zones with higher-consequence assets (safety systems, critical process control) generally warrant higher SL-Targets across relevant Foundational Requirements than zones with lower-consequence assets (business reporting displays, non-critical monitoring).
- This process is intended to be iterative and periodically revisited, since new threats, new assets, or facility changes can alter the appropriate zone boundaries or target security levels over time.

### Practical Application to Network Architecture

**Key Points**

- Zone and conduit design translates directly into network architecture decisions: zone boundaries typically align with VLAN boundaries, firewall placement, and physical network segmentation, while conduits correspond to the specific firewall rules, protocol filters, and monitoring points connecting those segments.
- The methodology provides justification and structure for decisions that might otherwise be made ad hoc—rather than simply firewalling "the OT network" from "the IT network" as a single boundary, the zones/conduits approach identifies multiple distinct zones within OT itself (process control, safety systems, site operations) each with different requirements, resulting in more granular and risk-appropriate segmentation than a flat two-zone model.
- Security level vectors give asset owners and integrators a common vocabulary for specifying requirements to vendors and system integrators (e.g., "this zone requires SL 3 for FR-1 and FR-3") rather than relying on vague or inconsistent security expectations.

### Common Pitfalls

- Defining zones based purely on existing physical or network topology rather than actual risk and consequence differences, resulting in zones that don't meaningfully reflect differentiated security needs.
- Treating security level as a single overall number rather than the intended vector across seven Foundational Requirements, losing the granularity the methodology is designed to provide.
- Assuming a component's advertised SL-Capability is automatically achieved in deployment, without accounting for configuration, integration, and operational factors that determine actual SL-Achieved.
- Conducting the zone/conduit risk assessment once at initial design and never revisiting it, allowing the assessment to become outdated as the facility, threat landscape, or asset inventory changes over time.
- Overlooking conduits between zones that seem unlikely to communicate (e.g., an assumed-isolated safety zone with an undocumented engineering access path), leaving an unassessed and uncontrolled communication pathway.

**Related Topics**

- IEC 62443 Series Structure and Scope
- Network Segmentation and the Purdue Model
- Industrial DMZ (IDMZ) Architecture and Design Patterns
- Risk Assessment Methodologies for Industrial Control Systems
- Firewall Rule Design for OT/ICS Conduits
- Safety Instrumented System Network Isolation Requirements