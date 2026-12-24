## Automotive Functional Safety Certification Pathways


### Purpose and Scope

Functional safety in road vehicles is the absence of unreasonable risk due to hazards caused by malfunctioning behavior of electrical and/or electronic (E/E) systems. The governing standard is ISO 26262 (*Road vehicles, Functional safety*), which defines a safety lifecycle, risk classification (ASIL), and requirements for hardware, software, processes, and supporting activities.

A central point for anyone planning a "certification" effort: **ISO 26262 is not a certification scheme in the way aviation type certification is.** No single authority issues an "ISO 26262 certificate" that legally authorizes a vehicle for sale. Instead, conformity to ISO 26262 is demonstrated through a **functional safety assessment** and, optionally, through **independent third-party assessment or certification** of a product, process, or organization. Legal market access is governed separately by vehicle type approval or self-certification regimes, which may reference functional safety as one input. Terminology and practice vary by OEM, supplier, and assessor, so specifics should be confirmed against current standards and the parties involved.

**Key Points**

- Functional safety conformity, legal market access, and process maturity assessment are three distinct pathways that are often confused.
- ISO 26262 requires a **confirmation** framework (confirmation reviews, functional safety audit, functional safety assessment) whose independence requirements scale with ASIL.
- Third-party certificates (for example from TÜV, exida, DEKRA, or similar assessors) are voluntary commercial evidence unless a customer contract requires them. Their scope is limited to what was assessed.
- Suppliers typically work under a **Development Interface Agreement (DIA)** with the OEM, allocating safety activities and work products.
- Cybersecurity (ISO/SAE 21434, UN R155), SOTIF (ISO 21448), and automated driving assurance (UL 4600 and others) interact with functional safety and increasingly sit beside it in the evidence package.

### Terminology

| Term | Meaning |
| --- | --- |
| ASIL | Automotive Safety Integrity Level, A (lowest) to D (highest), plus QM (quality management, no ISO 26262 requirements) |
| Item | The system or array of systems to which ISO 26262 is applied |
| SEooC | Safety Element out of Context, an element developed without knowing the exact item context, based on assumptions |
| Safety case | Argument, supported by evidence, that the item is free of unreasonable risk |
| Confirmation measures | Confirmation reviews, functional safety audit, and functional safety assessment |
| Functional safety assessment | Examination of whether the achieved functional safety of the item meets the safety goals |
| DIA | Development Interface Agreement between customer and supplier defining responsibilities and work products |
| Type approval | Regulatory approval of a vehicle type (EU and UNECE model) |
| Self-certification | Manufacturer declares conformity to regulations (US FMVSS model) |
| Assessor | Person or organization performing an independent assessment |

### Pathways Overview

There are four distinct pathways, and a real program usually combines several.

| Pathway | Question Answered | Authority | Output |
| --- | --- | --- | --- |
| Regulatory market access | May this vehicle be sold and operated? | Type approval authority (EU/UNECE), manufacturer self-certification under NHTSA oversight (US), national authorities elsewhere | Type approval, certificate of conformity |
| ISO 26262 conformity (internal) | Have we satisfied ISO 26262 for this item or element? | Organization's own safety management, with independent assessor per ASIL | Functional safety assessment report, safety case |
| Third-party product or process certification | Does an independent body confirm conformity of this product, process, or organization? | Accredited certification body (voluntary or customer-required) | Certificate with defined scope and validity |
| Process capability assessment | Are development processes mature enough? | Assessors under Automotive SPICE or similar | Capability level rating |

```mermaid
flowchart TD
    A[Vehicle or Item Program] --> B{Which question?}
    B --> C[Market access]
    B --> D[ISO 26262 conformity]
    B --> E[Third-party certificate]
    B --> F[Process maturity]
    C --> C1[Type approval: EU / UNECE]
    C --> C2[Self-certification: US FMVSS]
    D --> D1[Safety case and FSA report]
    D --> D2[Confirmation measures by ASIL]
    E --> E1[Product certificate: component or SEooC]
    E --> E2[Process or organization certificate]
    F --> F1[Automotive SPICE assessment]
    D1 --> G[Evidence to OEM and regulators]
    E1 --> G
    E2 --> G
    F1 --> G
    C1 --> H[Vehicle on market]
    C2 --> H
    G --> H
```

### Regulatory Market Access Context

#### United States

The National Highway Traffic Safety Administration (NHTSA) administers the Federal Motor Vehicle Safety Standards under a **self-certification** model. Manufacturers certify that vehicles comply, and NHTSA enforces through compliance testing, defect investigations, and recalls. ISO 26262 is not mandated by FMVSS. However, conformity to it is widely treated as accepted state-of-the-art practice and is relevant to product liability and defect analysis. NHTSA has issued voluntary guidance and general orders relating to automated driving systems and crash reporting. Confirm current rules.

#### European Union and UNECE

Vehicles are subject to **type approval** under Regulation (EU) 2018/858 and UNECE regulations under the 1958 Agreement (administered through WP.29). A type approval authority, supported by designated technical services, assesses the vehicle type. Several UN Regulations create direct links to functional safety and related disciplines:

- **UN R79** (steering equipment) includes requirements for complex electronic control systems, with an assessment of the safety concept and verification, and refers to functional safety documentation.
- **UN R13-H** (braking) has provisions for electronic control and a safety concept assessment.
- **UN R155** requires a certified Cybersecurity Management System (CSMS) and vehicle type cybersecurity approval.
- **UN R156** requires a Software Update Management System (SUMS).
- **UN R157** (Automated Lane Keeping Systems) requires a safety management system audit, safety concept assessment, and verification, with reference to safety-of-the-intended-function and functional safety evidence.

These regulations do not state "certify to ISO 26262" as a blanket requirement. They require demonstrations of safe behavior and safety management, for which ISO 26262 evidence is a common means. Details vary by regulation revision and approval authority.

#### Other Regions

China, Japan, Korea, and others operate their own type approval or certification regimes, and some reference ISO 26262 or national equivalents in guidance or standards. Requirements change, and each market must be checked.

### ISO 26262 Conformity Framework

#### Lifecycle and Parts

The 2018 second edition comprises twelve parts. The ones most relevant to certification pathways:

| Part | Title / Scope |
| --- | --- |
| 2 | Management of functional safety (safety plan, safety culture, confirmation measures) |
| 3 | Concept phase (item definition, hazard analysis and risk assessment, safety goals) |
| 4 | Product development at the system level |
| 5 | Product development at the hardware level |
| 6 | Product development at the software level |
| 8 | Supporting processes (configuration management, change management, tool confidence, qualification of components, proven in use) |
| 9 | ASIL-oriented and safety-oriented analyses (decomposition, dependent failure analysis) |
| 10 | Guidelines |
| 11 | Guidelines on application to semiconductors |
| 12 | Adaptation for motorcycles |

Part 7 (production, operation, service, decommissioning) also matters for the full lifecycle. Part 1 is vocabulary.

#### ASIL Determination

ASIL is derived from three parameters assessed in the hazard analysis and risk assessment (HARA): severity (S1 to S3), exposure (E1 to E4), and controllability (C1 to C3). A commonly cited simplified relation is that ASIL rises as the sum of the class indices increases:

$$\text{ASIL sum} = S + E + C$$

with the standard's table mapping sums of 10 to ASIL D, 9 to ASIL C, 8 to ASIL B, 7 to ASIL A, and 6 or lower to QM (where S1, E1, or C1 combinations follow the table's entries). This arithmetic is a memory aid consistent with the standard's table for the typical index ranges. The standard's own table is authoritative, and classes S0, E0, and C0 result in QM.

**Example: ASIL Lookup**

```python
def asil(s: int, e: int, c: int) -> str:
    """s in 1..3, e in 1..4, c in 1..3. Returns 'QM' or 'A'..'D'.
    Mirrors the ISO 26262-3 determination table via the index-sum pattern.
    Verify against the current edition before use."""
    if min(s, e, c) < 1:
        return "QM"
    total = s + e + c
    return {10: "D", 9: "C", 8: "B", 7: "A"}.get(total, "QM")

print(asil(3, 4, 3))  # severe, frequent, uncontrollable
print(asil(3, 3, 2))
print(asil(2, 2, 2))
```

**Output**

```text
D
B
QM
```

#### Confirmation Measures and Independence

ISO 26262-2 defines three confirmation measures with independence recommendations that scale with ASIL. The table summarizes the pattern. The standard's exact table and wording control.

| Confirmation Measure | Purpose | Independence Pattern (summary) |
| --- | --- | --- |
| Confirmation review | Check that specific work products meet the standard's requirements (for example hazard analysis, safety plan, safety case) | Higher ASIL calls for a person from a different team or department, and for ASIL D of a different organization or management chain, depending on the work product |
| Functional safety audit | Evaluate implementation of the processes required for functional safety | Independence from the project team, increasing with ASIL |
| Functional safety assessment | Judge whether the item achieves functional safety | Independence from the project team, increasing with ASIL, with the highest level often assigned to an external party at ASIL D |

The assessor's role is to provide an independent judgment supporting the release for production, not to certify legal compliance. The result feeds the safety case and the release decision.

### Safety Case and Functional Safety Assessment

The safety case is a structured argument supported by evidence. ISO 26262 requires one (Part 2), and its typical contents follow.

| Section | Content |
| --- | --- |
| Item definition and scope | Boundaries, operating environment, assumptions |
| Safety goals and ASILs | HARA results |
| Safety concept | Functional and technical safety requirements, allocation, safe states, fault tolerance times |
| Evidence of development | Design, implementation, and verification work products at system, hardware, and software levels |
| Analyses | FMEA, FTA, dependent failure analysis, hardware architectural metrics, ASIL decomposition rationale |
| Confirmation records | Review, audit, and assessment reports |
| Production and operation | Production control plan, field monitoring, and incident handling |
| Open issues | Known limitations, residual risk, and conditions of use |

Goal Structuring Notation (GSN) is a common notation for the argument. UL 4600 (*Standard for Evaluation of Autonomous Products*) adopts a safety-case-based approach for autonomous vehicles and can complement ISO 26262.

```mermaid
flowchart TD
    G0["G0: Item is free of unreasonable risk from E/E malfunction"]
    S0["S0: Argument over safety goals"]
    G1["G1: SG1 satisfied (ASIL D)"]
    G2["G2: SG2 satisfied (ASIL B)"]
    C1["C1: Item definition and assumptions"]
    G11["G11: Safety concept is complete and consistent"]
    G12["G12: Hardware metrics achieved"]
    G13["G13: Software meets ASIL D process and verification"]
    E1["E1: Safety analyses and reviews"]
    E2["E2: SPFM / LFM / PMHF results"]
    E3["E3: Unit, integration, coverage, and fault injection tests"]
    E4["E4: Confirmation review and FSA reports"]
    G0 --> S0
    C1 --> G0
    S0 --> G1
    S0 --> G2
    G1 --> G11
    G1 --> G12
    G1 --> G13
    G11 --> E1
    G12 --> E2
    G13 --> E3
    G0 --> E4
```

### Hardware Verification Metrics

ISO 26262-5 defines quantitative hardware architectural metrics and a probabilistic metric for random hardware failures. Target values depend on ASIL, and the standard gives them for ASIL B to D.

| Metric | Meaning | ASIL B | ASIL C | ASIL D |
| --- | --- | --- | --- | --- |
| Single-Point Fault Metric (SPFM) | Coverage against single-point and residual faults | ≥ 90% | ≥ 97% | ≥ 99% |
| Latent Fault Metric (LFM) | Coverage against latent multiple-point faults | ≥ 60% | ≥ 80% | ≥ 90% |
| PMHF target (per hour) | Probabilistic Metric for random Hardware Failures | < $10^{-7}$ | < $10^{-7}$ | < $10^{-8}$ |

The SPFM is defined as:

$$\text{SPFM} = 1 - \frac{\sum_{\text{SPF, RF}} \lambda}{\sum_{\text{safety-related}} \lambda}$$

where $\lambda$ is the failure rate of a hardware element, SPF are single-point faults, RF are residual faults, and the denominator sums all safety-related element failure rates. The Latent Fault Metric is analogously:

$$\text{LFM} = 1 - \frac{\sum_{\text{MPF,latent}} \lambda}{\sum_{\text{safety-related}} \lambda - \sum_{\text{SPF, RF}} \lambda}$$

These are values for random hardware failures. Systematic failures are addressed through process rigor, not these metrics. Alternative evaluation methods for PMHF exist in the standard, and confirm current values in the edition applied.

**Example: SPFM Calculation**

```python
def spfm(total_safety_lambda_fit: float, spf_rf_lambda_fit: float) -> float:
    """Failure rates in FIT (failures per 1e9 hours)."""
    return 1.0 - spf_rf_lambda_fit / total_safety_lambda_fit

total = 250.0   # safety-related failure rate, FIT
spf_rf = 1.6    # single-point + residual fault contribution, FIT
value = spfm(total, spf_rf)
print(f"SPFM = {value:.4f}  (ASIL D target >= 0.99: {value >= 0.99})")
```

**Output**

```text
SPFM = 0.9936  (ASIL D target >= 0.99: True)
```

(Values are illustrative and not from a real design.)

### Software Verification Evidence

ISO 26262-6 prescribes methods with recommendation strength ("++" highly recommended, "+" recommended, "o" no recommendation) by ASIL. Examples of the pattern:

| Activity | Typical Higher-ASIL Expectation |
| --- | --- |
| Requirements-based unit testing | Highly recommended at all ASILs |
| Structural coverage at unit level | Statement coverage (ASIL A to B), branch coverage (highly recommended at B to D), MC/DC (highly recommended at ASIL D) |
| Static analysis | Highly recommended at higher ASILs |
| Fault injection | Recommended at higher ASILs for verifying safety mechanisms |
| Resource usage and timing verification | Required by design verification objectives |
| Back-to-back model and code testing | Recommended where model-based development is used |

Statements about recommendations vary by table and ASIL. Consult the standard's tables directly.

### Tool Confidence

ISO 26262-8 requires evaluating software tools used in development and verification. The **Tool Impact (TI)** and **Tool error Detection (TD)** classes combine to give a **Tool Confidence Level (TCL1 to TCL3)**:

|  | TD1 | TD2 | TD3 |
| --- | --- | --- | --- |
| TI1 | TCL1 | TCL1 | TCL1 |
| TI2 | TCL1 | TCL2 | TCL3 |

For TCL2 and TCL3, qualification methods such as increased confidence from use, evaluation of the tool development process, or validation of the tool are chosen according to ASIL. Compilers, code generators, static analyzers, and test tools commonly fall under this analysis.

### Component and Supplier Pathways

#### Safety Element out of Context (SEooC)

An SEooC is developed on assumptions about the intended item context (assumed safety goals, ASIL, interfaces, and operating conditions), because the eventual customer is unknown. Typical semiconductor, microcontroller, operating system, and middleware products follow this route. The integrator must show that the assumptions hold in the actual item, or must resolve the differences through analysis and additional measures.

**Example: SEooC Assumption Record**

```yaml
seooc:
  name: safety-mcu-x1
  intended_asil: D
  assumed_use: "Central controller for electric power steering"
  assumptions:
    - id: A-01
      text: "External watchdog supervises the MCU with a reaction time of 5 ms or less."
    - id: A-02
      text: "System integrator implements a safe state that removes assist torque."
    - id: A-03
      text: "Clock and supply monitoring are provided by the integrator's power management IC."
  safety_manual_ref: "SM-safety-mcu-x1-rev-C"
  hw_metrics_claimed:
    spfm_percent: 99.2
    lfm_percent: 91.0
  integrator_obligations:
    - "Validate assumptions A-01 to A-03 against the item safety concept."
    - "Report deviations to the supplier per the DIA."
```

Values are illustrative placeholders.

#### Development Interface Agreement

The DIA defines who does what between customer and supplier. It typically covers the appointment of safety managers, the split of safety activities, the work products to be exchanged, the tailoring of the lifecycle, the confirmation measures and who performs them, change and issue reporting, and audit access. Absence of a clear DIA is a frequent source of assessment findings.

#### Qualification of Software and Hardware Components

ISO 26262-8 covers qualification of software components (for example an operating system or library) and hardware components, based on the component's specification and evidence of suitability. **Proven in use** arguments (field service history) are permitted under conditions on documentation, usage profile, and statistical evidence. Such arguments are limited by requirements on change control and comparable operational conditions.

### Third-Party Assessment and Certification

Independent bodies offer services that support or evidence conformity. They typically include:

- **Product certification** of a component (for example a microcontroller, sensor, or software library) to ISO 26262 at a stated ASIL for a stated scope and use.
- **Process certification** or assessment of the organization's functional safety management or development processes.
- **Functional safety assessment services** in which the assessor acts as the independent assessor for a project.
- **Tool certification** for development and verification tools, supporting tool confidence claims.
- **Cybersecurity management system audits** for UN R155 (with approval authorities or technical services).

Accreditation of certification bodies is generally to ISO/IEC 17065 (product certification) and ISO/IEC 17021 (management system certification), through national accreditation bodies. Certificates state scope, versions, ASIL, conditions of use, and validity. The accreditation and certification schemes of a specific assessor differ, so verify the scheme rules and scope.

**What a certificate does and does not show**

| A certificate can show | A certificate does not show |
| --- | --- |
| Independent judgment that the assessed work products satisfy the assessed requirements | That an entire vehicle is legally approved |
| Suitability of a component under stated assumptions | That the integrator's item-level safety case is complete |
| Process capability at the time of assessment | That processes are followed on every later project |

### Process Capability: Automotive SPICE

Automotive SPICE (based on ISO/IEC 33000 series and the process assessment model published by VDA QMC) assesses process capability for system and software engineering, with capability levels 0 to 5. OEMs often require capability level 2 or 3 for specified processes from suppliers. It is complementary to ISO 26262 and does not evaluate functional safety directly, though the two are commonly aligned, particularly for verification, configuration, and change management. Assessments are performed by competent assessors under the VDA scheme.

### Related Automotive Assurance Domains

| Domain | Standard or Regulation | Interaction with Functional Safety |
| --- | --- | --- |
| SOTIF | ISO 21448 | Addresses hazards from functional insufficiencies and reasonably foreseeable misuse without a system fault, typically relevant for perception and decision components |
| Cybersecurity | ISO/SAE 21434, UN R155, UN R156 | Security threats can cause safety hazards, and combined safety and security analysis and evidence are common |
| Automated driving assurance | UL 4600, ISO 34502, ISO/TS 5083 | Safety case approaches, scenario-based evaluation, and guidance for automated driving systems |
| Machine learning | ISO/PAS 8800 | Safety considerations for AI systems in road vehicles |
| Semiconductors | ISO 26262-11 | Guidance for applying the standard to microcontrollers, SoCs, and IP |

Behavior of these documents and their status (for example, whether a given document is a standard, publicly available specification, or technical specification) varies. Confirm current publication status.

### Verification and Validation Activities in the Pathway

| Level | Representative Activities |
| --- | --- |
| System | Requirements-based tests, integration tests, fault injection on hardware-in-the-loop, vehicle-level tests, validation of safety goals |
| Hardware | FMEDA, FTA, hardware fault injection, environmental and EMC tests, hardware integration tests |
| Software | Unit and integration tests, structural coverage, static analysis, timing and resource analysis, software fault injection, back-to-back testing |
| Safety mechanisms | Diagnostic coverage verification, fault reaction time measurement against fault tolerant time interval |
| Simulation | Scenario-based virtual testing, model-in-the-loop, software-in-the-loop, hardware-in-the-loop (credit depends on demonstrated simulator validity and tool confidence) |
| Vehicle | Proving ground and public road testing, safety validation for the intended operational conditions |

**Timing relation for safety mechanisms.** A safety mechanism must detect and react within the **Fault Tolerant Time Interval (FTTI)**:

$$T_{\text{detect}} + T_{\text{react}} \le \text{FTTI}$$

where $T_{\text{detect}}$ is the fault detection time and $T_{\text{react}}$ is the time to reach the safe state. Verification measures both on the target system.

**Example: Fault Reaction Time Check**

```python
def check_fttI(t_detect_ms, t_react_ms, ftti_ms, margin=0.8):
    total = t_detect_ms + t_react_ms
    return total, total <= ftti_ms * margin

results = [
    ("Torque sensor stuck", 12.0, 18.0, 50.0),
    ("Loss of rotor position", 20.0, 35.0, 50.0),
]
for name, td, tr, ftti in results:
    total, ok = check_fttI(td, tr, ftti)
    print(f"{name}: {total:.1f} ms of {ftti:.0f} ms FTTI, within 80% margin: {ok}")
```

**Output**

```text
Torque sensor stuck: 30.0 ms of 50 ms FTTI, within 80% margin: True
Loss of rotor position: 55.0 ms of 50 ms FTTI, within 80% margin: False
```

The 80% margin is an illustrative project policy, not a requirement of the standard.

### Typical Program Timeline

```mermaid
gantt
    title Functional Safety Pathway (illustrative)
    dateFormat  YYYY-MM-DD
    section Management
    Safety plan and DIA           :a1, 2026-01-05, 30d
    Confirmation reviews          :a2, after a1, 300d
    section Concept
    Item definition and HARA      :b1, 2026-01-20, 45d
    Safety goals and concept      :b2, after b1, 45d
    section Development
    System and HW/SW design       :c1, after b2, 150d
    Implementation and unit test  :c2, after c1, 120d
    Integration and validation    :c3, after c2, 100d
    section Assessment
    Functional safety audit       :d1, after c2, 20d
    Functional safety assessment  :d2, after c3, 40d
    Release for production        :milestone, after d2, 0d
```

### Planning a Certification Pathway

1. **Define the objective.** Decide whether the target is customer-required ISO 26262 conformity, regulatory approval, a component certificate for marketing, or a combination.
2. **Define the item or element and its context.** For components, decide whether the item context is known or whether the SEooC route applies.
3. **Perform HARA and assign ASILs** with documented rationale, and review with independence.
4. **Choose independence levels** for confirmation measures according to ASIL and customer requirements. Decide early whether an external assessor is used.
5. **Agree the DIA** with customers and suppliers, including tailoring, work products, tool responsibilities, and issue handling.
6. **Plan tool confidence** by listing tools, their TI and TD classes, and required qualification measures.
7. **Establish traceability and configuration management** from safety goals to tests, with change impact analysis.
8. **Build the safety case incrementally** and review it at milestones rather than at the end.
9. **Coordinate with related regimes.** Align with cybersecurity (R155), SOTIF, and process maturity assessments to avoid duplicated or conflicting evidence.
10. **Plan production and field phases** including production controls, field monitoring, and incident response.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Believing an ISO 26262 certificate confers legal approval | Wrong regulatory plan | Separate market access, conformity, and certificate questions |
| Weak or late DIA | Missing work products, disputed responsibilities | Agree DIA at project start and review at milestones |
| Unvalidated SEooC assumptions | Integration gaps, rework | Trace each assumption to the item safety concept and record disposition |
| ASIL decomposition without dependent failure analysis | Invalid decomposition claim | Perform and document dependent failure analysis and independence arguments |
| Insufficient independence in confirmation | Assessment findings | Choose reviewers and assessors per ASIL and organizational structure |
| Tool confidence ignored | Findings on evidence credibility | Classify tools and record qualification measures |
| Hardware metrics without traceable failure-rate sources | Metrics not accepted | Use documented sources for failure rates and justify diagnostic coverage |
| Simulation results without validation | Evidence rejected or discounted | Validate simulators and models and record their intended use and limits |
| Ignoring SOTIF and cybersecurity | Safety case incomplete for perception and connected features | Include these analyses in the plan and cross-reference them |
| Certificate scope drift | Certificate not applicable to shipped configuration | Compare certified version and conditions with the delivered product |
| Late safety case | Unresolved gaps at release | Maintain the safety case throughout development |

### Best Practices Summary

**Conclusion**

Automotive functional safety certification is best understood as several linked pathways rather than one approval. ISO 26262 supplies the technical framework, with ASIL-scaled rigor for development, verification, and independence of confirmation measures. Legal market access comes from type approval or self-certification regimes, which may draw on functional safety, cybersecurity, and automated driving evidence. Voluntary third-party certificates and Automotive SPICE ratings add independent confidence within the scope assessed. Successful programs classify the objective early, allocate responsibilities through a DIA, maintain a living safety case with traceability and configuration control, apply tool confidence and component qualification rigorously, and integrate SOTIF, cybersecurity, and process assessments so that evidence is consistent. Standards, regulations, and assessor schemes evolve, so specific requirements, tables, and thresholds should be confirmed against the current edition and the parties who will accept the evidence.

### Related Topics

**Related Topics**

- ISO 26262 parts 2 to 9 in depth, including HARA and ASIL decomposition
- Hardware architectural metrics, FMEDA, and PMHF evaluation
- Safety Element out of Context and semiconductor guidance (ISO 26262-11)
- Development Interface Agreements and supplier management
- ISO 21448 (SOTIF) and scenario-based validation
- ISO/SAE 21434, UN R155, and UN R156 cybersecurity and software update management
- UL 4600 and safety cases for autonomous vehicles
- ISO/PAS 8800 and machine learning safety assurance
- Automotive SPICE capability assessment
- Tool confidence and qualification under ISO 26262-8
- Type approval processes in the EU, UNECE, US, China, and Japan
- Field monitoring, incident response, and recall handling