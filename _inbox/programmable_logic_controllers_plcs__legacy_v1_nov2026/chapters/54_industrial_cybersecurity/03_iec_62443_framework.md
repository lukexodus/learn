## IEC 62443 Framework


### Overview

**IEC 62443** (published jointly as **ISA/IEC 62443**) is a series of international standards for the cybersecurity of **Industrial Automation and Control Systems (IACS)**. An IACS is the combination of people, processes, hardware, and software that operates or can affect an industrial process. This includes PLCs, DCS controllers, HMIs, SCADA servers, engineering workstations, industrial networks, and safety systems.

The series is developed by the ISA99 committee together with IEC Technical Committee 65 (Working Group 10). Unlike an enterprise IT standard, it addresses every stakeholder in the IACS lifecycle: the **asset owner** who operates the plant, the **system integrator** who builds the solution, the **service provider** who maintains it, and the **product supplier** who makes the components.

| Term | Meaning |
| --- | --- |
| IACS | Industrial Automation and Control System: the collection of personnel, hardware, software, and policies that can affect the safe, secure, and reliable operation of an industrial process |
| SUC | System Under Consideration: the defined scope of an IACS that is being assessed or designed |
| Zone | A grouping of logical or physical assets that share common security requirements |
| Conduit | A logical grouping of communication channels connecting two or more zones, with its own security requirements |
| FR | Foundational Requirement: one of seven categories of technical security requirements |
| SR / CR | System Requirement (for systems, Part 3-3) / Component Requirement (for components, Part 4-2) |
| SL | Security Level: a numeric measure (0 to 4) of the strength of protection against a defined class of attacker |
| SL-T / SL-C / SL-A | Target, Capability, and Achieved Security Level |
| ML | Maturity Level: a measure of how well a process is defined and executed |
| CRS | Cybersecurity Requirement Specification: the documented output of a risk assessment |
| Compensating countermeasure | An alternative control that satisfies a requirement's intent when the standard control cannot be applied |

**Key Points**

- IEC 62443 is a **risk-based, lifecycle-oriented** framework. It does not prescribe a single product or architecture.
- It is **not a law**. Regulators, customers, and insurers reference it, and it becomes mandatory only when a contract or regulation requires it.
- Security is divided among roles. An asset owner cannot buy "SL 3" as a product; a secure system results from secure components, secure integration, and secure operation together.
- The two central design concepts are **zones and conduits** (segmentation) and **security levels** (strength of protection).

### Why IEC 62443 Exists

General-purpose IT standards such as ISO/IEC 27001 prioritize confidentiality, integrity, and availability, in that order. Industrial systems typically reverse the emphasis: safety and availability come first, and deterministic behavior, long asset lifecycles (15 to 30+ years), and inability to reboot or patch freely shape every control decision.

IEC 62443 adapts security practice to those constraints:

- It addresses **safety-critical consequences** during risk assessment.
- It includes a dedicated **patch management** part for environments where patching is slow or impossible.
- It defines **component-level technical requirements** so controllers, switches, and software can be evaluated independently of a specific plant.
- It defines **supplier development-process requirements** so products arrive with security designed in.

### Series Structure

The series is organized into four groups. Each group answers a different question.

| Group | Focus | Typical audience |
| --- | --- | --- |
| Part 1: General | Concepts, models, terminology, metrics | All roles |
| Part 2: Policies and procedures | Security programs, patching, service provider requirements | Asset owners, service providers |
| Part 3: System | Risk assessment, security technologies, system requirements | Asset owners, system integrators |
| Part 4: Component | Secure product development, component technical requirements | Product suppliers |

```mermaid
flowchart TD
    S["IEC 62443 series"] --> P1["Part 1: General"]
    S --> P2["Part 2: Policies and procedures"]
    S --> P3["Part 3: System"]
    S --> P4["Part 4: Component"]
    P1 --> P11["1-1 Terminology, concepts, models"]
    P1 --> P12["1-2 Master glossary"]
    P1 --> P13["1-3 System security conformance metrics"]
    P1 --> P15["1-5 Scheme for security profiles"]
    P2 --> P21["2-1 Security program requirements for asset owners"]
    P2 --> P22["2-2 Security protection scheme"]
    P2 --> P23["2-3 Patch management"]
    P2 --> P24["2-4 Requirements for service providers"]
    P2 --> P25["2-5 Implementation guidance for asset owners"]
    P3 --> P31["3-1 Security technologies"]
    P3 --> P32["3-2 Security risk assessment and system design"]
    P3 --> P33["3-3 System security requirements and security levels"]
    P4 --> P41["4-1 Secure product development lifecycle"]
    P4 --> P42["4-2 Technical security requirements for components"]
```

#### Core Documents and Their Purpose

| Document | Title (abbreviated) | Primary purpose |
| --- | --- | --- |
| IEC TS 62443-1-1 | Terminology, concepts, and models | Defines foundational concepts: zones, conduits, FRs, SLs |
| IEC 62443-2-1 | Security program requirements for IACS asset owners | Establishes the asset owner's security management program |
| IEC TR 62443-2-3 | Patch management in the IACS environment | Process and roles for patching |
| IEC 62443-2-4 | Security program requirements for IACS service providers | Capabilities required of integrators and maintenance providers |
| IEC TR 62443-3-1 | Security technologies for IACS | Survey of technologies (firewalls, authentication, and so on) |
| IEC 62443-3-2 | Security risk assessment for system design | Zone and conduit definition, risk assessment, SL-T assignment |
| IEC 62443-3-3 | System security requirements and security levels | System requirements (SRs) mapped to SL 1 to 4 |
| IEC 62443-4-1 | Secure product development lifecycle requirements | Supplier development process requirements |
| IEC 62443-4-2 | Technical security requirements for IACS components | Component requirements (CRs) mapped to SL 1 to 4 |

**Edition and status note.** Several parts have been revised or are under revision (for example, Part 2-1 was reissued as a second edition in 2024). The status of Parts 1-4, 1-5, 2-2, 2-5, and second editions of 3-2, 3-3, and 4-1 varies between published, technical specification, and in-development [Unverified: confirm the current edition and publication status on the IEC webstore or ISA before citing a part in a contract or audit].

### Roles and Responsibilities

IEC 62443 distinguishes four roles. One organization may fill more than one role.

| Role | Description | Primary parts |
| --- | --- | --- |
| Asset owner | Operates the IACS and owns the operational risk | 2-1, 2-3, 3-2 |
| System integrator | Designs, builds, and commissions the system from components | 2-4, 3-2, 3-3 |
| Maintenance service provider | Maintains and supports the system in operation | 2-4, 2-3 |
| Product supplier | Develops and supports the control components and software | 4-1, 4-2, 3-3 (capability evidence) |

```mermaid
flowchart LR
    subgraph PS["Product supplier"]
        A["Secure development lifecycle (4-1)"] --> B["Component with SL-C (4-2)"]
    end
    subgraph SI["Integrator and service providers"]
        C["System design to SL-T (3-3)"] --> D["Integration and commissioning (2-4)"]
    end
    subgraph AO["Asset owner"]
        E["Risk assessment and zones (3-2)"] --> F["Security program (2-1)"] --> G["Patch management (2-3)"]
    end
    E -->|"Cybersecurity requirement specification"| C
    B --> C
    D -->|"Validated system with SL-A"| F
    G -->|"Update requests and vulnerability reports"| A
```

**Key Points**

- The asset owner defines **what must be protected and to what level** (SL-T).
- The product supplier proves **what components can do** (SL-C) and how securely they were built.
- The integrator **combines components** so the system meets SL-T, and provides evidence of the achieved level (SL-A).
- Responsibilities remain shared during operation: patches come from suppliers, but the owner decides when and how to deploy them.

### Core Concepts

#### Defense in Depth

IEC 62443 assumes no single control is sufficient. Layered countermeasures are combined across people, process, and technology: segmentation, authentication, monitoring, hardening, secure development, and incident response. Each layer reduces the probability that an attacker reaches a critical asset, and each can compensate for weaknesses in another.

#### The Seven Foundational Requirements

Technical requirements in Parts 3-3 and 4-2 are grouped into seven Foundational Requirements.

| FR | Name | Intent | PLC-relevant example |
| --- | --- | --- | --- |
| FR 1 | Identification and authentication control (IAC) | Identify and authenticate humans, software processes, and devices before granting access | Password or certificate protection for controller programming access |
| FR 2 | Use control (UC) | Enforce assigned privileges and monitor use | Role-based rights separating operator, engineer, and administrator functions |
| FR 3 | System integrity (SI) | Protect integrity of the system, software, and communications | Signed firmware and detection of unauthorized logic changes |
| FR 4 | Data confidentiality (DC) | Protect information at rest and in transit | Encrypted communications for sensitive recipes or credentials |
| FR 5 | Restricted data flow (RDF) | Segment the network and restrict flows between zones | Firewall conduit that only permits the engineering host to reach controller programming ports |
| FR 6 | Timely response to events (TRE) | Report violations and respond with evidence | Forwarding controller audit events to a log collector with accurate timestamps |
| FR 7 | Resource availability (RA) | Maintain availability under degraded or attack conditions | Denial-of-service resilience, backup, and recovery of controller programs |

#### Security Levels

A Security Level expresses **how strong the protection must be, or is**, against an attacker characterized by means, resources, skills, and motivation. Levels range from 0 to 4.

| SL | Protects against | Attacker characteristics (summary) |
| --- | --- | --- |
| SL 0 | No specific requirement | None |
| SL 1 | Casual or coincidental violation | Unintentional mistakes, no deliberate attack |
| SL 2 | Intentional violation using simple means | Low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means | Moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means | Extended resources, IACS-specific skills, high motivation |

There are three distinct uses of the term:

| Type | Name | Definition | Set or measured by |
| --- | --- | --- | --- |
| SL-T | Target | The level required for a zone or conduit | Asset owner (with the integrator) through risk assessment |
| SL-C | Capability | The level a component or system can provide when properly configured | Product supplier or integrator (4-2, 3-3) |
| SL-A | Achieved | The level actually present in the deployed system | Verified after commissioning and during operation |

Security Levels are expressed as **vectors**, one value per FR, so a zone does not need the same level for every requirement.

**Example**

$$SL\text{-}T = (\text{FR1}, \text{FR2}, \text{FR3}, \text{FR4}, \text{FR5}, \text{FR6}, \text{FR7}) = (2, 2, 3, 1, 3, 2, 2)$$

This zone needs strong integrity (FR 3) and strong data-flow restriction (FR 5) but only minimal confidentiality (FR 4), for example because it carries no sensitive data.

The design objective is that capability meets or exceeds target for every FR, and that the achieved level confirms it in the field:

$$SL\text{-}C_i \ge SL\text{-}T_i \quad \text{and} \quad SL\text{-}A_i \ge SL\text{-}T_i \quad \forall\, i \in \{1,\dots,7\}$$

The per-FR gap between target and achieved level is:

$$G_i = \max\left(0,\; SL\text{-}T_i - SL\text{-}A_i\right)$$

```mermaid
flowchart LR
    RA["Risk assessment"] --> T["SL-T target"]
    T --> DES["Design and select components"]
    CAP["SL-C capability from 4-2 and 3-3"] --> DES
    DES --> IMP["Implement and commission"]
    IMP --> ACH["SL-A achieved and verified"]
    ACH --> CMP{"SL-A meets SL-T?"}
    CMP -->|Yes| OPS["Operate and maintain"]
    CMP -->|No| DES
    OPS -->|"Changes and new threats"| RA
```

**Key Points**

- A higher SL is not automatically better. Higher levels add cost, complexity, and operational friction, so levels should follow risk.
- SL is not a maturity score and not a certification of an entire plant. It measures technical protection strength against a defined attacker class.
- A system's SL-C does not follow from adding component SL-Cs; the architecture, configuration, and compensating countermeasures matter as well.

#### Zones and Conduits

A **zone** groups assets that share security requirements. A **conduit** is the controlled path between zones. Each zone and each conduit receives its own SL-T. The model lets an organization place strong protection where consequences are highest, instead of applying uniform controls everywhere.

Common grouping criteria include:

- Criticality and consequence of failure
- Safety function (safety instrumented systems are generally kept in their own zone)
- Physical location and access
- Technology and communication protocols
- Organizational responsibility
- Connection type (for example, wireless, remote access, and temporarily connected devices such as maintenance laptops are typically isolated into distinct zones)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Zones and Conduits for a Packaging Line (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Zones and Conduits for a Packaging Line (svg_diagram)</text>
<rect x="30" y="45" width="500" height="52" rx="6" fill="#e8f0fe" stroke="#335599" stroke-dasharray="6,3" />
<text x="280" y="67" text-anchor="middle" font-weight="bold" fill="#111111">Enterprise Zone (outside the SUC)</text>
<text x="280" y="85" text-anchor="middle" fill="#111111">ERP, business network</text>
<rect x="30" y="130" width="500" height="52" rx="6" fill="#fff4e0" stroke="#aa7722" stroke-dasharray="6,3" />
<text x="280" y="152" text-anchor="middle" font-weight="bold" fill="#111111">Industrial DMZ Zone</text>
<text x="280" y="170" text-anchor="middle" fill="#111111">Historian mirror, patch staging, jump host</text>
<rect x="30" y="215" width="500" height="52" rx="6" fill="#e6f4ea" stroke="#2f7d4a" stroke-dasharray="6,3" />
<text x="280" y="237" text-anchor="middle" font-weight="bold" fill="#111111">Operations Zone</text>
<text x="280" y="255" text-anchor="middle" fill="#111111">SCADA server, engineering workstation, historian</text>
<rect x="30" y="310" width="300" height="60" rx="6" fill="#fce8e6" stroke="#b3382c" stroke-dasharray="6,3" />
<text x="180" y="334" text-anchor="middle" font-weight="bold" fill="#111111">Line 2 Control Zone</text>
<text x="180" y="352" text-anchor="middle" fill="#111111">PLCs, HMIs, drives, remote I/O</text>
<rect x="380" y="310" width="150" height="60" rx="6" fill="#f3e8fd" stroke="#7a3fa0" stroke-dasharray="6,3" />
<text x="455" y="334" text-anchor="middle" font-weight="bold" fill="#111111">Safety Zone</text>
<text x="455" y="352" text-anchor="middle" fill="#111111">Safety controller</text>
<line x1="280" y1="97" x2="280" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#zc)" />
<text x="290" y="118" fill="#333333">C1</text>
<line x1="280" y1="182" x2="280" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#zc)" />
<text x="290" y="203" fill="#333333">C2</text>
<line x1="180" y1="267" x2="180" y2="310" stroke="#333333" stroke-width="2" marker-end="url(#zc)" />
<text x="190" y="293" fill="#333333">C3</text>
<line x1="330" y1="340" x2="380" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#zc)" />
<text x="344" y="332" fill="#333333">C4</text>
<rect x="560" y="45" width="175" height="225" rx="6" fill="#f2f2f2" stroke="#666666" />
<text x="647" y="67" text-anchor="middle" font-weight="bold" fill="#111111">Conduit controls</text>
<text x="572" y="92" font-size="11" fill="#111111">C1: brokered flows only,</text>
<text x="572" y="107" font-size="11" fill="#111111">firewall deny by default</text>
<text x="572" y="132" font-size="11" fill="#111111">C2: firewall, jump host,</text>
<text x="572" y="147" font-size="11" fill="#111111">multifactor authentication</text>
<text x="572" y="172" font-size="11" fill="#111111">C3: allow-list, industrial</text>
<text x="572" y="187" font-size="11" fill="#111111">deep packet inspection</text>
<text x="572" y="212" font-size="11" fill="#111111">C4: minimal, strictly</text>
<text x="572" y="227" font-size="11" fill="#111111">controlled flows only</text>
<text x="380" y="412" text-anchor="middle" fill="#333333">Each zone and conduit carries its own SL-T, assigned by risk assessment</text>
</svg>

#### Maturity Levels

Parts 2-4 and 4-1 evaluate **process maturity**, which is separate from Security Level.

| ML | Name | Meaning |
| --- | --- | --- |
| 1 | Initial | Process is ad hoc and often undocumented; execution depends on individuals |
| 2 | Managed | Process is documented and managed for each project or instance |
| 3 | Defined (practiced) | Process is defined organization-wide and consistently practiced, with evidence |
| 4 | Improving | Process effectiveness is measured and used for continuous improvement |

### Part 1: General

Part 1 supplies the common vocabulary and models used by the rest of the series.

- **1-1** defines concepts such as zones, conduits, FRs, SLs, and the security lifecycle.
- **1-2** is the master glossary.
- **1-3** addresses conformance metrics for system security.
- **1-5** describes a scheme for security profiles, which package selected requirements for a specific industry or use case so conformity can be assessed consistently [Unverified: publication status].

### Part 2: Policies and Procedures

#### Part 2-1: Asset Owner Security Program

Part 2-1 specifies what an asset owner's **security program** must contain. The first edition described a Cybersecurity Management System (CSMS) organized around three categories: risk analysis, addressing risk (policies, organization, personnel, physical security, network segmentation, access control, and so on), and monitoring and improving. The second edition (2024) restructures the content into a security program with maturity-based rating of its implementation [Unverified: confirm the specific requirement structure and rating scheme against the published edition].

Typical program elements asset owners must establish:

| Element | Examples |
| --- | --- |
| Governance | Roles, responsibilities, executive accountability, security policy |
| Risk management | Methodology, tolerable-risk definition, periodic reassessment |
| Asset management | Inventory of IACS assets, software, and communication paths |
| Personnel and awareness | Training, access agreements, role-based competence |
| Physical and environmental | Cabinet locks, controlled access to control rooms |
| Network and access | Segmentation, remote access, account management |
| Change and configuration | Management of change, configuration baselines, backup |
| Monitoring and response | Logging, detection, incident response and recovery plans |
| Supplier management | Security requirements in procurement and service contracts |
| Continuous improvement | Audits, metrics, lessons learned |

#### Part 2-3: Patch Management

Part 2-3 describes the patch lifecycle across roles: the supplier issues patches and compatibility information, the asset owner evaluates and deploys them, and the service provider may perform the work. It defines elements such as patch information collection, applicability, testing, deployment, and verification, and requires patch status to be tracked per asset.

**Example**

A patch decision record for one controller firmware update:

```yaml
patch_record:
  advisory: "Vendor advisory ID-2026-014"
  asset: PLC-LINE2-01
  current_firmware: "3.2.1"
  fixed_firmware: "3.2.4"
  applicability: affected
  exposure: reachable_from_operations_zone
  supplier_compatibility_confirmed: true
  lab_test: passed
  deployment_window: "2026-12-06 planned outage"
  rollback_plan: "restore verified program backup and prior firmware"
  decision: deploy
```

The record is illustrative. The required content of patch records is set by the asset owner's own procedure.

#### Part 2-4: Service Provider Requirements

Part 2-4 specifies security capabilities that integrators and maintenance providers must have. It covers solution staging and the provider's own security program, and specialized areas such as architecture, wireless, safety instrumented systems, configuration management, remote access, event management, account management, malware protection, patch management, and backup and restore. Providers are assessed against these capabilities and a maturity level, and asset owners use the results to select and monitor contractors.

#### Part 2-5: Implementation Guidance

Part 2-5 provides practical guidance for asset owners applying the security program requirements [Unverified: publication status and edition].

### Part 3: System

#### Part 3-2: Security Risk Assessment and System Design

Part 3-2 defines the process for partitioning a system and determining its target security levels. The process is organized as **Zone and Conduit Requirements (ZCRs)**.

```mermaid
flowchart TD
    A["ZCR 1: Identify the system under consideration"] --> B["ZCR 2: Initial cyber risk assessment"]
    B --> C["ZCR 3: Partition into zones and conduits"]
    C --> D{"ZCR 4: Unmitigated risk above tolerable risk?"}
    D -->|No| F["ZCR 6: Document requirements, specifications, assumptions"]
    D -->|Yes| E["ZCR 5: Detailed cyber risk assessment and SL-T"]
    E --> F
    F --> G["ZCR 7: Asset owner approval"]
    G -->|Not approved| C
    G -->|Approved| H["Proceed to design, procurement, implementation"]
```

| ZCR | Activity | Output |
| --- | --- | --- |
| ZCR 1 | Identify the SUC, its boundaries, and access points | SUC description, asset and network drawings |
| ZCR 2 | Perform an initial, worst-case risk assessment that ignores existing countermeasures | Initial risk ratings |
| ZCR 3 | Partition assets into zones and conduits | Zone and conduit diagram, asset assignment |
| ZCR 4 | Compare initial risk with the organization's tolerable risk | Decision on whether a detailed assessment is needed |
| ZCR 5 | Perform a detailed assessment: threats, vulnerabilities, consequences, likelihood, existing countermeasures | Residual risk, SL-T per zone and conduit |
| ZCR 6 | Document the results | Cybersecurity Requirement Specification (CRS) |
| ZCR 7 | Obtain asset owner approval | Approved CRS |

A common formulation of risk used in the assessment is:

$$R = L \times C$$

where $L$ is likelihood and $C$ is consequence (including safety, environmental, financial, and production impacts). A countermeasure set is adequate when the residual risk is within the tolerable level:

$$R_{residual} \le R_{tolerable}$$

Risk scales, tolerable risk thresholds, and the mapping from risk to SL-T are defined by the organization and are not fixed by the standard [Inference: exact scoring scales vary between organizations].

**Example**

A simple zone partition and SL-T assignment for a packaging line:

| Zone | Assets | Rationale | SL-T vector (FR1 to FR7) |
| --- | --- | --- | --- |
| Industrial DMZ | Patch server, historian mirror, jump host | Brokers all IT-to-OT exchange | (2, 2, 2, 2, 3, 2, 2) |
| Operations | SCADA server, engineering workstation | Holds engineering tools and project files | (2, 2, 2, 2, 3, 2, 2) |
| Line 2 Control | PLCs, HMIs, drives | Direct process control | (2, 2, 3, 1, 3, 2, 2) |
| Safety | Safety controller | Protects people and equipment | (3, 3, 3, 2, 3, 3, 3) |

(These vectors are illustrative; real values come from the detailed risk assessment.)

#### Part 3-3: System Security Requirements and Security Levels

Part 3-3 lists **System Requirements (SRs)** under each FR. Each SR has a base requirement and optional **Requirement Enhancements (REs)** that apply at higher SLs. The standard maps each SR and RE to the SLs at which it applies, so the set of requirements for a given SL-T can be derived directly.

| FR | Representative system requirements |
| --- | --- |
| FR 1 | SR 1.1 Human user identification and authentication; SR 1.2 Software process and device identification; SR 1.3 Account management; SR 1.5 Authenticator management; SR 1.7 Password strength; SR 1.13 Access via untrusted networks |
| FR 2 | SR 2.1 Authorization enforcement; SR 2.2 Wireless use control; SR 2.3 Portable and mobile devices; SR 2.8 Auditable events; SR 2.11 Timestamps |
| FR 3 | SR 3.1 Communication integrity; SR 3.2 Malicious code protection; SR 3.3 Security functionality verification; SR 3.4 Software and information integrity; SR 3.5 Input validation |
| FR 4 | SR 4.1 Information confidentiality; SR 4.2 Information persistence; SR 4.3 Use of cryptography |
| FR 5 | SR 5.1 Network segmentation; SR 5.2 Zone boundary protection; SR 5.3 Person-to-person communication restrictions; SR 5.4 Application partitioning |
| FR 6 | SR 6.1 Audit log accessibility; SR 6.2 Continuous monitoring |
| FR 7 | SR 7.1 Denial-of-service protection; SR 7.3 Control system backup; SR 7.4 Recovery and reconstitution; SR 7.6 Network and security configuration settings; SR 7.7 Least functionality; SR 7.8 Component inventory |

**Example**

How requirement strength scales with SL for two requirements (summary; verify exact mapping in the published text):

| Requirement | SL 1 | SL 2 | SL 3 | SL 4 |
| --- | --- | --- | --- | --- |
| SR 1.1 Human user identification and authentication | Base requirement | Adds unique identification and authentication (RE 1) | Adds multifactor authentication for untrusted networks (RE 2) | Adds multifactor authentication for all networks (RE 3) |
| SR 5.2 Zone boundary protection | Base requirement | Adds deny by default, allow by exception (RE 1) | Adds island mode and fail-close capability (REs 2 and 3) | Same as SL 3 |

#### Part 3-1: Security Technologies

Part 3-1 is a technical report that surveys technologies (authentication, firewalls, VPNs, intrusion detection, encryption, and so on) with their applicability to IACS. It serves as background rather than a set of requirements.

### Part 4: Component

#### Part 4-1: Secure Product Development Lifecycle

Part 4-1 defines the process a **product supplier** must follow to develop products securely. Conformance is assessed on maturity levels. The requirements are organized into eight practices.

| Practice | Code | Focus | Example requirements |
| --- | --- | --- | --- |
| Security management | SM | Governance of the development process | Defined process, security expertise, development environment security, control of private keys, third-party component requirements |
| Specification of security requirements | SR | What the product must do | Product security context, threat model, security requirements and review |
| Secure by design | SD | Architecture | Secure design principles, defense-in-depth design, security design review |
| Secure implementation | SI | Coding | Implementation review, secure coding standards |
| Security verification and validation testing | SVV | Testing | Requirements testing, threat mitigation testing, vulnerability testing, penetration testing, tester independence |
| Management of security-related issues | DM | Vulnerability handling | Receiving, reviewing, assessing, addressing, and disclosing issues |
| Security update management | SUM | Patches | Update qualification, documentation, delivery, timely delivery of patches |
| Security guidelines | SG | Documentation for users | Hardening guidelines, defense-in-depth guidance, secure operation and disposal guidance |

#### Part 4-2: Technical Security Requirements for Components

Part 4-2 applies the same FR structure as Part 3-3 but at **component** level. It defines **Component Requirements (CRs)** and specializes them by component type.

| Component type | Code | Examples |
| --- | --- | --- |
| Software application | SAR | SCADA software, engineering tools, historian software |
| Embedded device | EDR | PLCs, protection relays, intelligent field devices |
| Host device | HDR | Workstations, servers running control software |
| Network device | NDR | Industrial switches, routers, firewalls |

Embedded devices such as PLCs have additional requirements, for example support for updates (EDR 3.10), physical tamper resistance and detection (EDR 3.11), provisioning of roots of trust (EDR 3.12 and 3.13), and integrity of the boot process (EDR 3.14).

**Example**

Mapping typical PLC security features to component requirements:

| PLC capability | Related requirement(s) |
| --- | --- |
| Authenticated programming and role-based rights | CR 1.1, CR 1.3, CR 2.1 |
| Password strength enforcement | CR 1.7 |
| Detection of unauthorized logic or firmware changes (checksums, signatures) | CR 3.4 |
| Secure boot and signed firmware update | EDR 3.10, EDR 3.14 |
| Audit logging with timestamps | CR 2.8, CR 2.9, CR 2.11 |
| Secure communications and cryptography | CR 3.1, CR 4.3 |
| Ability to disable unused services and ports | CR 7.7 |
| Resilience to network floods and malformed traffic | CR 7.1 |
| Backup and restore of program and configuration | CR 7.3, CR 7.4 |
| Physical protection such as a mode switch or tamper detection | EDR 3.11 |

Whether a specific PLC meets any requirement depends on its model and firmware, so refer to the supplier's capability documentation or a certification report.

### Applying the Framework: A PLC-Based Worked Example

#### Scenario

An asset owner operates a packaging line controlled by PLCs, with HMIs, a SCADA server, an engineering workstation, and a separate safety controller. The goal is to bring the line into alignment with IEC 62443.

#### Step 1: Define the SUC and Inventory Assets

List all assets, firmware and software versions, communication paths, and external connections. Inventory completeness is a prerequisite for risk assessment and for later patch management.

#### Step 2: Partition into Zones and Conduits

Use the criteria described earlier (consequence, safety function, access, technology). Document the result in a machine-readable form so it can be reviewed and version-controlled.

```yaml
system_under_consideration: "Packaging Line 2"
zones:
  - id: Z-OPS
    name: Operations
    sl_t: [2, 2, 2, 2, 3, 2, 2]
    assets: [SCADA-01, EWS-01, HIST-01]
  - id: Z-LINE2
    name: Line2-Control
    sl_t: [2, 2, 3, 1, 3, 2, 2]
    assets: [PLC-LINE2-01, PLC-LINE2-02, HMI-LINE2-01]
  - id: Z-SAFETY
    name: Safety
    sl_t: [3, 3, 3, 2, 3, 3, 3]
    assets: [SAFETY-PLC-01]
conduits:
  - id: C3
    from: Z-OPS
    to: Z-LINE2
    sl_t: [2, 2, 3, 1, 3, 2, 2]
    allowed_flows:
      - {src: EWS-01,  dst: PLC-LINE2-01, proto: tcp, port: 102,   purpose: engineering}
      - {src: HMI-LINE2-01, dst: PLC-LINE2-01, proto: tcp, port: 102, purpose: operation}
      - {src: HIST-01, dst: PLC-LINE2-01, proto: tcp, port: 4840,  purpose: data_collection}
    default_action: deny
```

The schema above is an example format, not defined by the standard. The device names and ports are placeholders.

#### Step 3: Assign SL-T

Derive SL-T from the detailed risk assessment. In this example, the safety zone receives the highest target because its failure has the highest consequence.

#### Step 4: Select Countermeasures

| Need | Countermeasure |
| --- | --- |
| Restrict flows (FR 5) | Firewall at each conduit, deny by default, allow-list per flow, industrial deep packet inspection at control-level conduits |
| Authenticate and control access (FR 1, FR 2) | Role-based accounts, multifactor authentication on remote access, controller access protection |
| Protect integrity (FR 3) | Signed firmware, logic checksums, application allow-listing on workstations |
| Detect and respond (FR 6) | Passive network monitoring, log collection, defined incident response |
| Maintain availability (FR 7) | Verified offline backups, redundancy, tested recovery |

#### Step 5: Compare Capability with Target

Procure components with documented SL-C and compare vectors with SL-T. The script below compares vectors per zone and reports shortfalls. It uses the weakest-component value as a simplified zone capability [Inference: this is a screening shortcut, not the method defined by the standard, because system capability depends on architecture and compensating countermeasures].

```python
#!/usr/bin/env python3
"""Compare target (SL-T) and capability (SL-C) vectors per zone and report gaps."""

FRS = ["FR1 IAC", "FR2 UC", "FR3 SI", "FR4 DC", "FR5 RDF", "FR6 TRE", "FR7 RA"]

zones = {
    "Operations":    {"sl_t": (2, 2, 2, 2, 3, 2, 2), "sl_c": (2, 2, 2, 2, 3, 2, 1)},
    "Line2-Control": {"sl_t": (2, 2, 3, 1, 3, 2, 2), "sl_c": (2, 2, 2, 1, 3, 2, 2)},
    "Safety":        {"sl_t": (3, 3, 3, 2, 3, 3, 3), "sl_c": (3, 3, 3, 2, 3, 2, 3)},
}


def gaps(sl_t, sl_c):
    return [max(0, t - c) for t, c in zip(sl_t, sl_c)]


for name, v in zones.items():
    g = gaps(v["sl_t"], v["sl_c"])
    status = "OK" if not any(g) else "GAP"
    print(f"{name:<14} SL-T={v['sl_t']} SL-C={v['sl_c']} -> {status}")
    for fr, d in zip(FRS, g):
        if d:
            print(f"    {fr}: short by {d} level(s)")
```

**Output**

```text
Operations     SL-T=(2, 2, 2, 2, 3, 2, 2) SL-C=(2, 2, 2, 2, 3, 2, 1) -> GAP
    FR7 RA: short by 1 level(s)
Line2-Control  SL-T=(2, 2, 3, 1, 3, 2, 2) SL-C=(2, 2, 2, 1, 3, 2, 2) -> GAP
    FR3 SI: short by 1 level(s)
Safety         SL-T=(3, 3, 3, 2, 3, 3, 3) SL-C=(3, 3, 3, 2, 3, 2, 3) -> GAP
    FR6 TRE: short by 1 level(s)
```

Each gap is resolved by replacing a component, enabling a missing feature, adding a compensating countermeasure (for example, an inline monitoring device for a controller with limited logging), or documenting an approved risk acceptance.

#### Step 6: Verify and Operate

Verify controls at commissioning (for example, firewall rule tests, access tests, backup restore tests) to establish SL-A. During operation, track changes, patches, and monitoring findings, and reassess whenever the system, threats, or consequences change.

### Cybersecurity Lifecycle

IEC 62443 organizes security activity across three phases.

| Phase | Activities | Principal roles |
| --- | --- | --- |
| Assess | Define the SUC, assess risk, define zones and conduits, set SL-T, document the CRS | Asset owner, integrator |
| Develop and implement | Design, select components, specify requirements in procurement, integrate, harden, test, commission, verify SL-A | Integrator, supplier, asset owner |
| Maintain | Operate, monitor, patch, manage change, respond to incidents, reassess periodically | Asset owner, maintenance service provider, supplier |

### Procurement and Supplier Evidence

Asset owners can use IEC 62443 to write measurable procurement requirements.

| Request to supplier | Standard reference |
| --- | --- |
| Evidence of a secure development lifecycle, with the maturity level achieved | 4-1 |
| Component capability report showing SL-C per FR and the tested firmware or software version | 4-2 |
| Hardening and secure configuration guidelines | 4-1 (SG practice) |
| Vulnerability disclosure policy and security update commitments | 4-1 (DM and SUM practices) |
| Software bill of materials for components [Inference: increasingly requested alongside the standard, though not a 62443 requirement by itself] | Complementary practice |
| Service provider security capability and maturity assessment | 2-4 |
| System-level requirement compliance with stated SL-T | 3-3 |

### Certification and Conformity Assessment

IEC 62443 itself is a set of requirements. Conformity can be demonstrated through independent assessment.

| Scheme | Scope |
| --- | --- |
| ISASecure (ISA Security Compliance Institute) | Certifications for component security assurance (CSA), system security assurance (SSA), and security development lifecycle assurance (SDLA), including supplier and product assessment |
| IECEE (IEC System of Conformity Assessment Schemes) | Certification of products, systems, and processes against selected IEC 62443 parts through accredited bodies |
| Accredited third-party certification bodies | Conformity assessment to specific parts (for example, 4-1 process, 4-2 components, 2-4 service providers) |

**Key Points**

- A certificate is scoped to specific products, versions, and requirement sets. A certificate for one firmware version does not automatically cover later versions.
- Certification of a product component does not certify the plant. Integration and operation must meet SL-T independently.
- Read the certificate scope and the assessed SL-C vector rather than relying on a single level number.

### Relationship to Other Standards and Regulations

| Framework | Relationship |
| --- | --- |
| NIST Cybersecurity Framework 2.0 | Outcome-based functions (Govern, Identify, Protect, Detect, Respond, Recover) that can be mapped to 62443 requirements; commonly used together |
| NIST SP 800-82 (Rev. 3) | OT security guidance that references IEC 62443 and offers practical control selection |
| ISO/IEC 27001 and 27019 | Information security management systems; IEC 62443-2-1 is designed to be compatible, so the programs can be integrated |
| IEC 61511 / IEC 61508 | Functional safety; 61511 requires a security risk assessment for safety instrumented systems, which 62443-3-2 can support |
| NERC CIP (North America, bulk electric system) | Mandatory, prescriptive regulation with different scope; some organizations use 62443 for design alongside CIP compliance |
| NIS2 Directive (EU) | Risk management obligations for covered entities; 62443 is widely used as a technical basis [Inference: not named as mandatory by the directive itself] |
| EU Cyber Resilience Act | Obligations on manufacturers of products with digital elements; 62443-4-1 and 4-2 align partially with its requirements [Unverified: status of harmonised standards and exact alignment] |
| MITRE ATT&CK for ICS | Adversary technique knowledge base; useful as an input for threat identification in the risk assessment |

### Metrics and Measurement

| Metric | Description |
| --- | --- |
| Zone definition coverage | Share of IACS assets assigned to a documented zone |
| SL-T defined | Share of zones and conduits with an approved SL-T vector |
| SL-A verified | Share of zones with verified SL-A against SL-T |
| Open gaps | Count of FRs where $G_i > 0$, with age and owner |
| Supplier conformance | Share of in-scope products with supplier evidence (4-1 and 4-2) |
| Patch latency | Time from supplier advisory to deployed patch or approved mitigation |
| Exception age | Number of risk acceptances past their review date |

Total shortfall for a zone can be tracked as:

$$G_{zone} = \sum_{i=1}^{7} G_i$$

### Common Misconceptions

| Misconception | Reality |
| --- | --- |
| "We need SL 4 everywhere" | SL-T is set per zone and conduit by risk; higher levels increase cost and complexity |
| "A certified PLC makes our plant compliant" | Component capability is only one input; integration and operation must also meet requirements |
| "IEC 62443 is a checklist" | It is a risk-based framework requiring assessment, judgment, and documentation |
| "62443 replaces safety standards" | It complements functional safety; safety systems still require their own lifecycle |
| "Segmentation alone is enough" | Segmentation addresses FR 5 only; the other FRs need their own controls |
| "SL describes maturity" | SL describes protection strength; maturity levels measure process quality |

### Common Pitfalls and Best Practices

**Pitfalls**

- Defining zones from the network diagram alone, ignoring consequence and safety function
- Setting every zone to the same SL-T instead of performing a risk assessment
- Treating the CRS as a one-time document rather than a living record
- Accepting supplier claims without verifying the assessed version and scope
- Overlooking conduits created by remote access, wireless, removable media, and maintenance laptops
- Ignoring service providers, even though they often have privileged access
- Applying IT controls (such as automatic patching or active scanning) without OT validation

**Best Practices**

- Start with an accurate asset inventory and communication map
- Keep safety systems in dedicated zones with the strictest conduit rules
- Express targets as per-FR vectors and track gaps explicitly
- Write 4-1 and 4-2 evidence requirements into procurement
- Require service providers to meet defined 2-4 capability and maturity expectations
- Use compensating countermeasures with documented rationale and review dates when a requirement cannot be met directly
- Tie changes to management of change so zone and SL records stay current
- Reassess after significant system changes, incidents, or new threat intelligence
- Verify the current edition of each part before referencing it in contracts, as editions and details may change

**Conclusion**

IEC 62443 provides a complete, role-based framework for industrial cybersecurity. Its parts connect through a consistent logic: the asset owner assesses risk and defines zones, conduits, and target security levels; suppliers build components with a secure development process and documented capabilities; integrators assemble systems that meet the targets; and everyone maintains the system through patching, monitoring, and change control. Applied well, the framework turns security from general advice into measurable, auditable requirements that can be specified, procured, verified, and maintained. Always confirm edition-specific details against the published standards and apply them with the plant's own risk assessment.

**Related Topics**

- Zones, Conduits, and Network Segmentation Design
- Security Risk Assessment for IACS (IEC 62443-3-2 Method)
- Security Levels and Requirement Enhancements (IEC 62443-3-3)
- Secure Product Development Lifecycle for Controllers (IEC 62443-4-1)
- Component Security Requirements for PLCs (IEC 62443-4-2)
- Patch and Vulnerability Management
- Asset Inventory and Network Discovery
- Service Provider and Integrator Security Requirements (IEC 62443-2-4)
- Certification Schemes: ISASecure and IECEE
- Functional Safety and Cybersecurity Integration (IEC 61511)
- Mapping IEC 62443 to NIST CSF, NIS2, and the EU Cyber Resilience Act
- Industrial Incident Response and Recovery Planning