## Certification Bodies and Assessment Processes


### Purpose and Scope

Robotic and automated systems (industrial robot cells, collaborative robots, autonomous mobile robots, surgical robots, warehouse automation) can injure people if they fail or behave unexpectedly. Legislators therefore require evidence that such products meet essential safety requirements before they are placed on the market or put into service. Independent organizations produce that evidence through **conformity assessment**: structured examination, testing, auditing and certification.

This reference covers:

- Who the actors are (regulators, accreditation bodies, notified bodies, certification bodies, laboratories, standards bodies).
- How assessments work, step by step, from scoping to post-certificate surveillance.
- What software engineering evidence assessors expect.
- How to automate and manage that evidence in a development workflow.

> Regulatory dates, standard editions and scheme rules change. The content below reflects the state of knowledge at the time of writing, and details vary by jurisdiction, product category and edition. Always confirm against the official legal texts, the current standards editions and the chosen certification body's scheme documents.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Conformity assessment** | Any activity that demonstrates that specified requirements relating to a product, process, system or person are fulfilled (vocabulary defined in ISO/IEC 17000). |
| **Testing** | Determining characteristics of a product against a procedure (for example, measuring stopping distance). |
| **Inspection** | Examining a design, product or installation and determining conformity with specific or general requirements. |
| **Certification** | Third-party attestation that specified requirements are fulfilled. |
| **Accreditation** | Third-party attestation that a conformity assessment body is competent to carry out specific assessment tasks. |
| **Notified Body (NB)** | In EU law, a conformity assessment body designated by a Member State's notifying authority and listed in the European Commission's NANDO database. |
| **NRTL** | Nationally Recognized Testing Laboratory, recognized by US OSHA to test and certify products to US safety standards. |
| **Declaration of Conformity (DoC)** | Legal statement by the manufacturer that the product meets applicable legislation. |
| **Technical file** | The documentation set that demonstrates conformity and must be retained and available to authorities. |
| **Safety case** | A structured argument, supported by evidence, that a system is acceptably safe for a specified context. |
| **SIL** | Safety Integrity Level (1 to 4), the integrity classification from IEC 61508 / IEC 62061. |
| **PL** | Performance Level (a to e), the integrity classification from ISO 13849-1. |
| **FSA** | Functional Safety Assessment, an independent judgment of whether functional safety has been achieved. |

---

### Types of Conformity Assessment

| Type | Who evaluates | Typical use in robotics |
| --- | --- | --- |
| **First-party** (supplier's declaration) | The manufacturer itself | Most machinery under EU law when harmonised standards are fully applied and the machine is not in a high-risk list. The manufacturer performs internal production control, then issues the DoC and CE marking. |
| **Second-party** | The customer or buyer | Supplier audits by an automotive OEM or system integrator. |
| **Third-party** | A body independent of both supplier and buyer | EU type-examination by a Notified Body, NRTL listing, functional safety certificates for safety controllers, safety lidars and safety software. |

Third-party involvement can be **mandatory** (legal requirement), **conditional** (required if the manufacturer does not apply harmonised standards in full) or **voluntary** (market credibility, customer demand, insurance, or evidence for procurement).

---

### The Conformity Assessment Ecosystem

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Conformity Assessment Ecosystem (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="16" text-anchor="middle" font-weight="bold" fill="#111111">Conformity Assessment Ecosystem (svg_diagram)</text>
<rect x="280" y="30" width="200" height="50" rx="6" fill="#eef3fb" stroke="#2f5597" />
<text x="380" y="52" text-anchor="middle" fill="#111111">Legislators / Regulators</text>
<text x="380" y="68" text-anchor="middle" fill="#111111" font-size="11">EU, UK, US OSHA, FDA</text>
<rect x="30" y="130" width="200" height="60" rx="6" fill="#eef3fb" stroke="#2f5597" />
<text x="130" y="154" text-anchor="middle" fill="#111111">Standards Bodies</text>
<text x="130" y="172" text-anchor="middle" fill="#111111" font-size="11">ISO, IEC, CEN, CENELEC, A3</text>
<rect x="530" y="130" width="200" height="60" rx="6" fill="#eef3fb" stroke="#2f5597" />
<text x="630" y="154" text-anchor="middle" fill="#111111">Accreditation Body / Notifying Authority</text>
<text x="630" y="172" text-anchor="middle" fill="#111111" font-size="11">DAkkS, UKAS, ANAB, A2LA</text>
<rect x="530" y="250" width="200" height="60" rx="6" fill="#fdf1e3" stroke="#b36b00" />
<text x="630" y="274" text-anchor="middle" fill="#111111">Certification Body / Notified Body</text>
<text x="630" y="292" text-anchor="middle" fill="#111111" font-size="11">plus Test Laboratory</text>
<rect x="250" y="250" width="180" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="340" y="274" text-anchor="middle" fill="#111111">Manufacturer / Integrator</text>
<text x="340" y="292" text-anchor="middle" fill="#111111" font-size="11">software + hardware + docs</text>
<rect x="30" y="250" width="170" height="60" rx="6" fill="#f3e5f5" stroke="#7b1fa2" />
<text x="115" y="274" text-anchor="middle" fill="#111111">Market Surveillance</text>
<text x="115" y="292" text-anchor="middle" fill="#111111" font-size="11">national authorities</text>
<rect x="250" y="360" width="180" height="50" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="340" y="381" text-anchor="middle" fill="#111111">Market and End Users</text>
<text x="340" y="397" text-anchor="middle" fill="#111111" font-size="11">factories, hospitals, warehouses</text>
<line x1="310" y1="80" x2="170" y2="130" stroke="#444444" marker-end="url(#arr)" />
<text x="150" y="108" text-anchor="middle" fill="#333333" font-size="11">references standards</text>
<line x1="450" y1="80" x2="590" y2="130" stroke="#444444" marker-end="url(#arr)" />
<text x="590" y="108" text-anchor="middle" fill="#333333" font-size="11">designates / oversees</text>
<line x1="630" y1="190" x2="630" y2="250" stroke="#444444" marker-end="url(#arr)" />
<text x="680" y="224" text-anchor="middle" fill="#333333" font-size="11">accredits</text>
<line x1="210" y1="190" x2="290" y2="250" stroke="#444444" marker-end="url(#arr)" />
<text x="310" y="214" text-anchor="middle" fill="#333333" font-size="11">presumption of conformity</text>
<line x1="430" y1="268" x2="530" y2="268" stroke="#444444" marker-end="url(#arr)" />
<text x="480" y="260" text-anchor="middle" fill="#333333" font-size="11">evidence</text>
<line x1="530" y1="294" x2="430" y2="294" stroke="#444444" marker-end="url(#arr)" />
<text x="480" y="308" text-anchor="middle" fill="#333333" font-size="11">certificate</text>
<line x1="200" y1="280" x2="250" y2="280" stroke="#444444" marker-end="url(#arr)" />
<text x="225" y="326" text-anchor="middle" fill="#333333" font-size="11">checks</text>
<line x1="340" y1="310" x2="340" y2="360" stroke="#444444" marker-end="url(#arr)" />
<text x="440" y="340" text-anchor="middle" fill="#333333" font-size="11">DoC, CE / UKCA / listing marks</text>
</svg>

---

### Categories of Bodies and Their Roles

#### Regulators and Notifying Authorities

Regulators write the binding requirements (laws, directives, regulations, federal rules). They do not normally certify products themselves. In the EU, each Member State has a **notifying authority** that assesses and designates Notified Bodies. In the US, **OSHA** administers the NRTL Program (29 CFR 1910.7), and the **FDA** reviews medical devices, including surgical robots.

#### Standards Development Organizations

Standards bodies (ISO, IEC, CEN, CENELEC, ANSI/A3, UL Standards & Engagement, CSA Group, JISC) write the technical specifications. Standards are generally voluntary until a law references them. In the EU, **harmonised standards** cited in the Official Journal give a *presumption of conformity* with the corresponding essential requirements.

#### Accreditation Bodies

An accreditation body checks that certification bodies, inspection bodies and labs are competent and impartial. Typical accreditation standards:

| Accreditation standard | Applies to |
| --- | --- |
| ISO/IEC 17065 | Bodies certifying products, processes and services |
| ISO/IEC 17025 | Testing and calibration laboratories |
| ISO/IEC 17020 | Inspection bodies |
| ISO/IEC 17021-1 | Management system certification (for example ISO 9001 audits) |
| ISO/IEC 17024 | Certification of persons (for example functional safety engineer programs) |

Accreditation bodies are typically national (DAkkS in Germany, UKAS in the United Kingdom, COFRAC in France, ANAB and A2LA in the US, SCC in Canada) and cooperate through multilateral recognition arrangements (EA, IAF, ILAC), so that a certificate from an accredited body is broadly accepted abroad.

#### Notified Bodies

An EU Notified Body performs the third-party tasks assigned by a given piece of legislation (for example EU type-examination of machinery in high-risk categories). Each carries a four-digit identification number. That number appears next to the CE marking when the body is involved in the production-control phase of conformity assessment (for example full quality assurance).

#### Certification Bodies and Test Laboratories (Examples)

The table lists organizations commonly encountered in robotics and automation certification. It is illustrative, not exhaustive, and scopes of accreditation differ by organization and country.

| Organization type | Examples | Typical robotics-related services |
| --- | --- | --- |
| Multinational TIC (testing, inspection, certification) | TÜV SÜD, TÜV Rheinland, TÜV NORD, DEKRA, SGS, Bureau Veritas, Intertek, UL Solutions, CSA Group | Machinery safety, functional safety, electrical safety, EMC, cybersecurity |
| Functional safety specialists | exida, TÜV-accredited functional safety units | IEC 61508 product certification, FMEDA, SIL certificates, IEC 62443 certification |
| Government or statutory institutes | IFA (the German Social Accident Insurance's institute), national occupational safety institutes | Type testing of safety components such as safety sensors and controls |
| NRTLs (US) | UL Solutions, Intertek (ETL), CSA Group, TÜV SÜD America, TÜV Rheinland of North America | Field and product listing to US standards, for example NFPA 79 electrical equipment of machines, UL 1740 for robots |
| Medical device bodies | MDR Notified Bodies (EU), FDA (US, a regulator rather than a certifier) | Surgical and rehabilitation robots |

---

### Regulatory Regimes and What They Require

#### European Union

| Instrument | Relevance |
| --- | --- |
| **Machinery Directive 2006/42/EC** | Applies until 19 January 2027. Annex IV lists machine categories subject to stricter procedures. The manufacturer chooses among internal checking of production (Annex VIII), EC type-examination (Annex IX) and full quality assurance (Annex X) when Annex IV applies. |
| **Machinery Regulation (EU) 2023/1230** | Applies from 20 January 2027. It adds requirements for software, protection against corruption of safety functions and machinery with self-evolving behaviour. Its Annex I lists high-risk machinery and safety components, including certain machine-learning-based safety functions, for which third-party conformity assessment is required. |
| **Low Voltage 2014/35/EU, EMC 2014/30/EU** | Electrical safety and electromagnetic compatibility. |
| **Radio Equipment Directive 2014/53/EU** | Applies to wireless-connected robots and controllers. Its delegated act on cybersecurity safeguards has applied since August 2025. |
| **Cyber Resilience Act (EU) 2024/2847** | Cybersecurity of products with digital elements. Reporting obligations begin in September 2026 and main obligations in December 2027. |
| **AI Act (EU) 2024/1689** | AI-based safety components of regulated products can be high-risk. Obligations for products under Annex I harmonisation legislation were scheduled for August 2027. Timeline adjustments have been proposed, so verify the current status. |
| **Medical Device Regulation (EU) 2017/745** | Surgical, rehabilitation and exoskeleton robots. |

Because the Machinery Directive hands over to the Machinery Regulation on 20 January 2027, products first placed on the market from that date must meet the Regulation. Plan certificates and technical files accordingly.

#### United Kingdom

The Supply of Machinery (Safety) Regulations 2008 apply, with the UKCA mark and **Approved Bodies** playing roles analogous to the CE mark and Notified Bodies. Recognition of CE marking has been extended for many goods. Confirm the current position with the UK government.

#### United States

There is no single federal "robot certification." The main elements are:

- **OSHA** requires employers to provide a safe workplace, and electrical equipment used in workplaces generally must be listed by an NRTL. Compliance with consensus standards such as ANSI/A3 R15.06 (adoption of ISO 10218-1/-2) is the accepted way to demonstrate safe robot installations.
- **NFPA 79** governs electrical equipment of industrial machinery.
- **UL 1740** (industrial robots), **UL 3100** (automated mobile platforms) and **UL 3300** (service, communication, information, education and entertainment robots) are common listing standards.
- **FDA** pathways (510(k), De Novo, PMA) apply to medical robots, with IEC 60601-1, IEC 80601-2-77, IEC 62304 and ISO 14971 as typical supporting standards.

#### Canada and Asia (Summary)

- **Canada:** CSA Z434 for industrial robots; SCC-accredited certification bodies; field evaluations by provincial authorities.
- **China:** CCC (China Compulsory Certification) for listed product categories, plus GB standards.
- **Japan and Korea:** JIS B 8433 (robot safety) and KC marking respectively; local certification bodies, plus local testing requirements for certain electrical products.

---

### Key Standards That Assessors Apply

| Domain | Standards | Notes |
| --- | --- | --- |
| Risk assessment | ISO 12100 | Foundation of all machinery safety work. |
| Functional safety, generic | IEC 61508 parts 1 to 7 | Hardware, software, SIL, systematic capability. |
| Machinery functional safety | ISO 13849-1/-2, IEC 62061 | PL and SIL for machine safety functions. |
| Electrical equipment of machines | IEC 60204-1 (NFPA 79 in the US) | Stop categories, emergency stop wiring. |
| Industrial robots | ISO 10218-1/-2 (2025 editions) | The 2025 revision of part 2 incorporates collaborative-operation requirements previously in ISO/TS 15066. |
| Mobile robots | ISO 3691-4, ANSI/A3 R15.08, UL 3100 | Driverless industrial trucks and industrial mobile robots. |
| Personal care robots | ISO 13482 | Mobile servant, physical assistant and person carrier robots. |
| Safety sensing | IEC 61496 series (for example part 3 for safety laser scanners), ISO 13855 | Minimum distances and detection capability. |
| Safety communication | IEC 61784-3 | Black-channel safety protocols such as PROFIsafe, CIP Safety, FSoE. |
| Cybersecurity | IEC 62443 series | Secure development lifecycle (4-1), component requirements (4-2), certification schemes such as ISASecure. |
| Medical | IEC 60601-1, IEC 62304, ISO 14971 | Software lifecycle and risk management for medical devices. |
| Autonomy and AI | UL 4600, ISO 21448 (SOTIF), ISO/IEC TR 5469 | Safety case for autonomous products, performance limitations, functional safety and AI. |

---

### The End-to-End Assessment Process

```mermaid
flowchart TD
    A["1. Define product, intended use, foreseeable misuse"] --> B["2. Determine applicable laws and standards"]
    B --> C["3. Risk assessment per ISO 12100 and hazard analysis"]
    C --> D["4. Safety requirements specification and safety plan"]
    D --> E["5. Agree certification basis and scope with the body"]
    E --> F["6. Design, implement, verify and validate"]
    F --> G["7. Assemble technical file and safety case"]
    G --> H["8. Gap analysis or pre-assessment"]
    H --> I["9. Formal assessment: document review, design review, testing, audit"]
    I --> J{"Findings closed?"}
    J -- "No" --> K["Corrective actions and re-assessment"]
    K --> I
    J -- "Yes" --> L["10. Certificate or report issued"]
    L --> M["11. Declaration of Conformity and marking"]
    M --> N["12. Surveillance, change management, re-certification"]
    N --> F
```

#### Phase 1: Scoping and Determination of the Certification Basis

1. Describe the product, its operating environments, user groups and lifecycle phases.
2. Identify applicable legislation (for example Machinery Regulation, EMC, Radio Equipment, AI Act, Cyber Resilience Act).
3. Select standards that give presumption of conformity or are demanded by customers.
4. Decide which items need third-party certification (a safety PLC, a safety laser scanner, a full robot cell, or a software library).
5. Define the **certification basis** in writing with the assessor: the exact standards, editions and options that will be used, and any deviations or equivalent-level arguments.

A common architectural strategy is to **isolate the safety function** into a small certified component (a safety controller or safety-rated sensor) and keep complex, non-safety software (perception, planning, a ROS 2 graph) outside the certified boundary, with documented freedom from interference. This reduces the certified code volume. [Inference] It is a widely used design pattern, but suitability depends on the application and the assessor's judgment.

#### Phase 2: Risk Assessment and Safety Requirements

The manufacturer performs hazard identification and risk estimation (ISO 12100), then derives **safety functions** (for example "protective stop when a person enters the warning field," "safely limited speed," "safe torque off") and their required integrity ($SIL$ or $PL$). Each safety function is traced to its hazards and then to hardware and software elements.

#### Phase 3: Planning the Assessment

Typical planning artifacts:

- **Safety plan / functional safety management plan** (roles, competence, lifecycle, tool strategy).
- **Certification plan** agreed with the body (scope, milestones, deliverables, witnessing needs).
- **Verification and validation plan** (test environments, test equipment, acceptance criteria).

For IEC 61508-based work, assessors expect evidence of competence of the people involved and an appropriate level of independence of the assessment. The standard defines minimum independence levels (independent person, independent department, independent organization) that scale with integrity level and consequence severity. Higher integrity levels therefore commonly lead manufacturers to engage an external third-party body.

#### Phase 4: Development Evidence

For software and hardware, typical evidence includes:

- Requirements specifications with unique identifiers and safety attributes.
- Architecture and design documents, including partitioning and freedom-from-interference arguments.
- Source code under version control, with coding standard compliance (for example MISRA C or MISRA C++).
- Static analysis results, unit and integration test results, structural coverage reports.
- FMEA / FMEDA, fault tree analysis, common cause failure analysis.
- Configuration management and change records.
- Tool classification and qualification evidence for compilers, code generators and test tools.
- Safety manual for any element supplied as a reusable component (describing assumptions, limits and integration rules).

#### Phase 5: Gap Analysis (Pre-assessment)

Many certification bodies offer an optional gap analysis, in which the assessor reviews preliminary documentation and the safety concept and lists missing or weak evidence before the formal assessment begins. This commonly reduces the number of formal findings.

#### Phase 6: Formal Assessment Activities

| Activity | Description |
| --- | --- |
| **Document review** | Check completeness, consistency, traceability and compliance with the normative clauses. |
| **Design review** | Examine architecture, diagnostics, fault reaction, safe state definition. |
| **Type testing** | Laboratory tests on hardware: environmental, EMC, electrical safety, response times, detection capability (for example test pieces for safety scanners). |
| **Software assessment** | Review of code, analysis reports, test coverage, tool qualification and where required sampling of source code. |
| **Fault injection** | Demonstrate that diagnostics detect faults and the system reaches a safe state within the specified fault reaction time. |
| **Witness testing** | The assessor observes validation tests at the manufacturer's site or at a test lab. |
| **Audit** | Process audit of the quality management and functional safety management system, and production audits where production control is in scope. |

Findings are typically classified (for example major, minor, observation). Major findings must be closed before the certificate is issued.

```mermaid
sequenceDiagram
    participant M as Manufacturer
    participant CB as Certification Body
    participant L as Test Laboratory
    M->>CB: Application and scope definition
    CB-->>M: Quotation and certification basis
    M->>CB: Safety plan and preliminary documentation
    CB-->>M: Gap analysis report
    M->>CB: Complete technical file and safety case
    CB->>L: Request type tests
    L-->>CB: Test reports
    CB-->>M: Findings list
    M->>CB: Corrective actions and evidence
    CB-->>M: Certificate and assessment report
    M->>M: Declaration of Conformity and marking
    CB->>M: Periodic surveillance audits
```

#### Phase 7: Certificate, Declaration and Marking

- A **certificate** states the certified product, versions, configuration, standards, claimed integrity (for example SIL 2, PL d) and conditions of use. It is accompanied by an assessment report and usually a safety manual.
- A certificate is **not** automatically a legal declaration of conformity. The manufacturer still issues the DoC covering all applicable legislation and affixes the marking.
- A certificate for a component (for example a safety controller) does not certify the complete robot cell. The integrator must show that the component is used within its certified conditions and that the overall safety function meets the target integrity.

#### Phase 8: Surveillance, Change Management and Renewal

- Certificates carry a validity period and are often tied to periodic surveillance audits. [Inference] Validity of several years with annual surveillance is common, but it varies by scheme.
- Any change to a certified product (new software release, changed hardware component, new tool version) requires an **impact analysis**. Depending on the impact, the assessor may require delta assessment, re-testing or a full re-assessment.
- Over-the-air updates in the field raise the question of whether the safety-relevant partition changed. Isolating certified software from frequently updated software, and cryptographically signing and version-locking the certified partition, are common strategies.

---

### Software Evidence Assessors Look For

| Evidence area | What the assessor checks |
| --- | --- |
| **Requirements traceability** | Bidirectional links from hazard to safety requirement to design element to code to test. |
| **Architecture** | Partitioning, memory and timing isolation, safe state, watchdogs, redundancy, diagnostic coverage, and a justification that non-safety code cannot corrupt safety code. |
| **Coding rules** | Defined subset of the language, rule checker results, documented and justified deviations. |
| **Static analysis** | Absence or justified disposition of defects (for example run-time errors, data flow anomalies). |
| **Testing** | Requirements-based tests, boundary-value tests, fault-injection tests, back-to-back tests for generated code, structural coverage measures consistent with the integrity level (higher levels generally demand stronger coverage criteria such as branch coverage and MC/DC; consult the normative tables of the applicable standard). |
| **Tool confidence** | Tool classification (impact and detection capability), qualification kits, validated tool versions, or compensating checks. |
| **Configuration management** | Baselines, controlled builds, reproducible builds, change control. |
| **Runtime diagnostics** | CPU self-tests, RAM and flash CRC, program flow monitoring, plausibility checks, communication integrity (CRC, sequence counters, timeouts). |
| **Safety manual and integration constraints** | Clear assumptions of use for any reusable safety element. |
| **Cybersecurity** | Threat analysis, secure development lifecycle, hardening, vulnerability handling and the link between security and safety (a compromised safety function is a safety failure). |

For third-party **software components** used in safety functions (an RTOS, a middleware, a motion library), assessors accept: (a) a component already certified to the target integrity with a safety manual, (b) a compliant-item justification, or (c) evidence under IEC 61508-3 Route 3S (assessment of a non-compliant development) or proven-in-use arguments. Open-source frameworks such as ROS 2 are generally not themselves certified to functional safety integrity levels. A typical approach is therefore to keep them outside the safety function, or to use commercially certified derivatives or certified safety middleware where available. [Inference] Specific availability and scopes depend on vendors and versions.

---

### Worked Example 1: Quantifying a Safety Function Budget

A robot cell has a safety function "protective stop when a person enters the monitored zone". It uses a safety laser scanner, a safety PLC and a safe-torque-off drive. For high-demand or continuous operation, the probability of dangerous failure per hour of the whole function can be approximated as the sum of the subsystem contributions:

$$PFH_{SF} \approx \sum_{i} PFH_i$$

| Subsystem | $PFH_i$ (per hour) |
| --- | --- |
| Safety laser scanner | $2.0\times10^{-7}$ |
| Safety PLC | $1.0\times10^{-7}$ |
| STO drive | $3.0\times10^{-7}$ |

$$PFH_{SF} \approx 2.0\times10^{-7} + 1.0\times10^{-7} + 3.0\times10^{-7} = 6.0\times10^{-7}$$

This value lies in the band $10^{-7} \le PFH < 10^{-6}$, which corresponds to **SIL 2** on the PFH criterion in IEC 61508 / IEC 62061 and to **PL d** on the $PFH_D$ criterion in ISO 13849-1.

PFH alone is not sufficient for a claim. The assessor will also verify, for example:

- Architectural constraints (hardware fault tolerance, safe failure fraction for IEC 61508 subsystems; Category, diagnostic coverage and $MTTF_d$ for ISO 13849-1).
- Systematic capability of each element (the software development process rigor).
- Common cause failure measures.
- Response time: sensor detection plus logic plus drive reaction must be shorter than the time that the minimum distance calculation (ISO 13855) assumes.

PFH bands for reference:

| Level | $PFH$ range (per hour) |
| --- | --- |
| SIL 1 | $10^{-6} \le PFH < 10^{-5}$ |
| SIL 2 | $10^{-7} \le PFH < 10^{-6}$ |
| SIL 3 | $10^{-8} \le PFH < 10^{-7}$ |
| SIL 4 | $10^{-9} \le PFH < 10^{-8}$ |
| PL a | $10^{-5} \le PFH_D < 10^{-4}$ |
| PL b | $3\times10^{-6} \le PFH_D < 10^{-5}$ |
| PL c | $10^{-6} \le PFH_D < 3\times10^{-6}$ |
| PL d | $10^{-7} \le PFH_D < 10^{-6}$ |
| PL e | $10^{-8} \le PFH_D < 10^{-7}$ |

---

### Worked Example 2: Certification Path for an Autonomous Mobile Robot

**Example**

A manufacturer builds an AMR that carries pallets in a factory, with a safety laser scanner, a safety PLC, a bumper, emergency stops and a ROS 2-based navigation stack on a non-safety computer.

| Step | Action |
| --- | --- |
| 1 | Define intended use: indoor factory floors, mixed traffic with pedestrians, payload and speed limits. |
| 2 | Determine legislation: Machinery Regulation or Directive depending on placement date, EMC, Radio Equipment (if wireless), AI Act and Cyber Resilience Act applicability; for the US, NRTL listing and OSHA workplace expectations. |
| 3 | Choose standards: ISO 12100, ISO 3691-4, ISO 13849-1, IEC 60204-1, IEC 61496-3, plus ANSI/A3 R15.08 and UL 3100 for North America. |
| 4 | Risk assessment: collisions with persons, crushing at docking stations, loss of localization, loss of communication, battery and charging hazards. |
| 5 | Define safety functions: protective stop, speed limitation by zone, emergency stop, safe load handling. Allocate $PL$ targets (for example PL d for personnel detection). |
| 6 | Architecture: certified safety scanner and safety PLC form the safety channel. The ROS 2 stack is outside the safety function and can only request motion, never override safety limits. |
| 7 | Evidence: FMEDA for custom hardware, safety PLC program verification, validation tests with test pieces and dummies, EMC tests, battery safety tests. |
| 8 | Assessment: third-party body reviews the technical file, witnesses validation tests and issues a certificate or test report. The manufacturer issues the DoC. |
| 9 | Maintenance: every software release is classified (safety partition changed or not) and handled through impact analysis. |

**Output**

Typical deliverables: certificate or test report for the AMR safety functions, DoC, CE/UKCA marking where applicable, NRTL listing mark for the US, user manual with residual risk information, and a technical file retained by the manufacturer.

---

### Worked Example 3: Automated Traceability Gate

Assessors repeatedly raise findings for broken traceability. A script that runs in continuous integration catches gaps before they reach the assessor.

**Example**

`reqs.json`:

```json
[
  {"id": "SR-001", "integrity": "PLd",  "hazard_ids": ["H-01"]},
  {"id": "SR-002", "integrity": "PLd",  "hazard_ids": ["H-02"]},
  {"id": "SR-003", "integrity": "SIL2", "hazard_ids": []}
]
```

`designs.json`:

```json
[
  {"id": "D-01", "implements": ["SR-001"]},
  {"id": "D-02", "implements": ["SR-002"]},
  {"id": "D-03", "implements": ["SR-099"]}
]
```

`tests.json`:

```json
[
  {"id": "T-01", "verifies": ["SR-001"], "result": "pass"},
  {"id": "T-02", "verifies": ["SR-002"], "result": "fail"},
  {"id": "T-03", "verifies": ["SR-003"], "result": "pass"}
]
```

`trace_gate.py`:

```python
#!/usr/bin/env python3
"""Certification-readiness gate: checks bidirectional traceability."""
import json
import sys
from pathlib import Path

SAFETY_LEVELS = {"SIL1", "SIL2", "SIL3", "SIL4", "PLc", "PLd", "PLe"}


def load(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def check(requirements, designs, tests):
    req_ids = {r["id"] for r in requirements}
    implemented = {rid for d in designs for rid in d["implements"]}
    passed = {rid for t in tests if t["result"] == "pass" for rid in t["verifies"]}
    findings = []

    for r in requirements:
        rid = r["id"]
        if rid not in implemented:
            findings.append(("ERROR", rid, "no design element implements this requirement"))
        if rid not in passed:
            findings.append(("ERROR", rid, "no passing test verifies this requirement"))
        if r.get("integrity") in SAFETY_LEVELS and not r.get("hazard_ids"):
            findings.append(("ERROR", rid, "safety requirement has no linked hazard"))

    for d in designs:
        for rid in d["implements"]:
            if rid not in req_ids:
                findings.append(("WARN", d["id"], f"references unknown requirement {rid}"))

    for t in tests:
        if t["result"] != "pass":
            findings.append(("ERROR", t["id"], f"test result is '{t['result']}'"))
        for rid in t["verifies"]:
            if rid not in req_ids:
                findings.append(("WARN", t["id"], f"references unknown requirement {rid}"))

    return findings


def main(argv):
    if len(argv) != 4:
        print("usage: trace_gate.py reqs.json designs.json tests.json")
        return 2
    findings = check(load(argv[1]), load(argv[2]), load(argv[3]))
    for sev, item, msg in findings:
        print(f"{sev:<5} {item:<7} {msg}")
    errors = sum(1 for f in findings if f[0] == "ERROR")
    warns = sum(1 for f in findings if f[0] == "WARN")
    verdict = "READY" if errors == 0 else "NOT READY"
    print(f"Summary: {errors} error(s), {warns} warning(s) -> {verdict}")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
```

**Output**

```text
ERROR SR-002  no passing test verifies this requirement
ERROR SR-003  no design element implements this requirement
ERROR SR-003  safety requirement has no linked hazard
WARN  D-03    references unknown requirement SR-099
ERROR T-02    test result is 'fail'
Summary: 4 error(s), 1 warning(s) -> NOT READY
```

The non-zero exit code makes the CI job fail, blocking a release candidate whose evidence set is incomplete. Real projects usually export this data from a requirements management or ALM tool rather than hand-maintained JSON files. Any such tool used to produce certification evidence may itself fall under tool confidence requirements.

---

### Worked Example 4: Evidence Manifest

A machine-readable manifest makes assessment packages reproducible and reviewable.

**Example**

```yaml
product: amr-x1
release: 2.4.0
git_commit: 3f9c2ab
certification_basis:
  - id: ISO 3691-4
    edition: "2023"
  - id: ISO 13849-1
    edition: "2023"
  - id: IEC 61496-3
    edition: "as agreed with certification body"
safety_functions:
  - id: SF-01
    name: protective stop on person detection
    target: PLd
    elements: [safety_scanner_s1, safety_plc_p1, sto_drive_d1]
evidence:
  - kind: requirements_spec
    path: evidence/requirements/srs-2.4.0.pdf
    sha256: "<hash>"
  - kind: static_analysis
    path: evidence/static/misra-report.xml
    sha256: "<hash>"
  - kind: coverage
    path: evidence/coverage/branch-coverage.html
    sha256: "<hash>"
  - kind: fmeda
    path: evidence/hardware/fmeda-p1.xlsx
    sha256: "<hash>"
  - kind: sbom
    path: evidence/sbom.cdx.json
    sha256: "<hash>"
tools:
  - name: compiler
    version: "pinned in toolchain image 1.4.2"
    classification: "T3 (assumed; confirm per project tool classification)"
    qualification: "vendor qualification kit"
```

Hash values let the assessor verify that the reviewed artifacts are the ones released. The manifest should be generated by the build, not written by hand.

---

### Worked Example 5: CI Pipeline Producing Evidence

**Example**

```yaml
name: certification-evidence
on:
  push:
    tags: ["release-*"]
jobs:
  evidence:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4

      - name: Build in pinned toolchain container
        run: docker run --rm -v "$PWD":/src registry.example.com/toolchain:1.4.2 make -C /src release

      - name: Unit tests with coverage
        run: make test-coverage

      - name: Static analysis with coding standard profile
        run: ./tools/run_static_analysis.sh --profile misra-c-2012 --out evidence/static

      - name: Traceability gate
        run: python tools/trace_gate.py reqs.json designs.json tests.json

      - name: Generate SBOM
        run: syft dir:. -o cyclonedx-json > evidence/sbom.cdx.json

      - name: Archive evidence
        uses: actions/upload-artifact@v4
        with:
          name: evidence-${{ github.ref_name }}
          path: evidence/
```

Key design points:

- The toolchain is pinned in a container, so the exact compiler and analyzer versions are traceable and builds are reproducible.
- Evidence is generated per tagged release, not per developer commit, so each certificate refers to an identifiable baseline.
- The static analysis step needs a rule checker suitable for the chosen coding standard. Some standards' rule texts are licensed separately, so supply them according to the tool vendor's instructions.
- A pipeline is not a substitute for assessor review. It reduces rework and errors in the evidence set.

---

### Choosing a Certification Body

| Criterion | Questions to ask |
| --- | --- |
| **Scope of accreditation or designation** | Is the body accredited (ISO/IEC 17065, 17025, 17020) or notified for the exact standard, product category and procedure needed? Check the accreditation certificate's scope, not just the logo. |
| **Market acceptance** | Does the target market and customer recognize its marks (for example NRTL status for US field listing)? |
| **Domain experience** | Has it assessed similar robotics, mobile or AI-enabled products? Can it assess software at the depth needed? |
| **Capacity and schedule** | What is the current lead time for gap analysis, testing slots and report issuance? |
| **Test facilities** | Does it have EMC, environmental, mechanical and safety sensor test capability in-house or via partners? |
| **Scheme and surveillance terms** | How are changes, surveillance audits and certificate renewals handled? |
| **Impartiality** | Consulting and certification of the same product by the same entity can conflict with impartiality requirements. Clarify separation of roles. |
| **Cost transparency** | Fixed or time-and-materials pricing, cost of re-testing after failures, fees for variants. |

---

### Technical File Checklist (Machinery-Oriented)

- General description of the machine and intended use.
- Overall and detailed drawings, circuit diagrams, control system diagrams.
- Risk assessment documentation and list of essential health and safety requirements and how each is met.
- Standards and specifications used.
- Calculations and test reports (stopping distance, PL/SIL calculations, EMC, electrical safety).
- Software documentation for safety-related control software, including version identification and verification evidence.
- Instructions for use in the required languages.
- Declaration of Conformity and, where applicable, certificates from third parties (EU type-examination certificate, component certificates).
- Production control records and, for series production, procedures that keep manufactured units in conformity.

The technical file is typically retained for a fixed period after the last unit is placed on the market (ten years under the Machinery Directive; confirm retention requirements in the current legal text).

---

### Common Pitfalls

- **Treating a component certificate as a system certificate.** A certified safety PLC does not make the whole cell safe. The integrator's safety function calculation, validation and integration conditions remain the manufacturer's responsibility.
- **Late engagement of the assessor.** Architecture decisions made without assessor input can be expensive to reverse. Early agreement on the certification basis avoids surprises.
- **Unfrozen scope.** Adding variants, features or new sensors mid-assessment extends schedule and cost.
- **Weak traceability.** Missing links between hazards, requirements, code and tests are among the most frequent findings.
- **Unqualified tools.** Using code generators or compilers without a tool confidence argument invites findings at higher integrity levels.
- **Ignoring security.** A safety function that can be tampered with over the network undermines the safety claim, and security evidence is increasingly requested.
- **Ignoring change impact.** Shipping software updates without impact analysis can silently invalidate a certificate.
- **Mixing safety and non-safety code without isolation arguments.** Without freedom from interference, the whole code base must be treated at the highest integrity level.
- **Assuming marks are interchangeable.** CE, UKCA, NRTL listing, CCC and KC are separate regimes with separate rules, though test reports are sometimes reusable via schemes such as the IECEE CB Scheme (for electrical product safety).

---

### Planning Effort and Schedule

**Key Points**

- [Inference] Certification of a new safety-related product with software commonly takes many months from kickoff to certificate, and a significant fraction of that time is spent on evidence preparation rather than assessor activity. Actual durations depend on product complexity, integrity level, evidence maturity and the body's capacity.
- Budget for at least one re-assessment cycle for findings, re-testing after design changes and surveillance costs.
- Start with a gap analysis when the safety concept is novel (for example a new sensing approach or machine learning in a safety role).

---

### Emerging Challenges

| Topic | Issue |
| --- | --- |
| **Machine learning in safety functions** | Established functional safety standards were written for deterministic software. Machinery Regulation 2023/1230 treats certain machine-learning-based safety functions as high-risk requiring third-party assessment. Current approaches include confining ML to non-safety functions, using monitored architectures in which a simple verified safety monitor bounds the ML output, and building structured safety cases (for example in the style of UL 4600). Standards such as ISO/IEC TR 5469 provide guidance, but consensus certification methods are still evolving. |
| **Over-the-air updates** | Frequent updates conflict with the certification model of fixed baselines. Partitioning, signed releases, and pre-agreed change categories with the certification body are common mitigations. |
| **Simulation-based evidence** | Virtual validation can supplement physical tests, but assessors require evidence that the simulator and its models are valid for the claimed purpose. Acceptance varies by body and standard. |
| **Cybersecurity convergence** | Product legislation and standards (Cyber Resilience Act, IEC 62443, RED delegated act) are converging with safety requirements, creating combined assessments. |
| **Continuous compliance** | Automated evidence generation and traceability in CI pipelines aim to shorten assessment cycles, but the assessor's independent judgment cannot be automated away. |
| **Supply chain transparency** | SBOMs and component provenance are increasingly expected, particularly with the Cyber Resilience Act. |

---

### Conclusion

Certification is the structured, evidence-based process by which independent bodies, themselves accredited or designated by authorities, confirm that robotic and automated systems meet safety legislation and standards. Success depends on:

- Scoping early and agreeing the certification basis with the assessor.
- Performing rigorous risk assessment and deriving verifiable safety requirements.
- Isolating safety functions into small, well-evidenced components.
- Maintaining end-to-end traceability and reproducible, controlled builds.
- Treating security, tooling and change management as part of the safety argument.
- Planning for surveillance and re-assessment throughout the product lifecycle.

Engineering teams that automate evidence generation and keep the safety boundary small typically find the assessment process more predictable. Legal and standards details evolve, so confirm requirements against the current official sources before committing to a certification strategy.

**Related Topics**

- Hazard Analysis and Risk Assessment (ISO 12100, HARA, STPA)
- Functional Safety Lifecycle (IEC 61508, ISO 13849-1, IEC 62061)
- Collaborative Robot Safety and Power and Force Limiting
- Safety Case Construction and Goal Structuring Notation
- Tool Qualification and Tool Confidence Levels
- Freedom from Interference and Partitioning Architectures
- Cybersecurity Standards for Industrial Automation (IEC 62443, Cyber Resilience Act)
- AI Safety Assurance for Autonomous Systems (UL 4600, ISO 21448, EU AI Act)
- Medical Robotics Regulation (MDR, FDA pathways, IEC 62304)
- Change Impact Analysis and Delta Certification for Software Updates