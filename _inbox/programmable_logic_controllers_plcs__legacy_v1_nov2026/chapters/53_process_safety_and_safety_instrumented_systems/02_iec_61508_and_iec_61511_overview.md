## IEC 61508 and IEC 61511 Overview


### Overview

**Functional safety** is the part of overall safety that depends on a system or equipment operating correctly in response to its inputs. A **safety function** is a function that achieves or maintains a safe state for a hazardous event. A **Safety Integrity Level (SIL)** is one of a small number of discrete levels (1 to 4) that define the required or achieved risk reduction of a safety function.

Two standards form the foundation for PLC-based safety systems in process plants:

- **IEC 61508** is the generic, basic functional safety standard for electrical, electronic, and programmable electronic (E/E/PE) safety-related systems. It is written mainly for **manufacturers and developers** of safety devices, such as safety PLCs, transmitters, and logic solvers, and is also the parent of sector standards.
- **IEC 61511** is the **process-sector** application of the IEC 61508 principles. It is written for **users, designers, integrators, and operators** of **Safety Instrumented Systems (SIS)** built from components that conform to IEC 61508 or qualify by prior use.

A **Safety Instrumented System (SIS)** is an instrumented system that implements one or more **Safety Instrumented Functions (SIFs)**. Each SIF consists of at least one sensor, a logic solver (often a safety PLC), and a final element such as a shutdown valve.

**Key Points**

- IEC 61508 governs how safety devices are developed and certified. IEC 61511 governs how SIS are specified, designed, installed, operated, and maintained in process plants.
- Both standards use a **safety lifecycle** and a **risk-based** SIL concept.
- A device's SIL capability is not a SIL claim for the whole SIF. The SIF must be verified as a complete loop against the target.
- Edition and amendment status matters for compliance claims, so confirm the editions that apply to the project and jurisdiction.

### Edition and Status

| Standard | Status to verify |
| --- | --- |
| IEC 61511 (Parts 1 to 3) | Second edition published in 2016, with an amendment to Part 1 in 2017 [Unverified: exact amendment designation]. Part 3, the guidance on determining required SILs, was published on 21 July 2016, and a technical report, IEC TR 61511-0:2018, accompanies the series. |
| IEC 61508 | Edition 2.0 (2010) remains the published edition in widespread use. Edition 3 is under development, with publication expected in early 2027. |
| IEC 61508-3 Edition 3 (software) | The listing shows the close of voting on 13 November 2026, and technical changes include absorbing the earlier technical specification IEC TS 61508-3-1 into the main software clause with extension to systematic capability SC 3 and SC 4, clarified formal methods requirements, and added regression testing requirements. [IEC 61511-3:2016 ED2 +3](https://genorma.com/en/standards/iec-61511-3-2016-ed2) |

Standards status changes. Check the current catalogue entry before citing an edition in a safety plan.

### Standards Relationship

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Functional Safety Standards Family (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Functional Safety Standards Family (svg_diagram)</text>
<rect x="230" y="50" width="300" height="70" rx="8" fill="#1f4e79" stroke="#0b2742" />
<text x="380" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">IEC 61508</text>
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Generic E/E/PE functional safety (basic standard)</text>
<rect x="20" y="220" width="160" height="80" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="100" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">IEC 61511</text>
<text x="100" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Process industry</text>
<text x="100" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(SIS users)</text>
<rect x="200" y="220" width="160" height="80" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="280" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">IEC 62061</text>
<text x="280" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Machinery</text>
<text x="280" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(control systems)</text>
<rect x="380" y="220" width="160" height="80" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="460" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">IEC 61513</text>
<text x="460" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Nuclear</text>
<text x="460" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(I and C systems)</text>
<rect x="560" y="220" width="180" height="80" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="650" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Other derived standards</text>
<text x="650" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Rail (EN 50126/8/9),</text>
<text x="650" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">automotive (ISO 26262)</text>
<line x1="330" y1="120" x2="100" y2="220" stroke="#1f4e79" stroke-width="2" />
<line x1="360" y1="120" x2="280" y2="220" stroke="#1f4e79" stroke-width="2" />
<line x1="400" y1="120" x2="460" y2="220" stroke="#1f4e79" stroke-width="2" />
<line x1="430" y1="120" x2="650" y2="220" stroke="#1f4e79" stroke-width="2" />
<text x="380" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Sector standards adopt the IEC 61508 concepts for their own users and technologies</text>
</svg>

### Core Concepts

#### Safety Lifecycle and Risk Reduction

Both standards organize the work into a **safety lifecycle**: hazard and risk analysis, allocation of safety functions to protection layers, specification, design, realization, verification, validation, operation, modification, and decommissioning. The aim is to keep every required safety function traceable from the hazard to the tested hardware and software.

#### Modes of Operation and Safety Integrity Targets

The SIL target is expressed differently by mode of operation:

- **Low demand mode**: the safety function is demanded no more than once per year (and not more than twice the proof test frequency). The measure is the **average probability of dangerous failure on demand**, $PFD_{avg}$.
- **High demand or continuous mode**: demands are more frequent or the function acts continuously. The measure is the **average frequency of dangerous failure per hour**, $PFH$.

| SIL | Low demand $PFD_{avg}$ | Risk reduction factor | High demand / continuous $PFH$ (1/h) |
| --- | --- | --- | --- |
| 1 | $10^{-2} \le PFD_{avg} < 10^{-1}$ | 10 to 100 | $10^{-6} \le PFH < 10^{-5}$ |
| 2 | $10^{-3} \le PFD_{avg} < 10^{-2}$ | 100 to 1000 | $10^{-7} \le PFH < 10^{-6}$ |
| 3 | $10^{-4} \le PFD_{avg} < 10^{-3}$ | 1000 to 10000 | $10^{-8} \le PFH < 10^{-7}$ |
| 4 | $10^{-5} \le PFD_{avg} < 10^{-4}$ | 10000 to 100000 | $10^{-9} \le PFH < 10^{-8}$ |

SIL 4 is rare in the process sector. A scenario that appears to need SIL 4 normally calls for a design change that reduces the demand on the SIS.

#### Three Requirements for a Valid SIL Claim

A SIL claim for a SIF is credible only when three things are demonstrated:

1. **Random hardware failure integrity**: the calculated $PFD_{avg}$ or $PFH$ meets the target.
2. **Architectural constraints**: the structure has enough fault tolerance for the SIL, based on hardware fault tolerance (HFT) and safe failure fraction (SFF) or prior use evidence.
3. **Systematic integrity**: the lifecycle processes, tools, and measures used for design, software, and modification are adequate for the SIL. For devices this is expressed as **systematic capability (SC)**.

#### Failure Classification and Key Parameters

Failures are classified as safe or dangerous, and dangerous failures as detected or undetected by diagnostics:

$$\lambda = \lambda_S + \lambda_{DD} + \lambda_{DU}$$

where $\lambda_S$ is the safe failure rate, $\lambda_{DD}$ the dangerous detected rate, and $\lambda_{DU}$ the dangerous undetected rate (all per hour).

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}, \qquad SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

**Hardware fault tolerance (HFT)** of $N$ means that $N+1$ faults can cause loss of the safety function. A channel arrangement is written as **MooN**: $M$ out of $N$ channels must act for the safety function to be performed (for example, 1oo2 and 2oo3).

**Common cause failures** are failures of more than one channel from a single cause. They are modeled with a fraction $\beta$ of dangerous undetected failures that affect all channels.

### IEC 61508 in Detail

#### Parts of the Standard

| Part | Title / content |
| --- | --- |
| 1 | General requirements: overall safety lifecycle, functional safety management, documentation, competence, assessment |
| 2 | Requirements for E/E/PE systems: hardware design, architectural constraints, probability of failure, diagnostics |
| 3 | Software requirements: lifecycle, design, coding, verification, modification |
| 4 | Definitions and abbreviations |
| 5 | Examples of methods for determining SIL (risk graph, LOPA-type methods) |
| 6 | Guidelines on applying Parts 2 and 3, including worked reliability models |
| 7 | Overview of techniques and measures (FMEA, FTA, fault injection, and so on) |

Parts 1 to 4 are normative. Parts 5 to 7 are informative.

#### Architectural Constraints (Route 1H)

Route 1H limits the maximum SIL that a subsystem can claim from its SFF and HFT. The tables differ by subsystem type:

- **Type A**: simple components with well-defined failure modes, fully known behavior, and sufficient failure data (such as relays and many valves).
- **Type B**: complex components, such as those containing microprocessors, where failure modes are not all well defined.

**Type A subsystem**: maximum achievable SIL

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60 % | SIL 1 | SIL 2 | SIL 3 |
| 60 % to < 90 % | SIL 2 | SIL 3 | SIL 4 |
| 90 % to < 99 % | SIL 3 | SIL 4 | SIL 4 |
| ≥ 99 % | SIL 3 | SIL 4 | SIL 4 |

**Type B subsystem**: maximum achievable SIL

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60 % | not allowed | SIL 1 | SIL 2 |
| 60 % to < 90 % | SIL 1 | SIL 2 | SIL 3 |
| 90 % to < 99 % | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99 % | SIL 3 | SIL 4 | SIL 4 |

**Route 2H** is an alternative for hardware, based on credible, documented field feedback with a stated confidence level and on the HFT rules in the standard, rather than SFF. Check the standard for the minimum HFT rules and the required confidence and data quality.

#### Systematic Capability and Software Routes

For systematic integrity, a device has a **Systematic Capability (SC 1 to 4)**. This is the confidence that systematic faults in design, software, and processes are below the level that limits the SIL. Three routes exist:

- **Route 1S**: compliance with the IEC 61508 lifecycle requirements
- **Route 2S**: proven in use, supported by evidence
- **Route 3S**: assessment of pre-existing software (software only)

For a SIL 2 function, a single-channel device with SC 2 may be used. Systematic capability is not increased by redundancy unless a proper analysis supports it. [Inference] Diversity can help reduce systematic faults but needs a documented rationale.

#### Software Requirements (Part 3)

IEC 61508-3 uses a V-model with these elements:

- software safety requirements specification
- architecture and design
- module design and coding
- unit and integration testing
- software and hardware integration
- validation
- modification procedures with impact analysis

The standard lists techniques and measures with recommendation levels by SIL (for example, defensive programming, modular design, structured programming, static analysis, coding standards, and formal methods). Application programs in a safety PLC are usually written in a limited variability language (see below) and reuse a certified function block library, which greatly reduces the evidence needed.

### IEC 61511 in Detail

#### Parts of the Standard

| Part | Content |
| --- | --- |
| 1 | Framework, definitions, system, hardware, and application programming requirements (the normative core) |
| 2 | Guidelines for the application of Part 1 (informative) |
| 3 | Guidance for determining the required SIL (informative): risk graph, LOPA, and other methods |
| TR 61511-0 | Technical report introducing the standard (not a substitute for the parts) |

#### Clause Structure of Part 1

| Clause | Subject |
| --- | --- |
| 5 | Management of functional safety (planning, competence, assessment, audit, verification planning) |
| 6 | Safety lifecycle requirements |
| 7 | Verification |
| 8 | Process hazard and risk assessment (H&RA), including a security risk assessment of the SIS |
| 9 | Allocation of safety functions to protection layers |
| 10 | Safety requirements specification (SRS) for the SIS |
| 11 | Design and engineering of the SIS |
| 12 | Application program design, implementation, and testing |
| 13 | Factory acceptance testing (FAT) |
| 14 | Installation and commissioning |
| 15 | Validation |
| 16 | Operation and maintenance |
| 17 | Modification |
| 18 | Decommissioning |
| 19 | Information and documentation |

Clause numbering follows the second edition. Confirm numbering in the edition used.

```mermaid
flowchart TD
    A["Process hazard and risk assessment: HAZOP, LOPA"] --> B["Allocate safety functions to protection layers"]
    B --> C["Safety Requirements Specification: SIFs, SIL targets, safe states, response times"]
    C --> D["SIS design and engineering: select devices, architecture, calculate PFDavg"]
    D --> E["Application program design: LVL or FVL, safety PLC logic"]
    E --> F["Factory acceptance test"]
    F --> G["Installation and commissioning"]
    G --> H["Validation against SRS"]
    H --> I["Operation, proof testing, maintenance"]
    I --> J{"Modification needed?"}
    J -- "Yes" --> K["Management of change and impact analysis"]
    K --> B
    J -- "No" --> I
    I --> L["Decommissioning"]
    M["Management of functional safety, verification, assessment, and audit"] -.-> A
    M -.-> D
    M -.-> H
    M -.-> I
```

#### Hardware Fault Tolerance and Device Selection in IEC 61511

IEC 61511 offers two ways to show that a device is suitable:

- **IEC 61508 compliance**: the device is developed and assessed under IEC 61508 and comes with a safety manual giving $\lambda_{DU}$, SFF, SC, and conditions of use. The architectural constraints of IEC 61508 (Route 1H or 2H) then apply.
- **Prior use**: the user demonstrates that the device has proven suitable in similar service, with documented evidence and a minimum HFT based on SIL and mode. [Unverified] A commonly cited summary is a minimum HFT of 0 for SIL 1 and for SIL 2 in low demand mode, 1 for SIL 3, and 2 for SIL 4, but the exact values and reductions depend on the edition, so verify them in the standard.

A prior-use argument requires operating history, a controlled configuration, an assessment of the application similarity, and a plan for continued monitoring of the device.

#### Programming Language Categories

IEC 61511 classifies the way a logic solver is programmed:

| Category | Description | Typical examples |
| --- | --- | --- |
| FPL (Fixed Programming Language) | Configure parameters only, and the user cannot change the logic structure | Transmitter configuration, simple safety relays with parameter sets |
| LVL (Limited Variability Language) | Logic built from a restricted set of pre-defined, tested function blocks | Safety PLC function block diagrams using a certified library |
| FVL (Full Variability Language) | General-purpose languages with rich control flow | C, structured text without restrictions |

Most SIS application programs use LVL. The standard places most of the software verification burden on the **application program** in that case, since the embedded system software and library are covered by the device's IEC 61508 certificate. The application program must follow a documented specification, coding rules, review, and testing against the SRS.

#### Independence and Separation from the BPCS

The **Basic Process Control System (BPCS)** is the normal operating control layer. Where the SIS is separate from the BPCS in logic solver, sensors, and final elements as far as practicable, common cause failures are reduced. If functions are shared, the standard requires an assessment of the effect on the achieved integrity. [Inference] Many users go further and separate the SIS I/O and logic completely for SIL 2 and above.

#### Functional Safety Management and Assessment

IEC 61511 requires a **functional safety management plan** with defined roles, competence, and procedures. A **Functional Safety Assessment (FSA)** is an investigation by people independent of the project team into the achieved safety. It is generally carried out at stages in the lifecycle:

| Stage | Typical timing |
| --- | --- |
| 1 | After H&RA, allocation, and SRS |
| 2 | After SIS design |
| 3 | After installation, commissioning, and validation, before the process is exposed to hazard |
| 4 | After operation and maintenance experience is gained |
| 5 | After modification and before decommissioning |

The independence of the assessors scales with the consequence and SIL. [Inference] Many companies require a separate department or third party for SIL 3.

### Comparing the Two Standards

| Aspect | IEC 61508 | IEC 61511 |
| --- | --- | --- |
| Primary audience | Device manufacturers, system developers | Process plant owners, designers, integrators |
| Typical output | Certified component with a safety manual | A validated SIS meeting the SRS in a specific plant |
| Hardware route | Route 1H, 2H, with SFF/HFT tables | IEC 61508-compliant devices or prior use |
| Software | Full lifecycle for embedded and application software | Mainly the application program (LVL), reuse of certified libraries |
| Risk assessment | H&RA requirements for the E/E/PE scope | Process H&RA, LOPA, and allocation to protection layers |
| Operation and maintenance | Limited | Detailed: proof testing, bypasses, demand records, management of change |

### Quantitative Verification

Simplified average probability of failure on demand for a low-demand function with test interval $T_I$ (hours), per subsystem and ignoring diagnostics, repair time, and imperfect testing:

$$PFD_{avg,1oo1} \approx \frac{\lambda_{DU} T_I}{2}$$



$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU} T_I)^2}{3} + \beta\,\frac{\lambda_{DU} T_I}{2}$$



$$PFD_{avg,2oo3} \approx (\lambda_{DU} T_I)^2 + \beta\,\frac{\lambda_{DU} T_I}{2}$$

For a proof test that is not perfect, with proof test coverage $PTC$ and a mission time $T_{LT}$ (lifetime or overhaul interval):

$$PFD_{avg,1oo1} \approx \lambda_{DU}\left[PTC\,\frac{T_I}{2} + (1-PTC)\,\frac{T_{LT}}{2}\right]$$

For a SIF made of subsystems in series, the contributions add:

$$PFD_{SIF} \approx PFD_{sensor} + PFD_{logic} + PFD_{final}$$

For a continuous or high demand 1oo1 subsystem, $PFH \approx \lambda_{DU}$.

These are approximations that suit initial design checks. Final verification should use the exact models in a certified tool or in IEC 61508-6, including diagnostics, common cause, repair time, and test coverage.

**Example**

A level SIF in low demand mode must meet SIL 2 (target $PFD_{avg} < 10^{-2}$). The proof test interval is one year ($T_I = 8760$ h). All data are illustrative; real data come from the manufacturer's safety manuals.

| Subsystem | Architecture | $\lambda_{DU}$ (1/h) | $PFD_{avg}$ |
| --- | --- | --- | --- |
| Level transmitter | 1oo1 | $5\times10^{-7}$ | $2.19\times10^{-3}$ |
| Safety PLC logic solver | 1oo1 (per certificate) | not applicable | $1\times10^{-4}$ |
| Shutdown valve with solenoid | 1oo1 | $1.5\times10^{-6}$ | $6.57\times10^{-3}$ |
| **SIF total** |  |  | **$8.86\times10^{-3}$** |

**Output**

The total of $8.86\times10^{-3}$ lies within the SIL 2 band, and the valve contributes about 74 % of it, so the final element dominates. The designer should then check:

- the architectural constraints for each subsystem (SFF and HFT, or prior use)
- the systematic capability of each device against SIL 2
- the effect of common cause if redundancy is added
- the response time against the process safety time
- the margin and the sensitivity to proof test interval and test coverage

If the target were SIL 3, a 1oo2 valve arrangement or a shorter proof test interval would be options to evaluate.

### Implications for PLC-Based SIS

A safety PLC used as a logic solver typically comes with:

- an IEC 61508 certificate stating the SIL capability (often SIL 3 for hardware and software)
- a **safety manual** listing the conditions of use, failure rates, diagnostic coverage, and any required periodic tests
- a certified function block library for the application program

Practical consequences for the engineer:

- Use the safety manual conditions exactly, including the firmware version, configuration, and power-up and watchdog behavior.
- Write the application program against a **software specification** that traces to the SRS, and follow coding and review rules that fit the language class.
- Apply **access control and change management** to the safety program, with a recorded signature or checksum of the validated version.
- Keep **bypass and override** logic under procedural and, where appropriate, technical control, and log each use.
- Include I/O, communications, and power supply in the verification, not just the logic solver.
- Record **demands and trips**, which confirm or contradict the demand rate assumed in the risk assessment.
- Assess **cybersecurity** for the SIS and its connections to the BPCS and plant network. IEC 61511 requires a security risk assessment, and the IEC 62443 series is commonly used for the details.

### Operation, Maintenance, and Modification

- **Proof testing** detects dangerous undetected failures. The interval and the coverage that were assumed in the calculation must match the actual procedure. A test that covers less than assumed raises the real $PFD_{avg}$.
- **Management of change** applies to any change in the process, instruments, logic, or operating practice that could affect a SIF. The analysis should return to the hazard assessment where the basis of the SIL may have changed.
- **Periodic review** of failure and demand data may justify changing intervals or designs. Do not lengthen a proof test interval without evidence.
- **Training and competence** records for those who operate, test, and maintain the SIS are part of the evidence.

### Common Pitfalls

- Quoting the SIL capability of a device as the SIL of the loop
- Omitting the final element or the field wiring and power from the calculation
- Using failure data without a source, or data that do not match the service conditions
- Assuming proof tests are perfect without stating the test coverage
- Applying prior-use arguments without records of operating history
- Treating FAT as the only validation, without testing the installed system
- Making program changes online without impact analysis and revalidation
- Sharing sensors or logic with the BPCS without a dependency analysis
- Leaving the SRS out of date after changes to the process

### Key Points

- IEC 61508 provides the device-level and generic framework, and IEC 61511 provides the process-sector lifecycle for users of SIS.
- SIL is justified by three elements: random hardware failure integrity, architectural constraints, and systematic integrity.
- $PFD_{avg}$ and $PFH$ define the SIL bands for low and high or continuous demand modes.
- A safety manual, a program specification, and traceable testing are the core evidence for a PLC-based SIF.
- IEC 61508 Edition 3 is in development, so check edition status for new projects.

### Conclusion

IEC 61508 and IEC 61511 together give a complete route from the hazard to a validated and maintained safety function. The first ensures that safety devices are developed with credible integrity, and the second ensures that the plant uses them correctly over the whole lifecycle. For a PLC engineer, that means reading the safety manual, specifying logic against the SRS, verifying the loop, and keeping the evidence current as the plant changes.

### Next Steps

**Related Topics**

- Process hazard analysis with HAZOP and LOPA
- Safety requirements specification (SRS) content and templates
- SIL verification tools and reliability data sources
- Safety manuals and certification reports (exida, TÜV)
- Proof test design, partial stroke testing, and test coverage
- Bypass management and operating procedures for SIS
- Safety PLC architectures: 1oo2D, 2oo3, and diagnostic coverage
- Application program development under IEC 61511 Clause 12
- Cybersecurity for SIS and the IEC 62443 series
- Alarm management and the role of alarms as protection layers