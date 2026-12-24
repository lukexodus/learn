## ISA and IEC 62443 Cybersecurity Certificate Program


### Overview

The **ISA/IEC 62443 Cybersecurity Certificate Program** is a knowledge-based, individual certificate track run by the International Society of Automation (ISA). It trains and credentials professionals to apply the **ISA/IEC 62443** series of standards to Industrial Automation and Control Systems (IACS). The certificates are earned by completing a designated training course and passing a multiple-choice exam. ISA's published material lists the exams as delivered through Meazure Learning.

The program is organized around the **IACS cybersecurity lifecycle**: assess, design and implement, then operate and maintain. Its focus is practical application of the standards, covering risk assessment, segmentation, secure design and ongoing maintenance.

**Key Points**

- It certifies **people** (knowledge and application of the standards), not products, systems or organizations.
- It has four specialist certificates plus an automatic **Expert** designation.
- The standards are co-developed: ISA publishes them as **ANSI/ISA-62443** and IEC publishes them internationally as **IEC 62443**.
- The program is vendor-neutral and standards-driven, so it is directly relevant to OT/ICS roles at asset owners, system integrators and product suppliers.

Program structure, course titles, prices, exam formats and delivery options change over time. Confirm the current details on ISA's certificate program pages before planning.

### Program Architecture

| Certificate | Designation | Training course (ISA code) | Lifecycle focus |
| --- | --- | --- | --- |
| 1 | ISA/IEC 62443 Cybersecurity **Fundamentals** Specialist | Using the ISA/IEC 62443 Standards to Secure Your Control Systems (IC32) | Terminology, concepts, models, program overview |
| 2 | ISA/IEC 62443 Cybersecurity **Risk Assessment** Specialist | Assessing the Cybersecurity of New or Existing IACS Systems (IC33) | Assess phase: risk assessment, zones and conduits, requirements specification |
| 3 | ISA/IEC 62443 Cybersecurity **Design** Specialist | IACS Cybersecurity Design & Implementation (IC34) | Design, implementation, test planning and verification |
| 4 | ISA/IEC 62443 Cybersecurity **Maintenance** Specialist | IACS Cybersecurity Operations & Maintenance (IC37) | Operations, monitoring, incident response, countermeasure upkeep |
| Expert | ISA/IEC 62443 Cybersecurity **Expert** | Awarded automatically on earning Certificates 1-4 | Full lifecycle |

**Rules stated in ISA's program materials**

- Certificate 1 (Fundamentals) must be completed **before** taking the exams for Certificates 2, 3 and 4.
- Certificates 2, 3 and 4 can be taken **in any order**.
- Earning all four certificates automatically confers the **Expert** designation.
- ISA also offers a five-day **Fast Track (IC48)** course for professionals who want to move through the advanced levels more efficiently.
- Free introductory modules exist for each course (for example, an introduction to control systems security for the Fundamentals course), which is useful for sampling the content before committing.

```mermaid
flowchart TD
    A[Certificate 1: Fundamentals Specialist<br/>IC32 + exam] --> B[Certificate 2: Risk Assessment Specialist<br/>IC33 + exam]
    A --> C[Certificate 3: Design Specialist<br/>IC34 + exam]
    A --> D[Certificate 4: Maintenance Specialist<br/>IC37 + exam]
    B --> E{All four earned?}
    C --> E
    D --> E
    E -->|Yes| F[Cybersecurity Expert<br/>awarded automatically]
    A -.->|Alternative| G[Fast Track IC48<br/>five-day accelerated route]
    G -.-> E
```

### The Standards Behind the Certificates

The exams test the **ISA/IEC 62443 series**. It is organized into four groups plus an evaluation group:

| Group | Scope | Representative parts |
| --- | --- | --- |
| 1 - General | Terminology, concepts, models, metrics, lifecycle | 62443-1-1 |
| 2 - Policies and procedures | Security program requirements for asset owners and service providers | 62443-2-1, 2-3, 2-4 |
| 3 - System | System-level risk assessment, design and security requirements | 62443-3-1, 3-2, 3-3 |
| 4 - Component | Product development lifecycle and technical component requirements | 62443-4-1, 4-2 |
| 6 - Evaluation | Assessment methodologies for consistent, reproducible results | 62443-6-1, 6-2 |

Several parts matter most for the program:

- **62443-2-1** defines security program requirements for **IACS asset owners**, meaning the operators of plants and utilities. A 2024 edition (2.0) exists.
- **62443-2-4** defines requirements ("capabilities") for **IACS service providers** such as integrators and maintenance providers. Its 2.0 edition dates from December 2023.
- **62443-3-2** covers **security risk assessment for system design** (June 2020 edition).
- **62443-3-3** defines **system security requirements and security levels** (2013 edition).
- **62443-4-1** defines the **secure product development lifecycle** for suppliers.
- **62443-4-2** defines **technical security requirements for IACS components** (2019 edition).

Edition years and part numbers evolve as revisions are published. Verify the current editions before studying.

### Core Concepts Examined

#### Zones and Conduits

A **zone** is a logical or physical grouping of assets that share common security requirements. A **conduit** is a path for communication between zones, with its own security requirements. Segmentation into zones and conduits is the central design technique of the standard family.

#### Foundational Requirements (FRs)

The standard organizes technical requirements under seven Foundational Requirements:

| FR | Name |
| --- | --- |
| FR 1 | Identification and authentication control (IAC) |
| FR 2 | Use control (UC) |
| FR 3 | System integrity (SI) |
| FR 4 | Data confidentiality (DC) |
| FR 5 | Restricted data flow (RDF) |
| FR 6 | Timely response to events (TRE) |
| FR 7 | Resource availability (RA) |

#### Security Levels (SLs)

Security levels range from SL 0 to SL 4 and describe protection against increasingly capable attackers.

| Level | Protection goal (summary) |
| --- | --- |
| SL 0 | No specific requirement or protection |
| SL 1 | Protection against casual or coincidental violation |
| SL 2 | Protection against intentional violation using simple means, low resources, generic skills and low motivation |
| SL 3 | Protection against intentional violation using sophisticated means, moderate resources, IACS-specific skills and moderate motivation |
| SL 4 | Protection against intentional violation using sophisticated means, extended resources, IACS-specific skills and high motivation |

Three SL notions are distinguished:

- **SL-T (Target):** the level the risk assessment says a zone or conduit needs.
- **SL-C (Capability):** the level a component or system can provide when properly configured.
- **SL-A (Achieved):** the level actually present in the deployed system.

An SL is expressed as a **vector** across the seven FRs. For example, $SL\text{-}T = (3,3,2,2,3,2,2)$ maps to FR 1 through FR 7 in order. The design goal is to close the gap:

$$\Delta SL_{i} = SL\text{-}T_{i} - SL\text{-}A_{i}, \quad i \in \{1,\dots,7\}$$

A positive $\Delta SL_i$ for any FR indicates a shortfall that requires additional countermeasures or compensating controls.

#### Risk Assessment Fundamentals

The standards use a likelihood-and-consequence view of risk:

$$Risk = Likelihood \times Consequence$$

Assessment follows a two-stage pattern:

1. **Initial (high-level) risk assessment** to establish the worst-case unmitigated cybersecurity risk to the System under Consideration (SUC) and its consequences, including safety, environmental, financial and operational impact.
2. **Detailed risk assessment** per zone and conduit, to identify threats and vulnerabilities, assess existing countermeasures, determine SL-T, and document the outcome as **Zone and Conduit Requirements (ZCR)** feeding a **Cybersecurity Requirements Specification (CRS)**.

#### Maturity and Lifecycle

- **Asset owner program** (62443-2-1): policies, organization, risk management and operational practices for running a Cyber Security Management System for IACS.
- **Service provider capabilities** (62443-2-4): integration and maintenance providers are assessed against defined capability requirements, and maturity is described in levels.
- **Secure development lifecycle** (62443-4-1): supplier practices such as security requirements definition, secure design, implementation review, verification and validation, defect management, patch management and product end-of-life.

### What Each Certificate Covers

#### Certificate 1: Fundamentals Specialist

- Industrial control system architecture and terminology (PLC, RTU, DCS, SCADA, HMI, historian, safety instrumented systems)
- Differences between IT and OT security priorities (availability and safety versus confidentiality)
- Threat landscape and attack vectors against IACS
- The structure and purpose of the 62443 series
- Foundational requirements, security levels, zones and conduits
- The IACS security lifecycle and the roles of asset owner, integrator and supplier

#### Certificate 2: Risk Assessment Specialist

- Preparing for an assessment: scoping, defining the SUC, gathering asset and network information
- Initial and detailed risk assessment, and organizing and facilitating a cybersecurity risk assessment for an IACS
- Partitioning the SUC into zones and conduits
- Establishing SL-T for zones and conduits
- Developing the cybersecurity requirements specification that documents project requirements

#### Certificate 3: Design Specialist

- Translating the CRS into a security architecture and selecting countermeasures
- Applying 62443-3-3 system requirements and 62443-4-2 component requirements
- Secure network design, segmentation, remote access and defense in depth
- Developing and executing **test plans** (including factory and site acceptance testing) to verify the solution satisfies the CRS
- Interfacing with suppliers and integrators

#### Certificate 4: Maintenance Specialist

- Ongoing operation and maintenance of IACS cybersecurity
- Network diagnostics and troubleshooting
- Security monitoring and incident response
- Maintaining countermeasures, including patch and update management, backup and recovery, and lifecycle management
- Managing change and re-assessment as the system evolves

### Worked Example: Zone and Conduit SL Gap Analysis

**Scenario:** A water treatment plant separates a Level 2 control zone (PLCs and HMIs) from a Level 3 site operations zone. A risk assessment sets the SL-T for the control zone. A review of deployed controls estimates the SL-A per foundational requirement.

| FR | Description | SL-T | SL-A | Gap ($\Delta SL$) |
| --- | --- | --- | --- | --- |
| FR 1 | Identification and authentication | 3 | 2 | 1 |
| FR 2 | Use control | 3 | 3 | 0 |
| FR 3 | System integrity | 2 | 1 | 1 |
| FR 4 | Data confidentiality | 2 | 2 | 0 |
| FR 5 | Restricted data flow | 3 | 2 | 1 |
| FR 6 | Timely response to events | 2 | 1 | 1 |
| FR 7 | Resource availability | 2 | 2 | 0 |

The following Python script automates the comparison:

```python
from dataclasses import dataclass

FR_NAMES = {
    1: "Identification and authentication control",
    2: "Use control",
    3: "System integrity",
    4: "Data confidentiality",
    5: "Restricted data flow",
    6: "Timely response to events",
    7: "Resource availability",
}

@dataclass
class ZoneAssessment:
    name: str
    sl_t: dict  # FR number -> target level
    sl_a: dict  # FR number -> achieved level

    def gaps(self):
        return {
            fr: self.sl_t[fr] - self.sl_a[fr]
            for fr in FR_NAMES
            if self.sl_t[fr] > self.sl_a[fr]
        }

zone = ZoneAssessment(
    name="Level 2 Control Zone",
    sl_t={1: 3, 2: 3, 3: 2, 4: 2, 5: 3, 6: 2, 7: 2},
    sl_a={1: 2, 2: 3, 3: 1, 4: 2, 5: 2, 6: 1, 7: 2},
)

print(f"Zone: {zone.name}")
for fr, gap in sorted(zone.gaps().items()):
    print(f"  FR{fr} {FR_NAMES[fr]}: shortfall of {gap} level(s)")
```

**Output**

```text
Zone: Level 2 Control Zone
  FR1 Identification and authentication control: shortfall of 1 level(s)
  FR3 System integrity: shortfall of 1 level(s)
  FR5 Restricted data flow: shortfall of 1 level(s)
  FR6 Timely response to events: shortfall of 1 level(s)
```

**Interpretation:** Remediation would target authentication strength (for example, unique accounts and multifactor authentication for engineering workstations), integrity controls (application allowlisting and signed firmware validation), stricter firewall rules on the zone boundary, and improved logging and alerting. The required countermeasures depend on the actual system, so the specific remediations are illustrative.

### Lifecycle Mapping of the Program

```mermaid
flowchart LR
    subgraph Assess
        A1[Define SUC] --> A2[Initial risk assessment]
        A2 --> A3[Partition zones and conduits]
        A3 --> A4[Detailed risk assessment and SL-T]
        A4 --> A5[Cybersecurity Requirements Specification]
    end
    subgraph Design_and_Implement
        D1[Select countermeasures] --> D2[Build and configure]
        D2 --> D3[Test plans: FAT and SAT]
    end
    subgraph Operate_and_Maintain
        O1[Monitor and respond] --> O2[Patch and update]
        O2 --> O3[Reassess on change]
    end
    A5 --> D1
    D3 --> O1
    O3 -.-> A2
```

The Risk Assessment certificate maps to the Assess phase, the Design certificate to Design and Implement, and the Maintenance certificate to Operate and Maintain. The Fundamentals certificate provides the shared vocabulary for all three.

### Who the Program Suits

| Role | Relevant emphasis |
| --- | --- |
| OT/ICS security engineer at an asset owner | All four certificates, with Certificates 2 and 4 central |
| System integrator or control systems engineer | Certificates 1 and 3, aligned with 62443-2-4 service provider expectations |
| Product security engineer at a supplier | Fundamentals plus supplier-oriented coursework on the secure development lifecycle (62443-4-1) |
| IT security professional moving into OT | Certificate 1 first, then Certificate 2 |
| Auditor, consultant or assessor | Full sequence to the Expert designation |
| Student or early-career professional | Certificate 1 as a credible entry-level signal |

### Preparation Strategy

**Suggested study approach**

1. **Sample first.** Complete the free introductory module of the target course to gauge difficulty and teaching style.
2. **Build the vocabulary.** Learn precise definitions of SUC, zone, conduit, SL-T/SL-C/SL-A, FR, SR and RE (requirement enhancement), CSMS, and the roles of asset owner, integrator and supplier. Exam questions often turn on exact terminology.
3. **Map concepts to standard parts.** For each concept, memorize which part of the series defines it (for example, SL definitions and system requirements in 3-3, risk assessment in 3-2, component requirements in 4-2).
4. **Practice the process, not just the facts.** Walk a small fictional plant through partitioning, SL-T assignment, and gap analysis, as in the worked example above.
5. **Contrast IT and OT.** Be ready to justify why availability and safety shape control choices (for example, careful patching windows and compensating controls when a patch cannot be applied).
6. **Review course materials against the standards text** where licensing allows, because course slides simplify normative requirements.

**Common pitfalls**

- Confusing SL-T, SL-C and SL-A.
- Treating a security level as a single number instead of a seven-element vector.
- Assuming a conduit is only a physical cable rather than any communication path with defined security requirements.
- Applying enterprise IT controls (aggressive scanning, forced reboots) without considering process safety.
- Mixing up which standard part addresses the asset owner, the service provider and the product supplier.

### Relationship to Other Credentials and Programs

| Program | What it certifies | Contrast with this program |
| --- | --- | --- |
| ISASecure (product, system and organization certification) | Conformance of products, systems or supplier processes to 62443 | Certifies artifacts and organizations, not individuals |
| IEC 62443 certification bodies (e.g., exida, TÜV) | Product and process conformity assessments | Third-party conformity assessment rather than personal knowledge credentials |
| ISA/IEC 61511 SIS certificate program | Functional safety for safety instrumented systems | Safety-lifecycle focus; complementary for process industries |
| ISA-95/IEC 62264 certificate program | Enterprise-control system integration | Integration architecture, complementary context |
| GICSP and other industry ICS credentials | Broad ICS security knowledge | Vendor-neutral and standards-agnostic in framing; this program is specific to 62443 |

The training providers listed above do not all offer the same coursework. PECB, for example, publishes its own ISA/IEC 62443 courses, which are separate from ISA's certificate program. Confirm which body issues the credential you want.

### Career Value and Limitations

**Benefits**

- Establishes a shared, standards-based language with asset owners, integrators and suppliers.
- Demonstrates practical familiarity with the leading international IACS security standard family.
- Provides a structured learning path that mirrors real project phases.
- The Expert designation is a differentiator for consulting, assessment and lead OT security roles.

**Limitations**

- The certificates are **knowledge-based**. Passing a multiple-choice exam does not by itself demonstrate hands-on capability, so pair the credential with lab work and project experience.
- Course fees and travel or online-delivery constraints can be significant, and pricing varies.
- Standards evolve, so certificate holders need to keep up with new editions (for example, the 2024 revision of 62443-2-1). Whether ISA requires renewal or continuing education for these certificates is [Unverified]; check ISA's current policy.

### Practical Lab Ideas to Reinforce Learning

- Build a small virtual OT testbed (a soft PLC, an HMI and a historian) and segment it into zones with a virtual firewall as the conduit.
- Document a mock CRS for the testbed, assigning SL-T vectors to each zone and conduit.
- Write a test plan that verifies each requirement (for example, firewall rule verification, authentication enforcement on the engineering workstation).
- Simulate a maintenance event, such as applying a patch to a lab HMI, and record the change-management and rollback procedure.

**Conclusion**

The ISA/IEC 62443 Cybersecurity Certificate Program gives professionals a lifecycle-aligned route into the most widely referenced industrial cybersecurity standard family. The Fundamentals certificate is the gateway. The Risk Assessment, Design and Maintenance certificates then deepen skill in each project phase, and completing all four earns the Expert designation. It works best as one component of a broader profile that also includes hands-on OT experience.

**Related Topics**

- ISA/IEC 62443-3-2 zone and conduit risk assessment methodology
- ISA/IEC 62443-3-3 system requirements and security level vectors
- ISA/IEC 62443-4-1 secure product development lifecycle
- ISA/IEC 62443-4-2 component technical requirements
- ISA/IEC 62443-2-4 service provider capability assessment
- ISASecure product, system and organization certification
- ISA/IEC 61511 functional safety certificate program
- GICSP and other ICS security credentials
- Building an OT security lab for exam preparation
- Mapping IEC 62443 to NIST SP 800-82 and NIST CSF