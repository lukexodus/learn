## Industrial Robot Compliance and Third-Party Assessment


### Purpose and Scope

An industrial robot is not, on its own, a safe machine. Safety is a property of the **robot system**: the manipulator, controller, end-effector, tooling, workpieces, guarding, safety-rated sensors, and the workcell layout and tasks. Compliance for industrial robots is therefore assessed at two levels: the **robot** (the manipulator and controller supplied by a robot manufacturer) and the **integrated application** (the cell or line built by an integrator and commissioned by an end user).

This item covers the legal frameworks, harmonized and consensus standards, conformity assessment routes, third-party assessment bodies and schemes, and the Verification and Validation (V&V) evidence that supports compliance for industrial and collaborative robots, including mobile manipulators and automated guided vehicles.

**Key Points**

- Compliance is layered: legal requirements (regulations, directives, workplace law) are distinct from standards (consensus technical documents) and from certificates (independent statements of conformity within a defined scope).
- In the European Union, machinery legislation places the legal obligation on the manufacturer or integrator who places the machine on the market. Third-party involvement is mandatory only for certain categories and otherwise is a voluntary means of gaining confidence.
- In the United States, there is no federal premarket approval for industrial robots. Workplace safety law (OSHA) obliges employers, and consensus standards (ANSI/A3 R15.06) and Nationally Recognized Testing Laboratory (NRTL) listing serve as the accepted framework.
- A third-party certificate covers only the scope assessed (specific model, configuration, standard edition, and conditions of use). It does not certify a customer's whole installation unless the installation itself was assessed.
- Collaborative operation is an application property, not a robot property. A "collaborative robot" still needs an application-specific risk assessment.
- Legislation, standard editions, and transition dates change. Every specific citation here should be confirmed against the current authoritative source.

### Terminology

| Term | Meaning |
| --- | --- |
| Industrial robot | Automatically controlled, reprogrammable, multipurpose manipulator programmable in three or more axes (ISO 8373 definition, edition dependent) |
| Robot system | Robot(s), end-effector(s), and any machinery, equipment, devices, or sensors supporting the robot in performing its task |
| Robot cell / application | The integrated installation, including guarding, fixtures, and workpieces |
| Manufacturer | The party that designs or builds the machine and places it on the market, and who bears legal responsibility for conformity |
| Integrator | The party that combines robots and other components into a working system. In EU law an integrator building a complete machine typically acts as the manufacturer of that machine |
| Partly completed machinery | A robot arm sold for incorporation into a machine. Under the EU Machinery Directive it receives a declaration of incorporation instead of a declaration of conformity |
| Harmonized standard | A European standard whose reference is published in the Official Journal of the EU, granting presumption of conformity for the covered requirements |
| Type A / B / C standard | ISO machinery standard hierarchy: A (basic concepts, e.g. ISO 12100), B (generic safety aspects or safeguards, e.g. ISO 13849-1, ISO 13857), C (machine-specific, e.g. ISO 10218) |
| Notified body | An organization designated by an EU member state to perform conformity assessment under specific legislation |
| NRTL | Nationally Recognized Testing Laboratory, recognized by OSHA to test and certify products to US standards |
| Performance Level (PL) | Discrete level (a to e) of the ability of safety-related parts of control systems to perform a safety function (ISO 13849-1) |
| SIL | Safety Integrity Level (1 to 3 in machinery context, IEC 62061 and IEC 61508) |
| Declaration of Conformity (DoC) | Manufacturer's statement that a product complies with applicable legislation |

### Regulatory and Standards Landscape

```mermaid
flowchart TD
    L[Legal Requirements] --> L1[EU: Machinery Directive 2006/42/EC and Regulation 2023/1230]
    L --> L2[US: OSHA General Duty and Standards]
    L --> L3[Other: UKCA, China CCC/GB, Japan, Korea KCs]
    L1 --> H[Harmonized Standards]
    L2 --> C[Consensus Standards: ANSI/A3 R15.06]
    H --> S1[ISO 10218-1 and -2]
    H --> S2[ISO 13849-1 and IEC 62061]
    H --> S3[ISO 12100 risk assessment]
    C --> S1
    S1 --> R[Robot Manufacturer Compliance]
    S1 --> I[Integrator Compliance]
    S2 --> R
    S2 --> I
    S3 --> I
    R --> T[Third-Party Assessment: notified body, NRTL, accredited certification body]
    I --> T
    T --> E[Certificate, Listing, or Technical File Review]
    E --> M[Market Access and Operation]
```

#### European Union

- **Machinery Directive 2006/42/EC** currently governs machinery, with essential health and safety requirements (EHSRs) in Annex I, technical file requirements in Annex VII, and conformity assessment procedures in Annex VIII (internal checks), IX (EC type-examination), and X (full quality assurance).
- **Regulation (EU) 2023/1230 (Machinery Regulation)** replaces the Directive and applies from 20 January 2027. It adds requirements on software, cybersecurity aspects, AI-related self-evolving behavior, and digital documentation, and it revises the list of higher-risk machinery. Verify transition details.
- **Annex IV of the Directive** lists machinery categories for which certain procedures apply. Industrial robots are not, as a class, Annex IV machinery, so a manufacturer generally follows internal production control, unless the machine falls within a listed category or the manufacturer chooses a third-party route. The Regulation revises this list, so check the current annex.
- **Electromagnetic Compatibility Directive 2014/30/EU** and **Low Voltage Directive 2014/35/EU** (or the Radio Equipment Directive 2014/53/EU when radio functions exist) apply alongside machinery legislation where relevant.
- **Pressure Equipment, ATEX, and other directives** apply if the cell includes pressure systems or hazardous atmospheres.
- CE marking is affixed after the applicable procedures are completed and the DoC is issued.

#### United States

- **OSHA** requires employers to provide a workplace free from recognized hazards. OSHA has no comprehensive robot-specific standard and relies on the General Duty Clause, lockout/tagout (29 CFR 1910.147), machine guarding (Subpart O), and consensus standards as evidence of recognized practice.
- **ANSI/A3 R15.06** (the US adoption of ISO 10218-1 and -2, with national annexes) is the principal robot safety standard. **ANSI/A3 R15.08** covers industrial mobile robots. **RIA TR R15.606** (adoption of ISO/TS 15066) covers collaborative operation.
- **NRTLs** (for example UL Solutions, Intertek, CSA Group, TÜV Rheinland of North America) certify or list products to US standards. Local authorities having jurisdiction often expect NRTL listing for electrical equipment, and **NFPA 79** (electrical standard for industrial machinery) is widely applied.

#### Other Jurisdictions

| Region | Regime (confirm current status) |
| --- | --- |
| United Kingdom | Supply of Machinery (Safety) Regulations 2008 with UKCA marking, and the possibility of recognizing CE marking under transitional arrangements |
| Canada | Provincial occupational health law, CSA Z434 (Canadian adoption of ISO 10218) |
| China | GB standards (for example GB 11291 series aligned to ISO 10218), with CCC applicable to some product categories |
| Japan | Industrial Safety and Health Act and JIS B 8433 series aligned to ISO 10218 |
| South Korea | KCs safety certification for specified machinery and electrical products |

### Core Technical Standards

| Standard | Focus |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction (Type A) |
| ISO 10218-1 | Safety requirements for industrial robots (design of the robot) |
| ISO 10218-2 | Safety requirements for robot systems, integration, and installation |
| ISO/TS 15066 | Collaborative robot operation guidance, including power and force limiting (PFL) thresholds. Content is being incorporated into the revised ISO 10218 series [Unverified: confirm the current publication status of revised editions and the fate of the Technical Specification] |
| ISO 13849-1 / -2 | Safety-related parts of control systems, Performance Levels, and validation |
| IEC 62061 | Functional safety of safety-related control systems for machinery (SIL) |
| IEC 61508 | Generic functional safety, often used for component-level evidence |
| ISO 13850 | Emergency stop function |
| ISO 13855 | Positioning of safeguards with respect to the approach speeds of body parts |
| ISO 13857 | Safety distances to prevent hazard zones being reached |
| ISO 14119 / ISO 14120 | Interlocking devices and guards |
| IEC 61496 series | Electro-sensitive protective equipment (light curtains, laser scanners) |
| IEC 60204-1 | Electrical equipment of machines |
| IEC 61800-5-2 | Safety functions of adjustable speed drives (STO, SS1, SLS, and others) |
| IEC 62443 series | Industrial automation and control system cybersecurity |
| ISO 3691-4 | Driverless industrial trucks |
| ISO 11593, ISO 9787, ISO 9283 | Tool changers, coordinate systems, and performance criteria (relevant to accuracy and repeatability evidence) |
| ISO 8373 | Vocabulary |

The 2025 revision cycle of ISO 10218 restructured requirements, folding collaborative guidance in and clarifying functional safety and cybersecurity expectations. Which edition applies depends on the market, the standard's harmonization status, and transition periods, so identify the edition against which conformity is being claimed.

### Roles and Responsibility Allocation

| Party | Primary Responsibilities |
| --- | --- |
| Robot manufacturer | Design and verify the robot and controller to ISO 10218-1, provide safety functions with declared PL or SIL, supply the manual with integration information, issue a declaration of incorporation (EU partly completed machinery) or a DoC as applicable |
| Component suppliers | Safety sensors, safety PLCs, drives, and guarding with their own certificates, safety manuals, and failure rate data |
| System integrator | Perform application-level risk assessment, design guarding and safeguarding, validate safety functions, produce the technical file, issue the DoC and CE mark for the complete machine (EU) |
| End user / employer | Operate within stated limits, train personnel, maintain, manage changes, perform periodic inspection, and follow occupational safety law |

A recurring compliance failure is the assumption that a robot's certificate makes the installed cell compliant. Responsibility for the integrated system rests with the integrator (and, after modification, with whoever performs the modification).

### Risk Assessment Process (ISO 12100 Applied to Robot Systems)

```mermaid
flowchart TD
    A[Determine limits of machinery: use, space, time] --> B[Identify hazards and hazardous situations across all lifecycle phases]
    B --> C[Estimate risk: severity, exposure, possibility of avoidance]
    C --> D{Risk acceptable?}
    D -->|No| E[Risk reduction: inherently safe design, then safeguarding, then information for use]
    E --> B
    D -->|Yes| F[Document and validate residual risk]
    F --> G[Provide information for use, training, and maintenance instructions]
```

Robot-specific hazard sources include unexpected start-up, arm reach and singularities, stored energy, tool and workpiece ejection, pinch and crush points between the arm and fixed structures, end-effector hazards (grippers, welding, laser, cutting), mode switching (teach versus automatic), programming and teach pendant operations, muting and bypass of safeguards, and failures of safety functions. Collaborative applications add contact forces and pressures to body regions, transient versus quasi-static contact, and the effect of tool geometry.

**Example: Risk Assessment Register Excerpt**

```yaml
risk_assessment:
  application: "Palletizing cell with operator access for pallet exchange"
  standard_basis: [ISO 12100, ISO 10218-2, ISO 13849-1]
  entries:
    - id: RA-014
      hazard: "Crushing of operator between arm and pallet stack during automatic operation"
      lifecycle_phase: "Normal operation, pallet exchange"
      initial_risk: {severity: S2, frequency: F2, avoidance: P2}
      required_pl: d      # from ISO 13849-1 risk graph
      risk_reduction:
        - "Light curtain and laser scanner zone with safe stop on intrusion (protective measure)"
        - "Restart interlock requiring deliberate reset outside the hazard zone"
      safety_functions: [SF-03, SF-04]
      verification: [VER-0210, VER-0211]
      residual_risk: "Acceptable, see report section 6.2"
```

Identifiers are illustrative placeholders.

### Functional Safety of the Control System

Safety functions (emergency stop, protective stop, safety-rated monitored stop, speed and separation monitoring, safety-rated limited speed and position, enabling device, mode selection, and safe torque off) are implemented in safety-related parts of the control system. Their reliability is quantified against the required PL or SIL.

For ISO 13849-1, PL depends on the **category** (architecture: B, 1, 2, 3, 4), the **Mean Time to Dangerous Failure** of channels ($\text{MTTF}_d$), **Diagnostic Coverage** (DC), and **Common Cause Failure** (CCF) measures. ISO 13849-1 relates these to the average probability of dangerous failure per hour, $\text{PFH}_d$:

| PL | $\text{PFH}_d$ range (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

For a series combination of $n$ subsystems that together implement a safety function, the overall dangerous failure rate can be approximated by summation:

$$\text{PFH}_{d,\text{total}} \approx \sum_{i=1}^{n} \text{PFH}_{d,i}$$

The PL of the combination is then read from the table using the total value, and the standard's additional systematic-capability requirements still apply. IEC 62061 expresses the same idea with SIL and $\text{PFH}_D$ bands (SIL 1: $\ge 10^{-6}$ to $< 10^{-5}$; SIL 2: $\ge 10^{-7}$ to $< 10^{-6}$; SIL 3: $\ge 10^{-8}$ to $< 10^{-7}$).

**Example: PFH Budget for a Protective Stop Safety Function**

```python
# Safety function: light curtain -> safety PLC -> safe torque off on drives
# PFHd values from manufacturers' safety data sheets (illustrative numbers).
subsystems = {
    "light_curtain_type4": 7.0e-9,
    "safety_plc_input_logic_output": 2.5e-8,
    "drive_sto_channel_x6": 6 * 1.5e-9,
}

total = sum(subsystems.values())

def pl_from_pfh(pfh):
    bands = [
        ("e", 1e-8, 1e-7),
        ("d", 1e-7, 1e-6),
        ("c", 1e-6, 3e-6),
        ("b", 3e-6, 1e-5),
        ("a", 1e-5, 1e-4),
    ]
    for pl, lo, hi in bands:
        if lo <= pfh < hi:
            return pl
    return "below e band (>= PL e numerically)" if pfh < 1e-8 else "out of range"

required_pl = "d"
pl = pl_from_pfh(total)
print(f"Total PFHd = {total:.2e} per hour, achieved PL band: {pl}")
print(f"Meets required PL {required_pl}: {pl >= required_pl if pl in 'abcde' else True}")
```

**Output**

```text
Total PFHd = 4.10e-08 per hour, achieved PL band: e
Meets required PL d: True
```

Values are illustrative. A full PL determination in ISO 13849-1 also requires architecture category, diagnostic coverage, CCF scoring, and software and systematic fault avoidance measures. The numerical band alone is not sufficient.

### Collaborative Operation

ISO 10218 and ISO/TS 15066 describe four collaborative operation modes:

| Mode | Principle | Key Verification Focus |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops when a person enters the collaborative workspace and resumes on exit | Stop function integrity, detection reliability, restart logic |
| Hand guiding | Operator directly guides the robot | Enabling device, speed limits, hand-guiding device safety function |
| Speed and separation monitoring (SSM) | Separation distance maintained as a function of relative speed | Sensor performance, protective separation distance calculation, stopping performance |
| Power and force limiting (PFL) | Contact forces and pressures limited to biomechanical thresholds | Contact force and pressure measurements against body region limits, tool geometry, transient versus quasi-static contact |

The protective separation distance for SSM is commonly written as a sum of contributions:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the person travels toward the robot during the total reaction and stopping time, $S_r$ is the distance the robot travels during the reaction time, $S_s$ is the robot's stopping distance, $C$ is an intrusion distance, and $Z_d$ and $Z_r$ are position uncertainty terms for the person detection and robot position. The person's contribution is often approximated as $S_h = K \cdot (T_r + T_s)$ with an assumed approach speed $K$. Confirm the exact expression and constants in the applicable edition of the standard.

**Example: SSM Protective Distance Calculation**

```python
def protective_separation_distance(
    K_mps, T_r_s, T_s_s, v_r_mps, S_s_m, C_m, Zd_m, Zr_m
):
    """Illustrative SSM calculation.
    K: assumed human approach speed. T_r: system reaction time (sensor + logic).
    T_s: robot stopping time. v_r: robot speed toward the person.
    S_s: robot stopping distance. C, Zd, Zr: intrusion and uncertainty terms."""
    S_h = K_mps * (T_r_s + T_s_s)
    S_r = v_r_mps * T_r_s
    return S_h + S_r + S_s_m + C_m + Zd_m + Zr_m

Sp = protective_separation_distance(
    K_mps=1.6, T_r_s=0.10, T_s_s=0.25, v_r_mps=0.8,
    S_s_m=0.15, C_m=0.13, Zd_m=0.10, Zr_m=0.05,
)
print(f"Protective separation distance: {Sp:.2f} m")
```

**Output**

```text
Protective separation distance: 1.07 m
```

Constants shown are illustrative. Stopping time and stopping distance must be measured on the actual robot at the actual payload, speed, and pose, since they vary substantially across the workspace.

For PFL, the standard's body-region tables specify permissible contact force and pressure. Verification uses a calibrated force and pressure measurement device on representative contact locations. The application must account for tool edges, clamping and crushing possibilities, and body regions that must not be contacted.

### Validation and Verification Evidence

| Evidence Type | Method |
| --- | --- |
| Design verification of safety functions | Review of architecture against PL or SIL, calculation of PFH, fault analysis (FMEA), verification of diagnostic coverage |
| Functional testing | Test each safety function in each mode, including fault insertion where feasible |
| Stopping performance | Measure stopping time and distance across speeds, payloads, poses, and stop categories (0, 1, 2) |
| Safeguard positioning | Verify safety distances against ISO 13855 and 13857, and confirm detection zones with test pieces |
| Force and pressure | Measurement for PFL applications with calibrated instruments and defined measurement locations |
| Electrical safety and EMC | Testing to IEC 60204-1 and EMC standards, insulation and earth continuity |
| Safety software | Verification of safety PLC programs (review, simulation, test to IEC 61131-6 or vendor guidance), with configuration checksums and version control |
| Mode and access control | Verification of key switches, password protection, teach-mode speed limits, enabling device behavior |
| Cybersecurity | Verification of network segmentation, authentication, and remote access controls, aligned to IEC 62443 |
| Commissioning validation | On-site validation against the risk assessment, with signed records |
| Periodic inspection | Scheduled re-verification of safety functions and guarding integrity |

**Validation is performed on the installed system**, because stopping performance, sensor coverage, and human interaction depend on installation conditions. Validation plans map every safety function to a test with acceptance criteria and record the results with the configuration (firmware versions, parameter checksums, safety configuration signature).

**Example: Safety Function Validation Record**

```yaml
safety_function_validation:
  function: "SF-03 Protective stop on light curtain intrusion"
  required_pl: d
  configuration:
    robot_controller_fw: "3.14.2"
    safety_plc_program_checksum: "9f2a41c7"
    safety_parameter_set: "SPS-cell04-rev-B"
  tests:
    - id: VT-031
      description: "Intrude at three positions with test piece, robot at max speed"
      acceptance: "Robot stopped before reaching the hazard zone boundary; stop time <= 350 ms"
      measured: {stop_time_ms: [212, 219, 224]}
      result: pass
    - id: VT-032
      description: "Disconnect one light curtain OSSD channel"
      acceptance: "System enters safe state and prevents restart"
      result: pass
    - id: VT-033
      description: "Attempt restart with intrusion still present"
      acceptance: "Restart inhibited"
      result: pass
  approver: "Safety engineer, name and date recorded"
```

### Conformity Assessment Routes

#### EU Machinery Directive Procedures (summary)

| Route | Applies To | Third Party? |
| --- | --- | --- |
| Internal checks on manufacture (Annex VIII) | Machinery not in Annex IV, or Annex IV machinery built fully to harmonized standards | No |
| EC type-examination (Annex IX) | Annex IV machinery not (fully) built to harmonized standards, or by choice | Yes, notified body |
| Full quality assurance (Annex X) | Annex IV machinery, by choice | Yes, notified body approves the quality system |
| Declaration of incorporation (Annex II B) | Partly completed machinery, such as a robot arm | No |

The Machinery Regulation 2023/1230 restructures these routes and lists certain high-risk machinery and safety components for which third-party involvement is mandatory. Consult the Regulation's annexes for the current classification of specific products.

#### Voluntary Third-Party Options

Manufacturers and integrators often seek independent assessment even when not legally required, because customers, insurers, and national authorities give weight to it.

| Assessment Type | What It Provides | Typical Providers |
| --- | --- | --- |
| Product certification of a robot or controller | Confirms conformity of a defined product to ISO 10218-1 and related standards, with a certificate stating scope and standard edition | TÜV, DEKRA, Intertek, UL Solutions, CSA Group, and others |
| Safety component certification | Certificate for safety PLCs, sensors, and drives to IEC 61508, ISO 13849, IEC 61496 | Same, and specialized functional safety assessors |
| Cell or application assessment | Assessment of an integrated installation: risk assessment review, validation review, and possibly inspection | Notified bodies, certification bodies, safety consultancies |
| Collaborative application validation | Independent measurement of forces and pressures and review of the application risk assessment | Accredited test laboratories |
| Quality system and process assessment | ISO 9001 or functional safety management assessment (IEC 61508 Part 1 or similar) | Accredited certification bodies |
| Cybersecurity certification | IEC 62443-4-1 (development process), 62443-4-2 (component), and 62443-3-3 (system) | Accredited certification bodies under IECEE or similar schemes |
| NRTL listing (US and Canada) | Safety listing to national standards for the product | NRTLs |
| Field evaluation | On-site examination of an unlisted installation by an NRTL for local approval | NRTLs |

#### Accreditation and Recognition

Assessment bodies are typically accredited to **ISO/IEC 17065** (product certification), **ISO/IEC 17020** (inspection bodies), **ISO/IEC 17025** (testing and calibration laboratories), or **ISO/IEC 17021-1** (management systems), by a national accreditation body (for example ANAB, UKAS, DAkkS, COFRAC, or JAB). Mutual recognition among accreditation bodies is coordinated through IAF and ILAC. The **IECEE CB Scheme** provides mutual acceptance of test reports and certificates among participating countries for electrical products. A certificate or report should always be checked for the issuing body's accreditation scope and for the standard edition covered.

**What a certificate does and does not show**

| A certificate can show | A certificate does not show |
| --- | --- |
| An independent body judged the assessed product to conform to the listed standard edition | That every installation using the product is compliant |
| Component suitability at a stated PL or SIL under stated conditions | That the application-level risk assessment is adequate |
| Existence of a surveilled quality system at the assessment date | That the manufacturer's processes are followed on every later project |
| Test results at defined conditions | That behavior is unchanged after a firmware or configuration change |

### Technical File and Documentation

Under EU legislation, the technical file is the manufacturer's evidence bundle and must be retained and made available to authorities (ten years after the last unit is placed on the market under the Directive, with the Regulation setting its own retention rules). Typical content:

- General description of the machine and its intended use and foreseeable misuse
- Overall drawings, control circuit diagrams, and software architecture where relevant to safety
- Risk assessment report and list of essential requirements addressed
- Standards applied and how requirements were met
- Safety function specifications with PL or SIL calculations and component data
- Test and validation reports, including stopping performance and measurement records
- Instructions for use (installation, operation, maintenance, decommissioning, training, residual risks)
- Declaration of conformity or incorporation and CE marking evidence
- Change records and configuration baselines

**Example: Compliance Matrix Excerpt**

```yaml
compliance_matrix:
  - requirement: "EHSR 1.2.4.3 Emergency stop"
    source: "Machinery Directive 2006/42/EC, Annex I"
    standards: ["ISO 13850", "ISO 10218-2", "IEC 60204-1"]
    implementation: "E-stop chain with dual channel monitoring on safety PLC, stop category 1"
    evidence: ["VER-0301 E-stop functional test", "PFH calculation SF-01"]
    status: verified
  - requirement: "EHSR 1.1.2 Principles of safety integration, collaborative access"
    standards: ["ISO 10218-2", "ISO/TS 15066"]
    implementation: "Power and force limiting at pallet exchange station"
    evidence: ["Force and pressure measurement report FP-2026-014"]
    status: "open, awaiting on-site measurement"
```

Requirement identifiers are illustrative placeholders. Confirm clause numbers against current texts.

### Change Management and Lifecycle Compliance

Compliance is valid for a configuration at a point in time. Triggers for re-assessment include:

- Changes to robot program paths, speed, payload, tooling, or workpiece geometry that alter hazards
- Safety controller or robot firmware updates
- Changes to guarding, sensor placement, or workcell layout
- Addition of a new robot, conveyor, or operator task
- Relocation or reuse of the cell
- Modification of safety parameters or safety software

A **substantial modification** can, under EU law, make the modifier the manufacturer of a new machine with a fresh conformity assessment obligation. The Machinery Regulation formalizes this concept, so assess against its criteria.

```mermaid
flowchart TD
    A[Proposed Change] --> B{Affects safety functions, hazards, or configuration?}
    B -->|No, documented rationale| C[Record and update baseline]
    B -->|Yes or uncertain| D[Update risk assessment]
    D --> E{Substantial modification?}
    E -->|Yes| F[New conformity assessment and DoC]
    E -->|No| G[Re-verify affected safety functions]
    G --> H[Update technical file and safety configuration checksums]
    F --> H
    H --> I[Re-validate on site and record approval]
    C --> J[Continue operation]
    I --> J
```

Operating obligations include training, periodic inspection and test of safety functions (interval defined by risk assessment and manufacturer instructions), maintenance records, and incident investigation.

### Mobile Manipulators, AMRs, and Emerging Systems

Mobile robots and mobile manipulators combine machinery, vehicle, and sometimes collaborative hazards. Relevant standards include ISO 3691-4 (driverless industrial trucks), ANSI/A3 R15.08 series (industrial mobile robots), and ISO 10218 for the manipulator portion. The interaction of the arm's motion, the vehicle's motion, dynamic workspace, and variable environment complicates risk assessment and validation. Common practices include validating safety-rated scanner fields under all vehicle speeds and payloads, and verifying the combined stopping distance of arm and base motion. Certification of an entire mobile manipulator as one system remains less standardized than for fixed robots [Speculation: guidance is likely to consolidate as revised standards are adopted, but the timing and form vary by region].

AI-enabled features (vision-guided picking, learned grasp planners, adaptive path planning) are generally treated as non-safety-related functions constrained by independent, verified safety functions. Where AI influences a safety function, the Machinery Regulation, IEC 61508 principles, and emerging AI-specific standards apply, and third-party assessors expect an argument for bounded behavior. Acceptance criteria for learned components in safety functions remain under development.

### Planning a Compliance and Assessment Program

1. **Identify markets and legal regimes** to determine required conformity procedures, marking, and registration.
2. **Define roles** (robot manufacturer, integrator, end user) and document responsibility allocation in contracts, including the party issuing the DoC.
3. **Select the standards edition** and record it. Note harmonization and transition status.
4. **Perform the application risk assessment** early, with representation from operations, maintenance, and safety, and update it through design.
5. **Specify safety functions** with required PL or SIL, choose certified components, and collect safety manuals and failure data.
6. **Design validation** so each safety function has measurable acceptance criteria, including stopping time and distance measurements.
7. **Decide on third-party involvement** based on legal requirements, customer expectations, insurer demands, and residual risk, and agree scope with the assessment body early.
8. **Control configuration**: firmware versions, safety parameters, and safety program checksums.
9. **Assemble the technical file** and instructions for use progressively, not at the end.
10. **Plan operation**: training, inspection intervals, change management, and incident response.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a "collaborative robot" needs no application risk assessment | Unmitigated hazards from tooling, workpieces, or speeds | Assess the whole application and measure contact forces where PFL is used |
| Relying on the robot's certificate for the whole cell | Non-compliant installation | Perform integrator-level risk assessment and validation |
| Using PFH or PL values without checking architecture and diagnostic requirements | Overstated safety integrity | Follow the complete ISO 13849-1 or IEC 62061 verification method |
| Using nominal rather than measured stopping distances | Safeguards positioned too close | Measure at worst-case speed, payload, and pose |
| Applying an outdated or non-harmonized standard edition | Loss of presumption of conformity | Track editions and harmonization status |
| Unrecorded firmware or safety parameter changes | Invalid validation | Baseline configuration and checksum the safety program and parameters |
| Bypassed or muted safeguards left enabled | Injury risk and enforcement action | Control bypass authority, use restricted modes, and verify in inspections |
| Ignoring teach, maintenance, and cleaning tasks in the risk assessment | Hazards during non-production modes | Assess all lifecycle phases and modes |
| Certificate scope mismatch | Certificate invalid for shipped configuration | Compare certified model, version, and conditions with delivered product |
| Late notified body or NRTL engagement | Redesign and schedule slip | Agree scope, standard edition, and test plan early |
| Ignoring cybersecurity of networked robots | Safety functions exposed through remote access | Apply IEC 62443 concepts and segment safety networks |
| Neglecting operator training and periodic testing | Degraded safety in service | Include training and inspection intervals in the safety concept |

### Best Practices Summary

**Conclusion**

Industrial robot compliance rests on treating safety as a property of the complete robot system in its actual application. Legal obligations (EU machinery legislation, OSHA and national workplace law) define who is responsible, while standards (ISO 12100, ISO 10218, ISO 13849-1, IEC 62061, and related documents) define accepted technical means. Third-party assessment by accredited bodies, notified bodies, or NRTLs adds independent confidence, with mandatory involvement only for defined categories and otherwise as a commercial or contractual choice. The strongest programs assign roles clearly, perform application-specific risk assessments, verify safety functions quantitatively, validate performance on the installed system with measured stopping and contact data, control configuration and changes, and keep the technical file current. Standards, harmonization lists, and legislation, particularly the Machinery Regulation and the revised ISO 10218 series, are changing, so specific requirements, dates, and clause numbers should be confirmed against current authoritative sources.

### Related Topics

**Related Topics**

- ISO 10218-1 and -2 revised edition requirements and transition
- ISO 13849-1 Performance Level determination and IEC 62061 SIL verification
- Power and force limiting measurement methods and biomechanical limits
- Speed and separation monitoring sensor selection and validation
- EU Machinery Regulation 2023/1230 conformity assessment and software requirements
- ANSI/A3 R15.06 and R15.08 in the US market and NRTL field evaluations
- IEC 62443 cybersecurity certification for industrial automation
- Safety PLC programming, verification, and configuration control
- Autonomous mobile robot and mobile manipulator safety (ISO 3691-4, R15.08)
- Safety of AI-enabled functions in industrial automation
- Functional safety management (IEC 61508 Part 1) and safety lifecycle assessment
- Periodic inspection, maintenance, and modification management of robot cells