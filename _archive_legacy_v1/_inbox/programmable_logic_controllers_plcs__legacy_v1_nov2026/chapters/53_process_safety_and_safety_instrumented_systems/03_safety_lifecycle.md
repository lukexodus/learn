## Safety Lifecycle


### Overview

A **safety lifecycle** is a structured sequence of phases that takes a safety function from the first hazard identification to its final decommissioning. Each phase has defined inputs, activities, outputs, and verification. The idea is that systematic faults, such as unclear requirements, wrong assumptions, or uncontrolled changes, are prevented by process, not discovered by accident.

Two lifecycles matter for PLC-based safety in process plants:

- **IEC 61508 overall safety lifecycle**: a generic 16-phase model for electrical, electronic, and programmable electronic (E/E/PE) safety-related systems.
- **IEC 61511 safety lifecycle**: a process-sector model for **Safety Instrumented Systems (SIS)**. A SIS is an instrumented system that implements one or more **Safety Instrumented Functions (SIFs)**, each made of sensor, logic solver (often a safety PLC), and final element.

Throughout both models, a **Safety Integrity Level (SIL)** is a discrete level of required or achieved risk reduction, and the **Safety Requirements Specification (SRS)** is the document that records what each safety function must do and how well.

**Key Points**

- The lifecycle runs from hazard analysis to decommissioning, and many assumptions made early (demand rate, proof test interval, safe state) must be honored late.
- **Management of functional safety, verification, and functional safety assessment** run in parallel with the technical phases.
- The SRS is the anchor document: design, programming, testing, and maintenance are all checked against it.
- Changes after commissioning re-enter the lifecycle at the appropriate earlier phase.

### IEC 61508 Overall Safety Lifecycle

The generic model has 16 phases:

| Phase | Name | Purpose |
| --- | --- | --- |
| 1 | Concept | Understand the equipment under control (EUC) and its environment |
| 2 | Overall scope definition | Define EUC boundary and scope of the hazard and risk analysis |
| 3 | Hazard and risk analysis | Identify hazards, event sequences, and associated risk |
| 4 | Overall safety requirements | Specify safety functions and safety integrity requirements |
| 5 | Safety requirements allocation | Allocate safety functions to E/E/PE systems and other risk reduction measures |
| 6 | Overall operation and maintenance planning | Plan how the safety functions will be operated and maintained |
| 7 | Overall safety validation planning | Plan how the overall safety will be validated |
| 8 | Overall installation and commissioning planning | Plan the installation and commissioning |
| 9 | E/E/PE system safety requirements specification | Specify the requirements for each E/E/PE safety-related system |
| 10 | E/E/PE system realization | Design and build the hardware and software (details in Parts 2 and 3) |
| 11 | Other risk reduction measures | Specify and realize non-E/E/PE measures |
| 12 | Overall installation and commissioning | Install and commission the systems |
| 13 | Overall safety validation | Validate that the safety functions meet the overall requirements |
| 14 | Overall operation, maintenance, and repair | Operate and maintain the systems |
| 15 | Overall modification and retrofit | Control changes after commissioning |
| 16 | Decommissioning or disposal | Retire the systems safely |

IEC 61508 adds two nested lifecycles for the realization phase:

- an **E/E/PE system lifecycle** (Part 2) for hardware
- a **software lifecycle** (Part 3), usually drawn as a V-model

Edition 3 of the IEC 61508 series is in development, with publication expected in early 2027, so confirm which edition a project is contracted against.

### IEC 61511 Safety Lifecycle

IEC 61511 compresses the generic model for process plants. The technical phases are:

1. **Process hazard and risk assessment (H&RA)**
2. **Allocation of safety functions to protection layers**
3. **SIS safety requirements specification**
4. **SIS design and engineering**
5. **SIS installation, commissioning, and validation**
6. **SIS operation and maintenance**
7. **SIS modification**
8. **SIS decommissioning**

The supporting activities cover the whole lifecycle:

- management of functional safety and planning
- verification
- functional safety assessment and audit
- competence and documentation control

```mermaid
flowchart TD
    A["Process design and scope definition"] --> B["Hazard and risk assessment: HAZOP, LOPA, security risk assessment"]
    B --> C["Allocate safety functions to protection layers"]
    C --> D{"SIS needed?"}
    D -- "No" --> E["Document other protection layers"]
    D -- "Yes" --> F["SIS Safety Requirements Specification"]
    F --> G["SIS design and engineering: architecture, devices, PFDavg"]
    G --> H["Application program design, coding, and test"]
    H --> I["Factory acceptance test"]
    I --> J["Installation and commissioning"]
    J --> K["Validation against the SRS"]
    K --> L["Operation, proof testing, maintenance"]
    L --> M{"Change or incident?"}
    M -- "Modification" --> N["Management of change and impact analysis"]
    N --> B
    M -- "End of life" --> O["Decommissioning"]
    M -- "No" --> L
    P["Management of functional safety: planning, competence, verification, assessment, audit"] -.-> B
    P -.-> G
    P -.-> K
    P -.-> L
```

### Management of Functional Safety

Management of functional safety is the framework that makes the technical phases repeatable and auditable. Its expected elements include:

- A **safety plan** that names responsible people, the activities and their order, the verification and assessment points, and the documents to be produced
- **Competence management**: roles requiring defined skills for H&RA, SIS design, programming, testing, and maintenance, with records
- **Configuration and change management** for documents, hardware, firmware, and software
- **Verification** at each phase to confirm the outputs satisfy the inputs
- **Functional Safety Assessment (FSA)** by people independent of the design team
- **Audits** to check that the plan is actually being followed

#### Verification

Verification asks whether the phase output meets the specification that fed that phase. It includes document reviews, design reviews, calculation checks, code reviews, and testing. A verification plan states what is checked, by whom, how, and against which criteria. The record should be signed and dated and refer to the document revisions reviewed.

#### Functional Safety Assessment

An FSA investigates and judges the functional safety achieved by the SIS. It is typically carried out at defined stages:

| Stage | Typical timing | Focus |
| --- | --- | --- |
| 1 | After H&RA, allocation, and SRS | Are hazards and required SIFs correctly identified and specified? |
| 2 | After SIS design | Does the design satisfy the SRS and the integrity requirements? |
| 3 | After installation, commissioning, FAT, and validation, before the hazard is introduced | Is the system ready for operation? |
| 4 | After operating and maintenance experience | Do operational data confirm the assumptions? |
| 5 | After modification, before decommissioning | Is the change or retirement safe? |

The required independence of the assessors usually increases with the SIL and the consequence. [Inference] Many companies use a person from a different department for lower SIL and a separate organization for SIL 3.

### Phase Details

#### Phase 1: Hazard and Risk Assessment

The aim is to identify hazardous events, causes, consequences, and the existing safeguards, and to estimate whether risk is tolerable.

- Typical methods are HAZOP, What-if, and checklists, and LOPA for semi-quantitative evaluation.
- **Security risk assessment** is also a part of the assessment in IEC 61511, since a cyber attack could defeat or trigger a SIF.
- **Output**: a list of hazardous scenarios, their consequences, initiating event frequencies, tolerable risk targets, and the risk reduction still needed.

#### Phase 2: Allocation to Protection Layers

Each scenario needing more risk reduction is assigned to protection layers. A layer can be credited only if it is independent, effective, dependable, and auditable. If a SIF is chosen, the required SIL is derived. Typical methods are LOPA and the risk graph. The SIL is derived from the required risk reduction factor $RRF$:

$$RRF = \frac{f_{mitigated}}{f_{target}}, \qquad PFD_{req} = \frac{1}{RRF}$$

where $f_{mitigated}$ is the scenario frequency before the SIF and $f_{target}$ is the tolerable frequency. The required $PFD_{req}$ is then mapped to a SIL band.

#### Phase 3: Safety Requirements Specification

The SRS is the complete, unambiguous, and testable specification of each SIF. Typical content per SIF:

| Item | Description |
| --- | --- |
| SIF identifier and description | Unique tag and what the function does |
| Demand mode | Low demand, high demand, or continuous |
| Required SIL and target $PFD_{avg}$ or $PFH$ | The result of allocation |
| Safe state | What the process must do, for example close valve XV-101 |
| Initiating condition and trip setpoint | Process variable, setpoint, and units |
| Process safety time and response time | Time available from the initiating event to hazard, and the time allowed for the SIF |
| Logic | Voting, sequence, inputs to outputs |
| Energize or de-energize to trip | The action on power or signal loss |
| Reset requirements | Manual reset, conditions to reset |
| Spurious trip limits | Acceptable false trip rate |
| Proof test interval and testability | Assumed interval and means of testing |
| Bypass and override rules | Who, when, and compensating measures |
| Operating modes | Start-up, normal, shutdown, maintenance |
| Environmental and common cause considerations | Temperature, vibration, corrosion, shared utilities |
| Interfaces | To the BPCS, alarms, and operator displays |

**Example**

| SIF | SIF-101 High-high level shutdown, tank T-101 |
| --- | --- |
| Demand mode / SIL | Low demand / SIL 2, target $PFD_{avg} < 10^{-2}$ |
| Initiating condition | LT-101B reading ≥ 92 % of range |
| Safe state | Close inlet shutdown valve XV-101 |
| Logic | 1oo1 transmitter LT-101B to safety PLC to XV-101 |
| Fail-safe action | De-energize to trip; loss of signal is treated as a trip |
| Response time | ≤ 5 s total (process safety time 30 s) |
| Reset | Manual, local, only when level < 85 % |
| Proof test | Annual, full stroke test of XV-101 with level simulation |

All values are illustrative.

#### Phase 4: Design and Engineering

Design turns the SRS into an architecture. Typical decisions and checks:

- **Independence** from the BPCS, in sensors, logic solver, final elements, and power as far as practicable
- **Device selection** from IEC 61508-certified devices or devices justified by prior use
- **Architecture**, such as 1oo1, 1oo2, 2oo3, with the hardware fault tolerance and the safe failure fraction that the SIL needs
- **Quantitative verification** of $PFD_{avg}$ or $PFH$ from failure data, test interval, diagnostics, common cause, and repair time
- **Systematic capability** of the devices against the SIL
- **Spurious trip analysis**, since too many false trips cause bypassing and loss of production
- **Operator interface**, alarms, and bypass facilities
- **Power and utilities** such as the instrument air and 24 V DC supplies

For a 1oo1 channel, the average probability of failure on demand for a low-demand function is:

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_I}{2}$$

where $\lambda_{DU}$ is the dangerous undetected failure rate (per hour) and $T_I$ is the proof test interval (hours).

**Example**

A shutdown valve has $\lambda_{DU} = 2\times10^{-6}$ per hour.

| Proof test interval $T_I$ | $PFD_{avg}$ of the valve alone | Consequence |
| --- | --- | --- |
| 1 year (8760 h) | $8.76\times10^{-3}$ | In the SIL 2 band, but it uses most of the budget |
| 2 years (17520 h) | $1.75\times10^{-2}$ | Outside the SIL 2 band for this element alone |

This shows why the proof test interval is a lifecycle assumption that must be carried from design into the maintenance plan.

#### Phase 5: Application Program Development

The application program in a safety PLC follows a software lifecycle. The usual structure is a V-model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>Application Program V-Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f7f7f7" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Application Program V-Model (svg_diagram)</text>
<rect x="20" y="50" width="180" height="44" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="110" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">SIS Safety Requirements</text>
<text x="110" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Specification</text>
<rect x="80" y="120" width="180" height="44" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="170" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Software safety</text>
<text x="170" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">requirements</text>
<rect x="140" y="190" width="180" height="44" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="230" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Program architecture</text>
<text x="230" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">and design</text>
<rect x="200" y="260" width="180" height="44" rx="6" fill="#dbe9f6" stroke="#1f4e79" />
<text x="290" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Detailed logic design</text>
<text x="290" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(function block layout)</text>
<rect x="290" y="330" width="180" height="44" rx="6" fill="#f9e3a8" stroke="#8a6d00" />
<text x="380" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Coding and</text>
<text x="380" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">configuration</text>
<rect x="440" y="260" width="180" height="44" rx="6" fill="#cfe8c8" stroke="#2e6b2e" />
<text x="530" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Module test and</text>
<text x="530" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">code review</text>
<rect x="480" y="190" width="180" height="44" rx="6" fill="#cfe8c8" stroke="#2e6b2e" />
<text x="570" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Integration test</text>
<text x="570" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">(logic plus I/O)</text>
<rect x="520" y="120" width="180" height="44" rx="6" fill="#cfe8c8" stroke="#2e6b2e" />
<text x="610" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Factory acceptance</text>
<text x="610" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">test (FAT)</text>
<rect x="560" y="50" width="180" height="44" rx="6" fill="#cfe8c8" stroke="#2e6b2e" />
<text x="650" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Site commissioning</text>
<text x="650" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">and validation</text>
<line x1="110" y1="94" x2="150" y2="120" stroke="#1f4e79" stroke-width="2" />
<line x1="170" y1="164" x2="210" y2="190" stroke="#1f4e79" stroke-width="2" />
<line x1="230" y1="234" x2="270" y2="260" stroke="#1f4e79" stroke-width="2" />
<line x1="290" y1="304" x2="330" y2="330" stroke="#1f4e79" stroke-width="2" />
<line x1="430" y1="330" x2="490" y2="304" stroke="#2e6b2e" stroke-width="2" />
<line x1="530" y1="260" x2="540" y2="234" stroke="#2e6b2e" stroke-width="2" />
<line x1="570" y1="190" x2="580" y2="164" stroke="#2e6b2e" stroke-width="2" />
<line x1="610" y1="120" x2="620" y2="94" stroke="#2e6b2e" stroke-width="2" />
<line x1="200" y1="72" x2="560" y2="72" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="260" y1="142" x2="520" y2="142" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="320" y1="212" x2="480" y2="212" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="380" y1="282" x2="440" y2="282" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="380" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Dashed lines pair each specification or design level with the test that checks it</text>
</svg>

Practices that support the software lifecycle:

- Write the program in a **limited variability language** using the certified function blocks from the logic solver vendor, where possible.
- Keep the program **traceable**: each function block instance links back to an SIF in the SRS.
- Use **coding rules** and **peer review**, plus offline simulation of every SIF logic path.
- Place the program under **version control**, and record a checksum or signature of the validated release.

**Example**

A traceability matrix excerpt:

| SRS item | Design element | Test case | Result / reference |
| --- | --- | --- | --- |
| SIF-101 trip at ≥ 92 % | FB_SIF101, input LT-101B | FAT-014: ramp simulated level, observe trip | Pass, report FAT-R-02 |
| SIF-101 response ≤ 5 s | Scan time, valve closing time | FAT-015, SAT-009 | Pass, measured 3.2 s |
| SIF-101 manual reset at < 85 % | Reset logic | FAT-016 | Pass |
| SIF-101 de-energize to trip | Output wiring and logic polarity | SAT-010: remove power to the output card | Pass |

#### Phase 6: Factory Acceptance, Installation, and Commissioning

- **FAT** exercises the logic solver, program, and I/O in a controlled environment against the specification. It is the best moment to test fault conditions, such as wire breaks, communication loss, and power loss.
- **Installation** checks the wiring, tubing, calibration, and environmental conditions against the design.
- **Commissioning** checks each loop from the sensor to the final element, including loop checks, valve stroke times, and setpoints.

#### Phase 7: Validation

Validation confirms that the installed SIS meets the SRS for each SIF. Typical elements:

- end-to-end test of every SIF in the real plant, with the process safely simulated where needed
- verification of response times against the SRS
- testing of bypass, reset, and manual shutdown functions
- review of the as-built documents and of any deviations, with justification
- confirmation that operators and maintenance people are trained and procedures are in place

Validation must be completed and the FSA stage 3 passed before the SIS is relied on to protect against the hazard.

#### Phase 8: Operation and Maintenance

The SIS only delivers the claimed risk reduction if it is operated and maintained as assumed.

- **Proof testing** at the assumed interval, using written procedures that cover the whole loop. The test coverage assumed in the design should match the real test.
- **Bypass management**: authorization, compensating measures, time limits, and records.
- **Demand and failure records**: each demand, trip, and failure is logged, and compared with the assumed demand rate and failure rates.
- **Alarm and diagnostic response**: diagnostic alarms must be acted on within a defined time (the assumed repair time).
- **Periodic review** of the SIS performance, plus FSA stage 4.
- **Access control and cybersecurity** for the logic solver and engineering workstation.

With imperfect proof testing, a common approximation for a 1oo1 element is:

$$PFD_{avg} \approx \lambda_{DU}\left[PTC\,\frac{T_I}{2} + (1-PTC)\,\frac{T_{LT}}{2}\right]$$

where $PTC$ is the proof test coverage (fraction of dangerous undetected failures revealed by the test) and $T_{LT}$ is the mission time or the interval until a more complete test or overhaul. It shows that low test coverage raises the real $PFD_{avg}$ even when the interval is kept.

#### Phase 9: Modification

Any change that could affect a SIF is processed by **management of change (MOC)**:

1. Describe the change and its reason.
2. Perform **impact analysis**: which hazards, SIFs, assumptions, and documents are affected.
3. Return to the appropriate lifecycle phase (for example, H&RA if the process changes, or design if a device is replaced).
4. Verify, test, and validate the change, including regression tests of unaffected functions where the program was modified.
5. Update the documents, the SRS, the proof test procedures, and training.
6. Authorize before implementation, and close out after.

Typical MOC triggers:

- change of setpoints, voting, or logic
- replacement with a non-identical device or a firmware update
- change in the process conditions, such as pressure, inventory, or material
- new bypass practice
- change in proof test interval or method
- network or security changes that touch the SIS

#### Phase 10: Decommissioning

Before a SIS or SIF is removed from service, an authorization and impact analysis should confirm that the hazard no longer exists or is covered by another measure. The documents and records are archived according to the retention policy. FSA stage 5 applies.

### Documentation and Records

| Document | Lifecycle role |
| --- | --- |
| Safety plan and verification plan | Management of functional safety |
| H&RA and LOPA reports | Source of SIL targets and assumptions |
| SRS | Master specification for design, test, and maintenance |
| Design documents, calculations, and device certificates and safety manuals | Evidence of design integrity |
| Software specification, code, review, and test records | Evidence of application program integrity |
| FAT, SAT, and validation reports | Evidence that the SRS is met |
| Operating, maintenance, and proof test procedures | Basis for operation |
| Proof test, demand, and failure records | Operational evidence |
| MOC records and FSA reports | Change control and independent assessment |

Records must remain **traceable** and under **revision control** so that, at any time, the current approved state of each SIF can be shown.

### Common Pitfalls

- Starting design before the SRS is complete and approved
- Losing the link between the SIL target and the assumptions behind it, such as demand rate and test interval
- Treating FAT as validation, and skipping end-to-end testing on site
- Changing logic or firmware without impact analysis and re-test
- Allowing bypasses to become routine, without time limits and compensating measures
- Recording proof tests as passed when the test did not cover the whole loop
- Having no independent assessment, or assessors who reviewed their own work
- Not updating the lifecycle documents after modification

### Key Points

- The safety lifecycle gives a traceable chain from hazard to validated safety function.
- IEC 61508 has 16 phases and IEC 61511 has an 8-phase process-sector version, both supported by management, verification, and assessment.
- The SRS controls design, programming, testing, and maintenance, and every change returns to the relevant earlier phase.
- Assumptions on proof test interval, coverage, repair time, and demand rate must be confirmed in operation.

### Conclusion

The safety lifecycle is what turns a SIL number into a working protection layer. For a PLC engineer, the practical meaning is to specify first, trace each program element to the SRS, test the whole loop, and keep control of change and maintenance records for as long as the SIS is in service.

### Next Steps

**Related Topics**

- Writing a complete Safety Requirements Specification
- Functional safety management plans and competence records
- Safety PLC application program development and coding rules
- SIL verification and reliability calculations
- Proof test procedures and partial stroke testing
- Management of change for safety instrumented systems
- Bypass and override management
- Functional safety assessment and audit practice
- Cybersecurity within the safety lifecycle
- Spurious trip analysis and availability