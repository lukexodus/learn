## GAMP 5 and 21 CFR Part 11 for Regulated Industries


Regulated industries (pharmaceuticals, biologics, medical devices, blood and tissue products, and some food and dietary supplement manufacturing) must show that the computerized systems controlling and recording GxP-relevant activities are fit for intended use, secure, and produce trustworthy records. PLCs, SCADA/HMI, batch systems, historians, and MES platforms sit at the center of that obligation because they execute critical process steps and generate the electronic batch, alarm, and calibration records that regulators inspect.

Two documents dominate this space:

- **21 CFR Part 11** is a US FDA regulation. It sets the criteria under which electronic records and electronic signatures are considered trustworthy and equivalent to paper records and handwritten signatures.
- **GAMP 5** (*A Risk-Based Approach to Compliant GxP Computerized Systems*, published by ISPE, Second Edition 2022) is an industry good-practice guide. It describes a scalable, risk-based lifecycle for specifying, building, verifying, operating, and retiring computerized systems. It is not a regulation, but regulators widely recognize it as a reasonable way to meet validation expectations.

Part 11 states **what** the controls must achieve. GAMP 5 describes **how** to organize the work so the controls are specified, verified, and kept under control.

**Important Note:** Regulations, guidance editions, and enforcement approaches change, and national requirements differ. Verify the current editions, your applicable predicate rules, and your quality unit's procedures before relying on any statement here. This material is technical education, not legal or regulatory advice.

**Key Points**

- Part 11 applies to electronic records required by FDA **predicate rules** (for example 21 CFR 211 for drugs, 21 CFR 820 for devices) or submitted to FDA, when those records are kept in electronic form instead of, or in addition to, paper.
- Part 11 has three subparts: general provisions (11.1 to 11.3), electronic records (11.10 to 11.70), and electronic signatures (11.100 to 11.300).
- GAMP 5 rests on five key concepts: product and process understanding, a lifecycle approach within the pharmaceutical quality system, scalable lifecycle activities, science-based quality risk management, and leveraging supplier involvement.
- Software and hardware categories in GAMP 5 help scale effort. Standard infrastructure needs far less verification than custom application code.
- PLC and SCADA compliance is achieved at the **system** level: technical controls (access, audit trails, time sync, sequence checks), procedural controls (SOPs, training, change control), and verification evidence (qualification, traceability).
- Vendor claims such as "Part 11 compliant" describe features that **enable** compliance. The regulated company remains responsible for configuring, verifying, and operating the system compliantly.
- Data integrity expectations (ALCOA+) apply to all GxP data, whether or not Part 11 applies in a strict legal sense.
- Behavior of specific products, features, and inspection outcomes varies by vendor, version, configuration, and jurisdiction.

---

### Scope and Regulated Industry Context

| Sector | Principal US regulations (examples) | Typical PLC-related systems |
| --- | --- | --- |
| Pharmaceutical (finished dosage) | 21 CFR 210/211 | Fermenters, granulators, tablet presses, autoclaves, filling lines, HVAC/environmental monitoring, utilities (WFI, clean steam) |
| Active pharmaceutical ingredients | ICH Q7, 21 CFR 211 principles | Reactors, dryers, distillation, clean-in-place skids |
| Biologics and cell/gene therapy | 21 CFR 600 to 680, 21 CFR 211 | Bioreactors, chromatography skids, isolators, cryogenic storage |
| Medical devices | 21 CFR 820 (Quality Management System Regulation, incorporating ISO 13485 by reference; effective February 2026) | Production equipment, sterilizers, test fixtures, quality system software |
| Blood establishments | 21 CFR 606, 21 CFR 640 | Blood processing and storage equipment, blood establishment computer software |
| Nonclinical and clinical studies | 21 CFR 58 (GLP), 21 CFR 312/812 (GCP) | Laboratory automation, environmental chambers |
| Food and dietary supplements | 21 CFR 117 (FSMA), 21 CFR 111 | Process control, pasteurizers, allergen changeover records |

Outside the US, comparable expectations appear in EU GMP Annex 11 and Chapter 4, PIC/S guidance, MHRA data integrity guidance, WHO technical reports, and national GMP rules. Many global companies align to the stricter of the applicable sets.

---

### Regulatory and Guidance Landscape

| Document | Issuer | Relevance |
| --- | --- | --- |
| 21 CFR Part 11 | US FDA | Electronic records and signatures |
| Part 11, Electronic Records; Electronic Signatures: Scope and Application (2003) | US FDA | Narrow interpretation of scope, enforcement discretion, predicate rule emphasis |
| Data Integrity and Compliance With Drug CGMP: Questions and Answers (2018) | US FDA | Defines data integrity expectations, audit trails, shared logins, metadata |
| Computer Software Assurance for Production and Quality Management System Software | US FDA (devices) | Risk-based assurance for production and quality system software |
| EudraLex Volume 4, Annex 11 (Computerised Systems) and Chapter 4 (Documentation) | European Commission | EU GMP expectations for computerized systems and documentation |
| PIC/S PI 011-3 and PI 041-1 | PIC/S | Computerized system inspection aid; data management and integrity good practices |
| GxP Data Integrity Definitions and Guidance for Industry (2018) | UK MHRA | ALCOA+ expectations and data governance |
| GAMP 5, Second Edition (2022) | ISPE | Risk-based lifecycle framework |
| GAMP Good Practice Guides (for example process control systems, IT infrastructure, records and data integrity) | ISPE | Supplementary practices for specific system types |
| ICH Q9(R1) Quality Risk Management, ICH Q10 Pharmaceutical Quality System | ICH | Risk management and quality system context |
| ISA-88, ISA-95, ISA/IEC 62443 | ISA/IEC | Batch control models, enterprise-control integration, industrial cybersecurity |
| ASTM E2500 | ASTM | Risk- and science-based specification, design, and verification of manufacturing systems |

#### Status of Evolving Requirements

Regulatory landscapes are shifting, and several items are version-dependent.

- **FDA computer software assurance for devices.** FDA's computer software assurance guidance for production and quality system software was first issued as final in September 2025, and a version issued on February 3, 2026 supersedes it under the title "Computer Software Assurance for Production and Quality Management System Software." The guidance applies to software used in device production and quality systems, not to software that is itself a medical device or part of one. It endorses a risk-based, least-burdensome approach in which the level of validation effort tracks the risk to product quality and patient safety. Its principles align closely with GAMP 5 critical thinking, although the guidance formally targets the device sector. [computer software assurance production and quality management system software +3](https://fda.gov/regulatory-information/search-fda-guidance-documents/computer-software-assurance-production-and-quality-management-system-software)
- **EU Annex 11 and Annex 22.** The EU and PIC/S jointly published draft revisions of Chapter 4 (Documentation), Annex 11 (Computerised Systems), and a new Annex 22 (Artificial Intelligence) on 7 July 2025. The revised Annex 11 draft grows from a short five-section text into a document with 17 chapters plus a glossary. The public consultation closed on 7 October 2025, and the draft was described as not yet in force with text that may change. [Version-dependent: confirm whether final versions have been adopted and their effective dates before using them as compliance baselines.] [revised eu pic s gmp on documentation computer systems and ai +2](https://www.nsf.org/th/en/life-science-news/revised-eu-pic-s-gmp-on-documentation-computer-systems-and-ai)

---

### Foundational Concepts

| Term | Meaning |
| --- | --- |
| GxP | Collective term for good practice regulations (GMP, GLP, GCP, GDP, and so on) |
| Predicate rule | The underlying FDA regulation that requires a record or signature (for example batch records under 21 CFR 211.188) |
| Computerized system | Equipment or process controlled by software, including the hardware, software, operating environment, people, procedures, and interfaces |
| Computerized system validation (CSV) | Documented evidence that a system consistently does what it is intended to do |
| Computer software assurance (CSA) | A risk-based, critical-thinking approach to gaining confidence in software; emphasizes assurance activities proportional to risk |
| Intended use | The specific regulated functions the system performs, which define validation scope |
| Quality risk management (QRM) | Systematic process for assessing, controlling, communicating, and reviewing risks to quality (ICH Q9) |
| Data integrity | The extent to which data are complete, consistent, accurate, trustworthy, and reliable throughout the data lifecycle |
| Audit trail | Secure, computer-generated, time-stamped record of creation, modification, or deletion of GxP data, preserving original values |
| Metadata | Data that describe other data (for example user, timestamp, reason for change, instrument ID) |

#### ALCOA+ Principles

| Attribute | Expectation | Control example in an automated system |
| --- | --- | --- |
| Attributable | Who created or changed the data, and when | Unique user IDs, audit trail with user and timestamp |
| Legible | Readable for the entire retention period | Validated archive formats, viewers kept available |
| Contemporaneous | Recorded when the activity occurs | Automatic capture, synchronized clocks, no backdating |
| Original | First capture or a certified true copy | Raw data and metadata retained, not just printouts |
| Accurate | Free from errors, reflects what occurred | Calibrated instruments, range checks, verified interfaces |
| Complete (+) | All data including repeats and reprocessing | Disabled deletion, audit trail captures failed or aborted runs |
| Consistent (+) | Chronological sequence consistent | Time synchronization, sequence enforcement |
| Enduring (+) | Preserved for the retention period | Backups, validated archiving, media refresh |
| Available (+) | Retrievable for review and inspection | Indexed archives, tested restore procedures |

---

### 21 CFR Part 11

#### Structure

| Subpart | Sections | Subject |
| --- | --- | --- |
| A, General Provisions | 11.1, 11.2, 11.3 | Scope, implementation, definitions |
| B, Electronic Records | 11.10, 11.30, 11.50, 11.70 | Controls for closed systems, open systems, signature manifestations, signature/record linking |
| C, Electronic Signatures | 11.100, 11.200, 11.300 | General requirements, signature components and controls, controls for identification codes and passwords |

#### Applicability Decision

```mermaid
flowchart TD
    A["Record created, modified, maintained, archived, retrieved or transmitted electronically"] --> B{"Required by a predicate rule or submitted to FDA?"}
    B -- "No" --> C["Part 11 not triggered; apply company data governance and business controls"]
    B -- "Yes" --> D{"Electronic record used in place of paper, or electronic data is the primary GxP record?"}
    D -- "No: paper printout is the complete official record" --> E["Predicate rule governs the paper record; assess carefully whether the printout truly captures all required data and metadata"]
    D -- "Yes" --> F["Part 11 applies"]
    F --> G["Apply 11.10 controls: validation, access, audit trail, sequencing, authority and device checks, training, documentation control"]
    G --> H{"Electronic signatures used?"}
    H -- "No" --> I["Record controls only"]
    H -- "Yes" --> J["Apply 11.50, 11.70, 11.100, 11.200, 11.300"]
    I --> K["Document applicability assessment and justification"]
    J --> K
```

The hybrid case needs care. FDA data integrity expectations indicate that a static printout may not preserve dynamic data (such as chromatographic or time-series data with metadata), so the electronic source data may still be the record. [Inference: whether a given hybrid arrangement satisfies a predicate rule depends on the record content, so document the rationale and involve quality assurance.]

#### Key Definitions (11.3)

| Term | Summary |
| --- | --- |
| Closed system | Access is controlled by the people responsible for the content of the electronic records on the system |
| Open system | Access is not controlled by those responsible for the records (for example, records transmitted across the internet), which requires additional safeguards such as encryption and digital signature standards |
| Electronic record | Any combination of text, graphics, data, audio, pictorial, or other information in digital form created, modified, maintained, archived, retrieved, or distributed by a computer system |
| Electronic signature | Computer data compilation of symbols executed, adopted, or authorized by an individual as the legally binding equivalent of a handwritten signature |
| Digital signature | An electronic signature based on cryptographic methods, using a set of rules and parameters so the identity of the signer and data integrity can be verified |
| Biometrics | A method of verifying identity based on measurement of physical features or repeatable actions unique to the individual |

#### Controls for Closed Systems (11.10)

Paraphrased requirements and typical PLC/SCADA/MES implementations (implementation details vary by product):

| Clause | Requirement (paraphrased) | Typical implementation | Verification evidence |
| --- | --- | --- | --- |
| 11.10(a) | Validate systems to ensure accuracy, reliability, consistent intended performance, and the ability to discern invalid or altered records | Lifecycle per GAMP 5, risk-based IQ/OQ/PQ, traceability matrix | Validation plan and summary report |
| 11.10(b) | Generate accurate and complete copies of records in human-readable and electronic form for inspection | Report generation, export of data with metadata and audit trails | Test of export and print completeness |
| 11.10(c) | Protect records for accurate, ready retrieval throughout the retention period | Backup, validated archive, media refresh, restore tests | Backup logs, periodic restore evidence |
| 11.10(d) | Limit system access to authorized individuals | Role-based access, unique accounts, account lifecycle management, physical security of controllers | Access matrix, account review records |
| 11.10(e) | Use secure, computer-generated, time-stamped audit trails to independently record operator entries and actions that create, modify, or delete records; do not obscure prior values; retain as long as the records | SCADA/MES audit trail with old/new value, user, UTC timestamp, reason | Audit trail tests, audit trail review SOP and records |
| 11.10(f) | Use operational system checks to enforce permitted sequencing of steps and events | ISA-88 phase and state logic, interlocks, permissives, recipe step enforcement | Functional tests of sequence logic, negative tests |
| 11.10(g) | Use authority checks so only authorized individuals can use the system, sign, access operations, alter records, or perform operations | Privilege levels per function (operator, supervisor, engineer, administrator) | Security tests per role |
| 11.10(h) | Use device checks to determine validity of data input or operational instruction sources | Authenticated clients, OPC UA certificates, trusted-node lists, instrument quality flags | Interface and communication tests |
| 11.10(i) | Ensure persons who develop, maintain, or use the system have education, training, and experience | Training matrix, qualification records for integrators and administrators | Training records, vendor qualification |
| 11.10(j) | Establish written policies holding individuals accountable for actions under their electronic signatures | Signature accountability policy, acknowledgment at onboarding | Signed policy records |
| 11.10(k) | Control system documentation (distribution, access, use) and apply revision and change control with an audit trail of changes to documentation | Document management system, version control, change management | Change records, document history |

11.30 requires open systems to use procedures and controls designed to ensure authenticity, integrity, and (as appropriate) confidentiality of records, including additional measures such as document encryption and appropriate digital signature standards.

#### Signature Manifestations and Linking (11.50, 11.70)

Signed electronic records must show:

1. The printed name of the signer
2. The date and time of signing
3. The meaning of the signature (for example review, approval, responsibility, authorship)

These items are subject to the same controls as the record and must appear in human-readable displays and printouts. Signatures must be linked to their records so they cannot be removed, copied, or transferred to falsify another record by ordinary means.

#### Electronic Signature Requirements (11.100, 11.200, 11.300)

| Clause | Requirement (paraphrased) |
| --- | --- |
| 11.100(a) | Each signature is unique to one individual and is not reused by or reassigned to anyone else |
| 11.100(b) | Identity of the individual is verified before the organization assigns or certifies the signature |
| 11.100(c) | Persons using electronic signatures certify to FDA that they are intended to be the legally binding equivalent of traditional handwritten signatures |
| 11.200(a)(1) | Non-biometric signatures use at least two distinct identification components (for example ID code and password) |
| 11.200(a)(1)(i) | During one continuous period of controlled access, the first signing uses all components, and subsequent signings use at least one component executable only by the individual |
| 11.200(a)(1)(ii) | When signings are not in one continuous period, all components are used for each signing |
| 11.200(a)(2) | Signatures are used only by their genuine owners |
| 11.200(a)(3) | Attempted use by anyone other than the owner requires collaboration of two or more individuals |
| 11.200(b) | Biometric signatures are designed so they cannot be used by anyone other than their genuine owners |
| 11.300(a) | Maintain uniqueness of each combined ID code and password |
| 11.300(b) | Periodically check, recall, or revise identification codes and passwords |
| 11.300(c) | Follow loss-management procedures to deauthorize lost, stolen, or compromised tokens and cards and issue replacements |
| 11.300(d) | Use transaction safeguards to prevent unauthorized use and to detect and report attempts at unauthorized use to the security unit and management as appropriate |
| 11.300(e) | Test devices that generate identification codes or passwords (tokens, cards) initially and periodically |

#### Predicate Rules and Enforcement Discretion

FDA's Scope and Application guidance (2003) takes a narrow view of Part 11 scope and describes enforcement discretion for certain provisions (such as some validation, audit trail, copy, and retention requirements) where predicate rules independently require the underlying controls. In practice:

- Predicate rules still require accuracy, reliability, and control of records, so validation and audit trail-like controls are expected in many contexts regardless.
- FDA's 2018 data integrity Q&A states that audit trails for CGMP records are expected to be part of the record and reviewed as part of record review.
- For medical device manufacturers, the CSA final guidance notes that Part 11 applies to electronic records maintained under Part 820, with enforcement discretion for certain Part 11 requirements but not for validation of software used in production or the quality system. [Version-dependent: the guidance was updated in February 2026, so verify the current text.] [hoganlovells](https://www.hoganlovells.com/en/publications/fda-finalizes-computer-software-assurance-guidance-for-production-and-quality-system-software)
- Do not design a compliance strategy that relies on enforcement discretion. Industry practice is to implement Part 11 controls for GxP electronic records.

---

### GAMP 5

#### Purpose and Key Concepts

GAMP 5 provides a framework in which the effort of specification, verification, and control is proportional to the system's impact on patient safety, product quality, and data integrity.

| Key concept | Practical meaning |
| --- | --- |
| Product and process understanding | Specify requirements from understanding critical quality attributes (CQAs) and critical process parameters (CPPs) |
| Lifecycle approach within a quality system | Activities span concept, project, operation, and retirement, governed by the pharmaceutical quality system |
| Scalable lifecycle activities | Scale documentation and testing to risk, complexity, novelty, and supplier maturity |
| Science-based quality risk management | Use ICH Q9 principles to focus on what matters to the patient and the product |
| Leveraging supplier involvement | Use supplier testing, documentation, and quality systems after assessing their adequacy |

The Second Edition places greater emphasis on critical thinking, iterative and agile delivery, leveraging supplier and service-provider evidence, data integrity, and modern technologies such as cloud services and software tools. [Version-dependent: consult the published edition for exact content and terminology.]

#### Lifecycle

```mermaid
flowchart LR
    A["Concept"] --> B["Project"]
    B --> C["Operation"]
    C --> D["Retirement"]
    subgraph P["Project phase activities"]
        direction TB
        P1["Planning: validation plan, supplier assessment, risk assessment"] --> P2["Specification: URS, FS, DS and CS"]
        P2 --> P3["Configuration and coding"]
        P3 --> P4["Verification: testing, IQ, OQ, PQ"]
        P4 --> P5["Reporting and release: validation summary, SOPs, training"]
    end
    B --- P
    C --> O1["Operational controls: change control, periodic review, incident and CAPA, backup and restore, security"]
    D --> R1["Data migration or archival, decommissioning, record retention"]
```

#### Roles and Responsibilities

| Role | Typical responsibilities |
| --- | --- |
| Process owner | Owns the business process and the URS; accountable for fitness for intended use |
| System owner | Responsible for system availability, support, maintenance, and compliance during operation |
| Subject matter experts (SMEs) | Provide process, engineering, automation, laboratory, or IT expertise; perform risk assessments and reviews |
| Quality unit / QA | Approves plans, specifications that affect GxP, risk assessments, qualification, change control, and release; independent oversight |
| Supplier / system integrator | Develops, configures, tests, and documents according to agreed quality requirements |
| IT / OT security | Infrastructure qualification, network and security controls, backup, and access management |
| Project manager | Plans resources, schedule, and deliverables |

#### Software Categories and Hardware Categories

| Category | Description | Examples in automation | Typical rigor |
| --- | --- | --- | --- |
| Software 1 | Infrastructure software | Operating systems, database engines, firmware of standard network devices | Record version, verify installation, manage via IT infrastructure qualification |
| Software 3 | Non-configured product | Vendor utility software or instruments used as supplied without configuration of GxP functions | Verify against requirements; leverage supplier evidence; confirm installation |
| Software 4 | Configured product | SCADA, historian, MES, batch software configured with recipes, tags, alarms, security roles; PLC code assembled from certified library blocks | Supplier assessment, configuration specification, configuration verification, functional testing of GxP-critical configuration |
| Software 5 | Custom application | Custom PLC logic, bespoke SCADA scripts, custom interfaces and calculation code | Full lifecycle: design review, code review, unit and integration testing, functional testing |
| Hardware 1 | Standard hardware components | Off-the-shelf PLC CPUs, I/O modules, HMI panels, switches | Verify identification and installation, supplier quality, calibration where applicable |
| Hardware 2 | Custom-built hardware | Special-purpose control panels, custom electronics | Design specification, design review, acceptance testing |

Most real systems are mixtures. A bioreactor skid may include Hardware 1 (PLC and I/O), Software 1 (firmware, OS), Software 4 (SCADA configured for the process), and Software 5 (custom control sequences). Categorize each component and scale effort accordingly, applying the highest rigor to the custom and configured parts that affect GxP functions. The categories are guidance for scaling and not rigid labels.

#### Quality Risk Management Process

GAMP 5 aligns with ICH Q9 and commonly applies a stepwise approach:

1. **Perform initial risk assessment and determine system impact.** Decide if the system is GxP-relevant and what regulated functions it performs.
2. **Identify functions impacting GxP.** Map requirements to patient safety, product quality, and data integrity.
3. **Perform functional risk assessment and identify controls.** Assess severity, probability, and detectability per function; define controls.
4. **Implement and verify appropriate controls.** Design controls, then verify with proportionate testing.
5. **Review risks and monitor controls.** Reassess on change, incident, or periodic review.

A common quantitative aid is the Failure Mode and Effects Analysis (FMEA) risk priority number:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is probability of occurrence, and $D$ is detectability (higher means harder to detect), each commonly scored on a 1 to 5 scale. The RPN has known limitations (different combinations can yield the same number, and the scale is ordinal), so many organizations prefer a risk class matrix combining severity and probability, with detectability used to adjust priority. Whatever method is chosen, define it in a procedure and apply it consistently.

| Risk level (illustrative) | Typical verification approach |
| --- | --- |
| High | Scripted testing with objective evidence, independent review, negative and boundary tests, possible code review |
| Medium | Limited scripted testing and/or structured unscripted testing with documented results |
| Low | Leverage supplier evidence, ad hoc or exploratory testing, concise documentation |

When statistical confidence is desired for repeatable tests, some organizations use the success-run relationship:

$$n = \frac{\ln(1-C)}{\ln(R)}$$

where $n$ is the number of consecutive successful trials with zero failures, $C$ is the confidence level, and $R$ is the reliability. For $C = 0.95$ and $R = 0.95$, $n = \ln(0.05)/\ln(0.95) \approx 58.4$, so 59 trials. This is an organizational practice rather than a GAMP or Part 11 requirement, and it applies only where repeated trials are meaningful.

#### Specification and Verification

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 440" width="840" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="840" height="440" fill="#ffffff" />
<text x="420" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">V-Model Specification and Verification Mapping (svg_diagram)</text>
<rect x="30" y="60" width="190" height="46" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="125" y="80" text-anchor="middle" fill="#111111">User Requirements</text>
<text x="125" y="96" text-anchor="middle" fill="#111111">Specification (URS)</text>
<rect x="95" y="130" width="190" height="46" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="190" y="150" text-anchor="middle" fill="#111111">Functional</text>
<text x="190" y="166" text-anchor="middle" fill="#111111">Specification (FS)</text>
<rect x="160" y="200" width="190" height="46" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="255" y="220" text-anchor="middle" fill="#111111">Design and Configuration</text>
<text x="255" y="236" text-anchor="middle" fill="#111111">Specification (DS, CS)</text>
<rect x="225" y="270" width="190" height="46" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="320" y="290" text-anchor="middle" fill="#111111">Build, Configure,</text>
<text x="320" y="306" text-anchor="middle" fill="#111111">Code PLC and SCADA</text>
<rect x="425" y="270" width="190" height="46" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="520" y="290" text-anchor="middle" fill="#111111">Module and Unit</text>
<text x="520" y="306" text-anchor="middle" fill="#111111">Testing, Code Review</text>
<rect x="490" y="200" width="190" height="46" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="585" y="220" text-anchor="middle" fill="#111111">Installation Qualification</text>
<text x="585" y="236" text-anchor="middle" fill="#111111">(IQ), Integration Tests</text>
<rect x="555" y="130" width="190" height="46" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="650" y="150" text-anchor="middle" fill="#111111">Operational</text>
<text x="650" y="166" text-anchor="middle" fill="#111111">Qualification (OQ)</text>
<rect x="620" y="60" width="190" height="46" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="715" y="80" text-anchor="middle" fill="#111111">Performance</text>
<text x="715" y="96" text-anchor="middle" fill="#111111">Qualification (PQ, UAT)</text>
<line x1="125" y1="106" x2="160" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="190" y1="176" x2="225" y2="200" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="255" y1="246" x2="290" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="415" y1="293" x2="425" y2="293" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="520" y1="270" x2="555" y2="246" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="585" y1="200" x2="620" y2="176" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="650" y1="130" x2="685" y2="106" stroke="#37474f" stroke-width="2" marker-end="url(#arw)" />
<line x1="220" y1="83" x2="620" y2="83" stroke="#78909c" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="285" y1="153" x2="555" y2="153" stroke="#78909c" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="350" y1="223" x2="490" y2="223" stroke="#78909c" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="420" y="77" text-anchor="middle" font-size="11" fill="#111111">PQ verifies URS</text>
<text x="420" y="147" text-anchor="middle" font-size="11" fill="#111111">OQ verifies FS</text>
<text x="420" y="217" text-anchor="middle" font-size="11" fill="#111111">IQ verifies DS and CS</text>
<rect x="30" y="340" width="780" height="36" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="420" y="363" text-anchor="middle" fill="#111111">Across the lifecycle: risk management, supplier assessment, traceability, change control, Part 11 controls</text>
<rect x="30" y="386" width="780" height="36" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="420" y="409" text-anchor="middle" fill="#111111">Operation: SOPs, training, periodic review, backup and restore, incident and CAPA, retirement</text>
</svg>

Terminology varies across companies. Some use IQ/OQ/PQ, while others use "installation verification," "functional verification," and "user acceptance testing." The mapping above is common but not mandatory, and combined or phased protocols are acceptable when justified.

**Typical Deliverables and Scaling**

| Deliverable | Purpose | Scaling note |
| --- | --- | --- |
| Validation or project quality plan | Defines scope, approach, roles, deliverables, acceptance criteria | Short for low-risk, standard systems |
| Supplier assessment | Evaluates supplier quality system and software development practices | Questionnaire for low risk; audit for critical custom software |
| URS | States what the process needs, including GxP, data integrity, and Part 11 requirements | Required for all GxP systems |
| Risk assessment | Identifies GxP-critical functions and controls | Drives test depth |
| FS, DS, CS | Describes how requirements are met and how the system is configured | Combine documents for simple systems |
| Traceability matrix | Links requirements to specifications, risks, and tests | Often tool-supported |
| Test protocols and reports (IQ, OQ, PQ) | Provide objective evidence of verification | Scripted for high risk; reduced for low risk |
| Validation summary report | Concludes on fitness for intended use, documents deviations | Required |
| SOPs and training | Operational procedures for use, administration, backup, security, change control | Required before release |
| Release record | Formal authorization for GxP use | Required |

#### Supplier Management

- Assess whether the supplier has an appropriate quality management system, development lifecycle, configuration management, defect handling, and support model.
- Leverage supplier factory acceptance testing (FAT) and design documentation when the assessment shows adequate quality and the documents are traceable and reviewable.
- Define the quality agreement or contract expectations: change notification, support response, documentation delivery, and regulatory access to supplier records where required.
- For cloud and software-as-a-service (SaaS) platforms, evaluate shared responsibility, tenant configuration, release management, data location, backup, and exit strategy. Vendor release cycles can force periodic regression assessment.

#### Agile and Iterative Delivery

Iterative development can be compatible with GAMP 5 provided that:

- Requirements and acceptance criteria are controlled, even if refined incrementally.
- Each increment has risk-based verification and traceability.
- Formal qualification and release occur before GxP use, and changes post-release follow change control.

---

### Applying Part 11 and GAMP 5 to PLC and SCADA Systems

#### System Boundary and GxP Impact

A typical architecture spans Level 1 (instruments, PLC), Level 2 (HMI, SCADA, batch), and Level 3 (historian, MES, laboratory systems). Part 11 relevance is concentrated where GxP records are created, stored, signed, or reviewed. The PLC logic usually directly affects product quality by executing critical process parameters and interlocks, so it is within validation scope, even though the PLC may not itself store compliant electronic records.

| Component | Typical GxP role | Part 11 relevance |
| --- | --- | --- |
| PLC application program | Executes process control, interlocks, sequences | Validation and change control; limited direct record creation [Inference: depends on whether the PLC stores batch events or audit data] |
| HMI / SCADA | Operator interface, alarms, recipe handling, setpoint changes | Access control, audit trail, electronic signatures, alarm records |
| Batch / recipe management | Executes ISA-88 recipes, creates batch reports | Electronic batch record, signatures, version control |
| Historian | Stores process data and events | Record retention, data integrity, audit trail of changes to configuration and data |
| MES / eBR | Electronic batch record, weigh and dispense, review by exception | Full Part 11 controls, electronic signatures |
| Engineering workstation | Programming and configuration | Access control, version control, change control; no uncontrolled downloads |
| Time server and network infrastructure | Clock synchronization, secure communication | Data integrity of timestamps, infrastructure qualification |

#### Part 11 Controls and PLC/SCADA Design Features

| Topic | Design considerations (behavior varies by product and version) |
| --- | --- |
| Unique user accounts | Individual accounts at HMI/SCADA, integration with directory services, no shared operator logins |
| Role-based privileges | Operator, supervisor, maintenance, engineer, administrator roles; least privilege |
| Session control | Auto-logoff, lock on inactivity, lockout after repeated failed attempts |
| Password and token policy | Complexity, expiry according to policy, secure reset, deauthorization of lost tokens |
| Electronic signatures at the HMI | Two-component authentication, signature meaning prompt, reason for change, signature stored with record |
| Audit trail | Captures who, what, when, old and new values, and reason; tamper-resistant; cannot be disabled by routine users |
| Time synchronization | Common authoritative time source (NTP or PTP), UTC storage with local display, controlled clock changes |
| Sequence enforcement | State machines, phase permissives, interlocks preventing out-of-order operations |
| Input validity checks | Range limits, plausibility checks, quality flags, redundant sensor comparison, communication watchdogs |
| Data storage and archiving | Store-and-forward during network loss, tested restore, archive readability |
| Alarm and event records | Time-stamped, attributable acknowledgements, controlled shelving and suppression with audit |
| Cybersecurity | Network segmentation, hardening, patch management, malware protection (consider ISA/IEC 62443) |

Some PLC platforms support role-based users and change tracking, while others rely on a single program password or key switch. Where native controls are limited, compensating controls typically include physical access control to cabinets and engineering stations, strong engineering workstation access control, version control with program comparison, and procedural change control. Verify the actual capabilities of the specific hardware and firmware version.

#### PLC Program Change Control

```mermaid
flowchart TD
    A["Change request raised with justification"] --> B["Impact and risk assessment: GxP, data integrity, validation status"]
    B --> C{"Approved by process owner and QA?"}
    C -- "No" --> D["Reject or revise request"]
    C -- "Yes" --> E["Develop change offline in version-controlled project"]
    E --> F["Peer or code review against coding standard"]
    F --> G["Test on simulator or test bench; update specifications"]
    G --> H["Execute regression and change-specific verification per risk"]
    H --> I["QA approval of test results and release"]
    I --> J["Controlled download; compare online program to approved baseline"]
    J --> K["Update documentation, training, and configuration records"]
    K --> L["Close change record; archive baseline"]
```

Emergency changes should follow a documented expedited path with retrospective review and approval. Online edits to running PLCs during production should be controlled, justified, and recorded, because they can bypass offline review and testing.

#### Illustrative Structured Text: Controlled Parameter Write with Event Capture

The following example shows how PLC logic can enforce authority, range, reason, and process-state checks for a critical parameter, and capture both accepted and rejected attempts as events for transfer to a validated audit trail. It is illustrative only. The authoritative audit trail normally resides in a validated system (SCADA, historian, or MES), the user identity is supplied by an authenticated upstream session, and any PLC-resident logic still requires specification, risk assessment, and verification. Implementation details differ across PLC platforms.

**Example**

```pascal
TYPE ST_ParamEvent :
STRUCT
    udiSeq      : UDINT;        (* Monotonic sequence number, detects missing events *)
    dtUtc       : DT;           (* UTC timestamp from a synchronized time source *)
    sUserId     : STRING[32];   (* Authenticated user supplied by upstream session *)
    sTagName    : STRING[40];   (* Parameter identifier *)
    rOldValue   : REAL;
    rNewValue   : REAL;
    iReasonCode : INT;          (* Reason-for-change code chosen by the user *)
    bAccepted   : BOOL;
    iRejectCode : INT;          (* 0 accepted; 1 time invalid; 2 not authorized; 3 out of range;
                                   4 no reason; 5 process state prohibits change *)
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_CriticalParamWrite
VAR_INPUT
    bWriteReq      : BOOL;      (* Write request from HMI or SCADA *)
    rRequested     : REAL;
    rLowLimit      : REAL;      (* Validated engineering limits *)
    rHighLimit     : REAL;
    sUserId        : STRING[32];
    sTagName       : STRING[40];
    iReasonCode    : INT;
    bAuthorized    : BOOL;      (* TRUE only if upstream system validated role and signature *)
    bTimeValid     : BOOL;      (* TRUE if time source is synchronized and healthy *)
    bChangeAllowed : BOOL;      (* Process state permits change, for example not mid-phase *)
    dtUtcNow       : DT;
END_VAR
VAR_IN_OUT
    rCurrent       : REAL;      (* The controlled parameter *)
END_VAR
VAR_OUTPUT
    bAccepted      : BOOL;
    bRejected      : BOOL;
    bEventNew      : BOOL;      (* One-scan pulse: stEvent ready to be collected *)
    stEvent        : ST_ParamEvent;
END_VAR
VAR RETAIN
    udiSeq         : UDINT := 0;
END_VAR
VAR
    rtReq          : R_TRIG;
    iRej           : INT;
END_VAR

rtReq(CLK := bWriteReq);
bEventNew := FALSE;
bAccepted := FALSE;
bRejected := FALSE;

IF rtReq.Q THEN
    iRej := 0;
    IF NOT bTimeValid THEN
        iRej := 1;
    ELSIF NOT bAuthorized THEN
        iRej := 2;
    ELSIF (rRequested < rLowLimit) OR (rRequested > rHighLimit) THEN
        iRej := 3;
    ELSIF iReasonCode = 0 THEN
        iRej := 4;
    ELSIF NOT bChangeAllowed THEN
        iRej := 5;
    END_IF;

    udiSeq := udiSeq + 1;
    stEvent.udiSeq      := udiSeq;
    stEvent.dtUtc       := dtUtcNow;
    stEvent.sUserId     := sUserId;
    stEvent.sTagName    := sTagName;
    stEvent.rOldValue   := rCurrent;
    stEvent.rNewValue   := rRequested;
    stEvent.iReasonCode := iReasonCode;
    stEvent.iRejectCode := iRej;

    IF iRej = 0 THEN
        rCurrent          := rRequested;
        bAccepted         := TRUE;
        stEvent.bAccepted := TRUE;
    ELSE
        bRejected         := TRUE;
        stEvent.bAccepted := FALSE;
    END_IF;
    bEventNew := TRUE;       (* Both accepted and rejected attempts are recorded *)
END_IF;
```

**Output**

For an accepted request from an authorized user with valid time and reason, the parameter changes and an event record is emitted. For a request outside limits, the parameter stays unchanged and an event with reject code 3 is emitted. Gaps in `udiSeq` seen by the collecting system indicate lost events and should raise an alarm. The collecting system must store events with its own integrity protections, because the PLC buffer is volatile or limited in size depending on the platform.

#### Alarm and Event Records

Alarm journals, operator actions, and system events are often part of the batch record or used in batch review. Considerations:

- Record activation, acknowledgement (with user), return to normal, shelving, suppression, and priority changes with timestamps.
- Control alarm limit changes through change control or a signed, audited mechanism, since alarm setpoints can protect product quality.
- Define review-by-exception rules for alarm and audit trail review in SOPs, and train reviewers.

#### Backup, Archiving, and Business Continuity

| Topic | Practice |
| --- | --- |
| PLC and HMI program backup | Store approved baselines under version control; verify restore on test hardware; keep checksums |
| SCADA/historian backup | Scheduled, monitored backups; periodic restore tests documented |
| Archive | Validated process to archive records with metadata and audit trails; confirm long-term readability, including viewer software |
| Retention | Follow predicate rule periods (for example, 21 CFR 211.180 requires batch records to be kept for at least one year after the batch expiration date) and company policy |
| Disaster recovery | Defined recovery time and recovery point objectives, tested procedures, manual workaround procedures |
| Data migration | Verify completeness and accuracy, preserve metadata and audit trails, document equivalence |

---

### EU Annex 11 and Cross-Regime Comparison

The current Annex 11 (2011) covers risk management, personnel, suppliers and service providers, validation, data, accuracy checks, data storage, printouts, audit trails, change and configuration management, periodic evaluation, security, incident management, electronic signatures, batch release, business continuity, and archiving. The draft revision expands depth on topics such as supplier oversight, cybersecurity, and AI interplay with Annex 22. [Version-dependent: see the status note above.]

| Topic | 21 CFR Part 11 | EU Annex 11 (2011 text) | GAMP 5 |
| --- | --- | --- | --- |
| Nature | US regulation | EU GMP guideline | Industry guidance |
| Risk basis | Implied through enforcement discretion and predicate rules | Explicit risk management throughout lifecycle | Central principle (QRM) |
| Validation | 11.10(a) | Clause 4 | Detailed lifecycle and deliverables |
| Audit trail | 11.10(e), required for record changes | Clause 9, risk-based consideration with review | Guidance on design and review |
| Electronic signature | Subpart C, with certification to FDA | Clause 14, equivalence to handwritten signatures | Practical implementation guidance |
| Supplier role | Not explicitly addressed | Clause 3 | Detailed supplier assessment and leverage |
| Periodic review | Not explicit | Clause 11 | Operational phase guidance |
| Data storage and archiving | 11.10(b), 11.10(c) | Clauses 7, 17 | Archiving and retention guidance |

Companies operating in both regions typically adopt a single system design that satisfies the more demanding elements of both, then document regional justifications.

---

### Operational Phase

| Activity | Description | Frequency |
| --- | --- | --- |
| Periodic review | Evaluate whether the validated state is maintained: changes, incidents, deviations, access, audit trail review outcomes, security patches, performance | Risk-based, often annual or biennial |
| Audit trail review | Review of GxP-relevant audit trail entries as part of record review, using risk-based sampling or review by exception | Per batch or periodic per SOP |
| User access review | Verify accounts, roles, and leavers | Periodic, for example quarterly |
| Change control | Assess, approve, implement, verify, and document all changes | Event-driven |
| Incident, deviation, and CAPA | Investigate and correct system failures and data integrity events | Event-driven |
| Calibration and preventive maintenance | Instruments and hardware that feed GxP data | Per schedule |
| Security patching | Evaluate and apply patches with risk-based testing | Per policy |
| Backup and restore testing | Prove recoverability | Periodic |
| Retirement | Archive or migrate data, decommission, retain access to legacy records | End of life |

---

### Worked Example: Bioreactor Control System

**Scenario**

A biopharmaceutical site installs a 2,000 L single-use bioreactor skid controlled by a PLC. The skid has local HMI. Supervisory control and batch recording are provided by SCADA and a historian that supports electronic batch records. Operators sign electronic batch steps at the SCADA station. Critical process parameters are pH, dissolved oxygen, temperature, and agitation.

**Step 1: Initial risk assessment and Part 11 applicability**

The system directly controls CPPs for a drug substance, so it is GxP direct-impact. Batch records are electronic, and electronic signatures are used, so Part 11 applies to the SCADA and historian functions. The PLC executes control logic and generates events but does not independently store the batch record. [Inference: this boundary should be confirmed in the system architecture and URS.]

**Step 2: Categorization**

| Component | Category |
| --- | --- |
| PLC CPU, I/O, HMI panel | Hardware 1 |
| PLC firmware, Windows OS, database engine | Software 1 |
| SCADA/historian platform | Software 4 (configured) |
| Library function blocks for PID, valves, motors | Software 4 (configured) or 3, per supplier documentation |
| Custom pH cascade and feed sequencing | Software 5 (custom) |
| Custom SCADA scripts for calculations | Software 5 (custom) |

**Step 3: Functional risk assessment (illustrative)**

| ID | Failure mode | S | O | D | RPN | Controls | Residual (S x O x D) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| F1 | Unauthorized or undocumented change of pH setpoint | 5 | 3 | 4 | 60 | Role-based access, reason-for-change, audit trail, PLC range check, audit trail review | 5 x 2 x 2 = 20 |
| F2 | Audit trail disabled or incomplete | 5 | 2 | 4 | 40 | Protected configuration, admin segregation, periodic audit trail configuration check | 5 x 1 x 2 = 10 |
| F3 | Clock drift causing inconsistent timestamps | 3 | 3 | 3 | 27 | NTP/PTP synchronization, time-health alarm, rejection logic | 3 x 1 x 2 = 6 |
| F4 | Historian data loss during network outage | 4 | 3 | 3 | 36 | Store-and-forward buffering, gap detection, alarm | 4 x 2 x 2 = 16 |
| F5 | HMI screen layout color preference | 1 | 2 | 1 | 2 | None required | 2 |

Using the illustrative thresholds (RPN of 40 or more is high, 20 to 39 is medium, below 20 is low):

- F1 and F2 are high: scripted OQ tests with negative cases and independent review.
- F3 and F4 are medium: structured testing, including simulated network outage and time-source failure.
- F5 is low: no formal test.

**Step 4: Verification strategy**

| Activity | Evidence |
| --- | --- |
| Supplier assessment of skid builder and SCADA vendor | Questionnaire and audit report; reliance on FAT documented as leveraged |
| Hardware and installation verification | IQ: model and serial numbers, firmware versions, wiring, instrument calibration certificates |
| PLC code review and module testing | Review checklist against coding standard, simulation results for custom sequences |
| OQ: security | Role-based tests, lockout tests, password policy, session timeout |
| OQ: audit trail | Change setpoint, alarm limit, recipe parameter, and confirm audit trail contents including old and new values, user, UTC time, reason |
| OQ: electronic signatures | Signature requires two components, meaning displayed, signature linked to the record, wrong credentials rejected |
| OQ: control functions | Alarm response, interlocks, sequence permissives, out-of-range rejection |
| OQ: data and records | Report completeness, export with metadata, outage store-and-forward, backup and restore |
| PQ | Execution of representative runs (for example engineering or placebo batches) demonstrating performance against the URS |
| Summary report | Deviations, resolution, residual risks, release authorization |

**Sample OQ test case**

| Field | Content |
| --- | --- |
| Test ID | OQ-AT-004 |
| Requirement | URS-12: Changes to CPP setpoints shall be attributable and recorded with reason |
| Risk reference | F1 |
| Preconditions | Logged in as user with Supervisor role; bioreactor in idle state |
| Steps | 1. Change pH setpoint from 7.00 to 7.10 with reason code "Process optimization." 2. Attempt the same change with an Operator account. 3. Attempt to enter 9.50 (outside limit). 4. Open the audit trail and filter by the tag. |
| Expected results | Step 1 accepted and logged with user, UTC time, old 7.00, new 7.10, reason. Step 2 rejected and attempt logged. Step 3 rejected by range check and logged. Audit entries cannot be edited by any user role. |
| Evidence | Screenshots or exported audit records, signed and dated by tester and reviewer |

**Output**

| Result | Conclusion |
| --- | --- |
| Part 11 mapping | Each 11.10 and Subpart C control traced to a requirement, a design element, and a test or procedure |
| Residual risk | All functions at low residual level; high-risk functions verified with scripted tests |
| Release | System released for GxP use after approved summary report, SOPs, and training |
| Operation | Annual periodic review, quarterly access review, per-batch audit trail review by exception |

---

### Common Inspection Findings and Mitigations

| Finding pattern | Why it matters | Mitigation |
| --- | --- | --- |
| Shared or generic logins on HMI or engineering stations | Breaks attributability | Individual accounts; badge or token-based fast login for shop-floor operators with additional controls |
| Audit trail disabled, not reviewed, or editable by administrators | Undermines data integrity | Lock configuration, segregate duties, include audit trail review in batch record review SOP |
| Uncontrolled PLC or SCADA changes | Unvalidated state | Version control, program comparison against approved baseline, change control, restricted engineering access |
| Unsynchronized or manually changed clocks | Inconsistent records | Authoritative time source, controlled clock change procedure, time-health monitoring |
| Reliance on printouts that omit metadata | Incomplete records | Retain electronic source data, define certified copies |
| Vendor "Part 11 compliant" claim accepted without verification | Compliance gap | Verify configuration and operation in your environment |
| No tested restore of backups | Data loss risk | Periodic restore tests with documented results |
| Over-validation of low-risk features | Wasted effort, obscures critical controls | Risk-based scaling with documented rationale |
| Under-validation of custom code | Hidden defects | Code review, unit tests, traceability for Software 5 |
| Signatures without meaning or without linkage | Non-compliant signed records | Configure signature manifestation and test linkage |
| Legacy system with no gap assessment | Unknown compliance status | Perform gap assessment, remediate or apply compensating controls with a documented plan |

---

### Best Practices

- Write the URS to include explicit data integrity, Part 11, and cybersecurity requirements, so they are testable.
- Establish the GxP boundary of each system and interface early, and verify interfaces that carry GxP data.
- Define the audit trail review process (what, who, when, how) before go-live, because the technical audit trail alone does not satisfy the expectation.
- Use risk to focus verification, and document the rationale, so reviewers and inspectors can follow the decisions.
- Keep PLC code under version control with a coding standard, peer review, and controlled release.
- Treat time synchronization and account management as GxP-critical infrastructure.
- Combine supplier evidence with targeted user verification, and avoid duplicating testing that has been shown to be reliable.
- Plan data retention and archive readability for the full retention period at project start.
- Review regulatory updates regularly, especially evolving EU Annex 11 and Annex 22 status and FDA guidance on software assurance, and manage impact through change control.

---

**Conclusion**

21 CFR Part 11 defines the conditions under which electronic records and signatures are trustworthy and equivalent to paper, and GAMP 5 supplies a practical, risk-based lifecycle for achieving and maintaining that state in computerized systems. For PLC-based automation in regulated industries, compliance depends on combining technical controls (unique accounts, role-based authority, audit trails, synchronized time, sequence enforcement, secure archiving), procedural controls (change control, periodic review, audit trail review, training), and proportionate verification evidence traced from requirements through risk assessment to testing. Applying critical thinking to scale effort to risk, leveraging qualified suppliers, and keeping pace with evolving guidance allows companies to protect patients and data integrity while avoiding unnecessary documentation burden.

**Related Topics**

- ALCOA+ data governance programs and data integrity risk assessments
- Audit trail design, review strategies, and review by exception
- Electronic batch records and ISA-88 recipe management
- Industrial cybersecurity for GxP environments (ISA/IEC 62443)
- IT infrastructure qualification, virtualization, and cloud validation
- Equipment qualification and ASTM E2500 verification approaches
- Computer software assurance for medical device production and quality systems
- EU GMP Annex 11, Chapter 4, and Annex 22 on artificial intelligence
- Validation of AI and machine learning models in GxP contexts
- Supplier audits and quality agreements for automation vendors
- Legacy system gap assessment and remediation
- Process analytical technology (PAT) data integration and continuous manufacturing control