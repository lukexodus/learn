## Verification and Validation Documentation


### Overview

**Verification and Validation (V&V) documentation** is the controlled set of plans, specifications, protocols, records, and reports that proves a PLC-based control system was built correctly and that it does what the user needs. It is the objective evidence that supports commissioning sign-off, regulatory acceptance, and long-term maintenance.

- **Verification** asks: "Did we build the system right?" It checks the software and hardware against the specifications (design review, code review, static analysis, unit tests, Factory Acceptance Test).
- **Validation** asks: "Did we build the right system?" It checks the finished system against user needs and intended use in the real or realistically simulated operating environment (Site Acceptance Test, process performance checks, operational qualification).

| Aspect | Verification | Validation |
| --- | --- | --- |
| Reference document | Functional Design Specification, Software Design Specification, coding standard | User Requirements Specification, intended use, process requirements |
| Typical activities | Reviews, inspections, static analysis, simulation, FAT | SAT, process runs, performance qualification, user acceptance |
| Typical environment | Office, simulator, test bench, factory | Installed plant with real or representative process |
| Question | Does it conform to the specification? | Does it satisfy the need? |
| Main evidence | Review records, test results against design | Test results against requirements, acceptance certificate |

**Key Points**

- Documentation is the deliverable. A test that was performed but not recorded generally cannot be used as evidence.
- Every requirement should be traceable to at least one design element and at least one test.
- Simulation and virtual commissioning results can serve as verification evidence when the simulation scope, model fidelity, and limitations are documented.
- Applicable standards and regulations determine required rigor. Examples include IEC 61131-3 (programming languages), IEC 61511 / IEC 61508 (functional safety), ISA-88 / ISA-95 (batch and enterprise integration), GAMP 5 and 21 CFR Part 11 (regulated life-sciences), and ISO 13849 / IEC 62061 (machinery safety). Always confirm the current edition and the requirements that apply to the specific project and jurisdiction.

### The V-Model and Documentation Deliverables

The V-model pairs each specification stage on the left side with a test stage on the right. Each pair produces documents.

```mermaid
flowchart TD
    A[User Requirements Specification] --> B[Functional Specification]
    B --> C[Software and Hardware Design Specification]
    C --> D[Code and Configuration Build]
    D --> E[Unit and Module Tests]
    E --> F[Integration Tests - Simulation / FAT]
    F --> G[System Acceptance Tests - SAT]
    G --> H[Performance and Process Validation]
    A -.validated by.-> H
    B -.verified by.-> G
    C -.verified by.-> F
    D -.verified by.-> E
    H --> I[Validation Summary Report]
    I --> J[Release and Handover]
```

| V-model level | Specification document | Corresponding test document |
| --- | --- | --- |
| User needs | User Requirements Specification (URS) | Performance / Process Validation Protocol and Report |
| System behavior | Functional Specification (FS) | SAT Protocol and Report |
| Design | Software Design Specification (SDS), Hardware Design Specification (HDS) | FAT / Integration Test Protocol and Report |
| Implementation | Source code, configuration, I/O list | Unit / Module Test Records, Code Review Records |

### Document Hierarchy

```mermaid
flowchart TD
    VMP[Validation Master Plan / V&V Plan] --> URS
    VMP --> RA[Risk Assessment]
    URS --> FS
    FS --> SDS
    FS --> HDS
    SDS --> CODE[Source Code and Configuration]
    RA --> TP[Test Strategy]
    TP --> FATP[FAT Protocol]
    TP --> SATP[SAT Protocol]
    TP --> UTP[Unit Test Specification]
    FATP --> FATR[FAT Report]
    SATP --> SATR[SAT Report]
    UTP --> UTR[Unit Test Report]
    FATR --> RTM[Requirements Traceability Matrix]
    SATR --> RTM
    UTR --> RTM
    RTM --> VSR[Validation Summary Report]
    VSR --> HAND[Handover Package]
```

### Core Document Set

#### 1. Verification and Validation Plan (or Validation Master Plan)

The plan defines the approach before any testing begins.

| Section | Content |
| --- | --- |
| Purpose and scope | System boundaries, included and excluded functions |
| References | URS, FS, SDS, standards, procedures |
| Roles and responsibilities | Author, reviewer, approver, tester, witness, quality assurance |
| Risk-based approach | How risk ranking influences test depth |
| Test strategy | Levels (unit, integration, FAT, SAT), methods (simulation, bench, live), tools |
| Environment | Hardware, firmware versions, software versions, simulators, plant models |
| Entry and exit criteria | Conditions to start and finish each test phase |
| Deviation handling | How failures and changes are recorded and resolved |
| Deliverables | List of documents and acceptance conditions |

#### 2. Requirements Specifications

- **URS:** written from the user's perspective. Each requirement should have a unique identifier, be unambiguous, and be testable.
- **FS:** describes how the system will meet each URS item (modes, sequences, interlocks, alarms, HMI behavior).
- **SDS:** describes software architecture, function blocks, data structures, communications, and I/O assignments.

Good requirement characteristics: unique ID, singular, unambiguous, measurable, feasible, traceable, and verifiable.

**Example**

| ID | Requirement text | Verification method |
| --- | --- | --- |
| URS-012 | The conveyor shall stop when the emergency stop circuit is opened. | Test (SAT-008) |
| FS-034 | On loss of `EStopOK`, `MotorRun` shall be de-energized within 100 ms. | Test (FAT-021, SAT-008) |
| SDS-077 | `FB_Conveyor` shall evaluate `EStopOK` ahead of all start conditions. | Code review (CR-004), unit test (UT-017) |

#### 3. Risk Assessment

A risk assessment determines how thoroughly each function must be tested. A simple scoring approach:

$$R = S \times P \times D$$

where $S$ is severity, $P$ is probability of occurrence, and $D$ is detectability (higher value means harder to detect). Each factor is typically rated on a small ordinal scale such as 1 to 5, so $R$ ranges from 1 to 125 in this example. Functions above a threshold defined in the plan receive more rigorous testing, independent review, or additional evidence.

[Inference] This is a simplified FMEA-style scoring scheme. Many organizations use different scales, matrices, or methods (for example HAZOP, LOPA, or SIL determination for safety functions). Use the method mandated by your quality system or applicable standard.

#### 4. Traceability Matrix (RTM)

The **Requirements Traceability Matrix** links each requirement to its design element, implementation, test case, and result. It reveals untested requirements and orphaned tests.

| URS ID | FS ID | SDS / Code Reference | Test Case ID | Result | Status |
| --- | --- | --- | --- | --- | --- |
| URS-012 | FS-034 | `FB_Conveyor` / UT-017 | FAT-021, SAT-008 | Pass / Pass | Closed |
| URS-015 | FS-040 | `FB_Alarm` / UT-022 | FAT-025 | Fail | Open - DEV-006 |
| URS-020 | FS-051 | `FC_Scale` / UT-030 | FAT-030, SAT-012 | Pass / Pending | In progress |

Traceability coverage can be expressed as:

$$C_{trace} = \frac{N_{tested}}{N_{req}} \times 100\%$$

where $N_{tested}$ is the number of requirements with at least one executed and approved test, and $N_{req}$ is the total number of requirements. Most quality systems expect this to reach 100% for in-scope requirements before release, though the criterion should be defined in the plan.

#### 5. Test Protocols and Test Cases

A **test protocol** is a pre-approved document that lists test cases with expected results. It is approved before execution so that the acceptance criteria are not adjusted after the fact.

A well-formed test case contains:

| Field | Description |
| --- | --- |
| Test ID | Unique identifier |
| Requirement link | URS / FS / SDS IDs covered |
| Objective | What is being proven |
| Preconditions | Initial state, software and firmware versions, configuration |
| Test steps | Numbered, unambiguous actions |
| Expected result | Specific and measurable outcome |
| Actual result | Observed value, filled during execution |
| Pass / Fail | Decision |
| Evidence | Screenshot, trace export, log file, photograph |
| Tester, date, witness | Identification and signature |
| Comments / deviation reference | Notes and link to deviations |

**Example**

| Field | Entry |
| --- | --- |
| Test ID | FAT-021 |
| Requirement | URS-012, FS-034 |
| Objective | Verify emergency stop response time of the conveyor |
| Preconditions | Program version 1.3.2 loaded; conveyor running in Auto; trace configured on `EStopOK`, `MotorRun` with cycle time 10 ms |
| Steps | 1. Start conveyor. 2. Open the emergency stop input (or force/simulate `EStopOK` to FALSE as defined in the protocol). 3. Upload trace and measure time between `EStopOK` falling and `MotorRun` falling. |
| Expected result | `MotorRun` FALSE within 100 ms of `EStopOK` FALSE |
| Actual result | 20 ms (two samples) |
| Pass / Fail | Pass |
| Evidence | `FAT-021_trace.csv`, screenshot SS-014 |

Types of test cases to include:

- **Positive (nominal) tests:** normal operation and sequences.
- **Negative tests:** invalid commands, out-of-range values, wrong sequence.
- **Boundary tests:** limits of ranges, timer limits, overflow conditions.
- **Fault injection tests:** sensor failure, communications loss, power loss and recovery.
- **Mode transition tests:** manual to auto, local to remote, start-up, shutdown, e-stop recovery.
- **Alarm and interlock tests:** every alarm, its setpoint, delay, priority, and acknowledgment behavior.
- **Security and access tests:** user levels, password protection, audit trail.
- **Regression tests:** repeated after any change.

#### 6. Test Execution Records

Execution records document what really happened during testing.

- Use the approved protocol without alteration of the acceptance criteria.
- Record actual results at the time of the test using indelible entries (or electronic records with audit trail).
- Corrections are made by single-line strike-through with initials, date, and reason, not by erasing. This is common good documentation practice (often called ALCOA+: attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available). [Inference] The level of formality should match your quality system and regulatory context.
- Attach objective evidence such as exported traces, watch table screenshots, alarm logs, and photographs.

#### 7. Deviation and Defect Management

```mermaid
flowchart TD
    A[Test step fails or unexpected result] --> B[Record deviation with ID]
    B --> C[Assess impact and severity]
    C --> D{Cause?}
    D -- Test error --> E[Correct protocol via change control]
    D -- Software defect --> F[Fix code under change control]
    D -- Hardware / setup --> G[Correct configuration or hardware]
    D -- Requirement error --> H[Update specification via change control]
    E --> I[Impact analysis and regression scope]
    F --> I
    G --> I
    H --> I
    I --> J[Re-test affected cases]
    J --> K{Pass?}
    K -- No --> B
    K -- Yes --> L[Close deviation with approval]
```

**Deviation log example**

| Dev ID | Test ID | Description | Severity | Root cause | Resolution | Retest | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| DEV-006 | FAT-025 | High-level alarm activates at 85% instead of 90% | Major | Wrong constant in `FB_Alarm` | Constant corrected, version 1.3.3 | FAT-025, FAT-026 | Closed |
| DEV-007 | FAT-031 | HMI text truncated on alarm banner | Minor | Field length too short | Layout adjusted | FAT-031 | Open |

Severity classes commonly used: **Critical** (safety or product quality impact), **Major** (function not met, no workaround), **Minor** (cosmetic or workaround exists). Definitions should come from the project plan.

#### 8. Change Control

After baseline approval, all changes should pass through change control.

| Change record element | Purpose |
| --- | --- |
| Change ID and description | Identify what is changing |
| Reason | Defect, enhancement, requirement change |
| Impact assessment | Affected code, documents, tests, safety functions |
| Regression test scope | Tests that must be repeated |
| Approvals | Engineering, quality, operations as required |
| Implementation and verification evidence | Proof the change was made and tested |
| New baseline | Version identifiers after change |

#### 9. Configuration and Version Management

Evidence is only meaningful if it is linked to a precisely identified system state.

| Item | Information to record |
| --- | --- |
| PLC program | Project name, version, checksum or hash, build date |
| Controller | Model, order number, firmware version |
| I/O modules and drives | Model, firmware version, parameter set identifier |
| HMI / SCADA | Project version, runtime version |
| Engineering software | Name and version used |
| Simulator / plant model | Tool name, model version, configuration |
| Network configuration | Addresses, topology reference |

A version-controlled repository with tags for each test baseline is a common practice. Many PLC engineering tools support project comparison to demonstrate the tested program equals the released program.

### Documenting Simulation and Virtual Commissioning Evidence

Simulation can reduce on-site risk and time, but its results are only credible when the simulation is documented.

| Document element | What to record |
| --- | --- |
| Purpose and scope | Which requirements the simulation addresses |
| Model description | Plant components modeled, behaviors, simplifications, parameters |
| Model validation | How the model was checked against real data, drawings, or vendor data |
| Interface mapping | Signal list linking PLC tags to model variables |
| Timing basis | Simulated vs real-time, PLC cycle time, model step size |
| Test cases and results | Same format as FAT / SAT cases |
| Limitations | What simulation cannot prove (for example real sensor noise, electrical wiring, network load) |
| Residual items | Tests that must be repeated on physical equipment |

**Key Points**

- State explicitly which verification credit is claimed from simulation and which tests remain mandatory on real hardware, such as I/O loop checks, safety circuit tests, and real-time performance measurements.
- Timing observed in a simulator generally does not equal real-controller timing. [Inference: the discrepancy depends on the simulator and host system load.]
- Record the simulation software version and model version in the test record, as with any other tool.

### Tool Qualification and Evidence Quality

Tools used to generate evidence (watch tables, trace tools, simulators, static analyzers, test automation frameworks) may themselves need to be demonstrated as fit for purpose, especially in regulated environments.

| Tool type | Typical evidence of suitability |
| --- | --- |
| Engineering software | Vendor release notes, installation record, version log |
| Simulator | Verification against known test cases or comparison with hardware behavior |
| Test automation scripts | Script review, version control, validated against manual execution |
| Measuring instruments | Calibration certificates with traceability |
| Static analysis tools | Configuration record and rule set version |

Instruments used for acceptance measurements (for example a multimeter or loop calibrator for analog I/O checks) should have valid calibration records. [Unverified] Requirements for tool qualification vary by industry and standard; consult the applicable standard (for example IEC 61508 Part 3 for software tools in safety-related systems, or GAMP 5 for regulated computerized systems).

### Test Levels and Their Documentation

| Level | Typical scope | Primary documents | Typical environment |
| --- | --- | --- | --- |
| Code review | Source code against coding standard and SDS | Review checklist, review log | Engineering workstation |
| Static analysis | Syntax, unused variables, standard compliance | Analysis report, waiver list | Engineering workstation or CI server |
| Unit / module test | Function blocks, functions, data blocks | Unit test specification and report | Simulator or test CPU |
| Integration test | Combined modules, communications, interfaces | Integration test protocol and report | Simulator, test bench |
| Factory Acceptance Test (FAT) | Complete system at supplier site | FAT protocol, FAT report, punch list | Factory with real or simulated I/O |
| Site Acceptance Test (SAT) | Installed system on site | SAT protocol, SAT report | Plant |
| Installation / Operational / Performance qualification (IQ / OQ / PQ) | Regulated life-sciences and similar contexts | IQ, OQ, PQ protocols and reports | Plant |
| Regression test | After any change | Regression test report | As applicable |

### I/O Loop Check Documentation

I/O verification is a physical-world verification activity that is documented per channel.

| Tag | Description | Type | Address | Range | Test points | Expected | Measured | Pass / Fail | Initials |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| PT-101 | Header pressure | AI 4-20 mA | `%IW64` | 0-10 bar | 0%, 50%, 100% | 0 / 5 / 10 bar | 0.0 / 5.0 / 10.0 bar | Pass | JD |
| ZS-205 | Valve open limit | DI | `%I0.4` | Open / Closed | Actuate | TRUE when open | TRUE | Pass | JD |
| XV-301 | Isolation valve | DO | `%Q0.2` | On / Off | Command | Energized | Energized | Pass | JD |

For analog channels, the scaling relationship between engineering value and current is commonly:

$$EU = EU_{min} + \frac{I - 4\ \text{mA}}{16\ \text{mA}} \times (EU_{max} - EU_{min})$$

where $EU$ is the engineering-unit value, $I$ is the loop current in mA, and $EU_{min}$ and $EU_{max}$ are the range limits. For a 0 to 10 bar transmitter at 12 mA:

$$EU = 0 + \frac{12 - 4}{16} \times 10 = 5\ \text{bar}$$

Acceptance tolerance (for example $\pm 0.5\%$ of span) should be specified in the plan.

### Acceptance Criteria and Sign-Off

Acceptance criteria should be defined before testing and be measurable.

| Criterion type | Example |
| --- | --- |
| Functional | All critical test cases pass with no open critical or major deviations |
| Coverage | 100% of in-scope requirements traced to executed tests |
| Performance | Cycle time below 50% of the configured watchdog; emergency stop response within the specified time |
| Documentation | All records signed, all deviations closed or formally accepted, as-built documents updated |
| Training | Operators and maintenance staff trained, records filed |

**Punch list (open items):** items remaining at acceptance are classified (for example Category A: must close before release, Category B: must close within an agreed period, Category C: improvement) and tracked to closure.

### Validation Summary Report

The **Validation Summary Report (VSR)** consolidates the evidence and states the conclusion.

| Section | Content |
| --- | --- |
| Executive summary | Scope, outcome, release recommendation |
| System identification | Names, versions, baselines |
| Summary of activities | Which tests were executed, when, by whom |
| Results summary | Pass / fail counts per level |
| Deviations | List of deviations, resolution, and any accepted residual risk |
| Traceability summary | RTM coverage statement |
| Deviations from the plan | Any differences from the approved V&V plan with justification |
| Conclusion | Statement that the system meets (or does not meet) its requirements for intended use |
| Approvals | Signatures from engineering, quality, and the system owner |

### Electronic Records and Data Integrity

Where documentation is created and stored electronically, controls typically include:

- Unique user identification and access control.
- Audit trails that record who changed what, when, and why.
- Secure, time-synchronized timestamps.
- Electronic signatures linked to the signed record where applicable.
- Backup, archival, and retrieval for the required retention period.
- Protection against unauthorized alteration of exported traces and logs, for example storing files in a controlled document system with hash values.

[Unverified] The specific obligations (for example under 21 CFR Part 11 or EU Annex 11) depend on the regulated context and the current regulatory text. Confirm requirements with the quality or compliance function.

### Documentation for Functional Safety Functions

For safety-related PLC functions, V&V documentation is typically more rigorous. Common elements include:

- A **Safety Requirements Specification (SRS)** defining each safety function, its required integrity level, response time, and safe state.
- A **safety validation plan** and **safety validation report**.
- Proof tests and **proof test intervals** documented for the lifecycle.
- Records of **diagnostic coverage**, **safe failure fraction**, and probability of failure calculations where required by the standard in use.
- Independent review (often by a person or body independent of the designers, with independence level depending on the integrity level).
- Evidence that safety-rated I/O and program sections were not forced or bypassed during validation, except where a documented and approved bypass procedure was followed.

[Unverified] The exact documents and independence requirements depend on the applicable standard (for example IEC 61511 for process industry, ISO 13849-1 and IEC 62061 for machinery) and the target SIL or PL. Consult the current edition of the relevant standard.

### Templates

#### Test Case Template

```markdown
| Field | Entry |
|---|---|
| Test ID | |
| Requirement(s) | |
| Objective | |
| Preconditions / Versions | |
| Test steps | 1. <br>2. <br>3. |
| Expected result | |
| Actual result | |
| Pass / Fail | |
| Evidence reference | |
| Tester / Date / Witness | |
| Deviation ID (if any) | |
```

#### Deviation Report Template

```markdown
| Field | Entry |
|---|---|
| Deviation ID | |
| Related Test ID | |
| Date raised / by | |
| Description | |
| Severity | Critical / Major / Minor |
| Root cause | |
| Corrective action | |
| Change control reference | |
| Regression scope | |
| Retest result | |
| Closed by / Date | |
```

#### Suggested Folder Structure for a V&V Package

```text
/VV_Package
  /00_Plan
      VV_Plan_v1.0.pdf
      Risk_Assessment_v1.0.pdf
  /01_Requirements
      URS_v1.2.pdf
      FS_v1.1.pdf
      SDS_v1.0.pdf
  /02_Traceability
      RTM_v1.4.xlsx
  /03_Reviews
      Code_Review_Records/
      Static_Analysis_Reports/
  /04_Unit_and_Integration_Tests
      Protocols/
      Reports/
      Evidence/
  /05_Simulation_and_VC
      Model_Description_v1.0.pdf
      Simulation_Test_Reports/
  /06_FAT
      FAT_Protocol_v1.0.pdf
      FAT_Report_v1.0.pdf
      Evidence/
  /07_SAT
      SAT_Protocol_v1.0.pdf
      SAT_Report_v1.0.pdf
      IO_Loop_Check_Sheets/
      Evidence/
  /08_Deviations_and_Changes
      Deviation_Log.xlsx
      Change_Records/
  /09_Configuration
      Baseline_Manifest_v1.3.2.txt
      Backups/
  /10_Summary_and_Handover
      Validation_Summary_Report_v1.0.pdf
      As_Built_Documentation/
      Training_Records/
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Writing acceptance criteria after testing | Evidence loses credibility | Approve protocols before execution |
| Vague requirements ("fast", "reliable") | Untestable | Use measurable values with tolerances |
| No version identification in test records | Results cannot be tied to the delivered program | Record versions and hashes in every test |
| Leftover forces or test hooks at release | Unexpected behavior in production | Include a "remove forces and test hooks" check in the release checklist |
| Testing only the happy path | Faults found in operation | Include negative, boundary, and fault-injection tests |
| Changes made without regression testing | Previously validated behavior breaks | Impact analysis and defined regression scope |
| Over-reliance on simulation | Hardware and wiring errors found late | Document residual tests required on physical equipment |
| Missing evidence (no screenshots or exports) | Tests cannot be reconstructed | Define evidence requirements in the protocol |
| Documents not updated to as-built state | Maintenance errors | Make as-built update a formal exit criterion |

### Best Practices Checklist

1. Plan V&V before design is complete and base test depth on risk.
2. Give every requirement a unique ID and a verification method.
3. Maintain a living traceability matrix throughout the project.
4. Pre-approve protocols and keep acceptance criteria fixed during execution.
5. Capture objective evidence (traces, logs, photos) and link it to test IDs.
6. Control versions of code, configuration, documents, and tools.
7. Record every deviation, perform root-cause analysis, and re-test after fixes.
8. Clearly separate what was verified in simulation from what was verified on real equipment.
9. Confirm all forces, bypasses, and test hooks are removed before release.
10. Archive the complete V&V package with the released baseline.

### Conclusion

Verification and validation documentation turns testing from an informal activity into auditable evidence. A coherent set of plans, specifications, traceability records, protocols, execution records, deviation logs, and summary reports demonstrates that a PLC system conforms to its design and fulfills its intended use. When simulation and virtual commissioning are part of the strategy, their scope, model fidelity, and limitations must be documented so that credit can be taken confidently and the remaining on-site tests are clearly defined.

### Related Topics

**Related Topics**

- Requirements engineering and traceability tools
- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) planning
- Unit testing and test automation frameworks for IEC 61131-3 code
- Static code analysis and coding standards for PLC programs
- Virtual commissioning model validation and fidelity assessment
- Functional safety lifecycle documentation (IEC 61508 / IEC 61511 / ISO 13849)
- GAMP 5 and computerized system validation in regulated industries
- Change management and version control for PLC projects
- Electronic records, audit trails, and data integrity
- Risk assessment methods (FMEA, HAZOP, LOPA)
- As-built documentation and handover packages
- Regression testing strategies for control software