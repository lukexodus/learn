## IEC 62443 Standard Overview


### Overview

**IEC 62443** (also published as **ISA/IEC 62443**, with the ISA99 committee as its originator) is a series of international standards for the cybersecurity of **Industrial Automation and Control Systems (IACS)**. An IACS is the collection of people, processes, hardware, and software (PLCs, DCS controllers, SCADA, HMIs, drives, safety systems, and networks) that can affect the safe, secure, and reliable operation of an industrial process. The series is developed jointly by the ISA99 committee and IEC Technical Committee 65 / Working Group 10. It applies across industries (manufacturing, energy, water, oil and gas, transportation, pharmaceuticals), and its structure is designed to serve all major stakeholders: **asset owners**, **system integrators**, and **product suppliers**.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller executing a cyclic scan of inputs, logic, and outputs. In IEC 62443 terms, a PLC is an **embedded device** (a type of component) that must satisfy component-level requirements and that is deployed inside zones defined at the system level.

**Key Points**

- IEC 62443 is a **risk-based, lifecycle-oriented** framework: it covers organizational processes, system design, and product development.
- It defines the concepts of **zones and conduits**, **Security Levels (SL)**, **Foundational Requirements (FR)**, and **Maturity Levels**.
- It separates responsibilities among **asset owner**, **integration and maintenance service provider**, and **product supplier**.
- Conformity can be certified by accredited bodies (for example ISASecure, TÜV, exida, and others) for products, processes, and systems.
- Part numbers, editions, and publication status change over time; verify against the current published versions.

### Structure of the Series

The series is organized into four groups.

| Group | Focus | Primary Audience | Representative Parts |
| --- | --- | --- | --- |
| 62443-1-x | General: concepts, terminology, metrics | All | 1-1 Terminology, concepts and models |
| 62443-2-x | Policies and procedures | Asset owners, service providers | 2-1 Security program requirements for asset owners; 2-4 Security program requirements for IACS service providers |
| 62443-3-x | System | System integrators | 3-1 Security technologies; 3-2 Security risk assessment and system design; 3-3 System security requirements and security levels |
| 62443-4-x | Component | Product suppliers | 4-1 Secure product development lifecycle requirements; 4-2 Technical security requirements for IACS components |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="monospace" font-size="12">
<title>(svg_diagram) IEC 62443 Series Structure</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#999999" />
<text x="380" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) IEC 62443 Series Structure</text>
<rect x="40" y="45" width="680" height="60" fill="#e8f0ff" stroke="#000000" />
<text x="55" y="68" font-weight="bold">62443-1: General</text>
<text x="55" y="88">Terminology, concepts, models, metrics</text>
<rect x="40" y="120" width="680" height="60" fill="#fff3cd" stroke="#000000" />
<text x="55" y="143" font-weight="bold">62443-2: Policies and Procedures (Asset Owner / Service Provider)</text>
<text x="55" y="163">Security management system, patch management, service provider capabilities</text>
<rect x="40" y="195" width="680" height="60" fill="#e6f4ea" stroke="#000000" />
<text x="55" y="218" font-weight="bold">62443-3: System (System Integrator)</text>
<text x="55" y="238">Risk assessment, zones and conduits, system security requirements, SL-T</text>
<rect x="40" y="270" width="680" height="60" fill="#f3e8ff" stroke="#000000" />
<text x="55" y="293" font-weight="bold">62443-4: Component (Product Supplier)</text>
<text x="55" y="313">Secure development lifecycle (4-1), component requirements (4-2)</text>

<text x="380" y="360" text-anchor="middle">Owner + Integrator + Supplier responsibilities combine to secure the IACS</text>

</svg>

### Roles and Responsibilities

| Role | Responsibility | Main Parts |
| --- | --- | --- |
| **Asset owner** | Operates the IACS; owns the risk; runs a cybersecurity management system (CSMS); defines target security levels | 2-1, 2-3 (patch management), 3-2 |
| **Integration / maintenance service provider** | Designs, installs, commissions, and maintains the solution; implements zones and conduits; applies security in projects | 2-4, 3-2, 3-3 |
| **Product supplier** | Develops components (PLCs, HMIs, network devices, software) using a secure development lifecycle; provides security features and documentation | 4-1, 4-2 |

### Core Concepts

#### Zones and Conduits

- A **zone** is a logical or physical grouping of assets that share common security requirements (for example, the PLCs and HMIs of a single production line, or a safety instrumented system).
- A **conduit** is a logical grouping of communication channels connecting two or more zones, with defined security controls (firewall rules, protocol restrictions, encryption, inspection).
- All communication between zones must pass through a conduit; conduits are where filtering, authentication, and monitoring are enforced.
- Zones can be subdivided (for example per cell), and the **Purdue Model** is commonly used as a starting point for zone definition. The Purdue Model is a hierarchical reference (Levels 0-5 with an Industrial DMZ at Level 3.5) for arranging industrial assets by function.

```mermaid
flowchart LR
    subgraph Z1[Zone: Enterprise]
        ERP[ERP and business systems]
    end
    subgraph Z2[Zone: IDMZ]
        JH[Jump host]
        REP[Historian replica]
    end
    subgraph Z3[Zone: Line 1 control]
        PLC[PLC]
        HMI[HMI]
    end
    subgraph Z4[Zone: Safety]
        SIS[Safety PLC]
    end
    Z1 -- Conduit C1: HTTPS only --> Z2
    Z2 -- Conduit C2: brokered, MFA, recorded --> Z3
    Z3 -- Conduit C3: restricted hardwired or filtered --> Z4
```

#### Foundational Requirements (FR)

IEC 62443 groups technical requirements into seven Foundational Requirements.

| FR | Name | Intent |
| --- | --- | --- |
| FR 1 | Identification and authentication control (IAC) | Identify and authenticate humans, software processes, and devices |
| FR 2 | Use control (UC) | Enforce assigned privileges; restrict actions to authorized users |
| FR 3 | System integrity (SI) | Protect against unauthorized modification of data, software, and configuration |
| FR 4 | Data confidentiality (DC) | Protect information from unauthorized disclosure |
| FR 5 | Restricted data flow (RDF) | Segment the control network and restrict data flow via zones and conduits |
| FR 6 | Timely response to events (TRE) | Log, monitor, and report security events in time to act |
| FR 7 | Resource availability (RA) | Maintain availability under denial-of-service and degraded conditions |

Each FR is broken into **System Requirements (SR)** in 62443-3-3 and **Component Requirements (CR)** in 62443-4-2, with **Requirement Enhancements (RE)** that raise the strength for higher security levels.

#### Security Levels (SL)

Security Levels express the strength of protection against a given class of attacker.

| SL | Protection Against | Typical Attacker Profile |
| --- | --- | --- |
| SL 0 | No specific requirement | None |
| SL 1 | Casual or coincidental violation | Unintentional error, curious user |
| SL 2 | Intentional violation using simple means, low resources, generic skills, low motivation | Hacktivist, opportunistic attacker |
| SL 3 | Intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation | Organized criminal group |
| SL 4 | Intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation | Nation-state level |

Three related SL values are used:

- **SL-T (Target):** Desired level for a zone or conduit, from the risk assessment.
- **SL-C (Capability):** What a component or system can provide when properly configured.
- **SL-A (Achieved):** The level actually attained in the deployed system.

The goal of design is $SL\text{-}A \ge SL\text{-}T$ for every zone and conduit. Security levels are assessed per Foundational Requirement, yielding a vector such as $SL\text{-}T = (FR1{=}2, FR2{=}2, FR3{=}3, FR4{=}1, FR5{=}3, FR6{=}2, FR7{=}2)$.

#### Maturity Levels

Process-related parts (2-1, 2-4, 4-1) use maturity levels (based on capability maturity concepts):

| ML | Name | Description |
| --- | --- | --- |
| 1 | Initial | Ad hoc, often undocumented |
| 2 | Managed | Process managed and documented at the project level |
| 3 | Defined | Repeatable, documented, organization-wide practice |
| 4 | Improving | Measured and continuously improved |

### Key Parts in Detail

#### IEC 62443-1-1: Terminology, Concepts, and Models

Defines the vocabulary (zone, conduit, IACS, SL, FR), the reference models, and the threat/risk concepts used by the rest of the series.

#### IEC 62443-2-1: Security Program Requirements for IACS Asset Owners

Specifies the elements of a **Cybersecurity Management System (CSMS)** for the asset owner: risk analysis, security policies, organization and roles, asset management, personnel security, physical security, incident response, and continuous improvement. It plays a role similar to ISO/IEC 27001 but for the OT environment.

#### IEC 62443-2-3: Patch Management in the IACS Environment (technical report)

Guidance on coordinating patch information among asset owners, integrators, and suppliers, including testing and deployment constraints unique to OT (limited maintenance windows, vendor qualification).

#### IEC 62443-2-4: Security Program Requirements for IACS Service Providers

Defines security capabilities that integrators and maintenance providers must demonstrate (for example secure remote access practices, handling of credentials, secure project handover). Owners use it to qualify vendors.

#### IEC 62443-3-2: Security Risk Assessment and System Design

Describes a process for:

1. Identifying the **System Under Consideration (SUC)** and its boundaries.
2. Performing an initial high-level cyber risk assessment.
3. Partitioning the SUC into zones and conduits.
4. Performing a detailed risk assessment per zone and conduit.
5. Assigning **SL-T** and documenting security requirements (a Cybersecurity Requirements Specification, CRS).

A simple conceptual risk expression is:

$$Risk = Likelihood \times Consequence$$

where consequence for OT includes safety, environmental, and production impact, not only data loss. This is a prioritization aid rather than a numerical standard formula.

#### IEC 62443-3-3: System Security Requirements and Security Levels

Lists the system requirements (SR) and enhancements for each FR at SL 1-4. Integrators use it to specify and verify that a complete system meets the SL-T for each zone.

#### IEC 62443-4-1: Secure Product Development Lifecycle Requirements

Requires suppliers to use a documented secure development lifecycle, organized into practices such as:

- Security management
- Specification of security requirements
- Secure by design
- Secure implementation
- Verification and validation testing
- Management of security-related issues (vulnerability handling)
- Security update management
- Security guidelines (documentation for users)

#### IEC 62443-4-2: Technical Security Requirements for IACS Components

Defines component requirements (CR) for four component types:

| Component Type | Abbreviation | Example |
| --- | --- | --- |
| Embedded device | EDR | PLC, RTU, drive controller, safety controller |
| Host device | HDR | Engineering workstation, HMI PC, server |
| Network device | NDR | Industrial switch, firewall, router |
| Software application | SAR | SCADA software, historian, programming software |

### Applying the Standard: Workflow

```mermaid
flowchart TD
    A[Define System Under Consideration] --> B[Initial risk assessment]
    B --> C[Partition into zones and conduits]
    C --> D[Detailed risk assessment per zone and conduit]
    D --> E[Assign SL-T per zone and conduit]
    E --> F[Write Cybersecurity Requirements Specification]
    F --> G[Select components with SL-C at or above SL-T]
    G --> H[Design, implement, and verify SL-A]
    H --> I[Operate under CSMS: monitor, patch, respond]
    I --> J[Periodic reassessment and improvement]
    J --> D
```

### Practical Example

**Example**

A bottling plant has three lines, each with a PLC, two HMIs, and variable-frequency drives, plus a plant historian, an MES, and a safety PLC on Line 1.

*Step 1: System under consideration.* All control assets from the sensors up to the site historian, connected to corporate IT through one link.

*Step 2: Zones and conduits.*

| Zone | Assets | Rationale |
| --- | --- | --- |
| Z-Line1, Z-Line2, Z-Line3 | PLC, HMIs, drives per line | Similar function, isolate lateral spread between lines |
| Z-Safety | Line 1 safety PLC | Consequence of compromise includes injury |
| Z-SiteOps | Historian, MES, engineering workstation | Supervisory and engineering functions |
| Z-IDMZ | Jump host, historian replica | Boundary between IT and OT |
| Z-Enterprise | ERP, corporate systems | Outside the IACS |

*Step 3: Assign SL-T (illustrative; actual values come from the risk assessment).*

| Zone | SL-T | Reason |
| --- | --- | --- |
| Z-Line1/2/3 | SL 2 | Moderate consequence, exposure limited by conduits |
| Z-Safety | SL 3 | Safety consequence, higher attacker capability considered |
| Z-SiteOps | SL 2 | Engineering access needs strong control |
| Z-IDMZ | SL 3 | Primary exposure point to IT and remote access |

*Step 4: Conduit controls.*

- Enterprise to IDMZ: HTTPS only, firewall inspection.
- IDMZ to SiteOps: brokered remote access with MFA and session recording (supports FR 1, FR 2, FR 6).
- SiteOps to Line zones: only engineering and supervisory protocols from named hosts (FR 5).
- Line 1 to Safety: minimal, filtered path; programming access restricted (FR 3, FR 5).

*Step 5: Component selection.* Procure PLCs, switches, and software from suppliers whose products have documented 62443-4-2 capabilities at or above the SL-T of their zones and whose development process is 62443-4-1 certified or assessed.

**Output**

- A documented CRS listing zones, conduits, SL-T, and controls.
- Traceability from each requirement (SR) to a selected component capability (CR) and to verification evidence.

### Certification and Conformity

| Scheme Scope | What Is Assessed | Typical Standards |
| --- | --- | --- |
| Product process | Supplier's secure development lifecycle | 62443-4-1 |
| Component | Product's technical security capabilities | 62443-4-2 (with 4-1) |
| System | Integrated system's capabilities | 62443-3-3 |
| Service provider | Provider's security capabilities | 62443-2-4 |
| Asset owner program | Security management system | 62443-2-1 |

Certification bodies operate recognized schemes (for example ISASecure, IECEE CB Scheme, and independent bodies such as TÜV and exida). A certificate applies to a specific product version and configuration; verify scope and validity.

### Relationship to Other Standards

| Standard / Framework | Relationship |
| --- | --- |
| ISO/IEC 27001 / 27002 | IT-oriented ISMS; 62443-2-1 is the OT counterpart, and the two can be integrated |
| NIST SP 800-82 | US guidance for OT security; aligns conceptually with 62443 zones, conduits, and controls |
| NIST Cybersecurity Framework | High-level outcomes; 62443 offers detailed technical and process requirements |
| IEC 61511 / IEC 61508 | Functional safety; 61511 requires security risk assessment for safety instrumented systems, and 62443 supplies the method |
| IEC TR 63069 | Framework for functional safety and security coordination |
| NERC CIP | Mandatory rules for the North American bulk electric system; different scope, partial overlap in controls |
| NIS2 (EU) / Cyber Resilience Act | Regulations that reference or can be supported by 62443 practices; legal applicability varies by sector and jurisdiction |
| MITRE ATT&CK for ICS | Adversary technique knowledge base that supports threat modeling within a 62443 risk assessment |

### Benefits and Limitations

**Benefits**

- Common language among owners, integrators, and vendors.
- Scales from components to full programs, with measurable levels.
- Supports procurement: owners can specify SL-C and certification requirements in contracts.
- Encourages security by design and lifecycle management.

**Limitations**

- Large, multi-part series with a learning curve; some parts are still evolving.
- Security levels are qualitative and depend on the quality of the risk assessment.
- Certification applies to specific versions and configurations; deployed systems can drift from certified states.
- Legacy equipment often cannot meet SL 2 or higher requirements without compensating controls.
- Does not by itself replace regulatory compliance or operational discipline.

### Common Mistakes

- Treating SL as a product label ("SL 3 PLC") without confirming that the deployed **system** and its configuration achieve SL-A at the required level.
- Skipping the risk assessment and assigning SL-T uniformly to all zones.
- Defining zones purely by network topology instead of by shared risk and function.
- Leaving conduits as "allow any" rules, which defeats zone separation.
- Ignoring service providers and remote access in the security program (62443-2-4).
- Buying certified components but not enabling their security features.
- Treating compliance as a one-time project rather than a lifecycle process with periodic reassessment.
- Neglecting patch and vulnerability management workflows for long-lived OT assets.
- Failing to coordinate safety and security assessments for safety instrumented systems.

**Conclusion**

IEC 62443 provides a structured, risk-based framework for securing industrial automation and control systems, organized around three stakeholder groups (asset owners, system integrators, and product suppliers) and four groups of documents covering concepts, programs, systems, and components. Its central mechanisms are zones and conduits, seven Foundational Requirements, target/capability/achieved Security Levels, maturity levels for processes, and a secure product development lifecycle. Effective adoption starts with a documented risk assessment, translates results into zone-specific SL-T and controls, procures components with matching capabilities, and sustains the result through a cybersecurity management system. Part titles, editions, and certification schemes change over time, so confirm current details with the official publications and applicable regulatory requirements.

**Related Topics**

- Zones, conduits, and security level assignment in detail (IEC 62443-3-2)
- Foundational Requirements and system requirements (IEC 62443-3-3)
- Secure product development lifecycle (IEC 62443-4-1)
- Component requirements for PLCs and embedded devices (IEC 62443-4-2)
- Cybersecurity Management System for asset owners (IEC 62443-2-1)
- Service provider requirements and secure remote access (IEC 62443-2-4)
- Patch and vulnerability management in OT (IEC 62443-2-3)
- Threat modeling with MITRE ATT&CK for ICS
- Coordinating functional safety and cybersecurity (IEC 61511, IEC TR 63069)
- Regulatory alignment (NIS2, EU Cyber Resilience Act, NERC CIP)