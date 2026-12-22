## Functional Safety Management


### Prerequisites and Learning Progression

The material builds in this order: first what functional safety means, then the risk concepts that justify a safety function, then the lifecycle that organizes the work, then the management activities (planning, competence, verification, assessment, audit), then the PLC-specific and quantitative aspects. Each prerequisite below is needed for what follows it.

| Order | Prerequisite | Why it is needed first | Short refresher |
| --- | --- | --- | --- |
| 1 | Hazard, risk, and tolerable risk | Functional safety exists to reduce risk to a tolerable level | Risk combines the frequency (likelihood) of a hazardous event with its consequence. Tolerable risk is the level an organization or society accepts. |
| 2 | Safety Instrumented Function (SIF) | Management activities are organized around SIFs and the systems that implement them | A SIF is a sensor, logic solver, and final element chain that detects a hazardous condition and drives the process to a safe state. |
| 3 | Safety Integrity Level (SIL) and Probability of Failure on Demand ($PFD$) | The lifecycle assigns and then demonstrates a target SIL | SIL 1–4 are bands of risk reduction. For low-demand functions, $PFD_{avg}$ is the average probability the function fails when a demand occurs. |
| 4 | Layers of Protection (LOPA) | Shows where a SIF sits among other protection layers | Independent Protection Layers (IPLs) each reduce the frequency of a hazardous outcome. A SIF is one such layer. |
| 5 | Systematic versus random failures | Management exists largely to control systematic failures | Random hardware failures follow statistical rates. Systematic failures arise from errors in specification, design, software, or procedures, and they are controlled by process rigor rather than by redundancy alone. |
| 6 | PLC program lifecycle and change control | Safety PLC software is a major source of systematic failure | A PLC program is developed, tested, downloaded, and modified over time, and each step must be controlled. |

**Key Points**

- If the distinction between random and systematic failures is unclear, revisit prerequisite 5. Most of this topic is about controlling systematic failures.
- If the link between a risk reduction target and a SIL is unclear, revisit prerequisites 3 and 4.

### Definition and Purpose

**Functional safety** is the part of overall safety that depends on a system or equipment operating correctly in response to its inputs. A safety function achieves or maintains a safe state when a hazardous condition arises.

**Functional Safety Management (FSM)** is the set of planned, documented, and auditable management activities that make sure functional safety is achieved across the whole safety lifecycle. FSM covers who is responsible, how they are shown to be competent, which activities are performed in which order, how they are verified, and how the work is assessed, audited, and kept valid in operation.

| Aspect | Meaning |
| --- | --- |
| Scope | Everything from initial hazard identification to decommissioning |
| Goal | Confidence that each safety function achieves its required risk reduction throughout its life |
| Focus | Process and organization (how the work is done), in addition to the technical design (what is built) |
| Output | A documented evidence trail (a "safety case" or functional safety assessment record) |

**Key Points**

- A technically sound design can still fail to deliver functional safety if requirements were wrong, changes were uncontrolled, or testing was skipped. FSM addresses those gaps.
- FSM is not a one-time project task. It continues through operation and modification.

### Standards Framework

[Unverified] Edition years and clause numbers change over time and local adoption varies. Confirm the current edition and any national or company variants before relying on a specific clause.

| Standard | Scope | Role in FSM |
| --- | --- | --- |
| IEC 61508 | Generic functional safety for electrical, electronic, and programmable electronic systems | Defines the overall safety lifecycle, requirements for developers and suppliers of components, and the SIL concept |
| IEC 61511 / ANSI/ISA-84.00.01 | Safety Instrumented Systems for the process industry | Applies the 61508 principles to end users, system integrators, and designers in process plants. Includes a functional safety management clause |
| IEC 61511-1 FSM clause | Management requirements | Requires a safety management plan, defined responsibilities, competence, verification, assessment, audit, and revision |
| ISA-TR84.00.04, ISA-TR84.00.02, other ISA technical reports | Guidance on implementing and evaluating SIS | Supports design, PFD calculation, and lifecycle practices |
| IEC 62061, ISO 13849 | Machinery safety | Used where machine safety, rather than process safety, applies. Related but separate frameworks |
| IEC 62443 | Industrial cybersecurity | Cyber threats can defeat a safety function, so security risk assessment connects to safety management |
| OSHA 29 CFR 1910.119 (PSM, US) | Process safety management regulation | Requires management of change, operating procedures, and mechanical integrity, and indirectly motivates SIS lifecycle practice |

#### Roles in the Standards Landscape

| Party | Typical standard focus |
| --- | --- |
| Component manufacturer (sensor, safety PLC, valve) | IEC 61508 |
| System integrator or engineering contractor | IEC 61511 and IEC 61508 where relevant |
| Plant owner/operator | IEC 61511, plus national regulation |

A safety PLC is commonly certified to IEC 61508 by a third party for use up to a stated SIL. The end user then applies IEC 61511 to the complete SIF.

### The Safety Lifecycle

The safety lifecycle is a structured sequence of phases that takes a safety function from concept through decommissioning. FSM ensures each phase is planned, executed, verified, and documented.

```mermaid
flowchart TD
    A["Management planning and FSM plan"] --> B["Hazard and risk assessment (HAZOP, LOPA)"]
    B --> C["Allocation of safety functions to protection layers"]
    C --> D["Safety Requirements Specification (SRS)"]
    D --> E["Design and engineering of SIS"]
    E --> F["Installation, commissioning, and validation"]
    F --> G["Operation and maintenance, proof testing"]
    G --> H["Modification and change management"]
    H --> I["Decommissioning"]
    G --> B
    H --> B
    V["Verification (after each phase)"] -.-> C
    V -.-> D
    V -.-> E
    V -.-> F
    S["Functional safety assessment and audit"] -.-> F
    S -.-> G
```

| Phase | Principal activities | Typical outputs |
| --- | --- | --- |
| Management planning | Define roles, competence requirements, procedures, and verification and assessment strategy | Functional Safety Management Plan |
| Hazard and risk assessment | Identify hazards (HAZOP, What-If), estimate risk, determine whether safety functions are needed | HAZOP report, risk register |
| Allocation of safety functions | Decide which protection layers and which SIFs address each hazard, and assign target SIL | LOPA worksheets, SIL assignment records |
| Safety Requirements Specification | Document functional and integrity requirements for each SIF | SRS |
| Design and engineering | Select architecture, devices, and software. Verify the design meets the SRS | Design documents, PFD calculations |
| Installation, commissioning, validation | Install, test, and confirm that the as-built system meets the SRS | Factory and site acceptance test records, validation report |
| Operation and maintenance | Operate within limits, maintain, proof test, manage bypasses, record demands and failures | Operating procedures, proof test records |
| Modification | Control changes through impact analysis and re-verification | MOC records, updated SRS |
| Decommissioning | Remove the SIF safely, with impact review | Decommissioning approval |

**Key Points**

- Verification is not a separate end-phase. It occurs after each phase, confirming the outputs meet the inputs of that phase.
- The lifecycle is iterative. Operational experience (demand rates, failure data) feeds back into the hazard and risk assessment.

### Functional Safety Management Plan

The **Functional Safety Management Plan** (sometimes called the Safety Management Plan or Safety Plan) is the governing document. It states how functional safety will be managed for a project or facility.

| Content | Description |
| --- | --- |
| Scope and applicability | Which SIFs, systems, and lifecycle phases it covers |
| Lifecycle activities | The planned activities and their sequence |
| Roles and responsibilities | Named roles, responsibilities, and authority |
| Competence requirements | Required skills and how they are demonstrated |
| Procedures and techniques | Methods to be used for hazard analysis, SIL determination, design, testing |
| Verification plan | What is verified, by whom, and how independently |
| Functional safety assessment plan | When assessments occur and by whom |
| Audit plan | Frequency and scope of audits |
| Change management | How modifications are controlled |
| Documentation control | Document identification, versioning, and retention |
| Management of suppliers | Requirements placed on vendors and contractors |
| Non-conformance handling | How deviations and failures are recorded and resolved |

### Roles, Responsibilities, and Competence

#### Typical Roles

| Role | Typical responsibility |
| --- | --- |
| Management / site leadership | Provide resources, endorse policy, ensure the FSM system exists |
| Functional safety manager or engineer | Owns the FSM plan and monitors lifecycle compliance |
| Process safety engineer | Leads hazard and risk assessment and SIL determination |
| Instrument/controls engineer | Designs the SIS and calculates integrity |
| PLC programmer / software engineer | Develops application software under the software lifecycle rules |
| Verifier | Checks that each phase output meets the phase input |
| Independent assessor | Performs the functional safety assessment |
| Operations and maintenance | Operate, test, and report |
| Auditor | Checks that the FSM system is being followed |

One person may hold several roles, but independence rules (below) limit which roles can be combined.

#### Competence

IEC 61511 requires that persons with responsibilities in the lifecycle be competent for their duties. [Unverified] The standards do not prescribe a single certification scheme. Organizations commonly use competence matrices and recognized training or certification programs such as TÜV functional safety programs, exida's CFSE, or similar, as evidence.

| Competence factor | Examples of evidence |
| --- | --- |
| Engineering knowledge | Degree, training, relevant certificates |
| Experience | Relevant project history in the same technology and industry |
| Understanding of the standards | Course completion, assessed knowledge |
| Consequence of failure | Higher consequence tasks require stronger evidence |
| Technology specifics | Training on the specific safety PLC and its safety manual |
| Supervision | Less experienced staff work under qualified oversight |
| Periodic review | Competence is re-assessed and refreshed |

**Example**

A competence matrix row for a PLC programmer:

| Task | Required competence | Evidence | Review date |
| --- | --- | --- | --- |
| Develop safety application logic on Safety PLC model X | Trained on the vendor's safety programming rules, familiar with IEC 61131-3, understands SRS | Vendor course record, supervised project history | Annual |

### Hazard and Risk Assessment Link

FSM relies on hazard and risk analysis to justify each safety function. The assessment determines whether a SIF is needed and what integrity it must provide.

#### Hazard Identification

| Method | Use |
| --- | --- |
| HAZOP | Structured, guideword-based review of process deviations |
| What-If / Checklist | Simpler, early-stage reviews |
| FMEA | Component failure modes and effects |
| Bow-tie analysis | Visualizes causes, barriers, and consequences |

#### SIL Determination Methods

| Method | Description |
| --- | --- |
| LOPA (Layers of Protection Analysis) | Semi-quantitative. Calculates required risk reduction from initiating event frequency and IPL credits |
| Risk graph | Qualitative. Uses parameters such as consequence, exposure, avoidability, and demand rate |
| Risk matrix (calibrated) | Qualitative or semi-quantitative, calibrated to company criteria |
| Fault tree / quantitative risk assessment | Fully quantitative for complex cases |

For LOPA, the required risk reduction factor is:

$$RRF_{required} = \frac{f_{unmitigated}}{f_{tolerable}}$$

where $f_{unmitigated}$ is the frequency of the hazardous event without the SIF, and $f_{tolerable}$ is the tolerable frequency from the company criteria. The target $PFD$ for the SIF is then:

$$PFD_{target} = \frac{1}{RRF_{required}}$$

**Example**

An initiating event occurs at $0.1$ per year. An existing independent layer has $PFD = 0.1$, so the unmitigated frequency (with that layer) is $0.1 \times 0.1 = 1\times10^{-2}$ per year. The tolerable frequency is $1\times10^{-5}$ per year.

$$RRF_{required} = \frac{1\times10^{-2}}{1\times10^{-5}} = 1000$$



$$PFD_{target} = \frac{1}{1000} = 1\times10^{-3}$$

**Output**

The SIF needs $PFD_{avg}$ of $10^{-3}$ or lower. This sits at the SIL 2 / SIL 3 boundary, so the design would target SIL 3 or a $PFD$ comfortably below $10^{-3}$ to keep margin. The numbers are illustrative.

#### SIL Table (Low-Demand Mode)

| SIL | $PFD_{avg}$ range | Risk Reduction Factor |
| --- | --- | --- |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | 100 to 1000 |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | 1000 to 10,000 |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |

For high-demand or continuous mode, the target measure is the probability of dangerous failure per hour (PFH), with its own SIL bands defined in the standard.

**Key Points**

- The SIL is a property of the whole SIF (sensor, logic solver, final element), not of a single component.
- Independence of layers must be demonstrated. A SIF cannot take credit as an IPL if it shares a sensor or logic with another credited layer.

### Safety Requirements Specification

The **Safety Requirements Specification (SRS)** is the master requirements document for each SIF. FSM requires that requirements be complete, unambiguous, and traceable before design proceeds.

| SRS element | Content |
| --- | --- |
| Description of the SIF | Hazardous event it prevents or mitigates |
| Process safety state | The defined safe state |
| Initiating conditions and setpoints | Trip conditions and values |
| Response time | Required time from detection to safe state |
| Required SIL and mode of operation | Target integrity, low-demand or high-demand |
| Voting and architecture requirements | For example 2oo3 sensors |
| Operating modes | Start-up, normal, shutdown, maintenance, with bypass rules |
| Reset requirements | Manual reset after trip, conditions to reset |
| Proof test requirements | Test intervals and methods |
| Environmental and conditions of use | Temperature, vibration, area classification, utilities |
| Failure responses | Action on diagnosed faults |
| Interfaces | To BPCS, alarms, other SIFs, and external systems |
| Spurious trip considerations | Acceptable spurious trip rate |

**Example**

A short SRS entry for a high-pressure SIF:

| Field | Value |
| --- | --- |
| SIF ID | SIF-101 |
| Hazard | Vessel overpressure leading to rupture |
| Trip | PT-101A/B/C reads above 12.0 bar (2oo3) |
| Safe state | Close XV-101 (inlet valve) and trip compressor K-100 |
| Target SIL | SIL 2 |
| Response time | Less than 3 s |
| Reset | Manual, only after pressure below 10.0 bar |
| Proof test interval | 12 months |
| Bypass | Authorized sensor inhibit only, per bypass procedure |

The values are illustrative.

**Key Points**

- Requirements should be testable. Each one should map to a verification and validation test.
- Requirements errors are a major source of systematic failure. Review the SRS with operations, process, and safety staff.

### Design and Engineering Management

#### Architectural Constraints

Both the quantitative PFD and the architecture must satisfy the standard. IEC 61511 uses **Hardware Fault Tolerance (HFT)** and device categories to set the minimum architecture for a SIL.

| Concept | Meaning |
| --- | --- |
| Hardware Fault Tolerance (HFT) | A function with HFT of N can tolerate N faults without losing the safety function |
| Safe Failure Fraction (SFF) | Fraction of failures that are either safe or detected dangerous. Used in IEC 61508 route 1H |
| Route 1H / Route 2H (IEC 61508) | Two ways to justify architectural constraints: SFF-based, or proven-in-use data |
| Prior use (IEC 61511) | Evidence that a device has operated reliably in similar service |

[Unverified] The exact HFT tables and conditions differ between IEC 61508 and IEC 61511 and between editions. Consult the current edition for the minimum HFT for a given SIL and device type.

#### PFD Calculation

For a low-demand SIF, a simplified average PFD is the sum of contributions from the subsystems:

$$PFD_{SIF} \approx PFD_{sensors} + PFD_{logic} + PFD_{final}$$

For a single (1oo1) channel with dangerous undetected failure rate $\lambda_{DU}$ and proof test interval $T_I$:

$$PFD_{avg,1oo1} \approx \frac{\lambda_{DU}\, T_I}{2}$$

For 1oo2 and 2oo3 voting with common cause factor $\beta$:

$$PFD_{avg,1oo2} \approx \frac{(\lambda_{DU}\, T_I)^2}{3} + \beta\,\frac{\lambda_{DU}\, T_I}{2}$$



$$PFD_{avg,2oo3} \approx (\lambda_{DU}\, T_I)^2 + \beta\,\frac{\lambda_{DU}\, T_I}{2}$$

Dangerous undetected failures depend on diagnostics:

$$\lambda_{DU} = \lambda_D\,(1 - DC)$$

where $\lambda_D$ is the dangerous failure rate and $DC$ is diagnostic coverage. These are simplified formulas that ignore repair time, imperfect proof tests, and detected dangerous failures. Use vendor tools or the full equations in the standards or ISA-TR84.00.02 for assessments.

**Example**

Each subsystem of SIF-101 uses these illustrative values with $T_I = 8760$ h:

| Subsystem | Architecture | $\lambda_{DU}$ (per hour) | $\beta$ |
| --- | --- | --- | --- |
| Pressure transmitters | 2oo3 | $5\times10^{-7}$ | 5% |
| Logic solver | 1oo2D, treated here as 1oo1 equivalent for simplicity | $1\times10^{-8}$ | n/a |
| Final element (valve and solenoid) | 1oo1 | $1\times10^{-6}$ | n/a |

Sensors: $\lambda_{DU} T_I = 5\times10^{-7} \times 8760 = 4.38\times10^{-3}$.

$$PFD_{sensors} \approx (4.38\times10^{-3})^2 + 0.05 \times \frac{4.38\times10^{-3}}{2} = 1.92\times10^{-5} + 1.10\times10^{-4} = 1.29\times10^{-4}$$

Logic: $PFD_{logic} \approx \frac{1\times10^{-8}\times 8760}{2} = 4.4\times10^{-5}$.

Final element: $PFD_{final} \approx \frac{1\times10^{-6} \times 8760}{2} = 4.38\times10^{-3}$.

$$PFD_{SIF} \approx 1.29\times10^{-4} + 4.4\times10^{-5} + 4.38\times10^{-3} = 4.55\times10^{-3}$$

**Output**

| Subsystem | $PFD_{avg}$ | Share |
| --- | --- | --- |
| Sensors | $1.29\times10^{-4}$ | about 2.8% |
| Logic | $4.4\times10^{-5}$ | about 1.0% |
| Final element | $4.38\times10^{-3}$ | about 96.2% |
| Total | $4.55\times10^{-3}$ | SIL 2 range |

The result meets SIL 2 on integrity. The final element dominates, which is a common outcome. Improving it (for example partial stroke testing, a redundant valve, or a shorter test interval) gives the largest benefit. Architectural constraints must also be checked separately.

#### Software and Application Programming

Systematic failures in application software are controlled by process rigor. IEC 61511 addresses application programming in limited variability languages, and IEC 61508 Part 3 addresses developer-level software.

| Practice | Purpose |
| --- | --- |
| Written software specification derived from the SRS | Traceability from requirement to code |
| Use of certified safety function blocks and a limited-variability language (for example function block diagram or ladder) | Reduce the risk of programming errors |
| Coding standard and naming conventions | Consistency and reviewability |
| Modular, simple structure | Easier review and test |
| Independent code review | Catch errors before test |
| Version control and configuration management | Know exactly what is running |
| Protection of safety program from the BPCS | Limit interference |
| Defensive design | Detect invalid inputs, out-of-range values, and watchdog faults |

[Unverified] The permitted languages, library function blocks, and restrictions are vendor-specific and depend on the safety PLC's certification. Follow the vendor's safety manual.

#### Separation and Independence of the SIS

| Item | Typical expectation |
| --- | --- |
| SIS and BPCS separation | The SIS is generally independent of the BPCS. Sharing sensors or logic is possible only with justification and analysis |
| Data links to BPCS | Read-only for the BPCS where possible, no BPCS write path into safety logic |
| Common cause failures | Reduce by physical separation, diversity, and independent power and wiring |

### Verification, Validation, and Assessment

These three terms are easy to confuse. They answer different questions.

| Activity | Question answered | Timing | Independence |
| --- | --- | --- | --- |
| **Verification** | Did we build it right? Do outputs of a phase meet the inputs of that phase? | After each lifecycle phase | By a competent person, independence level set by consequence |
| **Validation** | Did we build the right thing? Does the final system meet the SRS in its operating context? | After installation and commissioning | By qualified testers, typically including operations |
| **Functional Safety Assessment (FSA)** | Is functional safety actually achieved and is the management system adequate? | At defined stages, at minimum before hazard exposure (start-up) | Independent of the project team, level of independence scaled to consequence |
| **Audit** | Is the FSM system being followed? | Periodic | Independent of the audited activity |

```mermaid
flowchart LR
    A["Phase inputs"] --> B["Phase activities"]
    B --> C["Phase outputs"]
    C --> D["Verification: outputs vs inputs"]
    D --> E["Next phase"]
    E --> F["Validation of the complete system vs SRS"]
    F --> G["Functional Safety Assessment"]
    G --> H["Authorization to start up"]
    H --> I["Periodic audit and re-assessment"]
```

#### Independence Levels

[Unverified] The standards describe independence by individual, department, or organization, depending on the consequence and SIL, and the exact table varies by edition. A commonly used illustration:

| Consequence/SIL | Typical independence for assessment |
| --- | --- |
| Low (SIL 1) | Independent person not involved in the design |
| Medium (SIL 2) | Independent department |
| High (SIL 3) | Independent organization or high-level independent function |
| Very high (SIL 4) | Independent organization |

Confirm the required level against the current standard and company policy.

#### Factory Acceptance Test and Site Acceptance Test

| Test | Location | Typical content |
| --- | --- | --- |
| Factory Acceptance Test (FAT) | Vendor or integrator premises | Logic function tests, I/O checks, simulated inputs, cause and effect confirmation |
| Site Acceptance Test (SAT) | Plant | Loop checks, end-to-end tests with real field devices, response time measurements, integration with BPCS and alarms |

**Example**

A site acceptance test record for SIF-101:

| Test step | Expected result | Result | Pass/Fail |
| --- | --- | --- | --- |
| Apply 12.1 bar on PT-101A and PT-101B | XV-101 closes, K-100 trips, alarm raised | As expected | Pass |
| Apply 12.1 bar on PT-101A only | No trip, voting alarm raised | As expected | Pass |
| Fail PT-101C signal (open circuit) | Fault alarm, voting degrades to 1oo2 | As expected | Pass |
| Measure response time | Less than 3 s | 1.8 s | Pass |
| Power loss to logic solver | De-energize-to-trip action occurs | As expected | Pass |

### Management of Change

Any modification to a SIS, its software, its setpoints, or the process it protects is a change that must be reviewed before it is made.

```mermaid
flowchart TD
    A["Change request"] --> B["Impact analysis on hazards and SIFs"]
    B --> C{"Affects safety function?"}
    C -- No --> D["Standard change process and record"]
    C -- Yes --> E["Return to relevant lifecycle phase"]
    E --> F["Update SRS and design as needed"]
    F --> G["Verification and test of the change"]
    G --> H["Authorization by defined roles"]
    H --> I["Implement"]
    I --> J["Re-validate and update documents"]
    J --> K["Close out and communicate"]
```

| Change type | Examples |
| --- | --- |
| Process | New feed composition, higher throughput, changed operating pressure |
| Instrument | Replacing a transmitter with a different model |
| Logic or software | Altering a setpoint, trip delay, or voting |
| Configuration | Changing diagnostic settings or communication parameters |
| Procedural | Changing a proof test interval or method |
| Like-for-like replacement | Same part, same specification. Often handled by a simplified route but still recorded |

**Key Points**

- Software changes are particularly risky because they are easy to make and hard to see. Version control, change records, and a defined download procedure (including a post-download check of the program signature or checksum where the platform supports it) limit the risk.
- After a change, the affected functions are re-tested, and the regression scope is justified by the impact analysis.

### Operation and Maintenance

Safety integrity is achieved on paper in design and either preserved or lost in operation.

| Activity | Purpose |
| --- | --- |
| Operating procedures | Define how operators respond to alarms, trips, and resets |
| Proof testing | Detect dangerous undetected failures and restore the function to as-new condition as far as practicable |
| Inspection and maintenance | Keep devices within their conditions of use |
| Bypass and override management | Controls temporary loss of protection |
| Failure and demand recording | Provide data to validate design assumptions |
| Spare parts and obsolescence | Ensure replacements meet the same requirements |
| Training | Operators and technicians understand the SIS and their role |
| Periodic review | Confirm the SIF remains fit for purpose |

#### Proof Test Interval and Test Coverage

A proof test does not always detect every dangerous failure. The proof test coverage $PTC$ is the fraction of dangerous undetected failures the test can reveal. A simplified adjustment for imperfect testing is:

$$PFD_{avg,1oo1} \approx \lambda_{DU}\left[ PTC\,\frac{T_I}{2} + (1 - PTC)\,\frac{T_{LT}}{2}\right]$$

where $T_{LT}$ is the lifetime (or the interval at which untested failures are finally revealed, such as at overhaul or replacement).

**Example**

Using $\lambda_{DU} = 1\times10^{-6}$ per hour, $T_I = 8760$ h, $T_{LT} = 87{,}600$ h (10 years), and $PTC = 0.9$:

$$PFD_{avg,1oo1} \approx 1\times10^{-6} \left[ 0.9 \times 4380 + 0.1 \times 43{,}800 \right] = 1\times10^{-6} \times (3942 + 4380) = 8.32\times10^{-3}$$

**Output**

Perfect testing ($PTC = 1$) would give $4.38\times10^{-3}$. With 90% coverage the result is $8.32\times10^{-3}$, nearly double. This shows why test quality matters as much as test frequency. The values are illustrative.

#### Monitoring Performance

| Metric | Use |
| --- | --- |
| Demand rate | Compare with the rate assumed in the hazard analysis |
| Dangerous failures found at proof test | Compare with the assumed failure rate $\lambda_{DU}$ |
| Spurious trip rate | Indicates reliability and encourages bypass if too high |
| Proof test completion rate | Procedural compliance |
| Bypass duration and count | Exposure indicator |
| Overdue actions | Management follow-up indicator |

If observed failure rates exceed assumptions, the PFD calculation is revisited and the design or test regime is changed. This is called *prior use* and *proven-in-use* data feedback and is part of FSM's feedback loop.

### Documentation and Records

FSM relies on traceable documentation.

| Document | Purpose |
| --- | --- |
| FSM Plan | Governs the activities |
| HAZOP and LOPA reports | Justify the safety functions and SIL targets |
| SRS | Defines requirements |
| Design documents | Architecture, device selection, PFD calculations |
| Cause and Effect diagrams | Link inputs to outputs |
| Application software documentation | Logic description and test cases |
| Verification and validation records | Evidence of completed checks |
| FSA reports | Independent confirmation |
| Proof test procedures and results | Evidence of ongoing integrity |
| MOC records | Change control |
| Audit reports and action trackers | Closure of findings |
| Competence records | Evidence of competence |

#### Traceability

A **traceability matrix** links each requirement to its design element and to the test that verifies it.

| Requirement ID | Requirement | Design reference | Test reference | Status |
| --- | --- | --- | --- | --- |
| SRS-101-01 | Trip on 2oo3 pressure above 12.0 bar | FBD page 12, PT-101A/B/C | SAT-101-03 | Verified |
| SRS-101-02 | Response time under 3 s | Timing analysis TA-101 | SAT-101-05 | Verified |
| SRS-101-03 | Manual reset below 10.0 bar | FBD page 14 | SAT-101-07 | Verified |

Gaps in the matrix (a requirement without a test, or a test without a requirement) are findings to resolve.

**Key Points**

- Documents need unique identifiers, revision control, and an approval record.
- Retention periods are set by regulation and company policy, and generally cover the life of the SIF.

### Cybersecurity and Functional Safety

A cyber attack or an unauthorized change can defeat a safety function even if the hardware is sound. FSM therefore includes a security risk assessment where relevant.

| Consideration | Practice |
| --- | --- |
| Security risk assessment | Required by IEC 61511 for the SIS. Identify threats and vulnerabilities |
| Network segmentation | Separate the SIS network from the business and control networks |
| Access control | Role-based, authenticated access to engineering tools |
| Hardware key switch for program mode | Prevents unintended downloads on many safety PLCs |
| Protection of bypass and force functions | Limited access and logging |
| Patch and update management | Controlled, tested, and recorded as a change |
| Coordination between safety and security teams | Avoid security measures that disable safety functions or safety changes that open security gaps |

IEC 62443 provides the related industrial security framework.

### Systematic Capability and Proven-in-Use Devices

| Concept | Meaning |
| --- | --- |
| Systematic capability (SC) | A measure (SC 1 to SC 4) of confidence that a device's systematic failures are controlled to the corresponding SIL. Stated in the device's certificate or safety manual |
| Certified device | Assessed by a third party to IEC 61508 for use up to a stated SIL and architecture, under defined conditions |
| Proven in use / prior use | Evidence from operating history that a device is suitable. Requires documented, relevant, and sufficient history |
| Safety manual | Vendor document with conditions of use, failure rates, proof test instructions, and limits |

Selecting a device with the right certification does not by itself guarantee the SIF achieves the SIL. The conditions of use in the safety manual must be met and the device must be integrated, tested, and maintained as specified.

### Typical Activities and Responsibilities Summary

| Lifecycle phase | Main activities | Typical responsible role | Key record |
| --- | --- | --- | --- |
| Planning | Write FSM plan, define competence | Functional safety manager | FSM Plan |
| Hazard analysis | HAZOP, LOPA | Process safety engineer | HAZOP/LOPA reports |
| SRS | Specify each SIF | Process and control engineers | SRS |
| Design | Architecture, PFD, selection | Instrument/control engineer | Design basis, PFD report |
| Software | Develop and review logic | PLC programmer, reviewer | Software specification, review records |
| Verification | Check each phase output | Verifier | Verification records |
| Commissioning | FAT, SAT, validation | Commissioning team, operations | Test reports |
| Assessment | FSA before start-up | Independent assessor | FSA report |
| Operation | Proof tests, bypass control, demand logging | Operations, maintenance | Test and event records |
| Change | MOC | Change owner and safety review | MOC record |
| Audit | Check FSM compliance | Auditor | Audit report |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| No FSM plan or an unused plan | Inconsistent practice and gaps | Make the plan a working document with owners |
| SIL assigned by habit rather than analysis | Over- or under-protection | Use a documented method such as LOPA |
| Incomplete SRS | Design does not meet true needs | Review the SRS with operations and process experts |
| Credit for non-independent layers | Overstated risk reduction | Check independence and common cause |
| Ignoring final element contribution | Dominant PFD contributor is overlooked | Include sensors, logic, and final elements in the calculation |
| Weak proof tests | PFD assumptions not met | Define test procedures with adequate coverage |
| Uncontrolled software changes | Unverified logic in service | Version control and MOC with re-verification |
| Competence assumed, not recorded | No evidence in audit | Maintain competence matrices |
| Assessment by the project team | No independence | Appoint an independent assessor |
| Design data not compared with field data | Assumptions drift unnoticed | Track demand rates and failures, and update the analysis |
| Documents out of date | Wrong information used in maintenance | Document control and as-built updates |
| Security ignored in the safety lifecycle | Safety function can be defeated | Include security assessment and access control |

### Worked Example: Lifecycle Walkthrough for a High-Level SIF

**Scenario:** A storage vessel can overfill, which could cause a release of flammable liquid. A new level SIF is proposed.

| Step | Activity | Result |
| --- | --- | --- |
| 1 | FSM plan defines roles, competence needs, verification and assessment strategy | Plan approved |
| 2 | HAZOP identifies overfill as a credible scenario | Hazard recorded |
| 3 | LOPA: initiating event $0.1$/yr, one existing IPL with $PFD = 0.1$, tolerable frequency $1\times10^{-5}$/yr | $RRF_{required} = \frac{0.1\times0.1}{1\times10^{-5}} = 1000$, target $PFD = 10^{-3}$ |
| 4 | SIL assignment | Target SIL 3 boundary, design to SIL 2 plus an added IPL, or design SIL 3, decided by management review |
| 5 | SRS written: trip at high-high level, close inlet valve, response time 10 s, manual reset | SRS approved |
| 6 | Design: 2oo3 level transmitters of diverse technology, safety PLC, one shutdown valve with partial stroke testing | Design review passed |
| 7 | PFD calculation and architectural constraint check | Meets the target with margin |
| 8 | Software developed, reviewed, and tested against the SRS | Verification records complete |
| 9 | FAT and SAT performed, including response time and fault tests | Validation report |
| 10 | Independent FSA before start-up | Findings closed, authorization to start |
| 11 | Operation: annual proof tests, bypass control, demand logging | Records maintained |
| 12 | Change request to raise the high-high level setpoint | MOC returns to hazard review. The change is rejected because it reduces the margin before overflow |
| 13 | Audit finds proof test record gap for one transmitter | Corrective action and retest |

**Output**

The SIF is justified by analysis, specified, designed, verified, validated, independently assessed, and maintained under change control. Each step produces evidence that can be audited.

### Checkpoint Questions

1. What is the difference between verification and validation?

   *Answer:* Verification checks that the outputs of each lifecycle phase meet that phase's inputs (built it right). Validation confirms the complete system meets the SRS in its operating context (built the right thing).
2. A hazard has an unmitigated frequency of $5\times10^{-3}$ per year and the tolerable frequency is $5\times10^{-6}$ per year. What PFD target applies to the SIF?

   *Answer:* $RRF = \frac{5\times10^{-3}}{5\times10^{-6}} = 1000$, so $PFD_{target} = 10^{-3}$.
3. Why does the final element often dominate the SIF's PFD?

   *Answer:* Valves and actuators typically have higher dangerous undetected failure rates than sensors or logic solvers, and they are mechanical devices that may be tested less thoroughly.
4. Why is the SIL a property of the SIF and not of a single device?

   *Answer:* The risk reduction depends on the sensor, logic solver, and final element together, along with architecture, test regime, and operation.
5. What problem does an independent Functional Safety Assessment address?

   *Answer:* It provides objective confirmation, by someone not involved in the work, that functional safety is achieved and that the management system is adequate.
6. Why is improving proof test coverage as important as shortening the proof test interval?

   *Answer:* Failures that the test cannot detect remain until a later full overhaul or replacement, so low coverage leaves a large fraction of $\lambda_{DU}$ working over a much longer interval.
7. Why must a software change to a safety PLC go through management of change?

   *Answer:* Software changes can silently alter protective behavior. MOC ensures an impact analysis, re-verification, and authorization before the change is made.

### Conclusion

Functional Safety Management turns the technical concept of a safety function into a dependable, auditable practice. Planning, competence, risk-based specification, verified design, validation, independent assessment, controlled change, disciplined operation, and periodic audit all protect against the systematic failures that hardware redundancy cannot cover. For PLC-based safety systems, the application software, its lifecycle, and its protection against unauthorized change are central to this discipline.

### Related Topics

- IEC 61508 and IEC 61511 clause-level requirements
- Hazard and risk assessment (HAZOP, LOPA, risk graphs)
- SIL determination and verification calculations
- Safety Requirements Specification development
- Safety PLC architectures (1oo2D, TMR) and certification
- Proof testing strategies and partial stroke testing
- Bypass and override management
- Management of Change for safety systems
- Functional Safety Assessment and audit practice
- Cybersecurity for safety instrumented systems (IEC 62443)
- Competence management and training programs