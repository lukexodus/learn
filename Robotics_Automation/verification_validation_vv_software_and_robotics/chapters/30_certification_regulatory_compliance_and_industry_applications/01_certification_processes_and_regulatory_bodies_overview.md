## Certification Processes and Regulatory Bodies Overview


### Purpose and Scope

Certification is the formal process by which an independent authority, or an accredited third party acting on its behalf, determines that a product, system, or organization conforms to applicable requirements. Verification and Validation (V&V) produces the evidence on which that determination rests. Certification does not replace V&V. It defines what evidence is needed, how it is organized, who reviews it, and what conclusion it supports.

This overview covers the general structure of certification, the categories of regulatory and standards bodies, the domain-specific processes for aviation, automotive, rail, medical, space, industrial and machinery, and emerging robotics and AI regimes, and the V&V evidence that flows into each.

**Key Points**

- Regulation (legally binding rules), standards (consensus technical documents), and certification (an authority's finding of compliance) are three distinct things. A standard is usually not legally binding unless a regulation or contract invokes it.
- Terminology differs by sector. "Certification" (aviation), "type approval" (automotive), "authorization" (rail), "clearance" or "approval" (medical devices), "conformity assessment" and "CE marking" (EU product legislation), and "qualification" (space and defense) describe overlapping ideas with different legal meanings.
- Jurisdiction matters. The same product may need separate approvals in the United States, the European Union, the United Kingdom, Japan, China, and elsewhere.
- Certification is scoped to a defined configuration and intended use. Changes to the product or its environment can require re-assessment.
- Requirements, procedures, fees, and timelines change. Every specific citation in this overview should be confirmed against the current published edition and the responsible authority before it is relied upon.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Regulator / authority | A government body with legal power to permit or prohibit placing a product on the market or operating it |
| Notified body / designated body | An organization designated by a government to perform conformity assessment under specific legislation (EU term: notified body) |
| Accredited certification body | A third party assessed against ISO/IEC 17065 (products), 17021 (management systems), or 17024 (persons) by a national accreditation body |
| Standard | A consensus document from a standards organization (ISO, IEC, SAE, RTCA, etc.) |
| Harmonized standard | An EU standard whose reference is published in the Official Journal and that gives presumption of conformity with the related legislation |
| Means of compliance | An accepted method of showing that a requirement is met (aviation term) |
| Certification basis | The set of requirements against which a product is certified |
| Compliance evidence | Plans, analyses, test results, reviews, and audits that show requirements are met |
| Safety case / assurance case | A structured argument, supported by evidence, that a system is acceptably safe or secure in a defined context |
| Conformity assessment | Activities that show specified requirements are fulfilled (testing, inspection, certification, audit) |
| Post-market surveillance | Monitoring product performance after release, including incident reporting and corrective action |

### Relationship Among Laws, Standards, and Evidence

```mermaid
flowchart TD
    L[Legislation and Regulation] --> A[Authority Requirements and Guidance]
    A --> S[Standards and Means of Compliance]
    S --> P[Project Plans and Processes]
    P --> V[V&V Activities]
    V --> E[Compliance Evidence]
    E --> C[Assurance or Safety Case]
    C --> R{Authority or Third-Party Review}
    R -->|Accepted| G[Certificate, Approval, or Declaration]
    R -->|Findings| F[Corrective Action]
    F --> V
    G --> M[Post-Market Monitoring]
    M -->|Changes or incidents| P
```

### Types of Bodies

| Body Type | Role | Examples |
| --- | --- | --- |
| Government regulators | Issue binding rules, grant approvals, enforce | FAA, EASA, NHTSA, FDA, EU Commission, OSHA |
| Standards development organizations | Publish consensus standards | ISO, IEC, IEEE, SAE International, RTCA, EUROCAE, CENELEC, ASTM, UL |
| Accreditation bodies | Assess the competence of certification and testing bodies | ANAB (US), UKAS (UK), DAkkS (Germany), COFRAC (France), member bodies of ILAC and IAF |
| Notified / conformity assessment bodies | Perform third-party assessment under regulation | TÜV organizations, DEKRA, Bureau Veritas, UL Solutions, BSI (specific designations vary) |
| Industry and professional groups | Publish guidance, consortium specifications | AUTOSAR, ISO 26262 user groups, ROS-Industrial, IMDRF |
| International coordination bodies | Harmonize approaches across jurisdictions | ICAO, IMDRF, UNECE WP.29, IAF/ILAC mutual recognition arrangements |

### Generic Certification Process

Although details vary, most regimes follow a common arc.

1. **Scoping and classification.** Define the product, intended use, operating environment, and classification (for example, aircraft software level, automotive ASIL, medical device class, Safety Integrity Level).
2. **Requirements identification.** Determine the applicable laws, standards, and special conditions (the certification basis).
3. **Planning and agreement.** Produce plans (safety, verification, configuration management, quality assurance) and reach early agreement with the authority or assessor on the means of compliance.
4. **Development and V&V.** Execute the lifecycle and produce evidence, maintaining traceability from requirements through design, implementation, and verification.
5. **Assessment.** Reviews, audits, and inspections by the assessor or authority, often staged (involvement at planning, mid-development, and final reviews).
6. **Decision.** Grant, conditionally grant, or refuse approval, or (for self-declaration regimes) the manufacturer declares conformity and holds a technical file.
7. **Post-certification obligations.** Change control, incident reporting, periodic audits, renewal, and recertification.

**Certification models**

| Model | Description | Typical Domains |
| --- | --- | --- |
| Authority approval | The regulator (or its delegate) reviews evidence and issues the approval | Aviation type certification, FDA PMA, rail authorization |
| Third-party certification | An accredited or notified body assesses and certifies | EU Machinery Regulation for high-risk machines, medical devices under EU MDR, functional safety certificates |
| Self-certification / declaration of conformity | The manufacturer assesses and declares conformity | Many EU product categories (CE marking, module A), automotive self-certification in the US |
| Type approval | A prototype is approved and production must conform to it | European vehicle type approval |
| Organization approval | The organization's processes are approved rather than each product | Aviation design and production organization approvals |

### Aviation

#### Bodies

- **FAA** (United States), **EASA** (European Union), **TCCA** (Canada), **CAA UK**, **CAAC** (China), **ANAC** (Brazil), and others. Bilateral aviation safety agreements enable partial validation of certificates across authorities. Terms vary by agreement.
- **ICAO** sets international standards and recommended practices that member states implement.
- **RTCA** and **EUROCAE** publish the technical standards that authorities recognize as means of compliance (DO-178C/ED-12C, DO-254/ED-80, DO-160/ED-14, DO-326A/ED-202A for airworthiness security).
- **SAE International** publishes ARP4754A (development of civil aircraft and systems) and ARP4761 (safety assessment).

#### Process Elements

- **Type certificate** for the aircraft, plus supplemental type certificates, technical standard order (TSO) authorizations, and production and airworthiness approvals.
- **Certification plans** agreed with the authority, such as the Plan for Software Aspects of Certification (PSAC) for software.
- **Stages of Involvement (SOI)** reviews for software and hardware, in which the authority or its designee reviews planning, development, verification, and final data.
- **Designees and delegated organizations** (for example, FAA designees, EASA design organization approvals) perform many findings on the authority's behalf.

#### V&V Evidence

Requirements-based testing, structural coverage analysis, reviews and analyses, traceability, tool qualification, configuration management records, and safety assessment outputs. The rigor scales with the design assurance level.

#### Uncrewed Aircraft Systems

Regulatory approaches to UAS are risk-based and evolving. Examples include the EU's operational categories (open, specific, certified) and, in the United States, waivers, exemptions, type certification under specific airworthiness criteria, and operational rules. Details change frequently.

### Automotive

#### Bodies and Regimes

- **United States**: NHTSA administers the Federal Motor Vehicle Safety Standards under a self-certification model. Manufacturers certify conformity, and NHTSA enforces through testing, investigations, and recalls.
- **European Union and UNECE**: Vehicles are type-approved (Regulation (EU) 2018/858 and UNECE regulations under the 1958 Agreement administered by WP.29). Approval authorities and technical services perform assessments.
- **Cybersecurity and software updates**: UN Regulations No. 155 (cybersecurity management system) and No. 156 (software update management system) apply in adopting jurisdictions.
- **Automated driving**: UN Regulation No. 157 (Automated Lane Keeping Systems) is an example of an approval regime for a specific automated function. Automated driving system regulation continues to develop.

#### Standards

ISO 26262 (functional safety), ISO 21448 (SOTIF, Safety of the Intended Functionality), ISO/SAE 21434 (cybersecurity engineering), ISO 34502 (scenario-based safety evaluation), UL 4600 (safety case for autonomous products), and Automotive SPICE (process assessment). Whether a standard is mandatory depends on the jurisdiction and contract. Many are used as accepted practice and as input to approval assessments.

#### V&V Evidence

Hazard analysis and risk assessment, safety goals and requirements, hardware and software verification, simulation and proving-ground and road testing, scenario coverage, SOTIF validation targets, cybersecurity testing, and safety case documentation.

### Rail

#### Bodies and Regimes

- **European Union**: The European Union Agency for Railways (ERA) and national safety authorities. Interoperability is governed by Technical Specifications for Interoperability (TSIs), and safety by the Common Safety Method for risk evaluation and assessment (CSM-RA). Independent safety assessors provide assessment reports.
- **United States**: The Federal Railroad Administration (FRA).
- **Other regions** operate their own authorities.

#### Standards

The CENELEC series: EN 50126 (RAMS lifecycle), EN 50128 and its successor EN 50716 (software), EN 50129 (safety-related electronic systems), and EN 50159 (communication). Confirm current editions and transition dates.

#### V&V Evidence

The safety case comprises a quality management report, a safety management report, a technical safety report, related safety cases, and application conditions, and is reviewed by an independent assessor.

### Medical Devices

#### Bodies and Regimes

- **United States**: FDA. Pathways include 510(k) premarket notification, De Novo classification, and premarket approval (PMA), depending on device class and novelty.
- **European Union**: Regulation (EU) 2017/745 (MDR) and 2017/746 (IVDR). Conformity assessment by notified bodies for most classes above the lowest, leading to CE marking.
- **Other**: Health Canada, MHRA (UK), PMDA (Japan), NMPA (China), TGA (Australia). The IMDRF works on harmonization, and the Medical Device Single Audit Program (MDSAP) allows a single audit to serve several participating regulators.

#### Standards

ISO 13485 (quality management), ISO 14971 (risk management), IEC 62304 (software lifecycle), IEC 62366-1 (usability engineering), IEC 60601 series (electrical safety and essential performance), IEC 81001-5-1 (health software security lifecycle). For surgical and rehabilitation robots, particular standards in the IEC 80601-2 series apply.

#### Software and AI Considerations

FDA guidance addresses software in medical devices, cybersecurity premarket submissions, and predetermined change control plans for AI-enabled device software functions. Requirements and guidance documents evolve, so consult current FDA documents.

#### V&V Evidence

Design controls (requirements, design inputs and outputs, verification, validation, design transfer), risk management file, software documentation scaled by safety classification, clinical evaluation or clinical investigation, and usability validation.

### Space

#### Bodies and Standards

- **NASA** (NPR 7150.2 for software, NASA-STD-8739.8 for software assurance, NASA-STD-7009 for models and simulations credibility, NASA-STD-3001 for human systems), **ESA** and the **ECSS** standard series (for example ECSS-E-ST-40C, ECSS-Q-ST-80C), **JAXA**, and national agencies.
- For commercial launch and re-entry in the United States, the FAA Office of Commercial Space Transportation licenses operations. Spectrum use is separately regulated (FCC and ITU coordination).

#### Characteristics

Qualification and acceptance testing at unit, subsystem, and system levels, independent verification and validation (IV&V) programs, and formal review gates (for example, Preliminary and Critical Design Reviews, Flight Readiness Review). Software classification drives rigor.

### Industrial Machinery and Robotics

#### Bodies and Regimes

- **European Union**: Machinery Directive 2006/42/EC is being replaced by Regulation (EU) 2023/1230, which applies from January 2027. Verify transition details. Harmonized standards give presumption of conformity. Higher-risk machinery listed in the legislation requires third-party involvement, and other machinery may use manufacturer self-assessment.
- **United States**: OSHA sets workplace requirements and generally references consensus standards. Nationally Recognized Testing Laboratories (NRTLs) test and list products against them.
- **Other**: Regional equivalents exist (for example, UKCA marking in Great Britain, with its own transition rules).

#### Standards

| Standard | Focus |
| --- | --- |
| ISO 10218-1 / -2 | Safety requirements for industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot safety (power and force limiting and related guidance) |
| ISO 13849-1 | Safety-related parts of control systems (Performance Levels) |
| IEC 62061 | Functional safety of machinery control systems (SIL) |
| IEC 61508 | Generic functional safety of electrical, electronic, and programmable systems |
| ISO 3691-4 | Driverless industrial trucks and their systems |
| ISO 13482 | Personal care robots |
| ANSI/A3 R15.06 | US adoption and adaptation of ISO 10218 |
| ANSI/A3 R15.08 | Industrial mobile robots |
| UL 3300 | Service, communication, information, education, and entertainment robots |

Revisions of some of these documents are in progress or have been published recently, so the current edition should be confirmed.

#### V&V Evidence

Risk assessment (hazard identification, risk estimation, risk reduction), verification of safety functions to the required Performance Level or SIL (including validation testing of stopping distances, speed and separation monitoring, and force and pressure limits), electromagnetic compatibility testing, and technical file documentation.

### Software, AI, and Cybersecurity Regimes Across Domains

| Regime | Scope | Notes |
| --- | --- | --- |
| EU AI Act (Regulation (EU) 2024/1689) | Risk-tiered obligations for AI systems, with high-risk system requirements on risk management, data governance, technical documentation, logging, transparency, human oversight, accuracy, robustness, and cybersecurity | Obligations phase in over several years. For products already covered by sectoral legislation, the interaction with existing conformity assessment is specified in the Act. Check current application dates. |
| EU Cyber Resilience Act | Cybersecurity requirements for products with digital elements | Applicability phases in over a transition period. Verify dates. |
| NIST AI Risk Management Framework | Voluntary US framework for managing AI risk | Not a certification scheme |
| ISO/IEC 42001 | AI management system standard, certifiable | Organization-level, not product approval |
| ISO/IEC 23894 | AI risk management guidance | Guidance |
| ISO/PAS 8800 | Safety and AI in road vehicles | Automotive-specific guidance |
| IEC 62443 | Industrial automation and control system security | Certifiable at product, process, and system levels |
| Common Criteria (ISO/IEC 15408) | Security evaluation of IT products | Mutual recognition arrangement among participating nations |

**Implications for V&V**: Machine-learning components challenge traditional assurance because behavior is learned from data rather than specified in code. Emerging evidence practices include dataset specification and provenance, data coverage analysis, robustness testing, runtime monitoring, out-of-distribution detection, and assurance cases that argue for acceptable performance within a defined operational design domain. Accepted means of compliance for ML in safety-critical certification are still developing. [Speculation] Specific requirements may converge on existing lifecycle standards with ML-specific supplements, but the timeline and form vary by sector.

### Assurance Cases

An assurance case is a structured argument with three parts: **claims** (for example, "the system is acceptably safe in the defined operational context"), **arguments** (the reasoning that connects sub-claims to the top claim), and **evidence** (the V&V artifacts). Notations include Goal Structuring Notation (GSN) and Claims-Arguments-Evidence (CAE). Standards and guidance that reference the approach include UL 4600, ISO/IEC/IEEE 15026-2, and the EN 50129 safety case.

```mermaid
flowchart TD
    G1["G1: Vehicle is acceptably safe within the ODD"]
    S1["S1: Argument over identified hazards"]
    G2["G2: Collision hazards are mitigated"]
    G3["G3: Perception failure hazards are mitigated"]
    G4["G4: Software faults are controlled"]
    E1["E1: Scenario-based simulation results"]
    E2["E2: Proving-ground test reports"]
    E3["E3: Perception performance analysis"]
    E4["E4: Fault injection test results"]
    E5["E5: Static analysis and code review records"]
    G1 --> S1
    S1 --> G2
    S1 --> G3
    S1 --> G4
    G2 --> E1
    G2 --> E2
    G3 --> E3
    G4 --> E4
    G4 --> E5
```

### Evidence Package and Traceability

Most regimes expect bidirectional traceability across the lifecycle.

| Link | Purpose |
| --- | --- |
| Regulatory requirement to system requirement | Shows that each legal or standard requirement is addressed |
| System requirement to software and hardware requirement | Shows allocation |
| Requirement to design element | Shows implementation intent |
| Requirement to test case | Shows verification coverage |
| Test case to result and configuration | Shows what was run, on what, and the outcome |
| Hazard to mitigation to verification | Shows risk control |
| Change request to impact analysis to re-verification | Shows change control |

**Example: Compliance Matrix Excerpt**

```yaml
compliance_matrix:
  - requirement_id: REG-EU-2023-1230-1.2.1     # placeholder identifier
    source: "Machinery regulation essential safety requirement (control systems)"
    system_requirements: [SYS-SAFE-021, SYS-SAFE-022]
    standards_applied: ["ISO 13849-1", "ISO 10218-2"]
    verification:
      - id: VER-0412
        method: "Validation test of protective stop"
        result_ref: "evidence/test-reports/VER-0412-rev-B.pdf"
        configuration: "sw-2.7.1, hw-rev-D"
    status: "verified"
  - requirement_id: STD-ISO10218-2-5.10
    source: "Collaborative operation: speed and separation monitoring"
    system_requirements: [SYS-SAFE-035]
    verification:
      - id: VER-0455
        method: "Simulation and physical test of stopping distance"
        result_ref: "evidence/test-reports/VER-0455-rev-A.pdf"
        configuration: "sw-2.7.1, hw-rev-D"
    status: "open, awaiting physical test"
```

The identifiers above are illustrative placeholders, not citations of actual clause numbers.

### Comparison of Selected Regimes

| Aspect | Aviation (Airborne Software) | Automotive | Medical Devices | Rail | Industrial Machinery |
| --- | --- | --- | --- | --- | --- |
| Primary regulators | FAA, EASA | NHTSA, EU approval authorities, UNECE | FDA, EU notified bodies | ERA, national authorities, FRA | EU notified bodies (higher-risk), OSHA and NRTLs |
| Approval model | Authority approval with delegation | Self-certification (US), type approval (EU) | Clearance, approval, or notified body assessment | Authorization with independent assessment | Self-assessment or third-party by category |
| Rigor tiers | DAL A to E | ASIL A to D, QM | Software safety class A to C (IEC 62304), device class | SIL 0 to 4 | PL a to e, SIL 1 to 3 |
| Core software standard | DO-178C | ISO 26262-6 | IEC 62304 | EN 50128 / EN 50716 | IEC 61508, IEC 62061, ISO 13849 |
| Safety argument | Certification plans and data, safety assessment | Safety case per ISO 26262, UL 4600 | Risk management file | Formal safety case | Technical file with risk assessment |
| Post-market | Continued airworthiness | Recalls, monitoring | Vigilance and post-market surveillance | Safety management and incident investigation | Market surveillance |

Category details, class boundaries, and processes vary by edition and jurisdiction.

### Planning a Certification Program

1. **Identify jurisdictions and markets** early because they determine the applicable regimes.
2. **Classify the product** and record the rationale, since misclassification drives cost and schedule risk.
3. **Assemble the certification basis**: laws, standards with edition numbers, and authority-issued guidance or special conditions.
4. **Engage the authority or assessor early** and document agreements (for example, meeting minutes, issue papers, or pre-submission feedback).
5. **Plan V&V for evidence**, so that tests, analyses, and reviews are designed to produce artifacts that satisfy objectives and can be reproduced.
6. **Establish configuration management, traceability, and tool qualification** before the evidence is generated.
7. **Prepare for audits** by keeping the technical file, quality records, and supplier evidence retrievable.
8. **Plan for change**, including impact analysis procedures, delta certification strategies, and post-market monitoring.

**Effort drivers**: novelty of technology, size of the software, rigor level, number of jurisdictions, use of third-party or open-source components, maturity of the authority's guidance for the technology, and the quality of the evidence trail.

### Supplier and Third-Party Component Considerations

- Suppliers may provide certification credit through certified components (for example, a certified real-time operating system with a qualification data package) or through evidence reuse. The integrator remains responsible for demonstrating that the component is applicable to the specific use and configuration.
- Commercial off-the-shelf (COTS) and open-source software require additional analysis. Common measures include service history evidence, additional testing, wrapping or partitioning, and restricted use. Acceptance depends on the authority and on the rigor level.
- Supply chain records (software bills of materials, provenance, licenses, vulnerability tracking) are increasingly expected, particularly under cybersecurity legislation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a standard is legally mandatory or, conversely, that compliance is optional | Wrong compliance strategy | Confirm which instruments the regulator invokes |
| Late engagement with the authority | Rework when the approach is rejected | Agree plans and means of compliance early |
| Reusing evidence without checking configuration equivalence | Evidence rejected | Tie evidence to specific configurations and perform delta analysis |
| Treating certification as a final testing phase | Schedule and cost overrun | Plan evidence generation from the start of the lifecycle |
| Ignoring post-market obligations | Loss of approval, enforcement action | Build monitoring, reporting, and change control into operations |
| Relying on outdated standard editions | Non-conformity | Track editions, transition periods, and regulator guidance |
| Weak traceability | Gaps found in audit | Maintain tool-supported bidirectional traceability |
| Confusing simulation credibility with software correctness | Simulation evidence not accepted | Provide validation evidence for the model in the domain of use |
| Overlooking cybersecurity and AI-specific legislation | Unexpected market barriers | Include security and AI regimes in the initial regulatory scan |

### Best Practices Summary

**Conclusion**

Certification is a structured conversation between a manufacturer and an authority (or its accredited delegate) about whether evidence justifies a claim of conformity or acceptable safety for a defined product, configuration, and use. Effective programs identify the applicable jurisdictions, classification, and standards early, agree the means of compliance with the assessor, generate reproducible and traceable V&V evidence throughout the lifecycle, maintain configuration and change control, and continue monitoring after release. Sector regimes differ in vocabulary, approval model, and rigor scale, yet they share the same logic of risk-based rigor, independent review, and evidence-backed argument. Legislation, standards, and guidance evolve, especially for AI, cybersecurity, and automated systems, so specific requirements and dates should always be confirmed against the current authoritative sources.

### Related Topics

**Related Topics**

- DO-178C, DO-254, and ARP4754A/ARP4761 in detail
- ISO 26262, ISO 21448 (SOTIF), and UL 4600 safety cases
- IEC 61508 and derived sector standards (IEC 62061, ISO 13849, EN 50128/50716)
- IEC 62304, ISO 14971, and FDA software and AI guidance
- ISO 10218 and ISO/TS 15066 for industrial and collaborative robots
- EU AI Act high-risk system conformity assessment
- Cybersecurity certification (IEC 62443, ISO/SAE 21434, UN R155, Cyber Resilience Act)
- Goal Structuring Notation and assurance case tooling
- Simulator credibility assessment and virtual certification credit
- Independent Verification and Validation (IV&V) and independent safety assessment
- Post-market surveillance, incident reporting, and continued airworthiness
- Delta certification and change impact analysis