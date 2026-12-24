## IEC 62443-3-2 Risk Assessment and System Partitioning

### Overview

IEC 62443-3-2 specifies requirements for conducting a **cybersecurity risk assessment for a system** and for partitioning that system into **zones and conduits**, the foundational architectural construct used throughout the IEC 62443 series to scope security requirements. It sits in the "System" category of the series and provides the methodological bridge between the organizational risk-management program established under IEC 62443-2-1 and the technical system-level requirements specified in IEC 62443-3-3.

### Position Within the IEC 62443 Series

**Key Points**

- IEC 62443-3-2 is the standard that formally defines **zones**, **conduits**, and the process for assigning **Security Levels (SL)** to each — concepts referenced extensively across the rest of the series
- It operationalizes the risk analysis element established at the program level by IEC 62443-2-1, applying it concretely to a specific IACS or subsystem
- Output of 62443-3-2 (the zone/conduit model with assigned target Security Levels) becomes the direct input to IEC 62443-3-3, which specifies the technical requirements each zone and conduit must satisfy to achieve its assigned SL

```mermaid
flowchart TD
    A["62443-2-1 (svg_diagram)<br/>CSMS Risk Analysis (org level)"]
    B["62443-3-2<br/>System Risk Assessment &<br/>Zone/Conduit Partitioning"]
    C["62443-3-3<br/>System Technical Requirements<br/>per assigned SL"]

    A --> B --> C
```

### The Zone and Conduit Model

**Key Points**

- A **zone** is a grouping of logical or physical assets that share common security requirements, based on factors such as criticality, function, and consequence of compromise
- A **conduit** is a logical grouping of communication channels connecting two or more zones, through which data flows are controlled and monitored
- Grouping assets into zones allows security requirements to be applied at an appropriate, risk-proportionate granularity rather than requiring uniform controls across an entire IACS — a safety-critical PLC zone can be assigned stronger requirements than a plant historian zone without over-engineering controls for the latter or under-protecting the former
- Zones can be nested (a zone may contain sub-zones) and conduits may themselves be treated as zones for the purposes of applying security requirements to the communication path itself

```mermaid
flowchart LR
    subgraph Z1["Zone: Safety Systems (svg_diagram)"]
        SIS["SIS Controller"]
    end
    subgraph Z2["Zone: Basic Process Control"]
        PLC["PLC / DCS"]
        HMI["HMI"]
    end
    subgraph Z3["Zone: DMZ"]
        HIST["Historian Replica"]
    end
    subgraph Z4["Zone: Enterprise IT"]
        ERP["ERP / Business Systems"]
    end

    Z1 <-->|Conduit: Safety-to-BPCS| Z2
    Z2 <-->|Conduit: BPCS-to-DMZ| Z3
    Z3 <-->|Conduit: DMZ-to-IT| Z4
```

### Security Levels (SL)

The standard defines a framework of four Security Level tiers reflecting increasing protection against increasingly capable and motivated threat actors:

| Security Level | Protection Against |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

Security Levels are further distinguished across several dimensions defined in the broader 62443 model:

- **SL-Target (SL-T):** the desired security level for a zone/conduit, determined through the risk assessment process
- **SL-Capability (SL-C):** the security level a system or component is capable of providing when properly configured, absent additional compensating measures
- **SL-Achieved (SL-A):** the security level actually achieved by the system as implemented, in its real operational context

### The Risk Assessment Methodology

**Key Points**

IEC 62443-3-2 describes a structured risk assessment process, generally executed in stages:

```mermaid
flowchart TD
    S1["1. Identify System Under<br/>Consideration (SuC) (svg_diagram)"]
    S2["2. Conduct Initial<br/>(High-Level) Risk Assessment"]
    S3["3. Partition SuC into<br/>Zones and Conduits"]
    S4["4. Conduct Detailed<br/>Risk Assessment per Zone/Conduit"]
    S5["5. Assign SL-Target<br/>per Zone/Conduit"]
    S6["6. Document Cybersecurity<br/>Requirements Specification (CRS)"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6
```

#### 1. Define the System Under Consideration (SuC)

Establishes the boundary of what is being assessed — critical for ensuring the risk assessment scope aligns with actual physical and logical system boundaries rather than arbitrary organizational divisions.

#### 2. Initial (High-Level) Risk Assessment

A coarse-grained assessment considering worst-case unmitigated consequences, used primarily to determine whether the SuC needs to be partitioned further and to establish an initial understanding of risk magnitude before detailed zone-level analysis.

#### 3. Partitioning into Zones and Conduits

Based on the initial assessment, the SuC is divided into zones and conduits guided by factors such as: functional grouping (safety systems vs. basic process control vs. business systems), differing consequence profiles, differing threat exposure (e.g., internet-facing vs. fully isolated), and existing physical/organizational boundaries.

#### 4. Detailed Risk Assessment per Zone/Conduit

For each defined zone and conduit, a more granular risk assessment considers specific threats, vulnerabilities, likelihood, and consequences (safety, financial, operational, environmental, reputational) applicable to that particular grouping.

#### 5. SL-Target Assignment

Based on the detailed risk assessment, each zone and conduit is assigned a target Security Level reflecting the level of protection required to bring residual risk to an acceptable level as defined by the asset owner's risk tolerance (itself established under the 62443-2-1 CSMS).

#### 6. Cybersecurity Requirements Specification (CRS)

The final output — a documented specification capturing the zone/conduit model, assigned SL-Targets, and any special constraints — which becomes the primary input for technical implementation under IEC 62443-3-3 and, at the component level, for selecting appropriately-rated products under IEC 62443-4-2.

### Practical Example

**Example**

A simplified zone/conduit risk assessment excerpt for a water treatment facility:

| Zone | Assets | Consequence Driver | SL-Target |
| --- | --- | --- | --- |
| Safety Instrumented System | Chlorine dosing safety interlock | Chemical release / public health | SL 3 |
| Basic Process Control | PLCs, HMIs controlling treatment process | Service disruption, water quality | SL 2 |
| Plant DMZ | Historian, patch management servers | Data integrity, pivot point risk | SL 2 |
| Enterprise IT | Business applications, email | Limited direct process impact | SL 1 |

The **conduit** between the Safety Instrumented System zone and Basic Process Control zone would itself receive scrutiny — typically requiring strict, minimal, and monitored data flow (often limited to one-directional status reporting) given the disproportionate consequence of the safety zone relative to the general process control zone.

### Relationship to Compensating Countermeasures

- Where an existing system cannot achieve its assigned SL-Target through inherent capability alone (a legacy PLC with no native authentication, for example), IEC 62443-3-2 and 3-3 provide for **compensating countermeasures** — additional controls (network-level access restriction, monitoring, physical security) that raise the effective SL-Achieved without modifying the underlying component
- This is a critical practical mechanism for OT environments, where the 15–25+ year asset lifespan referenced elsewhere in industrial cybersecurity standards means many in-service components were never designed to meet modern SL-Capability expectations natively

### Relationship to Other Standards and Frameworks

- **IEC 62443-3-3:** directly consumes the zone/conduit model and SL-Targets produced by 62443-3-2, translating them into specific technical requirement sets (Foundational Requirements FR1–FR7) that must be satisfied per zone
- **NIST SP 800-82:** references a conceptually similar network segmentation approach (aligned with the Purdue Model) though without the same formalized SL-Target/SL-Capability/SL-Achieved distinction
- **NERC CIP-002/005:** the BES Cyber System categorization (High/Medium/Low impact) and Electronic Security Perimeter concepts are functionally analogous to 62443-3-2's zone criticality assessment and conduit definition, though NERC CIP's categorization criteria are regulatory-prescribed rather than derived from an open-ended risk methodology

### Conclusion

IEC 62443-3-2 provides the essential methodological link between organizational-level OT risk management and concrete technical security implementation, formalizing the zone-and-conduit model and Security Level framework that give the rest of the 62443 series its structure. By requiring risk-proportionate partitioning rather than uniform control application, it enables asset owners to allocate security investment according to actual consequence and threat exposure — directing the strongest protections toward safety-critical and highest-consequence zones while avoiding unnecessary over-engineering of lower-risk business-adjacent systems.

**Related Topics**

- IEC 62443-3-3 System Security Requirements and Foundational Requirements (FR1–FR7)
- Security Level Capability vs. Target vs. Achieved in Practice
- Compensating Countermeasures for Legacy OT Assets
- Purdue Model Network Segmentation as a Zone/Conduit Implementation Pattern
- Cybersecurity Requirements Specification (CRS) Document Development
- Consequence-Driven Risk Analysis Methodologies for Safety Instrumented Systems
- Mapping IEC 62443-3-2 Zones to NERC CIP BES Cyber System Categorization