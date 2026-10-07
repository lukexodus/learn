## IEC 61508 and the Safety Lifecycle


### Overview

**IEC 61508** ("Functional safety of electrical/electronic/programmable electronic safety-related systems") is the international umbrella standard for functional safety. It is published by the International Electrotechnical Commission (IEC) and is *generic*: it does not target a single industry, but defines the requirements, concepts, and lifecycle used to specify, design, implement, operate, and maintain safety-related E/E/PE systems (including safety PLCs, safety relays, safety-rated sensors, and safety-rated drives).

Many sector and application standards derive from it or align with it:

| Derived / Related Standard | Domain |
| --- | --- |
| IEC 61511 | Process industry (safety instrumented systems, SIS) |
| IEC 62061 | Machinery (safety-related electrical control systems) |
| IEC 61131-6 | Functional safety of PLCs |
| IEC 61513 | Nuclear power plant instrumentation and control |
| IEC 62279 / EN 50128 | Railway software |
| ISO 26262 | Road vehicles (adapted from IEC 61508) |
| IEC 61800-5-2 | Adjustable speed electrical power drive systems, safety functions |

Refresher on two concepts used throughout:

- A **safety function** is a function intended to achieve or maintain a safe state of the equipment under control (EUC) with respect to a specific hazardous event.
- **Safety Integrity Level (SIL)** is a discrete level (1 to 4, with 4 the highest) that specifies the required integrity of a safety function, expressed through target failure measures and systematic-capability requirements.

**Key Points**

- IEC 61508 is a *lifecycle* standard: safety is achieved by managing activities from concept through decommissioning, not by certifying a product at a single point in time.
- It addresses **random hardware failures** (through quantification) and **systematic failures** (through process rigor).
- It has seven parts. Parts 1 to 3 hold the normative requirements for management, hardware, and software. Part 4 holds definitions, Part 5 examples of methods for determining SIL, Part 6 guidelines for applying Parts 2 and 3, and Part 7 an overview of techniques and measures.
- Clause numbers, table values, and exact requirements depend on the edition (the second edition is commonly cited as 2010). Confirm details against the edition applicable to the project.

---

### Structure of IEC 61508

| Part | Title (short) | Content |
| --- | --- | --- |
| Part 1 | General requirements | Overall safety lifecycle, documentation, management of functional safety, verification, functional safety assessment |
| Part 2 | Requirements for E/E/PE systems | Hardware design and development, architectural constraints, PFD/PFH quantification, diagnostics |
| Part 3 | Software requirements | Software lifecycle, techniques and measures by SIL, verification |
| Part 4 | Definitions and abbreviations | Normative vocabulary |
| Part 5 | Examples of methods for determining SIL | Risk graph, LOPA, calibrated matrices, and similar (informative) |
| Part 6 | Guidelines on Parts 2 and 3 | Worked probability calculations, common cause estimates (informative) |
| Part 7 | Overview of techniques and measures | Catalog of techniques (FMEA, FTA, formal methods, and others) (informative) |

Parts 1 to 4 are normative; Parts 5 to 7 are informative guidance.

---

### Core Principles

#### 1. Risk-Based Approach

The required safety integrity comes from the risk analysis, not from an arbitrary choice. The required risk reduction is:

$$RRF_{required} = \frac{R_{unprotected}}{R_{tolerable}}$$

For a low-demand safety function, the corresponding target is:

$$PFD_{avg} \approx \frac{1}{RRF}$$

#### 2. Safety Integrity Levels and Modes of Operation

| Mode | Definition | Target Measure |
| --- | --- | --- |
| Low demand | Demanded no more than once per year | $PFD_{avg}$ |
| High demand | Demanded more than once per year | $PFH$ (per hour) |
| Continuous | Operates continuously to maintain safety | $PFH$ (per hour) |

| SIL | Low demand $PFD_{avg}$ | High demand / continuous $PFH$ (per hour) |
| --- | --- | --- |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | $\ge 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | $\ge 10^{-9}$ to $< 10^{-8}$ |

#### 3. Three Families of SIL Requirements

A safety function only achieves a given SIL if **all three** are satisfied:

| Family | What it Covers | Typical Evidence |
| --- | --- | --- |
| Quantitative (probabilistic) | Random hardware failure measure ($PFD_{avg}$ or $PFH$) meets the target | Reliability calculation using failure-rate data (for example, from FMEDA) |
| Architectural constraints | Minimum hardware fault tolerance (HFT) given safe failure fraction (SFF) and component type (Route 1H), or proven-in-use data (Route 2H) | HFT and SFF analysis, per Part 2 tables |
| Systematic integrity | Avoidance and control of systematic faults through lifecycle rigor and techniques | Systematic capability (SC 1 to 4) demonstrated by process compliance (Route 1S) or proven-in-use (Route 2S), or compliant item route (Route 3S) for certain items |

#### 4. Random vs. Systematic Faults

| Aspect | Random Hardware Faults | Systematic Faults |
| --- | --- | --- |
| Origin | Physical degradation, component defects | Errors in specification, design, software, procedures, operation |
| Handling | Quantify failure rates; add redundancy and diagnostics | Apply lifecycle rigor, review, verification, testing, independence |
| Reduced by redundancy? | Yes (subject to common cause) | Not by identical redundancy alone (a shared flaw defeats all channels) |
| Measure | $PFD_{avg}$, $PFH$, SFF | Systematic capability (SC) |

---

### The Overall Safety Lifecycle

IEC 61508-1 defines an **overall safety lifecycle** as a framework of phases. The phases cover the whole life of the safety-related system, from initial concept through decommissioning.

```mermaid
flowchart TD
    P1[1. Concept] --> P2[2. Overall scope definition]
    P2 --> P3[3. Hazard and risk analysis]
    P3 --> P4[4. Overall safety requirements]
    P4 --> P5[5. Overall safety requirements allocation]
    P5 --> P6[6. Overall operation and maintenance planning]
    P5 --> P7[7. Overall safety validation planning]
    P5 --> P8[8. Overall installation and commissioning planning]
    P5 --> P9[9. E/E/PE safety-related systems: realisation]
    P5 --> P10[10. Other risk reduction measures: realisation]
    P9 --> P12[12. Overall installation and commissioning]
    P10 --> P12
    P12 --> P13[13. Overall safety validation]
    P13 --> P14[14. Overall operation, maintenance and repair]
    P14 --> P15[15. Overall modification and retrofit]
    P15 --> P16[16. Decommissioning or disposal]
    P15 -.-> P3
```

#### Phase-by-Phase Description

| Phase | Name | Purpose and Typical Outputs |
| --- | --- | --- |
| 1 | Concept | Understand the EUC and its environment; gather information on hazards, regulations, and history |
| 2 | Overall scope definition | Define boundaries of the EUC and EUC control system, and the scope of the hazard and risk analysis |
| 3 | Hazard and risk analysis | Identify hazards, hazardous events, event sequences, and estimate the risk associated with each |
| 4 | Overall safety requirements | Define the safety functions and safety integrity requirements needed to reach tolerable risk |
| 5 | Overall safety requirements allocation | Allocate safety functions to E/E/PE systems, other technology systems, and external risk-reduction facilities; assign SIL to each |
| 6 | Overall operation and maintenance planning | Plan operating, maintenance, proof-test, and repair procedures |
| 7 | Overall safety validation planning | Plan how the overall safety of the installed system will be validated |
| 8 | Overall installation and commissioning planning | Plan installation and commissioning activities |
| 9 | E/E/PE system safety requirements specification and realisation | Specify, design, implement, integrate, and verify the E/E/PE system (details in the E/E/PE system lifecycle) |
| 10 | Other technology safety-related systems realisation | Realize non-E/E/PE measures (for example, mechanical relief devices) |
| 11 | External risk reduction facilities realisation | Realize measures such as containment or fire walls |
| 12 | Overall installation and commissioning | Install and commission according to plan |
| 13 | Overall safety validation | Confirm the installed system meets the overall safety requirements |
| 14 | Overall operation, maintenance, and repair | Operate safely; carry out proof tests; record and analyze failures |
| 15 | Overall modification and retrofit | Manage changes with impact analysis and re-entry into the appropriate lifecycle phase |
| 16 | Decommissioning or disposal | Retire equipment while managing residual hazards |

Phase numbering follows the commonly published lifecycle model in the standard (the figure in Part 1). Phase grouping and naming may differ slightly between editions, so confirm against the edition in use.

#### Supporting Activities Throughout the Lifecycle

Three ongoing activities run in parallel with all phases:

| Activity | Description |
| --- | --- |
| Management of functional safety | Planning, roles and responsibilities, competence, configuration management, documentation |
| Verification | Confirm each phase's outputs meet the requirements of the preceding phase |
| Functional safety assessment | Independent review, with a degree of independence that depends on SIL and consequence, to judge whether functional safety has been achieved |

---

### The E/E/PE System Lifecycle (Phase 9 in Detail)

For the hardware and software that implement the safety function, IEC 61508 defines a detailed development lifecycle, commonly drawn as a **V-model**.

```mermaid
flowchart TD
    A[E/E/PE system safety requirements specification] --> B[E/E/PE system design and development: architecture]
    B --> C[Hardware and software design]
    C --> D[Hardware and software implementation]
    D --> E[Hardware and software module testing]
    E --> F[Integration testing]
    F --> G[E/E/PE system safety validation]
    A -.validates.-> G
    B -.verifies.-> F
    C -.verifies.-> E
```

| Stage | Key Activities | Typical Deliverables |
| --- | --- | --- |
| Safety requirements specification (SRS) | Specify each safety function and its safety integrity requirements (see contents below) | SRS document, traceability to hazard analysis |
| Architecture and design | Define channels, redundancy, diagnostics, interfaces, and reaction to detected faults | Architecture description, FMEA, reliability model |
| Hardware design and development | Design circuits, select components, analyze failure modes | Schematics, FMEDA, PFD/PFH calculation |
| Software design and development | Design software architecture, modules, and interfaces using structured methods | Software design specification, coding standard |
| Integration | Combine hardware and software | Integration test records |
| Validation | Demonstrate system meets the SRS in its intended environment | Validation plan and report |

#### Contents of a Safety Requirements Specification (SRS)

| Element | Description |
| --- | --- |
| Safety function description | The action to be performed and the hazardous event addressed |
| Safe state | Required end state on demand or detected fault |
| Target integrity | SIL and mode of operation (low demand, high demand, continuous) |
| Demand rate | Expected frequency of demand |
| Response time | Maximum time from demand to safe state (process safety time constraint) |
| Interfaces | Operator interfaces, other systems, and communication |
| Operating modes | Normal, startup, maintenance, and modes where the function is bypassed |
| Reset, override, and bypass | How and when they are allowed, and what compensating measures apply |
| Environmental conditions | Temperature, EMC, vibration, humidity, and others |
| Proof-test requirements | Interval and procedure |
| Fault reaction | Required behavior on detected internal or external fault |

**Response-time requirement**

$$t_{sensor} + t_{logic} + t_{final\ element} \le t_{process\ safety}$$

If the sum of worst-case component response times exceeds the process safety time, the safety function is not effective, regardless of its SIL.

---

### Hardware Requirements (Part 2)

#### Hardware Fault Tolerance and Safe Failure Fraction

Failure rates are classified as:

| Symbol | Category |
| --- | --- |
| $\lambda_{S}$ | Safe failures |
| $\lambda_{DD}$ | Dangerous detected failures |
| $\lambda_{DU}$ | Dangerous undetected failures |

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$



$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

**Architectural constraints (Route 1H)**: the standard distinguishes *Type A* subsystems (well-defined failure modes, well-understood behavior, and field data available) from *Type B* subsystems (complex components, such as those containing microprocessors, where failure modes are not all well defined). For each type, a table maps SFF band and HFT to the maximum SIL claimable for the subsystem.

An illustrative summary (representative of the second-edition Route 1H tables; verify against the standard):

| SFF | Type A, HFT 0 | Type A, HFT 1 | Type A, HFT 2 | Type B, HFT 0 | Type B, HFT 1 | Type B, HFT 2 |
| --- | --- | --- | --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | SIL 3 | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 4 | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 4 | SIL 2 | SIL 3 | SIL 4 |
| $\ge$ 99% | SIL 3 | SIL 4 | SIL 4 | SIL 3 | SIL 4 | SIL 4 |

**Reading the table**: a Type B subsystem such as a safety PLC CPU with SFF of 95% and HFT 0 is limited to SIL 2 by the architectural constraints; to claim SIL 3, use HFT 1 (for example, a redundant 1oo2 structure).

**Route 2H** is an alternative based on proven-in-use data and confidence-level requirements, with different HFT requirements.

#### Probability Quantification

For a low-demand 1oo1 channel with a perfect proof test, a common simplified estimate is:

$$PFD_{avg} \approx \frac{\lambda_{DU}\, T_i}{2}$$

For a 1oo2 redundant configuration, a commonly cited simplified form neglecting diagnostics and common cause is:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_i)^2}{3}$$

Adding a common cause contribution with beta factor $\beta$:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_i)^2}{3} + \beta\,\lambda_{DU}\frac{T_i}{2}$$

**Example**

$\lambda_{DU} = 1\times10^{-7}$ per hour, $T_i = 8760$ h, $\beta = 0.05$.

1oo1:

$$PFD_{avg} \approx \frac{1\times10^{-7} \times 8760}{2} = 4.38\times10^{-4}$$

1oo2 (with common cause):

$$\frac{(1\times10^{-7}\times 8760)^2}{3} = \frac{(8.76\times10^{-4})^2}{3} \approx 2.56\times10^{-7}$$



$$\beta\,\lambda_{DU}\frac{T_i}{2} = 0.05 \times 4.38\times10^{-4} = 2.19\times10^{-5}$$



$$PFD_{avg,1oo2} \approx 2.56\times10^{-7} + 2.19\times10^{-5} \approx 2.22\times10^{-5}$$

**Output**

| Architecture | $PFD_{avg}$ | Low-demand SIL range on PFD alone |
| --- | --- | --- |
| 1oo1 | $4.4\times10^{-4}$ | SIL 3 range ($10^{-4}$ to $10^{-3}$) |
| 1oo2 with $\beta = 5\%$ | $2.2\times10^{-5}$ | SIL 4 range ($10^{-5}$ to $10^{-4}$) |

**Conclusion**: redundancy improves the random-failure measure, but the common cause term dominates in the 1oo2 result. The simplified formulas assume constant failure rates, perfect proof tests, and no repair time; Part 6 and dedicated tools give more complete models. Architectural constraints and systematic capability still limit the claimable SIL regardless of the PFD number.

---

### Software Requirements (Part 3)

Part 3 defines a software safety lifecycle with the same V-model shape and a set of **techniques and measures** whose recommendation level depends on the target SIL.

| Recommendation Level | Meaning |
| --- | --- |
| HR | Highly recommended |
| R | Recommended |
| — | No recommendation for or against |
| NR | Not recommended |

Representative categories of measures:

| Category | Examples |
| --- | --- |
| Requirements and design | Structured and modular design, semi-formal methods, defensive programming |
| Language and coding | Use of a language subset, coding standard, avoidance of dynamic objects, limited interrupts, strongly typed languages |
| Verification | Static analysis, code review, dynamic analysis, test coverage (statement, branch, MC/DC at higher SIL) |
| Testing | Functional/black-box testing, boundary value analysis, fault injection |
| Configuration management | Version control, change control, traceability |
| Tools | Tool qualification and validation, use of certified compilers where required |

For PLC-based safety, most application developers work under the *limited variability language* provision of IEC 61508-3 (and its application through IEC 61131-6 and vendor safety manuals): they use certified safety function blocks and a restricted instruction set in a certified safety controller, instead of developing full-variability software.

**Example: Safety application development discipline**

| Practice | Rationale |
| --- | --- |
| Use only certified function blocks and instructions supported by the safety controller | Retains the systematic capability claimed by the vendor |
| Keep the safety program separate from the standard program | Prevents non-safety code from corrupting safety logic |
| Restrict data flow from standard to safety programs to defined, validated interfaces | Prevents unverified inputs from affecting safety outputs |
| Apply program signatures or checksums after validation | Detects unauthorized or accidental changes |
| Independent review and test of the safety program | Reduces systematic errors |
| Follow the safety manual of each component | Ensures the certified conditions of use are respected |

---

### Systematic Capability and Certification Concepts

**Systematic capability (SC 1 to 4)** expresses the confidence that a component or subsystem's systematic faults are avoided or controlled to the level associated with the corresponding SIL. A component with SC 3 may be used in a SIL 3 safety function (and in lower SILs), provided the other requirements are met.

Ways in which components are shown to satisfy the standard:

| Route | Description |
| --- | --- |
| Route 1S | Compliance with the systematic requirements of Parts 2 and 3 (development process) |
| Route 2S | Proven-in-use evidence for systematic aspects |
| Route 3S | Compliant item route, for pre-existing elements integrated into a compliant safety function [applicability depends on the type of element and edition] |
| Third-party certification | Independent assessment (by notified or accredited certification bodies) producing a certificate and safety manual, though the standard itself does not mandate certification in all cases |

The **safety manual** for a certified product defines the limits of use: allowed architectures, SFF/HFT data, proof-test interval assumptions, failure rates, diagnostic test intervals, and configuration constraints. Using the product outside those limits voids the claims.

---

### Functional Safety Management

Part 1 requires a documented **functional safety management system** covering:

| Element | Requirement (summary) |
| --- | --- |
| Policy and strategy | Documented approach to achieving functional safety |
| Roles and responsibilities | Defined for each lifecycle phase |
| Competence | Persons demonstrate competence appropriate to their role and the SIL |
| Safety plan | Planned activities, verification and assessment, and schedule |
| Configuration and change management | Controlled identification of items and changes, impact analysis |
| Documentation | Complete, traceable, and maintained records |
| Independence | Verification and assessment by persons or organizations with degrees of independence that increase with SIL and consequence severity |
| Incident and failure reporting | Collection and analysis of operating experience |

---

### Verification, Validation, and Functional Safety Assessment

| Activity | Question Answered | Example |
| --- | --- | --- |
| Verification | Did we build the thing *right* (does each output meet its input requirements)? | Design review against the SRS, code review, unit tests |
| Validation | Did we build the *right* thing (does the installed system meet the safety requirements in operation)? | Functional test of each safety function on site, including fault injection |
| Functional safety assessment | Is functional safety actually achieved? | Independent assessor reviews evidence at defined lifecycle stages |

**Example: Validation test cases for a guard-door safety function**

| Test | Expected Result |
| --- | --- |
| Open guard door during machine motion | Motion stops within the specified response time |
| Close door without reset | Machine does not restart |
| Close door and press reset, then start command | Machine restarts only after valid reset and start |
| Disconnect one channel of the dual-channel door switch | Safety controller detects fault and holds outputs in safe state |
| Simulate a welded contactor (feedback contact stuck) | Feedback monitoring detects fault, blocks restart, and signals diagnostic |
| Remove power to the safety controller | Outputs de-energize; safe state achieved |

---

### Operation, Maintenance, and Proof Testing

Safety integrity in service depends on maintaining the assumptions made during design.

| Activity | Purpose |
| --- | --- |
| Proof testing | Periodic test to reveal dangerous undetected failures; interval assumed in the $PFD_{avg}$ calculation |
| Diagnostics monitoring | Track diagnostic alarms and reaction to detected faults |
| Bypass management | Controlled procedures, authorization, compensating measures, and time limits; restoration checks |
| Failure and demand records | Compare observed data with assumptions (demand rate, failure rates) |
| Competence and training | Operators and maintenance staff understand safety functions and their limits |
| Spare parts and replacement | Replace with equivalent certified parts and revalidate as required |

**Proof test effectiveness**: a proof test that does not detect all dangerous undetected failures (imperfect coverage) leaves a residual failure fraction accumulating over the mission time. This increases the actual $PFD_{avg}$ beyond the perfect-test estimate, so proof test coverage should be evaluated in the design [treatment depends on the calculation method and data source].

---

### Modification and Management of Change

Any change to hardware, software, configuration, operating conditions, or procedures may affect the safety function. IEC 61508 requires:

1. **Modification request** with a description and reason.
2. **Impact analysis**: which safety functions, requirements, and lifecycle phases are affected.
3. **Return to the appropriate lifecycle phase** for re-specification, design, verification, and validation as needed.
4. **Authorization** before implementation.
5. **Documentation update** and configuration control.
6. **Retesting** proportionate to the impact, including regression testing of unchanged safety functions that might be affected.

```mermaid
flowchart TD
    A[Change request] --> B[Impact analysis]
    B --> C{Affects safety function or assumptions?}
    C -- No --> D[Record decision and implement under normal change control]
    C -- Yes --> E[Re-enter lifecycle at appropriate phase]
    E --> F[Update SRS and design]
    F --> G[Verify and validate changes]
    G --> H[Authorize and implement]
    H --> I[Update documentation and configuration baseline]
```

---

### Relationship to IEC 61511 and Machinery Standards

| Aspect | IEC 61508 | IEC 61511 | ISO 13849-1 / IEC 62061 |
| --- | --- | --- | --- |
| Primary audience | Manufacturers and developers of safety-related products and systems | End users, integrators, and operators of process-industry SIS | Machine builders |
| Focus | Product and system development, generic requirements | Application of certified/proven components in the process industry | Machine safety-related control systems |
| Integrity measure | SIL (1 to 4) | SIL (1 to 3 practically applied) | PL (a to e) or SIL CL (1 to 3) |
| Key metric | $PFD_{avg}$, $PFH$, SFF, HFT, SC | $PFD_{avg}$, HFT, "prior use" justification | PL from category, MTTF$_d$, DC, CCF, or PFH and SIL CL |
| Component evidence | Full development or proven-in-use | Compliance with 61508 or prior use | Manufacturer data, certified components |

For a machine builder integrating a certified safety PLC, the vendor has typically satisfied IEC 61508 for the product. The machine builder applies the machinery standards (ISO 13849-1 or IEC 62061), uses the product within its safety manual limits, and carries the application-level lifecycle responsibilities.

---

### Practical Implications for Safety PLC Users

| Task | Practical Action |
| --- | --- |
| Selecting a safety PLC | Check the certificate scope (SIL/SC, PL), safety manual, supported function blocks, and networks |
| Establishing required integrity | Use risk assessment (risk graph, LOPA, ISO 13849-1 risk graph) to assign a SIL or PL to each safety function |
| Designing the function chain | Choose sensors, logic, and final elements whose combined PFD/PFH, HFT, SFF, and SC meet the target |
| Programming | Use certified instructions, keep safety and standard code separated, follow coding and review rules |
| Commissioning | Perform documented functional tests and fault injection, record program signature |
| Operating | Maintain the proof-test schedule, bypass control, and change management |
| Auditing | Retain traceability from hazard to requirement to design to test |

**Example: Combining subsystem contributions (high demand, series chain)**

| Subsystem | PFH (per hour) |
| --- | --- |
| Safety switches (dual channel) | $4.0\times10^{-9}$ |
| Safety PLC (certified) | $1.0\times10^{-9}$ |
| Contactors with monitoring | $3.0\times10^{-9}$ |

$$PFH_{total} = 4.0\times10^{-9} + 1.0\times10^{-9} + 3.0\times10^{-9} = 8.0\times10^{-9}\ \text{per hour}$$

**Output**: $PFH_{total} = 8.0\times10^{-9}$ per hour, in the numerical SIL 4 band. If any subsystem has a systematic capability or architectural constraint limiting it to SIL 3, the overall function can be claimed only at SIL 3.

**Conclusion**: the claimable SIL is the minimum of what the numbers, architectural constraints, and systematic capability each allow.

---

### Common Misconceptions and Pitfalls

| Misconception or Pitfall | Correction |
| --- | --- |
| "A SIL 3 certified PLC means my application is SIL 3." | The application achieves a SIL only when the whole safety function (sensor, logic, final element, wiring, procedures) meets all requirements. |
| "Meeting the PFD number is enough." | Architectural constraints and systematic capability must also be satisfied. |
| "Redundancy removes the need for systematic rigor." | Common cause and systematic faults can affect all channels. |
| "Safety lifecycle ends at commissioning." | Operation, proof testing, modification management, and decommissioning are lifecycle phases. |
| "Any competent programmer can write the safety program." | Competence, restricted languages, certified blocks, and independent review are required. |
| "Proof tests can be skipped when nothing has failed." | Dangerous undetected failures are, by definition, not visible without testing. |
| "The SIL can be chosen for convenience." | Required SIL derives from the risk analysis and tolerable risk criteria. |
| "Bypasses are a maintenance convenience." | Bypasses reduce or remove protection and need controlled procedures and compensating measures. |
| "Standard edition does not matter." | Tables and requirements differ between editions; use the edition mandated by the project. |

---

### Summary

- IEC 61508 is the generic functional safety standard, providing the safety lifecycle, integrity levels (SIL 1 to 4), and requirements for hardware, software, and management. Many sector standards derive from it.
- The overall safety lifecycle runs from concept, hazard and risk analysis, and safety requirements, through realisation, installation, validation, operation and maintenance, modification, and decommissioning, with management, verification, and independent assessment throughout.
- Achieving a SIL requires satisfying three families of requirements: quantitative random-failure targets ($PFD_{avg}$ or $PFH$), architectural constraints (HFT and SFF), and systematic capability.
- The E/E/PE system and software lifecycles follow a V-model, with techniques and measures graded by SIL.
- PLC-based safety applications rely on certified components and safety manuals, restricted programming with certified function blocks, and disciplined validation, proof testing, and change management.
- Numerical tables, route definitions, and clause details depend on the edition. Confirm against the applicable edition of IEC 61508, the relevant application standard, and each component's safety manual.

**Related Topics**

- Risk assessment and SIL/PL determination (risk graph, LOPA)
- Safety requirements specification (SRS) authoring and review
- FMEDA and calculation of $\lambda_{S}$, $\lambda_{DD}$, $\lambda_{DU}$, SFF, and DC
- Safety PLC architectures (1oo2D, 2oo3) and internal diagnostics
- Safety application programming and certified function blocks (IEC 61131-6)
- Safety communication protocols (PROFIsafe, CIP Safety, FSoE)
- Proof test design, coverage, and interval optimization
- IEC 61511 lifecycle for safety instrumented systems
- ISO 13849-1 and IEC 62061 for machinery safety
- Functional safety management, competence, and independent assessment