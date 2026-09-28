## IEC 62443 Overview


### Overview

IEC 62443 is a series of international standards developed jointly by the International Society of Automation (ISA, as the originating ISA/IEC 62443 series) and the International Electrotechnical Commission for securing Industrial Automation and Control Systems (IACS). It is the most widely referenced cross-industry framework for ICS/OT security, distinguishing itself from general IT security standards by addressing the full lifecycle of automation systems — from asset owner risk assessment through system integration to component-level product development.

### Structure of the Standard Series

The series is organized into four groups, each targeting a different stakeholder role:

| Group | Focus | Primary Audience |
| --- | --- | --- |
| 62443-1-x | General concepts, terminology, models | All stakeholders |
| 62443-2-x | Policies and procedures | Asset owners / operators |
| 62443-3-x | System-level requirements | System integrators |
| 62443-4-x | Component-level requirements | Product/component vendors |

#### Key Documents by Group

- **62443-1-1**: Terminology, concepts, and models — defines foundational vocabulary (e.g., zones, conduits, security levels).
- **62443-2-1**: Establishing an IACS security management system (aligned conceptually with ISO/IEC 27001 principles but adapted for OT).
- **62443-2-4**: Security requirements for IACS service providers (system integrators, maintenance providers).
- **62443-3-2**: Security risk assessment and system design — defines the zone and conduit methodology.
- **62443-3-3**: System security requirements and security levels (SL) — the most frequently cited document for technical system requirements.
- **62443-4-1**: Secure product development lifecycle requirements for vendors.
- **62443-4-2**: Technical security requirements for IACS components (embedded devices, network components, host components, software applications).

### Foundational Concept: Zones and Conduits

**Key Points**

- A **zone** is a grouping of logical or physical assets that share common security requirements, based on factors such as criticality, function, or physical location.
- A **conduit** is the pathway for communication between zones, through which security controls (firewalls, data diodes, protocol filtering) are applied.
- This model extends the Purdue Enterprise Reference Architecture by adding a formal security-requirement boundary around each level or sub-grouping rather than treating segmentation purely as a network topology exercise.
- Zones can be nested or further subdivided (e.g., a Level 1 control zone containing a smaller "safety zone" with stricter requirements for SIS components).

### Security Levels (SL)

IEC 62443-3-3 defines four Security Levels representing increasing resistance to different classes of adversary capability and motivation:

| Level | Protection Against |
| --- | --- |
| SL 0 | No specific protection required |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation |

Each zone is assigned:

- **SL-Target (SL-T)**: The desired security level based on risk assessment.
- **SL-Achieved (SL-A)**: The level actually implemented and verified.
- **SL-Capability (SL-C)**: The level a component/system is inherently capable of supporting, independent of configuration.

A gap between SL-T and SL-A represents residual risk requiring compensating controls or acceptance.

### The Seven Foundational Requirements (FRs)

IEC 62443-3-3 and 62443-4-2 organize technical requirements under seven categories:

1. **FR1 — Identification and Authentication Control (IAC)**
2. **FR2 — Use Control (UC)**
3. **FR3 — System Integrity (SI)**
4. **FR4 — Data Confidentiality (DC)**
5. **FR5 — Restricted Data Flow (RDF)**
6. **FR6 — Timely Response to Events (TRE)**
7. **FR7 — Resource Availability (RA)**

Each FR is decomposed into specific requirements (SRs), each further scoped by security level enhancement (e.g., SR 1.1 RE 1 for a reinforced version of a base requirement).

### Risk Assessment and Design Workflow (62443-3-2)

**Key Points**

- **Step 1**: Identify the System Under Consideration (SUC) and its boundary.
- **Step 2**: Perform an initial (high-level) cyber risk assessment to identify candidate zones/conduits.
- **Step 3**: Partition the SUC into zones and conduits based on the initial assessment.
- **Step 4**: Perform a detailed risk assessment per zone/conduit, considering likelihood and consequence.
- **Step 5**: Document required SL-T per zone and conduit, feeding into the security requirements applied at implementation.

### Component-Level Requirements (62443-4-2)

62443-4-2 translates the seven FRs into concrete technical requirements per component type:

- **Software Application Requirements (SAR)**
- **Embedded Device Requirements (EDR)** — directly applicable to PLCs, RTUs, and similar embedded controllers.
- **Host Device Requirements (HDR)** — applicable to engineering workstations, servers.
- **Network Device Requirements (NDR)** — applicable to switches, firewalls, routers.

For a PLC specifically (an Embedded Device), relevant EDR examples include unique identification of users (EDR 1.1), account lockout/protection against brute-force authentication attempts, and support for role-based access control at the device level — directly connecting this standard to PLC-specific access control practices.

### Secure Development Lifecycle (62443-4-1)

For vendors producing PLCs and other IACS components, 62443-4-1 specifies process requirements across the product lifecycle:

- Security requirements definition during product planning.
- Secure-by-design architecture and threat modeling.
- Secure coding practices and static/dynamic analysis.
- Security verification and validation testing (including fuzz testing, penetration testing).
- Defect management and patch management processes for post-release vulnerabilities.
- End-of-life and security update policy communication to customers.

### Relationship to Other Frameworks

| Framework | Relationship to IEC 62443 |
| --- | --- |
| NIST SP 800-82 | Complementary US-government-oriented ICS security guidance; often cross-referenced alongside 62443 |
| NIST Cybersecurity Framework (CSF) | Higher-level risk framework; 62443 provides the OT-specific technical depth |
| ISO/IEC 27001 | General IT information security management; 62443-2-1 adapts similar management-system principles for IACS |
| NERC CIP | Mandatory for North American bulk electric system; narrower sector scope but overlapping technical controls |

### Zone and Conduit Model Diagram

```mermaid
flowchart TD
    subgraph Z1["Zone: Enterprise IT (SL-T 1)"]
        ERP["ERP / Business Systems"]
    end
    subgraph Z2["Zone: Site Operations / DMZ (SL-T 2)"]
        HIST["Historian"]
        JUMP["Jump Host"]
    end
    subgraph Z3["Zone: Control Network (SL-T 3)"]
        PLC["PLC"]
        HMI["HMI"]
    end
    subgraph Z4["Zone: Safety Instrumented System (SL-T 4)"]
        SIS["Safety PLC"]
    end

    ERP -->|"Conduit: Firewall, RDF control"| HIST
    HIST -->|"Conduit: Unidirectional gateway"| JUMP
    JUMP -->|"Conduit: Filtered engineering protocol"| PLC
    PLC -->|"Conduit: Hardwired I/O, isolated"| SIS
```

### Certification and Conformance

- Products can be certified against 62443-4-1 (process) and 62443-4-2 (technical requirements) by accredited certification bodies (e.g., ISASecure, TÜV, exida).
- System integrators can pursue 62443-2-4 conformance to demonstrate secure service delivery practices.
- [Unverified] Specific certification scheme names, accreditation bodies, and requirements evolve over time; consult the current ISASecure or relevant certification body listings for the latest accredited status of a specific product line.

### Common Misconceptions

- **Key Points**
  - IEC 62443 is not a single certifiable checklist — it is a series of documents addressing different roles, and "62443 compliance" claims should specify which parts and security levels are meant.
  - SL ratings are not a single plant-wide number — they are assigned per zone/conduit based on risk assessment, so a facility can legitimately have zones at different SLs.
  - SL-Capability does not guarantee SL-Achieved — a component rated SL-C 3 deployed with weak configuration (default passwords, disabled logging) may only achieve SL-A 1 in practice.
  - The standard does not replace a formal risk assessment — zone/conduit partitioning and SL-Target selection depend on a facility-specific risk assessment per 62443-3-2, not a generic template.

### Related Topics

- Access Control and Authentication for PLCs
- Firmware and Patch Management
- Purdue Enterprise Reference Architecture and Network Segmentation
- NIST SP 800-82 Guide to ICS Security
- Safety Instrumented Systems and IEC 61511
- ICS Risk Assessment Methodologies
- ISASecure Certification Scheme