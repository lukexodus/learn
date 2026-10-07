## IEC 62443 Standards Series Overview


### Overview

**IEC 62443** (also written ISA/IEC 62443) is the international series of standards for the cybersecurity of **industrial automation and control systems (IACS)**. These are the controllers, networks, supervisory systems, and supporting software that run industrial processes. The series is formally titled *Security for industrial automation and control systems*. Earlier parts carried the title *Industrial communication networks – Network and system security*.

It differs from general IT security frameworks in three ways:

- It defines **roles** (asset owner, product supplier, service provider) and assigns requirements to each, because security in an industrial plant is shared across organizations.
- It organizes protection around **zones and conduits** and **security levels**, so protection is proportional to the risk of each part of the system.
- It covers the whole **lifecycle**, from product development through system integration to operation and maintenance.

**Key Points**

- The series is divided into four groups: **General** (1-x), **Policies and procedures** (2-x), **System** (3-x), and **Component** (4-x). A fifth group of **evaluation methodology** documents (6-x) is emerging.
- Four documents carry most of the practical weight: **2-1** (asset owner security program), **3-2** (risk assessment and zone/conduit design), **3-3** (system requirements and security levels), and **4-1 with 4-2** (secure product development and component requirements).
- The **seven foundational requirements (FRs)** and the **security levels (SL 0 to 4)** form the common technical vocabulary for system and component requirements.
- Security levels come in three forms: **target** (SL-T, what the risk assessment demands), **capability** (SL-C, what a component or system can provide), and **achieved** (SL-A, what the deployed system delivers).
- The series is **certifiable**. Products, development processes, and service providers can be assessed by accredited bodies, which gives procurement a verifiable basis.
- The series is still evolving. Some parts are mature, some are being revised, and some are drafts or planned. Always check the current edition and publication status of each part before citing it. [Unverified: part status and edition numbers change over time]

### History and Governance

IEC 62443 grew from work by the **ISA99** committee of the International Society of Automation, whose documents were originally numbered ANSI/ISA-99. These were renumbered to the ANSI/ISA-62443 series in 2010. The content was contributed to the IEC working groups of Technical Committee 65 (Industrial-process measurement, control and automation). The two organizations now collaborate, and the technical content of the ISA and IEC editions of a given part is identical where both have accepted it.

In 2021 IEC designated the series a horizontal standard, meaning it applies across industries rather than to one sector. This matters because sector-specific standards and regulations increasingly reference it instead of defining their own industrial security requirements. [smartsuite](https://www.smartsuite.com/frameworks/iec-62443-series-security-for-industrial-automation-and-control-systems)

### Structure of the Series

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="sersvg">
<title id="sersvg">IEC 62443 Series Structure (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222">IEC 62443 Series Structure (svg_diagram)</text>
<rect x="20" y="45" width="205" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="122" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">1-x General</text>
<text x="122" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333">Audience: everyone</text>
<rect x="20" y="95" width="205" height="225" fill="#eff6ff" stroke="#1d4ed8" />
<text x="32" y="122" font-family="Arial, sans-serif" font-size="11" fill="#111">1-1 Concepts and models</text>
<text x="32" y="146" font-family="Arial, sans-serif" font-size="11" fill="#111">1-2 Master glossary *</text>
<text x="32" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111">1-3 Conformance metrics *</text>
<text x="32" y="194" font-family="Arial, sans-serif" font-size="11" fill="#111">1-4 Lifecycle and use cases *</text>
<text x="32" y="218" font-family="Arial, sans-serif" font-size="11" fill="#111">1-5 Security profiles scheme</text>
<text x="32" y="242" font-family="Arial, sans-serif" font-size="11" fill="#111">1-6 Applying to IIoT (PAS)</text>
<rect x="240" y="45" width="205" height="50" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="342" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">2-x Policies and Procedures</text>
<text x="342" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333">Asset owners, service providers</text>
<rect x="240" y="95" width="205" height="225" fill="#f0fdf4" stroke="#15803d" />
<text x="252" y="122" font-family="Arial, sans-serif" font-size="11" fill="#111">2-1 Asset owner security program</text>
<text x="252" y="146" font-family="Arial, sans-serif" font-size="11" fill="#111">2-2 Protection ratings *</text>
<text x="252" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111">2-3 Patch management</text>
<text x="252" y="194" font-family="Arial, sans-serif" font-size="11" fill="#111">2-4 Service provider program</text>
<text x="252" y="218" font-family="Arial, sans-serif" font-size="11" fill="#111">2-5 Owner implementation guide *</text>
<rect x="460" y="45" width="205" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="562" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">3-x System</text>
<text x="562" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333">Integrators, asset owners</text>
<rect x="460" y="95" width="205" height="225" fill="#fffbeb" stroke="#b45309" />
<text x="472" y="122" font-family="Arial, sans-serif" font-size="11" fill="#111">3-1 Security technologies</text>
<text x="472" y="146" font-family="Arial, sans-serif" font-size="11" fill="#111">3-2 Risk assessment, zones</text>
<text x="472" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111">3-3 System requirements, SLs</text>
<rect x="680" y="45" width="205" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="782" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">4-x Component</text>
<text x="782" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333">Product suppliers</text>
<rect x="680" y="95" width="205" height="225" fill="#faf5ff" stroke="#6d28d9" />
<text x="692" y="122" font-family="Arial, sans-serif" font-size="11" fill="#111">4-1 Secure development lifecycle</text>
<text x="692" y="146" font-family="Arial, sans-serif" font-size="11" fill="#111">4-2 Component requirements</text>
<rect x="20" y="335" width="865" height="45" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="452" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">6-x Evaluation Methodologies (for example 6-1 for 2-4, 6-2 for 4-2)</text>
<text x="452" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333">Support consistent, reproducible conformity assessment and certification</text>

<text x="20" y="402" font-family="Arial, sans-serif" font-size="10" fill="#555">* Draft, in development, or planned at the time of writing. Verify current status before citing.</text>

<text x="20" y="418" font-family="Arial, sans-serif" font-size="10" fill="#555">Part groupings shown follow the numbering scheme. Editions and publication states change over time.</text>

</svg>

#### Parts and Their Purpose

| Part | Title (short) | Purpose | Primary audience |
| --- | --- | --- | --- |
| 1-1 | Concepts and models | Common terms, concepts, models (defense in depth, zones, conduits, foundational requirements, security levels) | All |
| 1-2 | Master glossary of terms and abbreviations | Single controlled vocabulary for the series. [Unverified: status] | All |
| 1-3 | System security conformance metrics | Metrics for assessing conformance. [Unverified: status, may be draft or withdrawn from active work] | Asset owners, assessors |
| 1-4 | IACS security lifecycle and use cases | Lifecycle model and example use cases. [Unverified: status] | All |
| 1-5 | Scheme for IEC 62443 security profiles | Rules for writing and publishing standardized security profiles | Standards developers, assessors |
| 1-6 | Application to the Industrial Internet of Things | Guidance on applying the series to IIoT | Asset owners, service providers |
| 2-1 | Security program requirements for IACS asset owners | Requirements for the asset owner's security management program | Asset owners |
| 2-2 | IACS security protection ratings | Rating the protection of an operating IACS. [Unverified: status] | Asset owners |
| 2-3 | Patch management in the IACS environment | Patch information exchange, evaluation, testing, deployment | Asset owners, suppliers, service providers |
| 2-4 | Security program requirements for IACS service providers | Security capabilities of integrators and maintenance providers | Service providers |
| 2-5 | Implementation guidance for IACS asset owners | Guidance for applying 2-1. [Unverified: status] | Asset owners |
| 3-1 | Security technologies for IACS | Survey of technologies (authentication, firewalls, encryption). An older technical report | Integrators, architects |
| 3-2 | Security risk assessment for system design | Risk assessment, zone and conduit partitioning, target security levels | Integrators, asset owners |
| 3-3 | System security requirements and security levels | Technical system requirements per foundational requirement and SL | Integrators, suppliers, asset owners |
| 4-1 | Secure product development lifecycle requirements | Process requirements for suppliers' development lifecycles | Product suppliers |
| 4-2 | Technical security requirements for IACS components | Technical requirements for components per SL | Product suppliers |
| 6-1, 6-2 | Evaluation methodologies | Evaluation methods for 2-4 and 4-2 respectively | Assessors, certification bodies |

IEC 62443-1-1 was published as a Technical Specification, Edition 1.0, in July 2009, and a revision has been in preparation for some time. Other widely used parts date from different years, so a single plant often applies documents from several publication generations. Commonly cited dates are 3-3 (2013), 4-1 (2018), 4-2 (2019), 3-2 (2020), and 2-3 (2015). The 2-4 document is commonly used as the 2015 edition with its first amendment (2017). [Unverified: confirm current editions and any consolidated versions with the IEC webstore or national standards bodies] [Wikipedia](https://en.wikipedia.org/wiki/IEC_62443)

#### Recent Developments

- IEC TS 62443-1-5:2023 specifies a scheme for defining IEC 62443 security profiles, which are planned to be published as part of an upcoming dedicated security profiles sub-series. Profiles let assessors compare assessed requirements in a consistent way. [iec](https://webstore.iec.ch/en/publication/67461)
- IEC 62443-2-1 was revised as edition 2 in 2024. The revision updates the asset owner security program requirements. [Unverified: the detailed structure of the revised requirement set differs from the first edition, so check the current text before building a program against it] [smartsuite](https://www.smartsuite.com/frameworks/iec-62443-series-security-for-industrial-automation-and-control-systems)
- IEC 62443-6-1, a security evaluation methodology for IEC 62443-2-4, was released in March 2024. [jamasoftware](https://www.jamasoftware.com/?p=82951)
- IEC PAS 62443-1-6:2025 gives guidance to asset owners and their service providers on applying the series to the Industrial Internet of Things, and it was published in December 2025. The same source notes that the drafting committee is revising parts of the series to recognize emerging technologies, and that IEC PASs are automatically withdrawn after four years unless replaced. [scc-ccn](https://scc-ccn.ca/standardsdb/standards/2058135)
- Work continues on an evaluation methodology for 4-2 (IEC 62443-6-2) and on new editions of other parts. Treat any list of "current" editions as a snapshot.

### Roles and Responsibilities

IEC 62443 allocates security responsibilities among the parties that build and run an IACS.

| Role | Responsibility | Primary parts |
| --- | --- | --- |
| **Asset owner** (operator) | Owns and operates the IACS. Defines the security program, performs risk assessment, sets target security levels, operates and maintains | 2-1, 2-3, 3-2 |
| **Integration service provider** | Designs and builds the solution from components, performs risk assessment support, commissions the system | 2-4, 3-2, 3-3 |
| **Maintenance service provider** | Supports and maintains the running system, including patching and remote support | 2-4, 2-3 |
| **Product supplier** (manufacturer) | Develops control system products and components, supplies security documentation and patches | 4-1, 4-2, 2-3 |

The model reflects reality. The supplier cannot know how the product will be deployed, the integrator cannot guarantee how the plant will be operated, and the owner cannot fix a product's design flaws. Each party delivers evidence for its own part, and the system security level depends on all of them.

```mermaid
flowchart LR
    S[Product Supplier] -->|4-1 secure lifecycle, 4-2 component capability, security guidance, patches| I[Integration Service Provider]
    I -->|2-4 service capability, 3-2 design, 3-3 system requirements met| O[Asset Owner]
    M[Maintenance Service Provider] -->|2-4 service capability, 2-3 patch handling| O
    O -->|2-1 security program, 3-2 target SL, operational requirements| I
    O -->|Requirements, access rules| M
    S -->|2-3 patch information| O
    O -.->|Operates IACS under| P[Industrial Process]
```

### Foundational Concepts

#### Defense in Depth

Defense in depth means layering independent protections so that no single control failure exposes the process. The series expresses it through segmentation (zones and conduits), device hardening, access control, monitoring, and response and recovery capability, combined with organizational and physical controls.

#### Zones and Conduits

**Zone.** A grouping of logical or physical assets that share common security requirements. Examples are a basic process control zone, a safety instrumented system zone, an industrial demilitarized zone, and a remote access zone.

**Conduit.** A logical grouping of communication channels connecting two or more zones, sharing common security requirements. A conduit can be a single firewalled link or a combination of devices and channels.

Zones and conduits convert a flat network into compartments. Each zone and conduit carries its own target security level, so strong protection is applied where consequence is high without imposing the same cost everywhere.

#### System Under Consideration (SUC)

The **SUC** is the defined scope of the system being assessed. It includes the IACS assets, the network and communication paths, and the interfaces to other systems. A clear SUC boundary is the foundation for every later step.

#### Foundational Requirements (FRs)

The series groups technical requirements under seven foundational requirements.

| FR | Name | Intent | Example system requirement (3-3) |
| --- | --- | --- | --- |
| FR 1 | Identification and authentication control (IAC) | Identify and authenticate users, software, and devices | SR 1.1 Human user identification and authentication |
| FR 2 | Use control (UC) | Enforce assigned privileges and restrict actions | SR 2.1 Authorization enforcement |
| FR 3 | System integrity (SI) | Protect against unauthorized manipulation | SR 3.1 Communication integrity |
| FR 4 | Data confidentiality (DC) | Protect information at rest and in transit | SR 4.1 Information confidentiality |
| FR 5 | Restricted data flow (RDF) | Segment and control communication paths | SR 5.1 Network segmentation |
| FR 6 | Timely response to events (TRE) | Detect, report, and respond to events | SR 6.1 Audit log accessibility |
| FR 7 | Resource availability (RA) | Maintain service under attack or degraded conditions | SR 7.1 Denial of service protection |

System-level documents express these as **system requirements (SRs)**, and component-level documents express them as **component requirements (CRs)**. Both can include **requirement enhancements (REs)**, which add strength at higher security levels. The system requirement set contains on the order of fifty SRs, and the count and numbering vary by edition. [Unverified: exact counts per edition]

#### Security Levels (SLs)

A security level expresses the strength of protection against a defined class of attacker.

| SL | Protection against | Attacker assumptions |
| --- | --- | --- |
| SL 0 | No specific requirements or protection | Not applicable |
| SL 1 | Casual or coincidental violation | Unintentional or accidental |
| SL 2 | Intentional violation using simple means | Low resources, generic skills, low motivation |
| SL 3 | Intentional violation using sophisticated means | Moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation using sophisticated means | Extended resources, IACS-specific skills, high motivation |

The three variants have distinct roles:

| Variant | Symbol | Meaning | Who determines it |
| --- | --- | --- | --- |
| Target | SL-T | The level the risk assessment says a zone or conduit needs | Asset owner with integrator, from risk assessment |
| Capability | SL-C | The level a component or system can provide when properly configured | Product supplier, verified by testing or certification |
| Achieved | SL-A | The level the deployed system actually delivers | Verified for the installed, configured, operating system |

A security level is a vector rather than a single number, with one value per foundational requirement:

$$SL = (SL_{FR1}, SL_{FR2}, SL_{FR3}, SL_{FR4}, SL_{FR5}, SL_{FR6}, SL_{FR7})$$

A zone might legitimately need SL 3 for restricted data flow but only SL 1 for data confidentiality. The condition for adequate protection is:

$$SL\text{-}A_i \ge SL\text{-}T_i \quad \text{for every } i \in \{1, \dots, 7\}$$

where $i$ indexes the foundational requirement. Where capability falls short, **compensating countermeasures** (for example additional segmentation or monitoring) can raise the achieved level. They must be documented and justified.

**Refresher: Purdue Reference Model.** A layered functional model that groups industrial assets from field devices at Level 0 up through basic control, supervisory control, site operations, an industrial demilitarized zone (often called Level 3.5), and enterprise IT. It is commonly used to propose zone boundaries, though IEC 62443 does not require it.

#### Maturity Levels

For process-oriented requirements (notably in 4-1 and 2-4), the series uses four maturity levels derived from the Capability Maturity Model Integration (CMMI):

| Level | Name | Characteristic |
| --- | --- | --- |
| ML 1 | Initial | Ad hoc, often undocumented |
| ML 2 | Managed | Documented and managed at the project or role level |
| ML 3 | Defined | Documented, practiced, and evidenced across the organization |
| ML 4 | Improving | Measured, with metrics used to drive improvement |

Certification schemes commonly expect a specific minimum maturity level for process requirements. [Unverified: required level depends on the scheme and the part being assessed]

### Part-by-Part Detail

#### IEC 62443-1-1: Concepts and Models

Provides the conceptual foundation: definitions, models of the system and its zones, the seven foundational requirements, security levels, and the lifecycle view. Its content is increasingly spread across the more recent documents, and the revision of this part is intended to consolidate concepts. Use it as the entry point for vocabulary.

#### IEC 62443-2-1: Security Program Requirements for Asset Owners

Defines what the asset owner's security management program must include so that the technical controls are sustained over time. The first edition framed this as a cybersecurity management system (CSMS) with three broad areas: risk analysis, addressing risk with the CSMS, and monitoring and improving the CSMS. The second edition was published in 2024 and updates the structure and requirements. Typical topics include:

- Governance, roles, and responsibilities for OT security.
- Asset inventory and criticality.
- Risk assessment and risk treatment.
- Personnel security and awareness.
- Physical and environmental security.
- Network segmentation and remote access policy.
- Access control and account management.
- Incident response and business continuity.
- Change management and patch management processes.
- Supplier and service provider management.
- Audit, monitoring, and continuous improvement.

It has conceptual overlap with ISO/IEC 27001, but it is written for the operational constraints of OT (availability and safety priority, long asset life, limited patch windows).

#### IEC 62443-2-3: Patch Management

Describes a process for exchanging and acting on patch information among product suppliers, asset owners, and service providers. Key elements are patch availability information from the supplier, evaluation of applicability and risk by the owner, testing, deployment planning inside outage windows, and documentation of the patch status of each asset (including accepted deferrals with compensating controls). It is a technical report rather than a normative requirements document.

#### IEC 62443-2-4: Service Provider Requirements

Specifies the security capabilities an integration or maintenance service provider must have. Typical requirement areas include solution staffing and competence, secure architecture practices, security of the provider's own environment, malware protection, patch handling, remote access control, event management, and backup and restore. A provider is assessed against its **security capability** and **maturity**, and a customer then uses the provider's profile, including any deviations, to set expectations in contracts. The evaluation methodology for this part is IEC 62443-6-1.

#### IEC 62443-3-2: Security Risk Assessment for System Design

Provides the workflow for turning risk into architecture. It defines seven **zone and conduit requirements (ZCRs)**:

| ZCR | Activity |
| --- | --- |
| ZCR 1 | Identify the system under consideration (SUC) |
| ZCR 2 | Perform an initial cyber risk assessment |
| ZCR 3 | Partition the SUC into zones and conduits |
| ZCR 4 | Compare initial risk with tolerable risk |
| ZCR 5 | Perform a detailed cyber risk assessment for zones and conduits above tolerable risk |
| ZCR 6 | Document cybersecurity requirements, assumptions, and constraints |
| ZCR 7 | Obtain asset owner approval |

The main outputs are a **zone and conduit diagram**, a **target security level** per zone and conduit, and a **Cybersecurity Requirement Specification (CRS)** that records requirements, assumptions, and constraints.

```mermaid
flowchart TD
    A[ZCR 1: Identify SUC] --> B[ZCR 2: Initial cyber risk assessment]
    B --> C[ZCR 3: Partition into zones and conduits]
    C --> D{ZCR 4: Initial risk above tolerable risk?}
    D -- No --> F[ZCR 6: Document requirements, assumptions, constraints]
    D -- Yes --> E[ZCR 5: Detailed risk assessment, set SL-T, select countermeasures]
    E --> F
    F --> G[ZCR 7: Asset owner approval]
    G --> H[Cybersecurity Requirement Specification and zone and conduit diagram]
    H --> I[Design, procure, implement, verify SL-A]
    I --> J[Operate, monitor, reassess on change]
    J --> A
```

The comparison at ZCR 4 can be expressed through a **required risk reduction factor**:

$$RRF = \frac{R_{initial}}{R_{tolerable}}$$

where $R_{initial}$ is the unmitigated risk of a zone or conduit and $R_{tolerable}$ is the maximum risk the asset owner accepts. If $RRF \le 1$ the zone is already within tolerance. If $RRF > 1$, countermeasures must reduce risk by at least that factor.

**Example**

A packaging line zone has an initial risk score of 20 and the owner's tolerable risk is 6 on the same scale:

$$RRF = \frac{20}{6} \approx 3.3$$

The detailed assessment must therefore select countermeasures that reduce risk by roughly a factor of 3.3, and their combined effect is documented with the resulting SL-T. Scoring scales and tolerability thresholds are the owner's own risk criteria, and the figures here are illustrative. [Inference: assigning numerical effectiveness to layered countermeasures is a judgment, because controls often share assumptions and failure modes]

#### IEC 62443-3-3: System Security Requirements and Security Levels

Specifies the technical requirements a **system** must meet, organized by foundational requirement, with SRs and REs allocated to security levels. It is the main reference when an integrator or owner specifies what an IACS must do to reach a given SL-T. The achieved level depends on component capability, system architecture, configuration, and compensating countermeasures. It covers capabilities such as authentication and authorization, communication integrity, encryption, network segmentation, audit logging and monitoring, and resilience to resource exhaustion.

#### IEC 62443-4-1: Secure Product Development Lifecycle

Defines process requirements for suppliers. It organizes the lifecycle into eight practices:

| Practice | Focus |
| --- | --- |
| SM: Security management | Roles, training, development environment security, supply chain control |
| SR: Specification of security requirements | Threat model, product security requirements, context |
| SD: Secure by design | Defense in depth in the design, secure design principles, design review |
| SI: Secure implementation | Secure coding standards, code review, static analysis, dependency control |
| SVV: Security verification and validation testing | Requirements testing, threat mitigation testing, vulnerability and penetration testing |
| DM: Management of security-related issues | Vulnerability intake, assessment, remediation, disclosure |
| SUM: Security update management | Qualification and delivery of security updates, update documentation |
| SG: Security guidelines | Hardening and deployment guidance, defense-in-depth guidance, end-of-life information |

The assessment of a supplier is against a specified maturity level. A product developed under a certified 4-1 process is a prerequisite for component certification against 4-2 in some schemes. [Unverified: exact scheme prerequisites vary]

#### IEC 62443-4-2: Technical Security Requirements for Components

Specifies requirements at the component level, organized by the same foundational requirements, with component-specific enhancements. It defines requirement sets for four component types:

| Type | Abbreviation | Example |
| --- | --- | --- |
| Software application | SAR | Engineering software, HMI application, historian software |
| Embedded device | EDR | PLC, RTU, intelligent electronic device, safety controller |
| Host device | HDR | Workstation, server, operator station |
| Network device | NDR | Switch, router, firewall, gateway |

Each component receives a capability security level, expressed as a vector over the foundational requirements. The component evaluation methodology is being developed as IEC 62443-6-2.

#### IEC 62443-1-5 and Security Profiles

A **security profile** is a defined selection of IEC 62443 requirements for a particular application domain, with the aim of making assessments comparable. The scheme in 1-5 sets rules for how a profile is written, so that different profiles are structured consistently. Profiles are intended to help procurement and conformity assessment by specifying which requirements, at which levels, apply to a given class of product or system.

#### IEC PAS 62443-1-6: IIoT Guidance

A Publicly Available Specification that points to the parts of the series that apply when IIoT and cloud-connected devices are introduced. It helps owners decide where to begin and which requirements are relevant. A PAS is an intermediate publication type, and its content may be replaced by a Technical Specification or International Standard.

### Mapping Responsibilities to Lifecycle Phases

| Phase | Asset owner | Integrator | Supplier |
| --- | --- | --- | --- |
| Concept and requirements | Define program, tolerable risk, SUC (2-1, 3-2) | Support SUC and initial risk assessment (3-2) | Provide security capability data |
| Design | Approve CRS and target SLs | Partition zones and conduits, select components, design countermeasures (3-2, 3-3) | Supply components with documented SL-C (4-2) |
| Build and integrate | Review and accept | Implement, harden, configure, document (2-4) | Deliver patches and guidance (4-1, 2-3) |
| Verify and accept | Accept evidence of SL-A | Test and demonstrate SL-A against SL-T | Support verification |
| Operate and maintain | Run the program, monitor, patch (2-1, 2-3) | Maintenance services (2-4) | Vulnerability handling, updates (4-1) |
| Change and decommission | Reassess on change, remove access | Re-engineer within the CRS | End-of-life notice and guidance |

### Gap Analysis in Practice

Gap analysis compares required security levels (SL-T) with capability and achieved levels, one foundational requirement at a time. A zone's capability is limited by its weakest component for each foundational requirement, unless a compensating countermeasure is documented. The element-wise minimum is a useful first-pass estimate.

**Example**

```python
FR = ["FR1 IAC", "FR2 UC", "FR3 SI", "FR4 DC", "FR5 RDF", "FR6 TRE", "FR7 RA"]

sl_t = [3, 3, 2, 1, 3, 3, 2]   # target SL for the zone (from risk assessment)

components = {                 # SL-C vectors from supplier documentation
    "PLC01": [2, 2, 2, 1, 2, 2, 3],
    "SW01":  [3, 3, 2, 1, 3, 2, 2],
    "HMI01": [2, 3, 3, 1, 2, 3, 2],
}

# First-pass zone capability: weakest component per foundational requirement
zone_c = [min(c[i] for c in components.values()) for i in range(7)]
gaps = [max(0, t - c) for t, c in zip(sl_t, zone_c)]

for name, t, c, g in zip(FR, sl_t, zone_c, gaps):
    status = "OK" if g == 0 else f"GAP {g}"
    print(f"{name:<9} target={t} capability={c}  {status}")
print("Total gap:", sum(gaps))
```

**Output**

```text
FR1 IAC   target=3 capability=2  GAP 1
FR2 UC    target=3 capability=2  GAP 1
FR3 SI    target=2 capability=2  OK
FR4 DC    target=1 capability=1  OK
FR5 RDF   target=3 capability=2  GAP 1
FR6 TRE   target=3 capability=2  GAP 1
FR7 RA    target=2 capability=2  OK
Total gap: 4
```

**Interpretation.** Four foundational requirements fall short. The owner can replace limiting components, or document compensating countermeasures such as a protocol-aware firewall (to raise restricted data flow), centralized authentication in front of the zone (to raise identification and authentication), or added passive monitoring (to raise timely response). The model is a simplification. Real zones also depend on configuration, network architecture, and procedures, and a component's SL-C value is only valid for the product version and configuration that was assessed.

A simple coverage metric helps track progress for process-based requirements, such as the 4-1 practices:

$$C = \frac{N_{satisfied}}{N_{applicable}} \times 100\%$$

where $N_{satisfied}$ is the number of applicable requirements with accepted evidence, and $N_{applicable}$ is the number of requirements that apply after scoping. Track unsatisfied items individually, because one missing critical requirement can outweigh a high percentage.

**Example**

A zone and conduit record for use in the Cybersecurity Requirement Specification:

```yaml
zone:
  id: Z-CELL-A
  description: Packaging cell control network
  assets: [PLC01, HMI01, SW01, SW02]
  sl_target: {FR1: 3, FR2: 3, FR3: 2, FR4: 1, FR5: 3, FR6: 3, FR7: 2}
  risk_basis: "Detailed risk assessment RA-2026-014"
  conduits:
    - id: C-A-DMZ
      to: Z-DMZ
      allowed: ["OPC UA to historian replica", "syslog to log collector"]
      boundary_device: FW01
      sl_target: {FR1: 3, FR2: 3, FR3: 3, FR4: 2, FR5: 3, FR6: 3, FR7: 2}
  assumptions:
    - "Vendor laptops are managed and scanned before connection"
  compensating_countermeasures:
    - "Passive OT monitoring on the cell uplink to raise FR6 achieved level"
  owner: OT Security
  review: "Annual, and on any change to remote access"
```

### Certification and Conformity Assessment

Conformity assessment turns the series into verifiable procurement criteria.

| Scope | What is assessed | Typical outcome |
| --- | --- | --- |
| Product development process | A supplier's lifecycle against 4-1 | Process certificate at a stated maturity level |
| Component | A product against 4-2 | Certificate with component type and SL-C vector |
| System | A system against 3-3 | Certificate with SL-C vector for the system |
| Service provider | Integration or maintenance provider against 2-4 | Service provider certificate or assessment report |
| Asset owner program | An operating program against 2-1 | Typically an audit or assessment, scheme availability varies |

Programs include the **ISASecure** certifications (component, system, and development lifecycle assurance) and the **IECEE** industrial cybersecurity program under the CB Scheme. Several accredited testing and certification bodies operate under them. Check the **scope** of every certificate, including product model, firmware version, requirement set, and SL vector, because a certificate for one release does not automatically cover later releases. [Unverified: program names, scope definitions, and available certifications change, so confirm with the scheme owners]

### Relationship to Other Frameworks and Regulation

| Framework | Relationship to IEC 62443 |
| --- | --- |
| ISO/IEC 27001 and 27002 | General information security management. Many organizations apply it to enterprise IT and IEC 62443 to plant and control networks. Parts of 2-1 map conceptually to ISO/IEC 27001 |
| NIST Cybersecurity Framework | Outcome-based risk framework. Commonly mapped to IEC 62443 requirements for organization-wide reporting |
| NIST SP 800-82 | US guidance on OT security. Covers similar ground, not a certification standard |
| IEC 62351 | Security for power system communication (such as IEC 61850 and IEC 60870-5-104). Complements IEC 62443 in the power sector |
| NERC CIP | Mandatory reliability and security requirements for the North American bulk power system. Different structure, with overlapping controls |
| EU NIS2 Directive | Sets cybersecurity risk management obligations for essential and important entities. IEC 62443 is a common technical basis for OT-related measures |
| EU Cyber Resilience Act | Sets cybersecurity requirements for products with digital elements. IEC 62443-4-1 and 4-2 are widely discussed as a basis for demonstrating conformity. [Unverified: formal harmonized standard status, application dates, and mappings are phased and evolving, so verify current legal text and official standards lists] |
| Machinery and functional safety standards | Safety standards such as IEC 61511 and IEC 61508 reference security considerations. IEC 62443 provides the security side of safety-security coordination |

Because the series is a horizontal standard, regulators and sector bodies can reference it instead of writing their own OT security catalogs, which also supports consistency between sectors.

### Implementation Roadmap

An organization can adopt the series incrementally.

1. **Establish the program (2-1).** Define governance, roles, policies, and the asset inventory. Decide the tolerable risk criteria.
2. **Scope the SUC.** Draw system boundaries and interfaces.
3. **Assess risk and partition (3-2).** Identify consequences, partition into zones and conduits, and determine SL-T for each.
4. **Specify requirements (3-3, 4-2).** Write procurement specifications that call out required SRs and CRs, and the SL-C expected from components.
5. **Select vendors and providers.** Request 4-1 and 4-2 evidence from suppliers, and 2-4 evidence from integrators.
6. **Implement and verify.** Build to the CRS, document configuration, and verify SL-A against SL-T through testing.
7. **Operate.** Run patch management (2-3), monitoring, incident response, and backup and recovery.
8. **Maintain.** Reassess on changes, advisories, and incidents, and review the program periodically.

**Example**

A procurement clause that references the series:

```yaml
rfp_security_requirements:
  supplier_process: "Product developed under an IEC 62443-4-1 process, evidence at the stated maturity level"
  component_capability:
    standard: "IEC 62443-4-2"
    component_type: EDR
    required_sl_c: {FR1: 3, FR2: 3, FR3: 2, FR4: 1, FR5: 3, FR6: 3, FR7: 2}
    evidence: "Certificate with scope covering offered model and firmware"
  patching:
    commitment: "Security patch delivery for defined period, patch information per IEC 62443-2-3"
  documentation: "Hardening guide, SBOM, security configuration documentation"
  service_provider: "Integrator evidence against IEC 62443-2-4"
  deviations: "Any non-compliance listed explicitly with proposed compensating controls"
```

### Worked Scenario

A food and beverage plant is adding a new filling line and wants to meet a documented security baseline.

1. The asset owner confirms its security program under 2-1 and defines tolerable risk criteria.
2. The SUC is defined as the new line's controllers, HMIs, network switches, and the interfaces to the plant historian and a vendor remote access service.
3. In the risk assessment (3-2), the team partitions the SUC into a cell control zone, a safety zone, an industrial DMZ, and a remote access zone, with conduits between them.
4. The initial risk for the cell control zone exceeds tolerable risk (an $RRF$ of roughly 3), so a detailed assessment sets SL-T as a vector, with higher values for restricted data flow and authentication than for confidentiality.
5. The integrator specifies system requirements from 3-3 for each foundational requirement, and the bid requires 4-2 component evidence and 4-1 supplier process evidence.
6. Gap analysis between SL-T and the SL-C of the selected components shows shortfalls in authentication and restricted data flow, which are closed by a central authentication service and a protocol-aware firewall, both documented as compensating countermeasures.
7. The integrator, assessed against 2-4, hands over documentation, and the owner verifies SL-A through testing.
8. In operation, the owner applies the patch process from 2-3 and reviews the zone and conduit model whenever remote access or the network architecture changes.

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Treating the series as a checklist of products | Controls bought without risk basis | Start from risk assessment and zones, then derive SL-T |
| Using one SL number for the whole plant | Over-spending or under-protecting | Set SL-T per zone and conduit, as a vector |
| Confusing SL-C with SL-A | A capable component is assumed to guarantee a secure system | Verify achieved level on the configured, deployed system |
| Accepting certificates without checking scope | Certificate does not cover the installed version or configuration | Check model, firmware, component type, and requirement set |
| Ignoring the owner's program (2-1) | Technical controls decay without governance | Staff and resource the program, track metrics, audit |
| Neglecting service providers | Weak remote access and integrator practices undermine the design | Require 2-4 evidence and control provider access |
| Skipping patch process | Known vulnerabilities persist | Operate the 2-3 process with documented deferrals and compensating controls |
| Static zone model | Model no longer reflects the plant | Tie reassessment to management of change and advisories |
| Assuming compliance equals security | Residual risk is overlooked | Combine the series with monitoring, testing, and response capability |
| Citing outdated editions | Requirements misapplied | Confirm current editions and status for each part |

### Limits and Uncertainty

- Part status, edition numbers, and certification scope change over time, so confirm them with IEC, ISA, and national standards bodies before contractual use.
- A security level is a statement of design intent and assessed capability against defined attacker classes. It is not a guarantee against any specific attack, and real attackers do not map neatly onto SL definitions.
- The element-wise minimum used in the gap example is a simplification. Real analysis also considers architecture, configuration, dependencies between components, and operational procedures.
- Quantitative risk figures, countermeasure effectiveness, and tolerable risk thresholds are judgments by the owner and should be documented with their rationale.
- Mappings between IEC 62443 and regulation (including the EU Cyber Resilience Act and NIS2) depend on evolving legal texts and official standards lists, so verify before relying on them for compliance claims.

**Conclusion**

The IEC 62443 series gives industrial organizations a shared structure for securing control systems across their whole lifecycle. Its core ideas are role-based responsibility (asset owners, service providers, product suppliers), risk-driven partitioning into zones and conduits, security levels expressed as target, capability, and achieved vectors across seven foundational requirements, and process requirements for secure development and secure operation. The practical path runs from the owner's security program (2-1), through risk assessment and zone design (3-2), to system and component requirements (3-3, 4-2), supported by supplier and provider process evidence (4-1, 2-4) and sustained by patch and change processes (2-3). Because the series is evolving, with new profiles, evaluation methodologies, and IIoT guidance appearing, practitioners should treat edition checks and scope checks on certificates as routine parts of using it.

**Related Topics**

- Zones, Conduits, and Security Level Determination (IEC 62443-3-2)
- System Security Requirements and Foundational Requirements (IEC 62443-3-3)
- Secure Product Development Lifecycle (IEC 62443-4-1)
- Component Security Requirements and Certification (IEC 62443-4-2)
- Asset Owner Security Programs (IEC 62443-2-1)
- Service Provider Security Requirements (IEC 62443-2-4)
- Patch Management in IACS Environments (IEC 62443-2-3)
- Security Profiles and Evaluation Methodologies (IEC 62443-1-5, 6-x)
- Applying IEC 62443 to IIoT and Cloud-Connected Devices
- Mapping IEC 62443 to NIST CSF, ISO/IEC 27001, and NIS2
- IEC 62443 Certification Schemes (ISASecure, IECEE)
- Cyber Resilience Act Product Requirements and IEC 62443