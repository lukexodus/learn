## Control Strategy Documentation


### Overview

**Control strategy documentation** is the structured set of written, graphical, and tabular records that describes how a process is controlled: what each loop and sequence is intended to do, how it is configured, what its limits and failure behaviors are, and how it was verified. It is the bridge between process design intent and the PLC code that implements it.

A refresher on the baseline: a **control strategy** is the complete set of control functions applied to a process. It includes regulatory control (PID loops, cascade, ratio, feedforward), discrete and sequential control (interlocks, sequences, phases), advanced control (model predictive, adaptive, gain-scheduled), and the operating modes and fallback behaviors that tie them together. A **PLC program** is only the executable form of that strategy. Without documentation, the intent behind the code cannot be verified, maintained, or safely modified.

Documentation serves several purposes:

- **Design communication**: process, instrumentation, electrical, and software engineers share one understanding of the intended behavior.
- **Verification and validation**: testers have a reference against which to prove that the system does what was specified.
- **Operations**: operators know what each mode does and how the system reacts to abnormal conditions.
- **Maintenance and troubleshooting**: technicians can trace a symptom to a cause quickly.
- **Change management**: engineers can assess the effect of modifications before implementing them.
- **Compliance and audit**: regulated industries must show traceable, controlled records.
- **Knowledge retention**: intent survives staff turnover.

**Key Points**

- Documentation should describe **intent, configuration, and verification**, not only the code listing.
- A well-structured set contains a **Control Philosophy**, a **Functional Design Specification (FDS)**, **P&IDs and Cause and Effect matrices**, **I/O and tag lists**, **loop and sequence descriptions**, **test protocols**, and **operating and maintenance records**.
- Each requirement should be **uniquely identified and traceable** from specification to code to test.
- Documentation is a **controlled, versioned artifact**. It must be updated whenever the strategy changes.
- Relevant standards include **ISA-5.1** (instrumentation symbols and identification), **ISA-88** (batch control models), **ISA-18.2** (alarm management), **IEC 61131-3** (PLC languages), **IEC 61512** (batch), **IEC 61511 / IEC 61508** (functional safety), **IEC 62424** (P&ID and CAEX data exchange), and **ISA-101** (HMI). [Inference] Which of these apply depends on the industry, region, and project contract.
- Document names, section numbering, and templates vary by company and project. The structures shown here are common practice, not a mandated format.

---

### Documentation Hierarchy

Control documentation is organized in layers, from high-level intent down to implementation detail.

| Layer | Document | Primary Audience | Content |
| --- | --- | --- | --- |
| 1 | Process description and control philosophy | Process, operations, management | Overall objectives, operating modes, automation level |
| 2 | Functional Design Specification (FDS) | Controls engineers, process engineers | Detailed functional behavior of each unit, loop, sequence |
| 3 | Design drawings and lists | Engineers, technicians | P&IDs, loop diagrams, I/O lists, instrument index, cause and effect |
| 4 | Software design documentation | PLC programmers | Program structure, data types, function block interfaces, memory map |
| 5 | Configuration records | Programmers, maintenance | Tuning parameters, scaling, alarm limits, setpoints |
| 6 | Test documentation | Testers, quality | Test plans, protocols, results |
| 7 | Operating and maintenance documentation | Operators, maintenance | Operating procedures, alarm responses, troubleshooting guides |
| 8 | Change and revision records | Everyone | Change requests, approvals, revision history |

```mermaid
flowchart TB
    A["Process Description and Control Philosophy"] --> B["Functional Design Specification"]
    B --> C["P&IDs, I/O List, Cause and Effect, Loop Sheets"]
    B --> D["Software Design Documentation"]
    C --> E["PLC Program and HMI Implementation"]
    D --> E
    E --> F["Configuration Records: tuning, scaling, alarms"]
    B --> G["Test Plans and Protocols"]
    E --> G
    G --> H["Test Results and Acceptance"]
    H --> I["Operating and Maintenance Documentation"]
    I --> J["Change and Revision Control"]
    J -.->|updates| B
    J -.->|updates| E
```

---

### Control Philosophy Document

The **control philosophy** is a concise narrative that states how the plant is meant to be controlled at the highest level. It sets the rules that detailed specifications follow.

#### Typical Contents

| Section | Description |
| --- | --- |
| Purpose and scope | Which plant, units, and systems are covered |
| Automation levels | What is manual, semi-automatic, fully automatic |
| Operating modes | Startup, normal, shutdown, hold, emergency, maintenance, cleaning |
| Control hierarchy | Field, PLC, supervisory, MES or enterprise layers |
| Control and safety separation | Which functions are basic process control and which are safety functions |
| Alarm philosophy | Priority definitions, rationalization approach, response expectations |
| Interlock philosophy | Permissive versus protective interlocks, bypass rules |
| Manual and auto handling | Mode transfer rules, bumpless transfer requirements |
| Failure philosophy | Fail-safe positions, loss of signal, loss of communication, power loss behavior |
| Naming and numbering standards | Tag naming, program organization, data type conventions |
| Software standards | Languages used, library usage, coding rules, comment standards |
| Redundancy and availability | CPU, network, and I/O redundancy approach |
| Cybersecurity and access | User roles, remote access, change permissions |

[Inference] A short, stable philosophy document is typically more useful than a long one, because the detailed behavior is better managed in the FDS where it can be changed under revision control.

---

### Functional Design Specification (FDS)

The **FDS** (also called a Functional Specification, Control Narrative, or Software Functional Specification depending on the organization) defines **what** the control system does for every equipment item, loop, and sequence. It is written so that a programmer can implement it and a tester can verify it without further interpretation.

#### FDS Structure

1. **Introduction**: scope, references, definitions, abbreviations.
2. **System overview**: architecture, equipment list, block diagram.
3. **General requirements**: modes, alarm handling, interlock handling, communication, time synchronization.
4. **Equipment and unit descriptions**: one subsection per unit or control module.
5. **Loop descriptions**: one entry per control loop.
6. **Sequence descriptions**: one entry per sequence, phase, or state machine.
7. **Interlocks and permissives**: matrices and written conditions.
8. **Alarms and messages**: limits, priorities, actions.
9. **HMI requirements**: displays, faceplates, operator actions, security.
10. **Interfaces**: other PLCs, DCS, SCADA, MES, third-party packages, drives.
11. **Appendices**: tag lists, data tables, calculation details.

#### Writing Requirements

Good functional requirements are:

| Quality | Meaning | Poor Example | Better Example |
| --- | --- | --- | --- |
| Unambiguous | Only one interpretation | "The pump should start soon after the level rises." | "Pump P-101 shall start when LT-101 exceeds 60 percent for 5 seconds." |
| Testable | A pass or fail test can be defined | "The valve should close quickly." | "XV-205 shall travel from open to closed in less than 8 seconds." |
| Complete | Includes all conditions, including failures | Only normal start | Start, stop, fault, trip, and restart conditions |
| Consistent | No contradiction with other requirements | Two sections give different setpoints | One source of truth for each value |
| Traceable | Has a unique ID | Free text | "FS-P101-003" |
| Atomic | One requirement per statement | Multiple actions combined | Each action separately identified |

Use consistent verbs. A common convention is **shall** for mandatory, **should** for recommended, and **may** for optional. Units must always be stated.

---

### Loop Documentation

Every regulatory control loop should have a dedicated description (often called a **loop sheet**, **loop description**, or **control loop data sheet**).

#### Loop Description Template

| Field | Example Entry |
| --- | --- |
| Loop tag | TIC-301 |
| Service description | Reactor R-301 jacket outlet temperature |
| Controlled variable (PV) | TT-301, range 0 to 150 degrees C |
| Manipulated variable (OUT) | TV-301, cooling water valve, fail closed (air to open) |
| Controller type | PID, reverse or direct acting |
| Control algorithm | PI with derivative filter, velocity or positional form |
| Execution period | 1.0 s |
| Setpoint source | Operator, recipe, or cascade from supervisory loop |
| Setpoint limits | 20 to 120 degrees C |
| Output limits | 0 to 100 percent, rate limit 5 percent per second |
| Initial tuning | Kp = 2.5, Ti = 120 s, Td = 0 s |
| Anti-windup method | Back-calculation or integrator clamping, as supported by the platform |
| Modes | Manual, Auto, Cascade, Tracking |
| Bumpless transfer | Required on mode and setpoint source changes |
| Feedforward or ratio | Flow ratio from FT-302 |
| Characterization | Equal-percentage valve, linearization table LK-301 |
| Failure handling | On bad PV quality, hold output and annunciate, transfer to Manual |
| Alarms | PV high 110, PV high-high 125, deviation 10 for 60 s |
| Interlocks acting on the loop | Output forced to 0 percent on trip IL-301 |
| Related documents | P&ID 301-PID-02, FDS section 5.3 |

#### Narrative Description Example

> **TIC-301 Reactor Jacket Temperature Control.** TIC-301 shall regulate the jacket outlet temperature (TT-301) by manipulating the cooling water valve TV-301. In Auto mode the controller shall execute every 1.0 s using a PI algorithm with the parameters in the configuration record. The controller output shall be limited to 0 to 100 percent and shall change no faster than 5 percent per second. If TT-301 signal quality is bad, TIC-301 shall freeze its output, raise alarm TAL-301-QF, and switch to Manual after 10 s. When interlock IL-301 is active, the output shall be forced to 0 percent regardless of mode, and on release the controller shall initialize in Manual with the output tracking the actual valve position.

This example shows the expected pattern: **normal behavior, limits, failure behavior, and interlock interaction**.

#### Cascade, Ratio, Feedforward, and Advanced Control Entries

Each additional strategy element needs its own documentation:

| Strategy | Documentation Needs |
| --- | --- |
| Cascade | Master and slave tags, initialization and tracking rules, saturation handling, range matching, mode propagation |
| Ratio | Ratio source, ratio limits, operator adjustment range, behavior on loss of wild flow |
| Feedforward | Disturbance variable, model or gain, lead-lag settings, enable conditions |
| Split range | Valve ranges, overlap or gap, characterization of each valve, behavior at the transition |
| Gain scheduling | Scheduling variable, breakpoint table, interpolation method, transition handling |
| Model predictive control | Variable lists (MV, CV, DV), model identification records, constraints, tuning weights, mode and fallback logic, watchdog behavior |
| Adaptive control | Adaptation method, parameter bounds, rate limits, enable conditions, reset and freeze procedure |
| Override and selector control | Selected signals, selection logic (high or low select), tracking of unselected controllers |
| Valve characterization | Table values, source of data, validation test results |

---

### Sequence and State Documentation

Sequences, phases, and modes are documented with a combination of **text, tables, and diagrams**.

#### Recommended Representations

| Representation | Best Used For |
| --- | --- |
| State diagram | Equipment states and transitions (for example Idle, Starting, Running, Stopping, Faulted) |
| Sequential Function Chart (SFC) | Step-by-step process sequences, as described in IEC 61131-3 |
| Transition table | Compact listing of states, conditions, and actions |
| Flowchart | Decision logic and alarm response |
| Timing diagram | Interactions among signals with time relationships |
| Phase and recipe tables | Batch applications following ISA-88 |

#### Example State Diagram: Pump Control Module

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: Start command and permissives OK
    Starting --> Running: Run feedback within 5 s
    Starting --> Faulted: No run feedback in 5 s
    Running --> Stopping: Stop command or process demand removed
    Running --> Faulted: Overload or run feedback lost
    Stopping --> Stopped: Run feedback off
    Faulted --> Stopped: Fault reset and condition cleared
    Running --> Stopped: Interlock trip
```

#### Example Transition Table

| Current State | Condition | Actions on Transition | Next State |
| --- | --- | --- | --- |
| Stopped | Start command AND permissives OK AND NOT faulted | Energize contactor, start 5 s feedback timer | Starting |
| Starting | Run feedback TRUE | Stop feedback timer | Running |
| Starting | Timer expired | Drop contactor, set alarm FB_FAIL | Faulted |
| Running | Stop command | Drop contactor | Stopping |
| Running | Overload input TRUE | Drop contactor, set alarm OVERLOAD | Faulted |
| Stopping | Run feedback FALSE | Clear outputs | Stopped |
| Faulted | Reset command AND fault cleared | Clear alarms | Stopped |

Each state should list **outputs in that state**, **entry and exit actions**, and **timeouts**. Illegal or unexpected transitions should be listed explicitly, with the defined response.

---

### Interlocks, Permissives, and Cause and Effect

Interlock documentation must make it unambiguous **what triggers an action, what the action is, and how it is reset**.

#### Terminology

| Term | Meaning |
| --- | --- |
| Permissive | Condition that must be true before a device is allowed to start or an action to proceed |
| Interlock (protective) | Condition that forces a device to a safe state when abnormal conditions occur |
| Trip | Automatic shutdown action caused by an interlock |
| Bypass or override | Deliberate disabling of an interlock, requiring authorization and logging |
| Latch and reset | An interlock that remains active until explicitly reset after the condition clears |

#### Cause and Effect Matrix

A **Cause and Effect (C&E) matrix** lists inputs (causes) in rows and outputs (effects) in columns, with marks at intersections.

| Cause \ Effect | P-101 Stop | XV-201 Close | XV-202 Open | Alarm |
| --- | --- | --- | --- | --- |
| LSHH-101 (high-high level) | X | X |  | X |
| PSL-110 (low pressure) | X |  |  | X |
| ESD pushbutton | X | X | X | X |
| Fire detector | X | X |  | X |

Matrix documents should also state the **voting logic** (for example 1oo1, 2oo3), **delay times**, **setpoints**, **reset type**, and **bypass rules**.

[Inference] Safety instrumented functions are usually documented in a separate Safety Requirements Specification, with their own verification and proof-test records, rather than being merged into the basic process control documentation. The exact structure depends on the applicable safety standard and company practice.

---

### I/O, Tag, and Data Documentation

#### I/O List

| Field | Purpose |
| --- | --- |
| Tag name | Unique identifier following the naming standard |
| Description | Service description |
| Signal type | AI, AO, DI, DO, or fieldbus |
| Range and engineering units | For example 0 to 150 degrees C |
| Electrical signal | 4 to 20 mA, 24 V DC, HART, etc. |
| Hardware address | Rack, slot, channel |
| PLC tag or symbolic address | Variable name in the program |
| Scaling | Raw counts to engineering units |
| Fail-safe state | Value or state on signal loss |
| Alarm limits and priorities | Linked to alarm database |
| Related drawing | P&ID and loop diagram reference |

#### Naming Conventions

A naming standard avoids ambiguity and supports automated documentation. A common pattern follows ISA-5.1 identification, for example `TIC_301` (temperature indicating controller, loop 301). Tag naming may include area, unit, and equipment type prefixes. A conventions table should state the allowed characters, maximum length, and suffix meanings (for example `_PV`, `_SP`, `_OUT`, `_MODE`).

#### Data Type and Function Block Documentation

Reusable function blocks and user-defined data types require their own interface documentation:

| Item | Content |
| --- | --- |
| Name and version | For example `FB_PID_Ctrl v2.1` |
| Purpose | One-sentence description |
| Inputs, outputs, in-outs | Name, type, unit, range, default value, description |
| Internal behavior | Algorithm summary, timing requirements, mode handling |
| Initialization | Behavior on first scan and on warm and cold restart |
| Error handling | Diagnostic outputs and error codes |
| Limitations | Execution period requirements, valid input ranges |
| Test status | Reference to test report |

#### Example Interface Table

| Parameter | Direction | Type | Unit | Description |
| --- | --- | --- | --- | --- |
| `rPV` | Input | REAL | EU | Process variable, must be good quality |
| `rSP` | Input | REAL | EU | Setpoint |
| `bAuto` | Input | BOOL |  | TRUE selects automatic mode |
| `rKp` | Input | REAL |  | Proportional gain, must be greater than 0 |
| `rTi` | Input | REAL | s | Integral time, 0 disables integral action |
| `rOut` | Output | REAL | percent | Controller output, 0 to 100 |
| `bSatur` | Output | BOOL |  | TRUE when the output is limited |

---

### Software Design Documentation

Software documentation explains **how** the PLC program is organized to meet the functional specification.

#### Typical Contents

| Section | Description |
| --- | --- |
| Program architecture | Task structure, cyclic task periods, priorities, event tasks |
| Program organization | Folders, programs, function blocks, functions, libraries |
| Memory and data layout | Global variables, retentive data, structures, arrays |
| Call hierarchy | Which blocks call which, with execution order |
| Library usage | Standard and custom libraries with versions |
| Communication | Protocols, data exchange tables, handshake definitions |
| Error and diagnostic handling | Error flows, diagnostic buffers, fault codes |
| Startup and restart behavior | Cold, warm, and hot restart handling |
| Coding standards | Naming, formatting, comment rules |
| Simulation and test support | Simulation blocks, forced values policy |

#### Task Architecture Table

| Task | Type | Period | Priority | Contents |
| --- | --- | --- | --- | --- |
| Fast_IO | Cyclic | 10 ms | High | Safety-adjacent logic, fast interlocks, motion |
| Control | Cyclic | 100 ms | Medium | PID loops, sequences, device control |
| Slow | Cyclic | 1 s | Low | Supervisory loops, calculations, logging |
| Comm | Event or background | n/a | Lowest | Communication, historian, MES exchange |

Task periods must match the assumptions made in loop documentation. For example, a PID loop documented with a 1.0 s execution period must be placed in a task that runs at 1.0 s with predictable timing. Behavior of task scheduling varies by platform and firmware.

#### Code-Level Documentation

Inline comments should explain **why**, not restate **what**. A recommended header block for each program organization unit:

```iecst
(*
  Name        : FB_PumpControl
  Version     : 1.3
  Author      : <name>
  Created     : <date>
  Modified    : <date>   by <name>   Change request: CR-0042
  Requirement : FS-P101-001 to FS-P101-012
  Purpose     : Start/stop control and fault handling for a single pump.
  Notes       : Requires cyclic execution at 100 ms.
                Feedback timer value comes from the configuration data.
*)
FUNCTION_BLOCK FB_PumpControl
VAR_INPUT
    bStartCmd     : BOOL;   // Operator or sequence start request
    bPermissives  : BOOL;   // All start permissives satisfied
    bRunFeedback  : BOOL;   // Auxiliary contact from motor starter
    bOverload     : BOOL;   // Overload relay trip (TRUE = tripped)
    bFaultReset   : BOOL;   // Operator fault reset
END_VAR
VAR_OUTPUT
    bContactor    : BOOL;   // Output to motor contactor
    bFaulted      : BOOL;   // TRUE while a fault is latched
    nState        : INT;    // 0=Stopped, 1=Starting, 2=Running, 3=Stopping, 4=Faulted
END_VAR
VAR
    tonFeedback   : TON;    // Run feedback supervision timer
END_VAR

CASE nState OF
    0: // Stopped
        bContactor := FALSE;
        IF bStartCmd AND bPermissives AND NOT bFaulted THEN
            nState := 1;
        END_IF;
    1: // Starting
        bContactor := TRUE;
        tonFeedback(IN := TRUE, PT := T#5S);
        IF bRunFeedback THEN
            tonFeedback(IN := FALSE);
            nState := 2;
        ELSIF tonFeedback.Q THEN
            tonFeedback(IN := FALSE);
            bFaulted := TRUE;
            nState := 4;
        END_IF;
    2: // Running
        bContactor := TRUE;
        IF bOverload OR NOT bRunFeedback THEN
            bFaulted := TRUE;
            nState := 4;
        ELSIF NOT bStartCmd THEN
            nState := 3;
        END_IF;
    3: // Stopping
        bContactor := FALSE;
        IF NOT bRunFeedback THEN
            nState := 0;
        END_IF;
    4: // Faulted
        bContactor := FALSE;
        IF bFaultReset AND NOT bOverload THEN
            bFaulted := FALSE;
            nState := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

The header references the requirement IDs, enabling **traceability** between code and specification. Platform-specific behavior of timers called inside `CASE` branches, retentive variables, and `RETURN` handling varies by vendor and version, so the code should be verified on the target platform.

---

### Alarm Documentation

Alarm records follow a **rationalization** process so that each alarm is justified, prioritized, and actionable. The ISA-18.2 life cycle provides a common reference model.

#### Alarm Database Fields

| Field | Description |
| --- | --- |
| Alarm tag | For example `TAH_301` |
| Description | Message text shown to the operator |
| Setpoint and units | For example 110 degrees C |
| Priority | Critical, High, Medium, Low (project definition) |
| Classification | Safety, environmental, quality, production, equipment protection |
| Consequence of inaction | What happens if the operator does not respond |
| Expected operator action | Specific, concrete response |
| Allowable response time | Time available before consequence |
| Cause | Likely reasons |
| Deadband and on-delay | Chatter suppression settings |
| Suppression conditions | State-based or condition-based suppression logic |
| Related interlock | Whether an automatic action also exists |
| Approval and revision | Rationalization record and change history |

Alarms without a defined operator action and consequence are candidates for removal or reclassification as event messages. [Inference] Many alarm management programs set targets for steady-state alarm rates per operator, but the specific numbers vary by guideline and plant type.

---

### HMI Documentation

| Item | Content |
| --- | --- |
| Display hierarchy | Overview, area, unit, and detail displays |
| Navigation map | How the operator moves between displays |
| Faceplate specifications | Controls and indicators for each device type |
| Color and symbol standard | Meaning of colors, shapes, and states |
| Operator action list | Which actions are permitted, confirmations, security level |
| Data entry limits | Allowable ranges for setpoints and tuning parameters |
| Trend definitions | Tags, scales, durations |
| Security model | Roles, rights, audit trail |

HMI documentation links back to the FDS so that each operator action maps to a defined requirement.

---

### Configuration and Tuning Records

Parameters that influence behavior but are not part of the program code require **configuration management**.

#### Configuration Record Contents

| Parameter Group | Examples |
| --- | --- |
| Controller tuning | Kp, Ti, Td, filter constants, setpoint weights |
| Limits | Output limits, setpoint limits, rate limits |
| Scaling | Engineering unit ranges for all analog signals |
| Alarm limits | Setpoints, deadbands, delays |
| Interlock setpoints and delays | Trip values, time delays |
| Characterization tables | Breakpoints for valve or sensor linearization |
| Advanced control data | MPC weights and constraints, adaptive bounds, schedule tables |
| Timer and counter presets | Feedback supervision times, dwell times |
| Recipes | Setpoint sets for each product |

#### Tuning Record Example

| Field | Entry |
| --- | --- |
| Loop | TIC-301 |
| Date | 2026-03-14 |
| Engineer | Initials |
| Method | Open-loop step test, Lambda tuning with lambda = 20 s |
| Process model | K = 1.8, tau = 45 s, theta = 6 s |
| Parameters | Kp = 0.97, Ti = 45 s, Td = 0 |
| Verification | Setpoint step of 5 degrees C, overshoot 2 percent, settling 110 s |
| Operating conditions | Reactor at 60 percent load |
| Notes | Re-tune required if load exceeds 80 percent |

Recording the **method and operating conditions** is as important as the values, because a future engineer needs to know when the tuning is no longer valid.

#### Documenting Advanced Control Tests

For model-based and adaptive strategies, retain:

- Plant test data (raw step or PRBS data files) and test conditions.
- Identified models and validation results.
- Weight and constraint selections with rationale.
- Simulation results used to verify behavior before commissioning.
- Fallback behavior and the conditions that trigger it.
- Performance baseline measurements for later comparison.

---

### Traceability

**Traceability** links each requirement through design, implementation, and test, so that gaps and impacts can be found systematically.

#### Requirements Traceability Matrix (RTM)

| Req ID | Requirement Summary | FDS Section | Code Element | Test Case | Status |
| --- | --- | --- | --- | --- | --- |
| FS-P101-003 | Pump starts when level exceeds 60 percent for 5 s | 4.2.1 | `FB_PumpControl`, `SEQ_Fill` step 3 | FAT-P101-004 | Passed |
| FS-TIC301-007 | Output freezes on bad PV quality | 5.3.4 | `FB_PID_Ctrl.bPVBad` | FAT-TIC301-011 | Passed |
| FS-IL301-001 | Cooling valve forced closed on trip | 7.1 | `IL_301` network 4 | FAT-IL301-002 | Open |

Traceability supports:

- **Coverage checks**: every requirement has at least one test.
- **Impact analysis**: when a requirement changes, affected code and tests are identified.
- **Audit evidence**: shows compliance with the approved specification.

```mermaid
flowchart LR
    R["Requirement ID"] --> S["FDS Section"]
    S --> C["Code Element"]
    C --> T["Test Case"]
    T --> V["Test Result"]
    V --> RTM["Traceability Matrix"]
    R --> RTM
    S --> RTM
    C --> RTM
```

---

### Testing Documentation

| Test Stage | Purpose | Typical Documents |
| --- | --- | --- |
| Unit or module test | Verify individual function blocks and logic | Test scripts, result logs |
| Simulation test | Verify logic against a simulated process | Simulation scenarios, results |
| Factory Acceptance Test (FAT) | Verify the system at the supplier site | FAT procedure, signed results, punch list |
| Site Acceptance Test (SAT) | Verify on site with real equipment | SAT procedure, signed results |
| Loop check | Verify wiring, scaling, and signal integrity end to end | Loop check sheets |
| Commissioning and tuning | Verify performance in operation | Tuning records, commissioning reports |
| Proof test (safety functions) | Periodic verification of safety functions | Proof-test procedures and records |

#### Test Case Template

| Field | Content |
| --- | --- |
| Test ID | FAT-P101-004 |
| Requirement reference | FS-P101-003 |
| Objective | Verify automatic pump start on high level |
| Preconditions | Pump in Auto, permissives satisfied, level at 40 percent |
| Procedure | 1. Raise simulated level to 65 percent. 2. Hold for 6 s. 3. Observe pump command. |
| Expected result | Pump contactor output energizes after 5 s hold |
| Actual result | Recorded during the test |
| Pass or fail | Recorded |
| Tester and date | Recorded |
| Deviation reference | If failed, link to the deviation report |

#### Good Test Practices

- Test **normal operation, boundaries, failure modes, and recovery** for every function.
- Include **negative tests** (for example start attempted without permissives).
- Include **communication loss, bad signal quality, power cycle, and restart** tests.
- Record the **software version and checksum** under test.
- Retest affected functions after any change (regression testing).

---

### Operating and Maintenance Documentation

| Document | Content |
| --- | --- |
| Operating procedures | Startup, shutdown, mode changes, routine tasks |
| Alarm response guide | For each alarm: meaning, cause, operator action |
| Troubleshooting guide | Symptom, probable causes, checks |
| Maintenance procedures | Calibration, valve and instrument checks, battery replacement |
| Backup and restore procedure | How to save and restore PLC program, HMI, and configuration |
| Spare parts list | Modules, firmware versions, compatibility notes |
| Network and system architecture drawings | Topology, IP address plan, firewall rules |
| Cybersecurity procedures | Account management, patching, remote access rules |
| Fallback and recovery procedures | Actions after control system failure |

Operator-facing documents should be **written in plain language**, reference actual HMI displays and tag names, and be reviewed by experienced operators.

---

### Change Management and Version Control

Control strategy documentation is effective only if it stays aligned with the running system.

#### Change Control Workflow

```mermaid
flowchart TD
    A["Change request raised"] --> B["Impact assessment: process, safety, software, documents"]
    B --> C{"Approved?"}
    C -- No --> D["Rejected or deferred, recorded"]
    C -- Yes --> E["Update FDS and design documents"]
    E --> F["Modify software or configuration"]
    F --> G["Test in simulation or test bench"]
    G --> H{"Tests passed?"}
    H -- No --> F
    H -- Yes --> I["Implement on live system with backup taken"]
    I --> J["Verify on site, regression test"]
    J --> K["Update as-built documents and revision history"]
    K --> L["Close change request"]
```

#### Version Control Practices

| Practice | Description |
| --- | --- |
| Unique revision identifiers | Documents and programs carry a revision number and date |
| Controlled repository | Documents and project files stored in a versioned system (document management or source control) |
| Approval records | Reviewer and approver names with dates |
| Revision history table | Each revision lists what changed and why |
| Offline backups | Program and configuration backups stored securely off the controller |
| Program comparison | Compare the running program against the approved baseline to detect unauthorized changes |
| Baseline snapshots | A tagged set of documents and software versions that forms an approved release |
| As-built update | Documents are updated to reflect the final installed state |

#### Revision History Example

| Rev | Date | Author | Description | CR Ref | Approved By |
| --- | --- | --- | --- | --- | --- |
| A | 2026-01-10 | Initials | First issue for review |  |  |
| B | 2026-02-02 | Initials | Added override logic to TIC-301 | CR-0017 | Initials |
| C | 2026-03-20 | Initials | Updated tuning after commissioning, as-built | CR-0031 | Initials |

Text-based project export formats (where the platform supports them) allow standard source control tools to display line-level differences. Support for this varies by PLC vendor and engineering software.

---

### Diagrams and Visual Documentation

| Diagram | Purpose | Notes |
| --- | --- | --- |
| P&ID | Equipment, piping, instruments, and basic control loops | Symbols per ISA-5.1 or the project standard |
| Loop diagram | Wiring and signal path for a single loop | Terminals, cables, junction boxes |
| Control block diagram | Signal flow among controllers and function blocks | Shows cascade, ratio, feedforward |
| Logic diagram | Boolean interlock logic | Often as AND/OR/NOT symbols, per ISA-5.2 style |
| State and sequence diagrams | Behavior over time | See sequence documentation above |
| Network architecture | Devices, switches, protocols | Includes addresses and zones |
| Power and electrical schematics | Starters, drives, field wiring | Maintained by the electrical discipline |
| Cause and effect matrix | Interlock and trip logic | See interlock section |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="100%" role="img" aria-label="Cascade control block diagram example">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cascade Control Block Diagram Example (svg_diagram)</text>
<circle cx="50" cy="140" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="50" y="145" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<rect x="100" y="110" width="120" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="137" text-anchor="middle" font-size="13" fill="currentColor">TIC-301</text>
<text x="160" y="155" text-anchor="middle" font-size="11" fill="currentColor">Master (temperature)</text>
<circle cx="270" cy="140" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="270" y="145" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<rect x="320" y="110" width="120" height="60" rx="6" fill="none" stroke="#2f7fd1" stroke-width="2" />
<text x="380" y="137" text-anchor="middle" font-size="13" fill="#2f7fd1">FIC-302</text>
<text x="380" y="155" text-anchor="middle" font-size="11" fill="#2f7fd1">Slave (flow)</text>
<rect x="480" y="110" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="530" y="137" text-anchor="middle" font-size="13" fill="currentColor">FV-302</text>
<text x="530" y="155" text-anchor="middle" font-size="11" fill="currentColor">Valve</text>
<rect x="620" y="110" width="120" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="137" text-anchor="middle" font-size="13" fill="currentColor">Process</text>
<text x="680" y="155" text-anchor="middle" font-size="11" fill="currentColor">Reactor R-301</text>
<line x1="10" y1="140" x2="34" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#d1)" />
<text x="12" y="130" font-size="11" fill="currentColor">SP</text>
<line x1="64" y1="140" x2="98" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#d1)" />
<line x1="220" y1="140" x2="254" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#d1)" />
<text x="237" y="130" text-anchor="middle" font-size="11" fill="currentColor">SP2</text>
<line x1="284" y1="140" x2="318" y2="140" stroke="#2f7fd1" stroke-width="2" marker-end="url(#d1)" />
<line x1="440" y1="140" x2="478" y2="140" stroke="#2f7fd1" stroke-width="2" marker-end="url(#d1)" />
<line x1="580" y1="140" x2="618" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#d1)" />
<path d="M 530 172 L 530 230 L 270 230 L 270 156" fill="none" stroke="#2f7fd1" stroke-width="1.5" marker-end="url(#d1)" />
<text x="400" y="222" text-anchor="middle" font-size="11" fill="#2f7fd1">FT-302 flow feedback (inner loop)</text>
<path d="M 740 140 L 760 140 L 760 300 L 50 300 L 50 156" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#d1)" />
<text x="400" y="292" text-anchor="middle" font-size="11" fill="currentColor">TT-301 temperature feedback (outer loop)</text>
<text x="390" y="340" text-anchor="middle" font-size="12" fill="currentColor">Documentation note: record initialization, tracking, range matching, and saturation handling for the master and slave</text>
</svg>

#### Diagram Standards

- Use one consistent symbol library.
- Every item on a diagram carries a tag that matches the I/O list and the program.
- Each drawing has a title block with number, revision, date, and approval fields.
- Cross-reference drawings to the specification section that defines the behavior.

[Inference] Many organizations generate diagrams and lists directly from a engineering database to reduce inconsistencies, though adoption depends on the toolchain.

---

### Documenting Failure Behavior and Fallback

Failure handling is often the weakest part of undocumented systems. Each strategy should state behavior for the following conditions:

| Condition | Items to Specify |
| --- | --- |
| Bad or out-of-range PV | Hold, substitute, or fall back; alarm; mode change |
| Actuator feedback failure | Alarm, fault state, disposition of the output |
| Loss of communication | Timeout, last-value hold or safe value, recovery rules |
| Loss of auxiliary control system (for example an advanced control server) | Watchdog, fallback to basic PID, bumpless transfer |
| Power loss and restart | Cold, warm, and hot restart behavior, retentive data, mode after restart |
| CPU or network redundancy switchover | Expected behavior and recovery time |
| Operator actions | Mode changes, overrides, forcing, manual outputs |
| Instrument calibration or maintenance | Substitute values, bypass handling, and re-enable rules |

For each case document: **detection method, immediate action, alarm raised, operator action required, and recovery conditions**.

---

### Documentation Quality Checklist

| Check | Question |
| --- | --- |
| Completeness | Is every loop, sequence, interlock, and alarm described? |
| Consistency | Do tag names, values, and ranges match across specification, drawings, I/O list, code, and HMI? |
| Testability | Can each requirement be verified by a defined test? |
| Traceability | Are requirement IDs present in code comments and test cases? |
| Failure coverage | Are bad-signal, failure, and restart behaviors defined? |
| Units | Are engineering units stated everywhere? |
| Currency | Do documents match the as-built software version? |
| Review | Has an independent reviewer (process, operations, and controls) approved the content? |
| Readability | Can a new engineer understand the strategy without the original author? |
| Access | Are current documents available to those who need them, and obsolete versions marked or removed? |

---

### Common Pitfalls

- **Documentation written after the fact**: leads to descriptions of the code rather than the intent, hiding design errors.
- **Duplicated data in multiple places**: values entered in several documents drift apart. Maintain a single source of truth.
- **Ambiguous language**: words such as "quickly", "high", or "normal" without numbers cannot be tested.
- **Missing failure behavior**: normal operation is specified while faults are left to the programmer.
- **No units or ranges**: values are misinterpreted, for example percent versus engineering units.
- **Uncontrolled changes made in the field**: program edits without a record, causing as-built divergence.
- **Documentation not updated after tuning**: the running parameters no longer match the recorded values.
- **Mixing safety and basic control functions in one document without distinction**: obscures verification obligations.
- **Excessive volume**: documents too long to review reliably. Prefer concise, structured, table-driven content.
- **Tag naming inconsistencies**: the same device appears under different names on the P&ID, I/O list, and HMI.
- **Undocumented overrides and forces**: forced I/O or bypassed interlocks that are not logged or reviewed.
- **No backup of the working version**: restoration after failure is impossible or restores an outdated program.
- **Operator documents not reviewed by operators**: procedures are technically correct but impractical.

---

### Tools and Automation

| Tool Category | Role in Documentation |
| --- | --- |
| Document management systems | Revision control, approvals, access control |
| Source control (for example Git-based systems) | Version history and difference review for text-based project files and documents |
| Engineering databases | Single source for tags, I/O, instruments, with generated lists and drawings |
| Requirements management tools | Requirement IDs, traceability, coverage reporting |
| PLC engineering software | Cross-reference reports, documentation export, project comparison, comment support |
| Simulation environments | Test evidence and virtual commissioning records |
| Spreadsheets and templates | Test cases, loop sheets, configuration tables when no dedicated tool is available |
| Alarm management software | Rationalization database, performance reporting |

Many PLC engineering environments can export tag lists, cross-references, or program listings. Available formats and the quality of exported documentation vary by vendor and version. PLCopen XML and similar interchange formats exist for exchanging IEC 61131-3 program organization units, and support differs between tools.

#### Example: Generating a Loop Sheet from a Data Table

A simple script can build loop descriptions from a configuration table, which reduces transcription errors.

```python
import csv

TEMPLATE = """### Loop {tag}

| Field | Value |
|---|---|
| Service | {service} |
| PV | {pv_tag}, {pv_range} {pv_unit} |
| Output | {out_tag}, fail {fail_pos} |
| Execution period | {period} s |
| Tuning | Kp = {kp}, Ti = {ti} s, Td = {td} s |
| Output limits | {out_lo} to {out_hi} percent |
| Setpoint limits | {sp_lo} to {sp_hi} {pv_unit} |
"""

with open("loops.csv", newline="") as f:
    for row in csv.DictReader(f):
        print(TEMPLATE.format(**row))
```

Because the output is generated from the same table that feeds the PLC configuration, the document and the system share one source. The script above is illustrative and assumes a CSV file with columns that match the placeholder names.

---

### Documentation Lifecycle Summary

| Phase | Documentation Activities |
| --- | --- |
| Concept and front-end design | Process description, control philosophy, preliminary C&E, automation level |
| Detailed design | FDS, P&IDs, I/O list, loop and sequence descriptions, alarm rationalization |
| Implementation | Software design documentation, code comments, configuration records |
| Verification | Test plans, FAT and SAT records, traceability matrix |
| Commissioning | Loop checks, tuning records, as-built updates |
| Operation | Operating procedures, alarm guides, performance monitoring records |
| Maintenance and modification | Change requests, revision history, regression test records, periodic review |
| Decommissioning | Archive of final documentation, disposition of data and software |

Reviews at scheduled intervals (for example annually or after significant process changes) help confirm that documentation still matches the process and the software.

---

**Conclusion**

Control strategy documentation turns a PLC program from an opaque set of instructions into a verifiable, maintainable engineering system. A complete set captures **intent** (control philosophy and FDS), **definition** (loop, sequence, interlock, alarm, and I/O records), **implementation** (software design documentation and configuration records), **verification** (traceable test records), and **operation** (procedures and change history). The most effective practices are to write testable, uniquely identified requirements, document failure and fallback behavior explicitly, keep one source of truth for each data item, tie requirements to code and tests through a traceability matrix, and manage every modification through change control with updated as-built records. Applicable standards and document formats vary by industry, region, and contract, so the structures shown should be adapted to the governing project requirements.

**Related Topics**

- Functional Design Specification writing techniques
- ISA-5.1 instrumentation symbols and tag identification
- ISA-88 batch control models and recipe documentation
- ISA-18.2 alarm management life cycle and rationalization
- Cause and effect matrix development
- Safety Requirements Specification and IEC 61511 documentation
- Requirements traceability and verification planning
- Factory and Site Acceptance Test planning
- PLC program version control and backup strategies
- Change management and management of change (MOC) procedures
- PLCopen XML and engineering data exchange
- HMI design standards (ISA-101) and documentation
- Coding standards and library documentation for IEC 61131-3
- Cybersecurity documentation for industrial control systems (IEC 62443)