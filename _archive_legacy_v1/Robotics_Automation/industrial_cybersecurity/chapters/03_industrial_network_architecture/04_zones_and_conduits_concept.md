## Zones and Conduits Concept

### Overview

The zones and conduits model is the core network segmentation methodology defined by the IEC 62443 series of industrial cybersecurity standards. Rather than relying solely on a fixed hierarchical structure like the Purdue Model's numbered levels, the zones and conduits approach provides a flexible, risk-based framework for grouping assets according to shared security requirements and explicitly defining the communication pathways permitted between those groups. This model has become the primary formal methodology security practitioners use to translate Purdue-style architectural thinking into concrete, auditable segmentation designs.

### Defining a Security Zone

**Key Points**

- A **zone** is defined by IEC 62443 as a grouping of logical or physical assets that share common security requirements, based on factors such as criticality, consequence of compromise, and operational function.
- Zones are not required to align strictly with Purdue Model levels, though in practice they frequently do for simplicity and communicability — a zone might represent a specific production line, a single Purdue level across a facility, an entire plant, or even a subset of a single Purdue level with distinct criticality (e.g., separating a SIS from the BPCS within what might otherwise be considered a single control layer).
- Each zone is assigned a **Security Level (SL)**, ranging from SL 0 (no specific security requirement) to SL 4 (protection against sophisticated, resourced attackers using extended resources with high motivation), representing the level of protection appropriate for that zone's assets given their criticality and threat exposure.
- IEC 62443 distinguishes between **SL-Target** (the desired security level for a zone based on risk assessment), **SL-Achieved** (the security level actually implemented), and **SL-Capability** (the inherent security level a specific product or component is capable of supporting) — a distinction that allows organizations to identify gaps between what is needed, what is deployed, and what the underlying technology can even support.

### Defining a Conduit

**Key Points**

- A **conduit** is the logical grouping of communication channels connecting two or more zones, representing the pathway through which data may legitimately flow between them.
- Conduits are the explicit control point in this model: rather than assuming broad connectivity and then trying to restrict it, the zones and conduits methodology starts from the assumption that zones should not communicate at all unless a specific conduit is deliberately defined and secured to permit it.
- Each conduit requires security controls proportional to the security levels of the zones it connects and the risk associated with the specific data or commands traversing it — a conduit connecting a low-security-level business zone to a high-security-level safety zone warrants substantially more rigorous controls than a conduit between two zones of similar, lower criticality.
- Common conduit implementations include firewalls with explicitly defined rule sets, unidirectional gateways (data diodes) for one-way data flow requirements, VPN tunnels for encrypted remote connectivity, and application-layer proxies that broker specific, limited data exchanges rather than permitting general network-layer connectivity.

```mermaid
graph TD
    subgraph ZoneA["Zone A: Business Systems (SL 1)"]
        ERP[ERP / Business Applications]
    end
    subgraph ZoneB["Zone B: Site Operations (SL 2)"]
        MES[MES / Historian]
    end
    subgraph ZoneC["Zone C: Basic Control (SL 3)"]
        PLC[PLC / DCS Controllers]
    end
    subgraph ZoneD["Zone D: Safety Systems (SL 4)"]
        SIS[SIS Logic Solver]
    end
    ERP -.->|Conduit 1: Firewall, Limited Data Exchange| MES
    MES -.->|Conduit 2: Firewall, Read-Only Historian Mirror| PLC
    PLC -.->|Conduit 3: Physically Separate Network, No Routine Connectivity| SIS
```

### Applying Zones and Conduits Relative to the Purdue Model

**Key Points**

- Where the Purdue Model provides a general-purpose, widely understood hierarchical reference useful for high-level communication and initial architecture design, the zones and conduits model provides the more granular, formally auditable methodology for actually specifying and justifying each individual security control decision.
- A practical design workflow often begins with the Purdue Model to establish the broad architectural layers, then applies zones and conduits analysis within and across those layers to identify where finer-grained segmentation is warranted — for example, recognizing that "Level 1 Basic Control" should not be treated as a single monolithic zone if it contains both a BPCS and an independent SIS with substantially different criticality and required security levels.
- This layered application directly addresses a limitation noted in Purdue Model discussions: the zones and conduits methodology can flexibly accommodate architectures that do not map cleanly onto strict numbered levels, such as an IIoT sensor with a direct cloud connection, by defining that sensor and its cloud pathway as their own explicitly analyzed zone and conduit rather than forcing it into an ill-fitting Purdue level.

### The Risk Assessment Process Underlying Zone and Conduit Design

**Key Points**

- IEC 62443-3-2 specifically addresses the process of conducting a risk assessment to partition a system into zones and conduits, involving identification of assets, assessment of consequences of compromise, and determination of appropriate target security levels based on that risk assessment.
- This process is intended to be risk-driven rather than purely structural — two zones that appear architecturally similar (e.g., two different production lines) might warrant different security levels if one poses substantially greater safety or business consequence if compromised.
- The output of this process is typically documented as a **zone and conduit diagram**, explicitly showing each defined zone, its assigned security level, and each conduit connecting zones along with the specific controls implemented on that conduit — providing both a design blueprint and an auditable record of the security architecture's rationale.

### Security Benefits of the Zones and Conduits Approach

**Key Points**

- **Explicit, deny-by-default posture**: By requiring conduits to be deliberately defined rather than assuming connectivity is acceptable unless blocked, the model naturally encourages a more restrictive, deny-by-default network posture compared to architectures that evolve through incremental, ad hoc connectivity additions.
- **Proportional control allocation**: Because security controls are tied to the specific security level required for a zone and the risk of a specific conduit, the methodology helps avoid both under-protection of critical assets and unnecessary over-investment in controls for lower-criticality zones.
- **Auditability and gap identification**: The explicit documentation of SL-Target versus SL-Achieved versus SL-Capability for each zone provides a structured way to identify where an organization's actual security posture falls short of its risk-based requirements, or where deployed technology is fundamentally incapable of meeting the target regardless of configuration effort.
- **Adaptability to non-traditional architectures**: As noted above, the model's flexibility in defining zones according to actual shared risk characteristics, rather than requiring strict adherence to a fixed hierarchy, allows it to remain applicable as IIoT, cloud integration, and other architectural patterns continue to evolve beyond what the original Purdue Model anticipated.

### Conclusion

The zones and conduits model operationalizes the general segmentation intuition embodied in the Purdue Model into a formal, risk-based, and auditable methodology suited to the specific compliance and design needs of IEC 62443-aligned industrial cybersecurity programs. By requiring every zone's security level and every conduit's controls to be explicitly justified through risk assessment rather than assumed from a generic hierarchical template, this approach provides both the rigor to withstand security audits and the flexibility to accommodate the genuinely heterogeneous and evolving architectures found in modern industrial environments, including the SIS/BPCS separation, IIoT integration, and cloud connectivity patterns discussed elsewhere in this curriculum.

**Related Topics**

- IEC 62443-3-2 risk assessment methodology for zone and conduit partitioning
- Security Level (SL-Target, SL-Achieved, SL-Capability) determination in depth
- Firewall rule design and unidirectional gateway implementation for conduits
- Applying zones and conduits to SIS/BPCS separation
- Documenting and auditing zone and conduit architecture diagrams
- Adapting zone and conduit design for IIoT and cloud-connected assets