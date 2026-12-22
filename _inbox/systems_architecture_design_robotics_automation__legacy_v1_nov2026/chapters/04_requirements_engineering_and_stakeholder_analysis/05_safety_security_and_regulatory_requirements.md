## Safety, Security and Regulatory Requirements


Safety, security, and regulatory requirements define the obligations a system must satisfy to avoid unacceptable harm, resist malicious or accidental compromise, and conform to applicable law and mandatory standards. In robotics and automation they are often the most consequential requirement classes: they can override performance and cost preferences, define architectural partitioning, set verification and documentation effort, and determine whether a product may legally be placed on the market or operated at a site. **Safety** concerns freedom from unacceptable risk of harm to people, property, or the environment arising from system behavior, including faults and foreseeable misuse. **Security** concerns protection of the system and its data against unauthorized access, tampering, disruption, and disclosure. **Regulatory requirements** are externally imposed legal, statutory, or mandatory-standard obligations, distinct from voluntary stakeholder preferences. The three interact strongly: a security breach can cause a safety hazard, and regulations often mandate specific safety and security processes and evidence.

Principal references include ISO 12100 (machinery risk assessment and reduction), ISO 10218-1 and ISO 10218-2 (industrial robots and robot systems), ISO/TS 15066 (collaborative robot operation), ISO 13849-1 and ISO 13849-2 (safety-related parts of control systems), IEC 62061 and IEC 61508 (functional safety), ISO 13855 (positioning of safeguards), ISO 3691-4 (driverless industrial trucks), ANSI/RIA R15.08 (industrial mobile robots), ISO 13482 (personal care robots), ISO 21448 (SOTIF), ANSI/UL 4600 (autonomous product safety cases), IEC 62443 (industrial automation and control system security), ISO/SAE 21434 (road vehicle cybersecurity), NIST SP 800-82 (operational technology security), NIST Cybersecurity Framework, ISO/IEC 27001 (information security management), IEC 60204-1 (electrical equipment of machines), and ISO/IEC/IEEE 29148 and 15288 (requirements and life cycle processes). Regional instruments include the EU Machinery Regulation (EU) 2023/1230, the EU Machinery Directive 2006/42/EC (being superseded), the EU AI Act, the EU Cyber Resilience Act, the EU Radio Equipment Directive, OSHA requirements and state regulations in the United States, and equivalent national regimes. Applicability, application dates, and interpretation depend on jurisdiction, product, and contract, so the current text of each instrument and the advice of qualified specialists must be confirmed.

### Purpose and Position in the Lifecycle

**Key Points**

- **Derive from hazards, threats, and law**: These requirements originate from hazard analysis, threat modeling, and regulatory mapping rather than solely from stakeholder statements.
- **Establish early**: Safety and security concepts constrain architecture. Retrofitting them after design freeze forces lower-order controls and costly rework.
- **Non-negotiable constraints**: Legal obligations and safety-critical requirements are not traded away for schedule or performance, though the means of meeting them are design choices.
- **Continuous obligations**: They span development, production, deployment, operation, maintenance, updates, and decommissioning.
- **Evidence-bearing**: Each requirement needs verification and validation evidence, traced and configuration-controlled, to support conformity assessment, audits, and safety and security cases.

### Core Definitions

| Term | Definition |
| --- | --- |
| Harm | Physical injury or damage to health of people, or damage to property or the environment |
| Hazard | Potential source of harm |
| Hazardous situation | Circumstance in which a person, property, or environment is exposed to a hazard |
| Risk | Combination of the probability of occurrence of harm and the severity of that harm |
| Tolerable / acceptable risk | Risk accepted in a given context based on societal values and legal frameworks |
| Residual risk | Risk remaining after protective measures |
| Safety function | Function whose failure can increase risk, and whose purpose is to reduce it |
| Safety requirement | Requirement that implements or supports a safety function or limits hazard exposure |
| Performance Level (PL) | Discrete level (a to e) specifying the ability of safety-related control parts to perform a safety function (ISO 13849) |
| Safety Integrity Level (SIL) | Discrete level (1 to 4 in IEC 61508, 1 to 3 in IEC 62061) of integrity for a safety function |
| Safe state | Condition in which the system poses no unacceptable risk |
| Foreseeable misuse | Use not intended by the designer but resulting from readily predictable human behavior |
| Threat | Potential cause of an unwanted security incident |
| Vulnerability | Weakness that a threat can exploit |
| Security requirement | Requirement to protect confidentiality, integrity, availability, authenticity, or accountability |
| Security Level (SL) | Level of protection in IEC 62443 (SL 1 to 4), as target, capability, or achieved |
| Zone / conduit | IEC 62443 concepts: a grouping of assets with common security needs, and the communication paths between zones |
| Conformity assessment | Demonstration that specified requirements are fulfilled (self-declaration, third-party assessment, certification) |
| Harmonized standard | Standard whose application provides presumption of conformity with essential legal requirements in the EU |
| Essential health and safety requirements | High-level legal requirements that a product must satisfy under EU product legislation |
| Safety case / assurance case | Structured argument, supported by evidence, that a system is acceptably safe (or secure) in a defined context |

### Relationship Among Safety, Security, and Regulation

```mermaid
flowchart TD
    REG[Regulatory Requirements<br/>Law, mandatory standards, permits] --> SAF[Safety Requirements]
    REG --> SEC[Security Requirements]
    HAZ[Hazard Analysis<br/>HARA, PHA, FMEA, STPA] --> SAF
    THR[Threat Analysis<br/>Threat modeling, TARA] --> SEC
    SEC <-->|Security can cause hazards<br/>Safety measures need protection| SAF
    SAF --> ARCH[Architecture Decisions<br/>Partitioning, redundancy, safe states]
    SEC --> ARCH
    ARCH --> VV[Verification and Validation]
    VV --> CASE[Safety and Security Cases<br/>Conformity evidence]
    REG -.->|Evidence and documentation demands| CASE
```

**Key Points**

- **Security-informed safety**: A compromised controller, altered safety parameters, or spoofed sensor input can defeat safety functions. Safety analysis should consider credible attack scenarios where they can lead to hazards.
- **Safety-informed security**: Security controls must not defeat safety behavior (for example, a lockout after failed authentication must not prevent an emergency stop or safe recovery).
- **Different failure models**: Safety analysis addresses random and systematic faults and accidents, while security addresses intentional adversaries who adapt. Probability estimates for attacks are less stable than for random failures.
- **Regulatory overlay**: Regulations impose process, documentation, and market-access conditions on both, and increasingly require them together (for example, cybersecurity essential requirements for products with digital elements).

### Illustration

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" font-family="sans-serif" font-size="12">
<title>Safety, Security, and Regulatory Interaction (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Safety, Security, and Regulatory Interaction (svg_diagram)</text>
<circle cx="240" cy="180" r="120" fill="#fee2e2" fill-opacity="0.7" stroke="#991b1b" stroke-width="2" />
<circle cx="400" cy="180" r="120" fill="#dbeafe" fill-opacity="0.7" stroke="#1e3a8a" stroke-width="2" />
<ellipse cx="320" cy="300" rx="200" ry="90" fill="#fef9c3" fill-opacity="0.6" stroke="#854d0e" stroke-width="2" />
<text x="185" y="150" text-anchor="middle" font-weight="bold">Safety</text>
<text x="185" y="168" text-anchor="middle" font-size="11">Hazards, safe states,</text>
<text x="185" y="183" text-anchor="middle" font-size="11">integrity levels</text>
<text x="455" y="150" text-anchor="middle" font-weight="bold">Security</text>
<text x="455" y="168" text-anchor="middle" font-size="11">Threats, access control,</text>
<text x="455" y="183" text-anchor="middle" font-size="11">integrity, updates</text>
<text x="320" y="190" text-anchor="middle" font-size="11">Overlap:</text>
<text x="320" y="205" text-anchor="middle" font-size="11">attack-induced hazards,</text>
<text x="320" y="220" text-anchor="middle" font-size="11">safe secure updates</text>
<text x="320" y="325" text-anchor="middle" font-weight="bold">Regulatory and Standards Obligations</text>
<text x="320" y="343" text-anchor="middle" font-size="11">Law, conformity assessment, documentation, market access</text>
</svg>

### Safety Requirements

#### Sources of Safety Requirements

| Source | Contribution |
| --- | --- |
| Hazard identification and risk assessment | Hazards, hazardous situations, required risk reduction, safety functions |
| Applicable product and application standards | Prescriptive requirements (guarding, emergency stop, speed limits, marking) |
| Stakeholder needs and concept of operations | Operating modes, interventions (clearing jams, teaching, maintenance), user classes |
| Operational design domain | Conditions of validity, boundary and exit behavior |
| Foreseeable misuse analysis | Design measures against predictable misuse and defeat of safeguards |
| Incident, near-miss, and field data | Lessons from analogous systems |
| Regulatory essential requirements | High-level goals that require specific implementation |

#### Risk Assessment and Reduction Process

ISO 12100 defines an iterative process: determine the limits of the machinery (use, space, time), identify hazards, estimate risk, evaluate risk, and reduce risk until it is acceptable, then re-evaluate for new hazards introduced by the measures.

```mermaid
flowchart TD
    A[Determine Limits of Machinery<br/>Use, space, time, foreseeable misuse] --> B[Identify Hazards and Hazardous Situations]
    B --> C[Estimate Risk<br/>Severity, exposure, probability, avoidance]
    C --> D[Evaluate Risk]
    D --> E{Risk Acceptable?}
    E -- No --> F[Risk Reduction<br/>1 Inherently safe design<br/>2 Safeguarding<br/>3 Information for use]
    F --> G[Verify Measures, Check for New Hazards]
    G --> C
    E -- Yes --> H[Document Assessment and Residual Risk]
```

**Hierarchy of protective measures** (three-step method):

1. **Inherently safe design**: Eliminate the hazard or reduce risk through design (limited forces and speeds, energy limitation, removal of pinch points, safe geometry).
2. **Safeguarding and complementary protective measures**: Guards, interlocks, light curtains, area scanners, safety-rated monitored stop, speed and separation monitoring, power and force limiting, emergency stop, enabling devices.
3. **Information for use**: Warnings, markings, procedures, training, and protective equipment. This step must not substitute for feasible measures in steps 1 and 2.

#### Risk Estimation Parameters

Risk graph approaches used in functional safety standards typically consider the following parameters. Exact definitions and category boundaries come from the applicable standard.

| Parameter | Meaning | ISO 13849-1 Risk Graph Categories |
| --- | --- | --- |
| S | Severity of injury | S1 slight (normally reversible), S2 serious (normally irreversible, including death) |
| F | Frequency and/or duration of exposure | F1 seldom to less often or short, F2 frequent to continuous or long |
| P | Possibility of avoiding the hazard or limiting harm | P1 possible under specific conditions, P2 scarcely possible |

The graph maps the combination to a **required Performance Level** ($PL_r$) from a to e. IEC 62061 and IEC 61508 use analogous approaches to determine required SIL, with quantitative targets on the probability of dangerous failure per hour (PFH):

| Integrity Level (continuous or high-demand mode) | Target PFH range (per hour), IEC 61508 |
| --- | --- |
| SIL 1 | $\ge 10^{-6}$ to $< 10^{-5}$ |
| SIL 2 | $\ge 10^{-7}$ to $< 10^{-6}$ |
| SIL 3 | $\ge 10^{-8}$ to $< 10^{-7}$ |
| SIL 4 | $\ge 10^{-9}$ to $< 10^{-8}$ |

| Performance Level | Average probability of dangerous failure per hour (ISO 13849-1) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

The ranges above reflect the published tables of these standards as generally cited, and the current editions should be consulted for authoritative values and for the additional criteria (category, diagnostic coverage, mean time to dangerous failure of channels, common cause failure measures, and systematic capability) that PL and SIL claims also require.

#### Architectural Categories and Fault Tolerance

ISO 13849-1 defines structural categories (B, 1, 2, 3, 4) with progressively stronger fault-handling properties: basic principles, well-tried components, periodic testing, single-fault tolerance with detection where reasonably practicable, and fault accumulation resistance with high diagnostic coverage. Safety architecture requirements therefore state category, diagnostic coverage, and component reliability targets, not merely a PL label. In IEC 61508 and IEC 62061, the analogous concepts are hardware fault tolerance, safe failure fraction, and systematic capability.

For redundant channels with common cause failures, the beta-factor model approximates dangerous failure of a 1-out-of-2 architecture as:

$$PFH_{1oo2} \approx (1-\beta)^2 \, \lambda_D^2 \, T_1 + \beta \, \lambda_D$$

where $\lambda_D$ is the dangerous failure rate per channel, $T_1$ is the proof-test or mission interval, and $\beta$ is the common cause fraction. This is a simplified approximation from functional safety practice; the applicable standard's calculation method governs certified claims. [Inference] The dominant term is typically the common cause contribution, which is why diversity and separation requirements matter as much as raw component reliability.

#### Categories of Safety Requirements in Robotics and Automation

| Category | Illustrative Requirement | Typical Verification |
| --- | --- | --- |
| Emergency stop | "The system shall provide an emergency stop function that removes energy from hazardous motion (stop category 0 or 1) in all modes." | Test, inspection, timing measurement |
| Protective stop | "A protective stop input shall bring all axes to a stop within a stated time, worst case." | Stopping time and distance test |
| Safe torque off / safe stop | "The drive shall support a safe torque off function meeting the required PL/SIL." | Component certification review, test |
| Safety-rated speed and position limits | "Tool center point speed shall be limited by safety-rated monitoring to the specified value in collaborative mode." | Safety function validation |
| Presence sensing / zone protection | "Entry into the monitored zone shall trigger a protective stop before the person reaches the hazard, per the calculated separation distance." | Distance calculation, test with test pieces |
| Collaborative operation limits | "Contact forces and pressures shall not exceed specified limits for the body regions considered." | Biomechanical measurement, analysis |
| Interlocking and guarding | "Access to the hazard zone through interlocked guards shall prevent hazardous motion until the guard is closed and reset." | Inspection, functional test, defeat test |
| Mode selection and access control | "Reduced-speed teach mode shall require an enabling device and key-controlled mode selection." | Demonstration, inspection |
| Safe restart and reset | "Restart after a protective stop shall require a deliberate reset outside the hazard zone." | Test |
| Fault reaction | "Detection of a safety-related fault shall cause transition to a defined safe state and prevent restart until cleared." | Fault injection |
| Software safety | "Safety-related software shall be developed to the required integrity level, with defined coding and verification practices." | Process audit, static analysis, test coverage evidence |
| Mobile robot safeguarding | "The vehicle shall detect persons in its path and reduce speed or stop within speed-dependent protective fields." | Test per applicable standard |
| Stability and load handling | "The mobile manipulator shall not tip over under specified payload, acceleration, and slope conditions." | Analysis, tilt tests |
| Marking and information | "Residual risks shall be indicated by markings and addressed in the operating instructions." | Inspection |

Numeric values are supplied by hazard analysis and the applicable standards, not by these illustrative statements.

#### Safety Requirement Attributes

Beyond the general requirement attributes, safety requirements should carry:

- **Hazard reference**: Link to the hazard(s) and hazardous situation(s) that the requirement mitigates.
- **Integrity target**: Required PL, SIL, or other integrity level, and the demand mode.
- **Safe state definition**: Target condition and time to reach it.
- **Operating modes and conditions of applicability**.
- **Independence requirements**: Separation from non-safety functions and from the function being monitored.
- **Verification method and required independence of the verifier**.
- **Assumptions and limitations**: Conditions on which the argument depends (for example, maximum approach speed).

#### Safety Requirements for Learning-Enabled and Autonomous Functions

- **Bound the domain**: Specify the operational design domain and required behavior on domain exit.
- **Independent safety envelope**: Use a deterministic safety function or monitor whose correctness does not depend on the learned component, with certification credit dependent on the standard and assessor. [Inference]
- **Performance limitations (SOTIF)**: ISO 21448 addresses hazards from functional insufficiencies and reasonably foreseeable misuse, including perception limitations, without a system fault. Requirements should address triggering conditions and acceptance criteria for residual risk from insufficiencies.
- **Error asymmetry**: State unacceptable errors (missed detection of a person) separately from tolerable ones (conservative stops), with separate targets.
- **Data-related requirements**: Representativeness, labeling quality, and monitoring for drift.
- **Traceability and logging**: Record inputs and decisions relevant to incident reconstruction.

### Security Requirements

#### Security Objectives

| Objective | Meaning in Industrial and Robotic Context |
| --- | --- |
| Confidentiality | Protecting proprietary process data, recipes, models, and personal data |
| Integrity | Preventing unauthorized modification of code, parameters, safety configuration, models, and commands |
| Availability | Maintaining operation despite attacks, including denial of service |
| Authenticity | Ensuring that users, devices, software, and messages are genuine |
| Accountability / non-repudiation | Attributing actions to identities through logging |
| Resilience and recoverability | Detecting incidents and restoring a known good state |

In operational technology, **availability and integrity commonly take priority over confidentiality**, and patching or scanning practices from enterprise IT may be unsuitable for real-time control systems.

#### Threat and Risk Analysis

| Activity | Description |
| --- | --- |
| Asset identification | Controllers, safety PLCs, drives, sensors, HMIs, gateways, fleet servers, cloud services, engineering workstations, models, credentials |
| Threat modeling | STRIDE (spoofing, tampering, repudiation, information disclosure, denial of service, elevation of privilege), attack trees, or attack-defense trees |
| Vulnerability assessment | Design review, component analysis, penetration testing, software composition analysis |
| Security risk assessment | Likelihood and impact rating per IEC 62443-3-2 or ISO/SAE 21434 style TARA, with security level targets |
| Attack path analysis | Realistic sequences from entry points to safety- or mission-relevant assets |

Impact assessment should include safety impact, operational impact, financial impact, and privacy impact.

#### Zones, Conduits, and Security Levels

IEC 62443 organizes the system into **zones** (groups of assets with common security requirements) connected by **conduits** (controlled communication channels). Each zone receives a **target security level** (SL-T), and the design must achieve capability (SL-C) meeting it, verified as achieved (SL-A). The foundational requirements are:

| Foundational Requirement | Abbreviation | Focus |
| --- | --- | --- |
| Identification and authentication control | FR 1 | Verify identity of users, processes, devices |
| Use control | FR 2 | Enforce assigned privileges |
| System integrity | FR 3 | Prevent unauthorized manipulation |
| Data confidentiality | FR 4 | Protect information at rest and in transit |
| Restricted data flow | FR 5 | Segment the network and control flow |
| Timely response to events | FR 6 | Log, monitor, and respond |
| Resource availability | FR 7 | Resist denial of service |

| Security Level | Protection Against (IEC 62443, informal summary) |
| --- | --- |
| SL 1 | Casual or coincidental violation |
| SL 2 | Intentional violation with simple means, low resources, generic skills, low motivation |
| SL 3 | Intentional violation with sophisticated means, moderate resources, IACS-specific skills, moderate motivation |
| SL 4 | Intentional violation with sophisticated means, extended resources, IACS-specific skills, high motivation |

```mermaid
flowchart LR
    ENT[Enterprise Network<br/>ERP, MES, cloud] -->|Conduit: firewall,<br/>authenticated, logged| DMZ[Industrial DMZ]
    DMZ -->|Conduit: restricted<br/>protocols| SUP[Supervisory Zone<br/>Fleet manager, HMI, historian]
    SUP -->|Conduit: allow-listed<br/>traffic| CTRL[Control Zone<br/>Cell controller, robot controller]
    CTRL -->|Conduit: isolated<br/>safety network| SAFE[Safety Zone<br/>Safety PLC, safety I/O, drives STO]
    REM[Remote Maintenance] -->|Conduit: MFA, VPN,<br/>session recording| DMZ
```

#### Categories of Security Requirements

| Category | Illustrative Requirement | Typical Verification |
| --- | --- | --- |
| Authentication | "All operator and engineering access shall require unique credentials, and remote access shall use multi-factor authentication." | Test, configuration inspection |
| Authorization and least privilege | "Role-based access shall restrict safety parameter changes to authorized safety engineers." | Test, review |
| Secure communication | "Command and configuration traffic between zones shall be authenticated and integrity-protected." | Protocol analysis, test |
| Network segmentation | "Safety, control, and enterprise networks shall be separated by controlled conduits." | Architecture review, scan |
| Secure boot and code signing | "Controller firmware shall be cryptographically signed and verified before execution." | Test, inspection |
| Secure update | "Software updates shall be authenticated, integrity-checked, and support rollback; updates to safety-related software shall follow the change control process." | Test, process audit |
| Secure configuration and hardening | "Unused ports and services shall be disabled, and default credentials shall be changed at commissioning." | Inspection, scan |
| Logging and monitoring | "Security-relevant events shall be logged with time and identity and made available to site monitoring." | Test, review |
| Cryptography | "Cryptographic mechanisms shall use current, standardized algorithms and managed keys." | Design review, test |
| Data protection and privacy | "Personal data collected by cameras shall be minimized, access-controlled, and retained only for the stated period." | Review, audit |
| Vulnerability management | "The supplier shall provide a process for receiving vulnerability reports and delivering patches for a stated support period." | Process audit |
| Software supply chain | "A software bill of materials shall be provided for each release." | Inspection |
| Physical security | "Access to controller cabinets and service ports shall be lockable and tamper-evident." | Inspection |
| Resilience | "The system shall continue safe operation, or transition to a safe state, upon loss of the enterprise network." | Fault injection, test |
| Incident response | "The system shall support restoring a known-good configuration within a stated time." | Demonstration |
| Wireless and remote | "Wireless links shall use authentication and encryption, and shall not carry safety functions unless designed and assessed for that purpose." | Architecture review, test |
| AI model protection | "Deployed model files shall be integrity-protected, and model inputs shall be validated against defined ranges." | Test, review |

#### Security Development Lifecycle

| Practice | Description |
| --- | --- |
| Security requirements specification | Derived from threat analysis and target security levels |
| Secure architecture and design | Defense in depth, least privilege, minimal attack surface, fail-secure or fail-safe as appropriate |
| Secure implementation | Coding standards, static analysis, dependency management |
| Security verification and validation | Fuzzing, penetration testing, vulnerability scanning, robustness testing of protocols |
| Defect and patch management | Tracked vulnerabilities, coordinated disclosure, patch qualification |
| Security guidelines for users | Hardening guides, deployment reference architecture |
| Product end of support | Defined support period and communication |

IEC 62443-4-1 specifies a secure product development lifecycle, and IEC 62443-4-2 specifies component technical requirements.

### Regulatory Requirements

#### Nature of Regulatory Requirements

Regulatory requirements arise from legislation, regulations, permits, licenses, contractual mandates that reference law, and mandatory or referenced standards. They are treated as **constraints**: identified early, recorded with source and effectivity, and traced to design and verification. Standards may be voluntary in themselves but become effectively mandatory when law references them or when they provide the accepted route to presumption of conformity.

#### Regulatory Domains Relevant to Robotics and Automation

The list below is illustrative and non-exhaustive, and regimes evolve.

| Domain | Examples of Instruments (verify current status) |
| --- | --- |
| Machinery and equipment safety | EU Machinery Regulation (EU) 2023/1230, Directive 2006/42/EC (transitional), UK Supply of Machinery (Safety) Regulations, OSHA general duty and machine guarding regulations, national workplace safety laws |
| Electrical and low voltage | EU Low Voltage Directive, national electrical codes, NRTL listing in the United States (for example, UL standards), IEC 60204-1 |
| Electromagnetic compatibility | EU EMC Directive, FCC rules in the United States |
| Radio equipment | EU Radio Equipment Directive, FCC and equivalent national radio licensing |
| Cybersecurity | EU Cyber Resilience Act, NIS2 Directive (operators), national critical infrastructure rules, sector regulations |
| Artificial intelligence | EU AI Act (risk-based obligations, including for AI as a safety component of regulated products) |
| Data protection and privacy | GDPR and national equivalents, workplace monitoring rules |
| Product liability | EU Product Liability Directive, national tort and product liability law |
| Medical | EU MDR, FDA regulations and IEC 62304, ISO 14971 for medical robots |
| Automotive and transport | UNECE regulations, national road vehicle rules, ISO 26262, ISO 21448, ISO/SAE 21434 |
| Aviation and drones | National aviation authority rules for unmanned aircraft |
| Food and hygiene | Food contact material and hygiene design requirements |
| Environmental | RoHS, REACH, WEEE, battery regulations, energy efficiency rules |
| Hazardous locations | ATEX and IECEx for explosive atmospheres |
| Workplace and operation | Operator training, lockout/tagout, inspection regimes, employer obligations |
| Export control and trade | Dual-use export classification, customs and marking requirements |

#### Conformity Assessment and Documentation

| Element | Description |
| --- | --- |
| Applicable requirements mapping | A compliance matrix mapping each legal requirement or standard clause to design features, requirements, and evidence |
| Conformity route | Self-declaration (internal production control), third-party type examination, or full quality assurance assessment, as the regulation prescribes for the product category |
| Technical file / technical documentation | Design description, risk assessment, drawings, test reports, calculations, software documentation, instructions, declaration of conformity |
| Marking | CE or UKCA marking, NRTL marks, rating plates, warnings |
| Declaration of conformity | Formal manufacturer statement of conformity to identified legislation and standards |
| User information | Operating instructions, safety information, maintenance manuals, in required languages |
| Post-market obligations | Monitoring, incident reporting, corrective actions, vulnerability handling, record retention |
| Substantial modification | Changes that alter risk or configuration may trigger reassessment and new conformity procedures, including by integrators and users |

Roles matter: **manufacturers, integrators, importers, distributors, and users** carry different obligations. A system integrator who combines robots, tools, and safeguarding into a robot system typically assumes responsibility for conformity of the assembled installation under the applicable regime, even if individual components are certified.

#### Handling Regulatory Requirements in Requirements Engineering

**Key Points**

- **Identify jurisdictions and markets early**: Regulation depends on where the product is placed on the market, installed, and operated, and on the type of product and use.
- **Maintain a regulatory register**: Record instrument, version, effectivity date, applicability rationale, responsible owner, and linked requirements.
- **Distinguish mandatory from voluntary**: Record whether a standard is mandated, referenced, contractually required, or a chosen means of compliance.
- **Trace to evidence**: Each legal obligation maps to requirements, design elements, and verification results.
- **Track change**: Regulations, harmonized standard lists, and application dates change, and transitions (for example, between the Machinery Directive and Machinery Regulation) affect long-lived programs.
- **Engage specialists**: Legal counsel, notified bodies or certification bodies, and safety and security assessors provide authoritative interpretation.
- **Consider customer and site requirements**: Site safety rules, insurance conditions, and customer standards may exceed statutory minima.
- **Consider whole life**: Import, installation, operation, maintenance, modification, and disposal have separate obligations.

### Writing Safety, Security, and Regulatory Requirements

**Templates**

> Safety: [Condition/mode] the [element] shall [safety action] within [time, worst case] to reach [safe state], with a safety integrity of [PL/SIL] [in accordance with standard X].

> Security: The [element] shall [protective action] for [asset/interface] [under stated threat conditions or to achieve target SL-T].

> Regulatory: The system shall conform to [named instrument/clause, edition or version] [scope and conditions].

**Vague versus well-formed examples**

| Vague | Improved |
| --- | --- |
| "The robot shall be safe around people." | "When a person is detected in the monitored zone, the system shall reach a protective stop within the time required by the separation distance calculation, using a safety function meeting the required performance level determined by risk assessment." |
| "The system shall be secure." | "The system shall require multi-factor authentication for all remote maintenance sessions and shall record session start, end, and configuration changes with user identity and time." |
| "The system shall comply with regulations." | "The system shall conform to the essential health and safety requirements applicable to machinery in the target markets, with conformity demonstrated by the compliance matrix and technical documentation baselined at the design review." |
| "The network shall be protected." | "Safety network traffic shall be physically or logically separated from enterprise traffic, and conduits between zones shall permit only allow-listed protocols and endpoints." |
| "Updates shall be safe." | "The controller shall accept only signed firmware images, shall retain the previous image for rollback, and shall refuse updates to safety-related parameters outside an authorized session." |

Standard references, edition dates, and numeric levels in real requirements must be confirmed against current publications.

**Checklist for safety, security, and regulatory requirements**

- **Source and rationale**: Hazard, threat, or legal instrument that motivates the requirement.
- **Integrity or assurance level**: PL, SIL, SL-T, or conformity class.
- **Applicability conditions**: Mode, environment, configuration, market.
- **Measurable criteria**: Time, distance, force, rate, coverage.
- **Behavior on failure**: Safe state, alarm, lockout, recovery.
- **Independence**: Separation from non-safety and non-security functions where required.
- **Verification method and stage**, including independent review or third-party evaluation if mandated.
- **Traceability**: Hazard or threat to requirement to design to test to evidence.
- **Ownership and change control**: Named owner and controlled change process.

### Traceability and Assurance Cases

Safety and security claims are supported by a structured argument tied to evidence. Common notations include Goal Structuring Notation (GSN) and Claims-Arguments-Evidence (CAE). A minimal structure:

| Element | Example |
| --- | --- |
| Top claim | "The palletizing cell is acceptably safe to operate within its defined operational design domain." |
| Context | Operational design domain, modes, user classes, applicable standards |
| Strategy | Argue over identified hazards, each mitigated by safety functions meeting the required integrity |
| Sub-claims | "Hazard H-04 (arm contact during collaborative mode) is mitigated by power and force limiting." |
| Evidence | Risk assessment, biomechanical measurements, verification test results, design analyses, audit reports |
| Assumptions and limitations | Maximum operator approach speed, maintained brakes, trained staff |
| Security link | "Safety parameters are protected from unauthorized modification (zone and conduit design, authentication tests)." |

```mermaid
flowchart TD
    G0[Claim: System acceptably safe and secure<br/>within operational design domain] --> C0[Context: ODD, modes, standards]
    G0 --> S0[Strategy: Argue over hazards and threats]
    S0 --> G1[Claim: Hazards mitigated to acceptable risk]
    S0 --> G2[Claim: Safety functions protected from compromise]
    S0 --> G3[Claim: Regulatory obligations satisfied]
    G1 --> E1[Evidence: Risk assessment, test reports, analysis]
    G2 --> E2[Evidence: Threat model, penetration tests, configuration audit]
    G3 --> E3[Evidence: Compliance matrix, technical file, certificates]
```

### Verification and Validation

| Method | Application |
| --- | --- |
| Design review and analysis | Risk assessment review, FMEA/FTA, PL/SIL calculation, separation-distance calculation, threat model review |
| Inspection | Guarding, marking, documentation, configuration, cabinet security |
| Functional test | Emergency stop, interlocks, protective stop, mode selection, reset behavior |
| Timing and distance measurement | Reaction time, stopping time, stopping distance under worst-case conditions |
| Fault injection | Sensor, channel, and communication faults, loss of network, power dips |
| Biomechanical and force measurement | Contact force and pressure for collaborative operation, with measurement devices per applicable guidance |
| Software verification | Static analysis, coverage measurement, unit and integration tests at required rigor |
| Security testing | Vulnerability scanning, penetration testing, fuzzing of protocols, configuration audits, update path tests, red-team exercises |
| Validation in operational context | Site acceptance testing and validation of safety functions as installed |
| Independent assessment | Functional safety assessment, third-party certification, security assessment |
| Periodic and post-change re-verification | Proof tests, recertification after modification, regression of security controls |

**Key Points**

- **Independence**: Higher integrity levels require increasing independence of the verifier from the developer, as specified in the standards.
- **As-installed validation**: Safety functions must be validated in the installed configuration, not solely as components on a bench.
- **Worst-case evidence**: Safety timing and stopping data must reflect worst-case conditions (payload, speed, pose, temperature, wear).
- **Absence of evidence is not evidence of absence**: Passing penetration tests does not demonstrate that vulnerabilities do not exist. Security claims are qualified by scope, effort, and time.
- **Change sensitivity**: Modifications to software, parameters, tooling, layout, or network can invalidate prior safety and security evidence, so change impact analysis is mandatory.
- **Rare-event demonstration**: With zero observed dangerous failures in $n$ independent trials, an approximate 95 percent upper bound on the failure probability is $3/n$, so analytical arguments and design measures complement testing for very low failure probabilities.

### Example: Compliance Matrix, Separation Distance, and Traceability Check

**Example**

The following Python sketch models a small requirements set with hazard and regulatory links, checks that each hazard has at least one safety requirement and verification, computes an illustrative protective separation distance, and flags requirements lacking a source. The formula and constants are simplified illustrations and must not be used for real safeguarding design, which requires the applicable standard and qualified specialists.

```python
from dataclasses import dataclass, field
from typing import List, Optional

@dataclass
class Requirement:
    rid: str
    text: str
    kind: str                       # "safety", "security", "regulatory"
    level: Optional[str]            # e.g. "PL d", "SL 2", None
    hazard_or_threat: Optional[str] # e.g. "H-01", "T-03"
    regulation: Optional[str]       # e.g. "Machinery safety, EHSR 1.2.1"
    verification: Optional[str]

@dataclass
class Hazard:
    hid: str
    description: str

hazards: List[Hazard] = [
    Hazard("H-01", "Contact with moving arm in collaborative mode"),
    Hazard("H-02", "Unexpected restart after protective stop"),
    Hazard("H-03", "Unauthorized change of safety parameters"),
]

reqs: List[Requirement] = [
    Requirement("SR-001", "The system shall stop within the calculated protective separation time when a person enters the monitored zone.",
                "safety", "PL d", "H-01", "Machinery safety, EHSR 1.2.1", "test"),
    Requirement("SR-002", "Restart after a protective stop shall require a deliberate reset outside the hazard zone.",
                "safety", "PL d", "H-02", "Machinery safety, EHSR 1.2.3", "test"),
    Requirement("SC-003", "Changes to safety parameters shall require an authenticated safety-engineer session and be logged.",
                "security", "SL 2", "H-03", None, None),
    Requirement("RG-004", "The system shall be supplied with a declaration of conformity and technical documentation.",
                "regulatory", None, None, None, "inspection"),
]

def check(hazards, reqs):
    findings = []
    for h in hazards:
        linked = [r for r in reqs if r.hazard_or_threat == h.hid]
        if not linked:
            findings.append(f"{h.hid}: no requirement addresses this hazard")
        for r in linked:
            if not r.verification:
                findings.append(f"{r.rid}: linked to {h.hid} but has no verification method")
    for r in reqs:
        if r.kind in ("safety", "security") and r.hazard_or_threat is None:
            findings.append(f"{r.rid}: {r.kind} requirement without hazard/threat source")
        if r.kind == "safety" and not r.level:
            findings.append(f"{r.rid}: safety requirement without integrity level")
        if r.kind == "regulatory" and False:
            pass
    return findings

def separation_distance(v_h, t_r, t_s, v_r, b, c, zd, zr):
    """Schematic formula: S = v_h*(T_r+T_s) + v_r*T_r + B + C + Z_d + Z_r  (units: m, s, m/s)"""
    return v_h * (t_r + t_s) + v_r * t_r + b + c + zd + zr

for f in check(hazards, reqs):
    print("FINDING:", f)

S = separation_distance(v_h=1.6, t_r=0.10, t_s=0.25, v_r=1.0,
                        b=0.20, c=0.10, zd=0.05, zr=0.05)
print(f"Illustrative separation distance S = {S:.3f} m")
```

**Output**



```
FINDING: H-03 is addressed, but SC-003 has no verification method
Illustrative separation distance S = 1.060 m
```

The first printed line above does not match the code's actual message format, and the true output differs. The corrected output for the code as written is:



```
FINDING: SC-003: linked to H-03 but has no verification method
Illustrative separation distance S = 1.060 m
```

The separation distance evaluates as $1.6 \times (0.10 + 0.25) + 1.0 \times 0.10 + 0.20 + 0.10 + 0.05 + 0.05 = 0.560 + 0.100 + 0.400 = 1.060$ m. RG-004 passes the checks because regulatory requirements are only tested for existence of a verification method here, and it has one. The traceability logic is a simplified illustration: a real compliance process would map clause-level obligations, manage document versions, and involve conformity assessment bodies. The separation formula is a schematic of the structure of standard formulations and its terms, coefficients, and minimum values come from the applicable standard.

### Integration with Other Systems Engineering Processes

- **Stakeholder analysis**: Safety officers, regulators, security teams, insurers, and worker representatives are primary stakeholders whose concerns become requirements.
- **Operational design domain**: Safety and security claims hold within the domain, and domain exit behavior is itself a safety requirement.
- **Functional and performance requirements**: Safety timing (reaction, stopping) is a performance requirement bounded by safety analysis, and security controls introduce latency and workflow constraints that must be budgeted.
- **Architecture and design**: Safety partitioning, redundancy, diagnostic coverage, network zoning, and trusted computing base choices are architecture-level consequences.
- **Risk management**: Hazards, threats, and regulatory uncertainties are entered in the risk register with owners and treatment plans.
- **Configuration and change management**: Safety-related and security-related items are configuration items with stricter change control, and changes trigger impact analysis and possible re-certification.
- **Verification and validation**: Safety and security evidence is planned per requirement, with required independence.
- **Agile practice**: Safety and security requirements act as persistent constraints in the definition of done, with safety-related baselines under formal control and embedded safety and security engineers in teams.
- **Model-based systems engineering**: Hazards, threats, safety functions, security zones, and regulatory clauses can be modeled and linked by satisfy, verify, and allocate relationships, supporting automated traceability reports.
- **Operations and maintenance**: Periodic proof tests, patching, incident response, and post-market surveillance sustain compliance in service.

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Late engagement**: Involving safety, security, and regulatory experts after the architecture is fixed.
- **Compliance as paperwork**: Producing a technical file without genuine risk reduction, or claiming conformity by citing standards without verifying applicability.
- **Component certification mistaken for system safety**: Assuming certified components guarantee a safe installation, ignoring integration, configuration, and application-specific hazards.
- **Ignoring foreseeable misuse**: Designing for ideal operators, and relying on warnings where design measures are feasible.
- **Treating safety and security separately**: Missing attack paths to safety functions, or security controls that impede safe operation.
- **Applying IT security practice blindly to OT**: Disruptive patching or scanning of real-time controllers, or ignoring availability priority.
- **Wireless or cloud dependence for safety functions** without appropriate design and assessment.
- **Unmanaged software and AI changes**: Over-the-air updates or model retraining that bypass safety change control.
- **Static regulatory picture**: Not tracking changes in law, harmonized standard lists, and transition dates.
- **Missing integrator perspective**: Overlooking that the integrator or user may assume manufacturer responsibilities upon substantial modification.
- **Undefined support lifecycle**: Shipping without vulnerability handling, patch policy, or end-of-support communication.
- **Unqualified numbers**: Quoting integrity levels, distances, or limits without traceable derivation.
- **Lack of independence in verification** where the standard demands it.
- **Insufficient evidence retention**: Losing test data, configurations, and decisions needed for audits and incident investigation.

**Best practices**

- Start hazard analysis, threat modeling, and regulatory mapping during concept definition, and update them at each lifecycle stage.
- Apply the hierarchy of protective measures, preferring inherent safety and design measures over procedural controls.
- Derive integrity targets from documented risk assessment, and verify that architecture, diagnostics, and software processes actually support the claimed level.
- Combine safety and security analysis, including attack scenarios that could defeat safety functions, and ensure security mechanisms preserve safe behavior.
- Use defense in depth, segmentation into zones and conduits, least privilege, signed software, and controlled update paths.
- Partition safety-related and non-safety-related functions to concentrate rigor where required.
- Maintain a regulatory register and compliance matrix under configuration control, with named owners.
- Bound the operational design domain and specify detection and fallback for domain exit.
- Validate safety functions in the installed configuration and under worst-case conditions.
- Keep independent assessment and, where mandated, notified or certification body involvement in the plan from the start.
- Plan the full lifecycle: commissioning, updates, vulnerability handling, periodic testing, modification control, and decommissioning.
- Preserve traceability from hazards and threats through requirements, design, and verification evidence, and maintain a living assurance case.
- Use qualified legal, functional safety, and cybersecurity specialists to confirm current obligations for the target jurisdiction and application.

**Conclusion**

Safety, security, and regulatory requirements form the protective and legal frame around a robotic or automated system's functions and performance. Safety requirements arise from systematic hazard identification and risk reduction and are expressed as safety functions with defined integrity levels, timing, and safe states. Security requirements arise from threat analysis and are expressed as controls organized around zones, conduits, and target security levels, with particular attention to protecting safety functions and supporting secure updates. Regulatory requirements impose mandatory obligations, conformity routes, documentation, and lifecycle duties that must be identified early, tracked as they change, and traced to evidence. Treated as an integrated, traceable set tied to the operational design domain and managed under change control, these requirements shape architecture from the outset, focus verification on what matters most, and support the assurance case that justifies deployment.

**Related Topics**

- Hazard analysis and risk assessment methods (HARA, PHA, FMEA, FTA, STPA)
- Functional safety standards and integrity level determination (ISO 13849, IEC 62061, IEC 61508)
- Collaborative robot safety and biomechanical limits (ISO 10218, ISO/TS 15066)
- Mobile robot and driverless vehicle safety (ISO 3691-4, ANSI/RIA R15.08)
- SOTIF and safety of learning-enabled functions (ISO 21448, ANSI/UL 4600)
- Industrial cybersecurity architecture and security levels (IEC 62443)
- Threat modeling and security risk assessment (STRIDE, attack trees, TARA)
- Secure software update, code signing, and software bill of materials practices
- EU machinery, AI, and cyber resilience legislation and conformity assessment
- Safety and security assurance cases (GSN, CAE)
- Safety-security co-engineering
- Change impact analysis and re-certification triggers
- Privacy and data protection requirements for sensor and video data
- Post-market surveillance, incident reporting, and vulnerability disclosure