## Functional Design Specifications

A **Functional Design Specification (FDS)**, also called a Functional Specification (FS) or Functional Requirements Specification (FRS), is the engineering document that defines **how a control system will behave** to satisfy the customer's requirements. It describes operating modes, sequences, interlocks, control strategies, alarms, operator interactions, and interfaces in language precise enough that a programmer can implement it and a tester can verify it. It deliberately avoids prescribing vendor-specific code structure.

### Purpose and Role in the Project Lifecycle

The FDS bridges two worlds:

- **Upstream**, the User Requirements Specification (URS), which states *what the owner needs* in business and operational terms.
- **Downstream**, the Software Design Specification (SDS) or detailed design, which states *how the logic is built* on a specific PLC platform, along with the programming, testing, and commissioning that follow.

```mermaid
flowchart LR
    URS["URS: what the owner needs"] --> FDS["FDS: how the system behaves"]
    FDS --> SDS["SDS / Detailed Design: how it is built"]
    SDS --> PRG["PLC and HMI Programming"]
    PRG --> FAT["Factory Acceptance Test"]
    FAT --> SAT["Site Acceptance Test"]
    SAT --> HO["Handover and Maintenance"]
    FDS -. "derives test cases" .-> FAT
    URS -. "traceability" .-> FDS
    FDS -. "traceability" .-> SAT
```

**Key Points**

- The FDS is the **contract of behavior** between the customer, the control engineer, the process or mechanical engineer, and the commissioning team.
- It is the primary source from which FAT and SAT test procedures are derived.
- Ambiguity in the FDS becomes rework, disputes, or change orders later in the project, so it is cheapest to resolve there.
- It describes behavior, not code. "The pump shall stop when the wet well level falls below the low-level setpoint" is functional. "Use a TON timer in rung 14" belongs in the SDS or the code.

### FDS Compared with Related Documents

| Document | Question answered | Typical author | Level of detail |
| --- | --- | --- | --- |
| URS (User Requirements Specification) | What does the owner need? | Owner / process engineer | Business and operational needs |
| FDS (Functional Design Specification) | How shall the system behave? | Control systems engineer | Sequences, interlocks, modes, alarms, HMI behavior |
| SDS (Software Design Specification) | How is the logic structured and implemented? | PLC programmer | Program organization, data types, function blocks, memory map |
| HDS (Hardware Design Specification) | What hardware, panels, and wiring are used? | Electrical designer | Panel layouts, I/O modules, network topology, BOM |
| P&ID / Control Philosophy | What are the process equipment and instruments? | Process engineer | Tags, instrument loops, equipment relationships |
| FAT/SAT Protocols | How is compliance proven? | Test engineer / commissioning | Step-by-step test procedures with pass/fail criteria |

On smaller projects, the FDS and SDS may be merged into a single "Software Functional Specification." On regulated projects, they are usually kept separate so that requirements, design, and testing can each be independently reviewed and traced.

### Standards and Reference Frameworks

An FDS commonly references the following. Which ones apply depends on the industry, jurisdiction, and contract.

- **IEC 61131-3**: PLC programming languages (LD, FBD, ST, SFC, IL). The FDS should not mandate a language unless the client requires it, but sequences are often described in a way that maps naturally to SFC.
- **IEC 61131-1 / -2**: General information and equipment requirements for PLCs.
- **IEC 60204-1 / NFPA 79**: Electrical equipment of machines, covering emergency stop categories, stop functions, and control circuit requirements.
- **ISO 13849-1 / IEC 62061**: Safety-related control functions for machinery, including performance level (PL) and SIL requirements.
- **IEC 61511 / IEC 61508**: Functional safety for process industry safety instrumented systems (SIS).
- **ISA-88 (IEC 61512)**: Batch control, including the physical model (unit, equipment module, control module) and procedural model (recipe, phase).
- **ISA-TR88.00.02 (PackML)**: Standard machine states and modes for packaging and discrete machinery.
- **ISA-18.2 / IEC 62682**: Alarm management lifecycle and rationalization.
- **ISA-101**: HMI design for process automation.
- **ISA-5.1**: Instrumentation symbols and identification (tag naming).
- **ISA/IEC 62443**: Industrial cybersecurity.
- **GAMP 5 and 21 CFR Part 11 / EU Annex 11**: Computerized system validation and electronic records in regulated (pharmaceutical, life sciences) environments.

### Characteristics of a Good Functional Requirement

Each requirement in the FDS should be:

1. **Unique ID**: for example `FS-PMP-012`, so it can be traced to tests and code.
2. **Unambiguous**: only one reasonable interpretation.
3. **Testable**: a tester can state objective pass/fail criteria.
4. **Atomic**: one behavior per requirement where practical.
5. **Quantified**: with units, ranges, defaults, and tolerances ("5 s (adjustable 0 to 60 s)", not "a short delay").
6. **Consistent**: no conflict with other requirements or with the URS.
7. **Traceable**: linked to a URS item and later to a test case.
8. **Implementation-neutral**: states the behavior, not the programming technique.

**Normative language** should be used consistently:

| Term | Meaning |
| --- | --- |
| **shall** | Mandatory requirement |
| **should** | Recommended, not mandatory |
| **may** | Optional, permitted |
| **will** | Statement of fact or future intent (not a requirement) |

### Recommended Document Structure

```markdown
1. Document Control (revision history, approvals, distribution)
2. Introduction
   2.1 Purpose
   2.2 Scope (in-scope / out-of-scope)
   2.3 Definitions, Acronyms, Abbreviations
   2.4 Reference Documents (URS, P&IDs, standards, drawings)
   2.5 Assumptions and Constraints
3. System Overview
   3.1 Process / Machine Description
   3.2 Control System Architecture (PLC, HMI, SCADA, network, remote I/O)
   3.3 Equipment and Area Breakdown
4. General Control Philosophy
   4.1 Control Hierarchy (Local / Remote / Auto / Manual)
   4.2 Operating Modes and States
   4.3 Naming Conventions
   4.4 Power-Up, Power-Loss, and Restart Behavior
5. Equipment / Unit Functional Descriptions (repeated per equipment module)
   5.x.1 Description
   5.x.2 I/O Summary
   5.x.3 Control Narrative / Sequence of Operation
   5.x.4 Interlocks and Permissives
   5.x.5 Setpoints and Parameters
   5.x.6 Alarms and Events
   5.x.7 HMI Interaction
6. Control Loops (PID and advanced control)
7. Safety Functions
8. Alarm Management
9. HMI / SCADA Requirements
10. Communications and Interfaces (to MES, historian, other PLCs, drives, third-party packages)
11. Data Management (recipes, reports, trends, audit trail)
12. Security and User Access
13. Performance and Capacity Requirements
14. Diagnostics and Maintenance Features
15. Testing and Acceptance Requirements
16. Traceability Matrix
Appendices (I/O list, interlock matrix, alarm list, state diagrams)
```

### Section-by-Section Content Guidance

#### Document Control

Include the title, project number, revision (e.g., A, B, 0, 1), author, reviewer, approver, date, and a change log describing *what changed and why* in each revision. Revision control matters because the FDS is frequently baselined at approval, and later changes should go through a documented change request.

#### Scope and Assumptions

State explicitly what the FDS covers (e.g., "Lift Station LS-01 PLC logic and local HMI") and what it excludes (e.g., "Upstream SCADA historian configuration"). List assumptions such as "Field instruments are supplied calibrated and scaled 4 to 20 mA to engineering units," because assumptions that turn out wrong are a primary source of late changes.

#### System Overview and Architecture

Describe the PLC platform class, remote I/O, field networks (e.g., EtherNet/IP, PROFINET, Modbus TCP), HMI/SCADA relationship, and any redundancy. Even when the FDS is vendor-neutral, a simplified architecture block diagram is valuable.

#### Operating Modes and States

Define every mode and state, who may change it, and what each means for each piece of equipment.

Typical modes:

| Mode | Meaning |
| --- | --- |
| **Local / Hand** | Control from a field station or the motor starter. The PLC may not control the device, though interlocks may remain active depending on design. |
| **Remote–Manual** | The operator commands the equipment from the HMI. Safety interlocks remain active. |
| **Remote–Auto** | The PLC sequences or controls the equipment automatically. |
| **Maintenance / Bypass** | Selected interlocks may be bypassed under controlled, logged conditions. |

State definitions should be complete and non-overlapping. The following state diagram shows how an equipment state model can be documented.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: Start command AND permissives OK
    Starting --> Running: Run feedback confirmed within start timeout
    Starting --> Faulted: Run feedback not received in time
    Running --> Stopping: Stop command OR stop condition
    Running --> Faulted: Trip condition (overload, interlock, loss of feedback)
    Stopping --> Stopped: Run feedback lost
    Faulted --> Stopped: Fault cleared AND reset command
```

For machinery, PackML states (Idle, Starting, Execute, Held, Aborted, etc.) are often adopted directly.

#### I/O Summary

The FDS typically includes or references an I/O list containing the tag, description, signal type (DI, DO, AI, AO), range and engineering units, normal state, fail-safe state, and alarm limits.

| Tag | Description | Type | Range / State | Fail-safe | Notes |
| --- | --- | --- | --- | --- | --- |
| LIT-101 | Wet well level | AI 4–20 mA | 0–5.0 m | Last good value + alarm | Loop-powered |
| LSHH-101 | Wet well high-high float | DI | NC, opens on high | Treated as tripped | Hardwired to pump trip circuit |
| P-101-RUN | Pump 1 run feedback | DI | 1 = running | Not running | From motor starter aux contact |
| P-101-CMD | Pump 1 start command | DO | 1 = run | Off | Via interposing relay |

Defining the **fail-safe state** and **signal quality handling** (open-wire, out-of-range, bad quality) is an essential part of a functional specification, since this is where many field failures expose underspecified behavior.

#### Control Narrative (Sequence of Operation)

The control narrative describes in plain, structured language what the equipment does, in what order, and under which conditions. Effective narratives:

- Use numbered steps with a defined **transition condition** for each.
- Distinguish **permissives** (conditions required to start) from **interlocks or trips** (conditions that force a stop).
- State what happens on **timeout** and **failure** at each step.
- Specify **what the operator sees and can do** at each stage.

#### Interlocks and Permissives

Present these in a matrix, which is far easier to review and test than prose.

| ID | Equipment | Condition | Action | Type | Reset |
| --- | --- | --- | --- | --- | --- |
| IL-101-01 | P-101 | LSHH-101 not tripped is required... | Inverse: stop on low-low level LSLL-101 | Trip | Auto when level recovers above low-level restart setpoint |
| IL-101-02 | P-101 | Motor overload relay tripped | Stop and lock out | Trip | Manual reset at HMI after relay reset |
| IL-101-03 | P-101 | Discharge valve XV-101 not open | Block start | Permissive | Auto |
| IL-101-04 | P-101 | Run feedback not received within 5 s of start | Stop, raise alarm | Trip | Manual reset |

Document whether each interlock is **latching** (requires a manual reset) or **non-latching**, and whether it is implemented in the PLC, hardwired, or both. Interlocks protecting people or the environment typically warrant a separate safety classification (see the safety section below).

#### Control Loops

For each regulatory loop, specify: controlled variable (PV), manipulated variable (output), setpoint source, engineering-unit ranges, control action (direct or reverse), initial tuning values or tuning method, output limits, anti-windup behavior, bumpless transfer between Manual and Auto, and failure handling for a bad PV.

| Attribute | Example Value |
| --- | --- |
| Loop ID | FIC-201 |
| PV | FIT-201, 0–100 m³/h |
| Output | FCV-201 position, 0–100 % |
| Control action | Reverse acting |
| Algorithm | PI (derivative disabled) |
| Initial tuning | Kp = 1.0, Ti = 30 s (to be refined at commissioning) |
| Output clamp | 5 % to 95 % |
| Bad-PV behavior | Switch to Manual, hold last output, raise alarm |
| Setpoint limits | 10 to 90 m³/h |

Final tuning values are normally established during commissioning, so the FDS should state *initial* values and the tuning method, not claim final values. [Inference] Tuning values written only from design data may need adjustment on the real process.

#### Safety Functions

Where the project includes safety-related control, the FDS should identify each **safety function** (e.g., "Emergency stop shall remove power to all hazardous motion within Stop Category 0 or 1 as specified"), its required integrity level (SIL or PL), response time, safe state, and whether it is performed by a safety PLC, safety relay, or hardwired circuit. Safety requirements should be sourced from the risk assessment or the Safety Requirements Specification (SRS), not invented in the FDS. Where a separate SRS exists, reference it rather than duplicating it.

#### Alarm Management

For each alarm, define the tag, description, trigger condition, setpoint, deadband or on-delay, priority, operator action, and classification. Following ISA-18.2 principles, every alarm should require an operator response and have a documented consequence.

| Alarm ID | Description | Trigger | Delay | Priority | Operator Action |
| --- | --- | --- | --- | --- | --- |
| ALM-101-H | Wet well level high | LIT-101 ≥ 3.8 m | 5 s | Medium | Verify pumps are running, check inflow |
| ALM-101-HH | Wet well level high-high | LSHH-101 tripped | 0 s | High | Dispatch crew, check for overflow |
| ALM-P101-FAIL | Pump 1 failed to start | No run feedback in 5 s | 0 s | Medium | Check starter and overload, reset |

#### HMI and SCADA Requirements

Specify screen list and navigation, faceplate content for each equipment type, operator commands and confirmation requirements, setpoint access levels, color and symbol conventions (e.g., per ISA-101 or the client standard), trend requirements, and event/alarm summary behavior. Include who can change what via user roles.

#### Communications and Interfaces

For each interface, document the counterpart system, protocol, direction, data items, update rate, and **behavior on communication loss** (such as hold last value, revert to local setpoint, or alarm). Handshake protocols and watchdog (heartbeat) mechanisms should be defined explicitly.

#### Power-Up, Power-Loss, and Restart Behavior

State what each piece of equipment does after a controller restart or power restoration: stay stopped, resume the previous state, or return to a defined safe default. State whether retentive setpoints and recipe data survive power loss. Unspecified restart behavior is a common commissioning surprise.

#### Data, Recipes, and Reporting

If applicable, define recipe parameters and limits, batch or production reports, data logging rates, retention periods, and, for regulated environments, audit trail and electronic signature requirements.

#### Cybersecurity and Access

Define user roles and permissions, password and account policy expectations (typically aligned to the owner's IT/OT policy), remote access constraints, and network segmentation assumptions. Reference the owner's security standards or ISA/IEC 62443 requirements where applicable.

#### Performance Requirements

Capture measurable needs such as maximum PLC scan time, response time from a field input to an output action, HMI screen call-up time, alarm display latency, and communication update rates. [Inference] Achievable figures depend on the selected controller, network loading, and program size and should be validated during design and FAT.

### Worked Example: Duplex Lift Station

The following excerpt shows how requirements, narrative, and traceability fit together. It is illustrative and not a complete specification.

**Example**

```markdown
#### 5.2 Pump P-101 / P-102 Duty-Standby Control

5.2.1 Description
Two identical submersible pumps (P-101, P-102) discharge from a common wet well.
One pump is designated "Lead" and the other "Lag" at any time. The lead role
alternates after each completed pump cycle.

5.2.2 Functional Requirements

FS-PMP-001  The system shall support Remote–Auto, Remote–Manual, and Local modes
            for each pump. [URS-014]
FS-PMP-002  In Remote–Auto, the lead pump shall start when wet well level
            (LIT-101) rises to or above the Lead-Start setpoint
            (default 2.5 m, adjustable 0.5 to 4.0 m). [URS-015]
FS-PMP-003  The lag pump shall start when LIT-101 rises to or above the
            Lag-Start setpoint (default 3.2 m) while the lead pump is running.
FS-PMP-004  Running pumps shall stop when LIT-101 falls to or below the
            Stop setpoint (default 1.0 m).
FS-PMP-005  The Lead role shall alternate at each pump stop so that run hours
            equalize over time.
FS-PMP-006  A pump start shall be blocked while the pump's Minimum Off Time
            (default 120 s) has not elapsed. [URS-018]
FS-PMP-007  If a pump does not provide run feedback within 5 s (adjustable)
            of a start command, the system shall remove the command, latch a
            "Failed to Start" alarm, and start the other pump if it is
            available.
FS-PMP-008  If LIT-101 has bad quality, the system shall start the lead pump
            on float LSH-101 and stop it on float LSL-101, and shall raise a
            "Level Transmitter Fault" alarm. [URS-021]
FS-PMP-009  Two pumps shall not start simultaneously; starts shall be
            staggered by at least 10 s (adjustable) to limit inrush current.
```

**Mapping to Code (Illustrative)**

Requirement IDs placed in program comments preserve traceability from FDS to implementation. The following Structured Text excerpt is vendor-neutral and illustrative:

```iecst
(* FS-PMP-007: Failed-to-start detection *)
StartTimer(IN := P101_StartCmd AND NOT P101_RunFb,
           PT := T#5s);

IF StartTimer.Q THEN
    P101_StartCmd := FALSE;
    P101_FailToStartAlm := TRUE;   (* latched until operator reset *)
END_IF;

(* FS-PMP-006: Minimum off time permissive *)
OffTimer(IN := NOT P101_RunFb,
         PT := T#120s);
P101_MinOffOK := OffTimer.Q;
```

Behavior of timer function blocks, retentive memory, and scan order can vary by platform and configuration, so verify against the target controller's documentation.

### Traceability Matrix

A Requirements Traceability Matrix (RTM) links each URS item to the FDS requirement(s) that satisfy it, the corresponding design or code element, and the FAT/SAT test that verifies it.

| URS ID | FDS ID | Design / Code Element | FAT Test | SAT Test |
| --- | --- | --- | --- | --- |
| URS-015 | FS-PMP-002 | FB_PumpControl.LeadStart | FAT-PMP-03 | SAT-PMP-03 |
| URS-018 | FS-PMP-006 | FB_PumpControl.MinOff | FAT-PMP-07 | SAT-PMP-07 |
| URS-021 | FS-PMP-008 | FB_LevelSelect | FAT-PMP-11 | SAT-PMP-09 |

The RTM enables completeness checks in both directions: no requirement without a test, and no test or code without a requirement.

### Development and Review Process

1. **Gather inputs**: URS, P&IDs, process descriptions, equipment datasheets, existing standards, risk assessments, and interviews with operators and process engineers.
2. **Define structure and templates**: reuse a company or project template; decide on ID conventions.
3. **Draft by equipment type**: write reusable functional descriptions for standard equipment (motors, valves, PID loops) once, then reference them for each instance. This is the "equipment module" or "typical" approach.
4. **Internal technical review**: control engineers, programmers, and the FAT/SAT test authors review for clarity and testability.
5. **Customer / stakeholder review**: operations, maintenance, process, electrical, and safety representatives review and comment.
6. **Resolve comments and issue for approval**: track comment dispositions.
7. **Baseline and control changes**: after approval, changes follow a formal change request with impact assessment on cost, schedule, code, and tests.
8. **Maintain as-built**: update the FDS or issue an addendum to reflect approved changes made during commissioning so that it matches the delivered system.

```mermaid
flowchart TD
    A["Collect inputs: URS, P&IDs, datasheets, risk assessment"] --> B["Draft FDS from template"]
    B --> C["Internal technical review"]
    C --> D{"Comments resolved?"}
    D -- "No" --> B
    D -- "Yes" --> E["Customer and stakeholder review"]
    E --> F{"Approved?"}
    F -- "No" --> B
    F -- "Yes" --> G["Baseline and issue for design"]
    G --> H["Change request process"]
    H --> I["Update FDS revision"]
    I --> G
```

### Typical Industry Variations

| Context | Emphasis in the FDS |
| --- | --- |
| **Discrete / machine control** | Machine states (PackML), cycle sequences, cam and motion profiles, safety zones, fault recovery and manual jog modes |
| **Process control** | Control loops, interlocks, startup/shutdown sequences, alarm rationalization, instrument fail-safe behavior |
| **Batch** | ISA-88 equipment hierarchy, phases, recipe parameters, batch reports, exception handling |
| **Water / wastewater** | Duty-standby alternation, remote telemetry, communication loss behavior, power failure restart, regulatory reporting |
| **Regulated (GAMP 5)** | Formal requirements IDs, risk-based testing, audit trails, electronic records and signatures, strict change control and approval signatures |
| **Brownfield retrofit** | Documenting existing behavior to be preserved, transition and cutover procedures, legacy interface constraints |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vague wording ("quickly", "as needed", "normal conditions") | Disputes during testing | Use numbers, units, and defined terms |
| Describing code instead of behavior | Over-constrains design, hard for non-programmers to review | Write from the operator/process viewpoint |
| Missing failure modes | Unexpected behavior on instrument or comms faults | Include a "bad quality / loss of signal" case for every input and interface |
| No restart behavior defined | Surprise after power outages | Dedicated power-up/restart section |
| Conflicting copies of setpoints across documents | Inconsistent configuration | Single source of truth (parameter table); reference it elsewhere |
| No traceability | Untested requirements and orphan code | RTM maintained from the start |
| Specification written after programming | Document does not match system | Approve the FDS before programming begins (or manage changes formally) |
| Overly long monolithic narratives | Hard to review and test | Use tables, per-equipment typicals, and diagrams |
| Ignoring operators and maintenance staff | Poor usability, missed operational scenarios | Include operations and maintenance in reviews |

### FDS Quality Checklist

- [ ] Every requirement has a unique ID and uses "shall" consistently.
- [ ] Every requirement is testable with objective pass/fail criteria.
- [ ] All setpoints have default values, units, ranges, and access levels.
- [ ] All inputs define fail-safe state and bad-quality behavior.
- [ ] All interlocks are classified (permissive/trip, latching/non-latching) and linked to I/O tags.
- [ ] Operating modes and state transitions are fully defined.
- [ ] Alarms have priority, delay, and operator action.
- [ ] Power-loss, restart, and communication-loss behavior are specified.
- [ ] Safety functions reference the risk assessment or SRS and state required integrity.
- [ ] Interfaces to other systems define data, direction, rate, and handshake.
- [ ] Traceability from URS to FDS to test is complete.
- [ ] The document has been reviewed by control, process, operations, maintenance, and safety stakeholders.
- [ ] Revision history and approvals are recorded.

### Tools and Practices

- **Word processors and templates** remain the most common authoring medium, with controlled templates and styles for requirement IDs.
- **Requirements management tools** (e.g., IBM DOORS, Jama, Polarion, or similar) support IDs, linking, and impact analysis, particularly in regulated or large projects.
- **Diagram tools** (Visio, draw.io, Mermaid, PlantUML) support state diagrams, flowcharts, and architecture diagrams.
- **Spreadsheets or databases** are commonly used for I/O lists, alarm lists, and interlock matrices, which can then be imported into PLC and HMI tools to reduce transcription errors. [Inference] Automated generation from these structured sources can reduce inconsistencies, but the benefit depends on the tooling and workflow adopted.
- **Version control** (document management systems, or Git for text-based specifications) provides controlled revisions and audit history.

**Conclusion**

A Functional Design Specification translates owner requirements into a precise, testable, and traceable description of control system behavior. A strong FDS defines modes, sequences, interlocks, control loops, alarms, HMI interaction, interfaces, and failure responses using unambiguous, quantified language, and it links every requirement to tests and implementation. Investing in a clear, reviewed, and change-controlled FDS before programming begins reduces rework, accelerates FAT and SAT, and gives all stakeholders a shared definition of what "done" means.

**Related Topics**

- User Requirements Specification (URS) development and requirement elicitation
- Software Design Specification and PLC program architecture
- I/O list development and tag naming standards (ISA-5.1)
- Control narratives and cause-and-effect matrices
- Interlock and permissive matrix design
- ISA-88 batch modeling and PackML state models
- Alarm philosophy and rationalization (ISA-18.2)
- HMI design standards (ISA-101) and screen specifications
- Functional safety specification (Safety Requirements Specification, SIL/PL verification)
- Requirements traceability matrices and requirements management tools
- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) procedure development
- Change management and as-built documentation
- Validation documentation for regulated environments (GAMP 5, 21 CFR Part 11)