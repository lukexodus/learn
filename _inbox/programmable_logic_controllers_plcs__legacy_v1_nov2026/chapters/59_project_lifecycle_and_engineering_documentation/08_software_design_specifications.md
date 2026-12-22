## Software Design Specifications

A **Software Design Specification (SDS)** is the engineering document that defines **how the PLC and HMI/SCADA software is structured and implemented** to satisfy the behavior described in the Functional Design Specification. It describes program organization, tasks and execution model, data structures, function blocks, naming conventions, state-machine patterns, communication mappings, alarm and diagnostic handling, memory use, and coding standards. Where the Functional Design Specification states what the system does and the Hardware Design Specification states what it is built from, the SDS states how the logic is architected so that it can be written, reviewed, tested, maintained, and extended by a team.

### Purpose and Role in the Project Lifecycle

The SDS translates functional requirements into a software architecture and a set of design rules that programmers follow. It is written after the FDS and I/O list are sufficiently mature, and before or alongside programming.

```mermaid
flowchart LR
    URS["User Requirements Specification"] --> FDS["Functional Design Specification"]
    FDS --> SDS["Software Design Specification"]
    IOL["I/O List"] --> SDS
    HDS["Hardware Design Specification"] --> SDS
    STD["Programming Standards and Libraries"] --> SDS
    SDS --> CODE["PLC Program and HMI/SCADA Configuration"]
    CODE --> UT["Unit and Module Testing"]
    UT --> FAT["Factory Acceptance Test"]
    FAT --> SAT["Site Acceptance Test"]
    SAT --> ASB["As-Built Software and Documentation"]
    SDS -. "traceability" .-> FAT
```

**Key Points**

- The SDS answers **"how is the software built?"**, while the FDS answers "how does the system behave?" and the HDS answers "what equipment is used?"
- It fixes architectural decisions that are expensive to change after programming begins: task structure, data model, library strategy, naming conventions, and state-machine patterns.
- It lets multiple programmers produce **consistent** code, and lets a maintainer who did not write the program understand it.
- It supports **testability**: modules with defined interfaces can be tested independently and in simulation.
- It is a controlled document, baselined at approval and updated to match the as-built program at handover.

### Software Design Specification Compared with Related Documents

| Document | Question answered | Typical author | Level of detail |
| --- | --- | --- | --- |
| URS | What does the owner need? | Owner / process engineer | Business and operational needs |
| FDS | How shall the system behave? | Control systems engineer | Modes, sequences, interlocks, alarms |
| HDS | What equipment is used and how is it connected? | Control / electrical engineer | Architecture, components, power, networks |
| **SDS** | **How is the software structured and implemented?** | **Lead PLC programmer / software architect** | **Program organization, data types, function blocks, interfaces, standards** |
| I/O list | What signals exist and where are they terminated? | Control / instrumentation engineer | Signal-level register |
| Source code and comments | What exactly is executed? | PLC programmer | Statement-level implementation |
| Test specifications | How is correctness proven? | Test engineer | Test cases with pass/fail criteria |

On small projects, the SDS may be a short section of a combined "Software Functional Specification." On larger, multi-programmer, or regulated projects, it is normally a separate, reviewed document. The SDS should not duplicate the FDS. It should reference FDS requirement IDs and describe only the design response.

### Standards and Reference Frameworks

Which apply depends on industry, contract, and platform.

| Area | Reference (examples) |
| --- | --- |
| PLC programming languages | IEC 61131-3 (LD, FBD, ST, SFC, IL) |
| PLC software structure and function block concepts | IEC 61131-3 program organization units (programs, function blocks, functions) |
| Function block extensions | IEC 61499 (distributed function blocks) |
| Sequential logic specification | IEC 60848 (GRAFCET) |
| Batch control models | ISA-88 (IEC 61512) |
| Machine state models | ISA-TR88.00.02 (PackML) |
| Alarm management | ISA-18.2 / IEC 62682 |
| HMI design | ISA-101 |
| Instrument tag naming | ISA-5.1 |
| Functional safety software | IEC 61508-3, IEC 61511-1 (application software requirements), ISO 13849-1, IEC 62061 |
| Software lifecycle and quality | ISO/IEC/IEEE 12207, ISO/IEC/IEEE 29148 (requirements), IEEE 1016 (software design descriptions) |
| Regulated validation | GAMP 5, 21 CFR Part 11, EU Annex 11 |
| Industrial cybersecurity | ISA/IEC 62443 |
| Coding guidelines for PLCs | Vendor style guides, PLCopen coding guidelines, and owner or integrator standards |
| Open communication models | OPC UA (IEC 62541), PLCopen function block libraries |

[Inference] Edition dates and the exact applicability of these standards vary by sector, owner, and contract, so confirm them against the project requirements.

### Characteristics of a Good Software Design Specification

1. **Traceable**: each design element links to FDS requirement IDs and to test cases.
2. **Implementable**: a programmer can code from it without guessing intent.
3. **Modular**: functions are decomposed into reusable, loosely coupled units with explicit interfaces.
4. **Consistent**: naming, data types, state handling, and error handling follow uniform rules.
5. **Testable**: module interfaces allow simulation and isolated testing.
6. **Platform-aware but not over-constrained**: it states the architecture and standards, while leaving statement-level choices to the programmer.
7. **Maintainable**: it explains design rationale, not just structure.
8. **Controlled**: versioned, reviewed, and updated when the design changes.

### Recommended Document Structure

```markdown
1. Document Control (revision history, approvals, distribution)
2. Introduction
   2.1 Purpose
   2.2 Scope (in-scope / out-of-scope)
   2.3 Definitions, Acronyms, Abbreviations
   2.4 Reference Documents (URS, FDS, HDS, I/O list, standards, libraries)
   2.5 Assumptions and Constraints
3. Software Architecture Overview
   3.1 System Context (controllers, HMI, SCADA, networks)
   3.2 Software Layers and Decomposition
   3.3 Design Principles and Patterns
4. Development Environment and Tools
5. Controller Software Design
   5.1 Project / Program Organization
   5.2 Tasks, Scheduling, and Execution Model
   5.3 Memory and Resource Budget
   5.4 Data Model (tags, data types, UDTs)
   5.5 Naming Conventions
   5.6 Library and Reusable Block Design
   5.7 Equipment Module / Control Module Design
   5.8 Sequence and State Machine Design
   5.9 Mode and Command Handling
   5.10 Interlocks, Trips, and Safety-Related Logic
   5.11 Analog Processing and Control Loops
   5.12 Alarm and Event Handling
   5.13 Error Handling and Diagnostics
   5.14 Startup, Shutdown, and Restart Behavior
   5.15 Communications and Interfaces
   5.16 Data Logging, Recipes, and Persistence
   5.17 Security and Access Control
6. HMI / SCADA Software Design
7. Coding Standards and Style Rules
8. Version Control, Build, and Release
9. Testing Strategy (unit, integration, simulation, FAT/SAT)
10. Traceability Matrix
11. Risks, Constraints, and Design Decisions
Appendices (tag lists, UDT definitions, block interface tables, state tables)
```

### Section-by-Section Content Guidance

#### Document Control, Scope, and References

Record title, project, revision, author, reviewer, approver, date, and change log. State the software boundary (for example, "PLC-01 program and local HMI, excluding SCADA historian configuration") and list the reference documents with revisions. List assumptions such as "The target platform supports IEC 61131-3 user-defined function blocks and structured data types," because such assumptions determine architecture choices.

#### Software Architecture Overview

Describe the layered decomposition of the software. A common layered model separates hardware abstraction, equipment control, coordination or sequencing, and supervisory interfaces.

```mermaid
flowchart TD
    subgraph L4["Layer 4: Supervisory Interface"]
        HMI["HMI / SCADA tags and faceplates"]
        ALM["Alarm and event interface"]
    end
    subgraph L3["Layer 3: Coordination and Sequencing"]
        SEQ["Unit sequences and state machines"]
        MODE["Mode and command manager"]
    end
    subgraph L2["Layer 2: Equipment Control"]
        EM["Equipment modules: motor, valve, PID, device groups"]
        INT["Interlock and trip handling"]
    end
    subgraph L1["Layer 1: I/O and Hardware Abstraction"]
        IOM["Input scaling, quality, and output mapping"]
        COMM["Communication drivers and data exchange"]
    end
    HMI --> MODE
    ALM --> EM
    MODE --> SEQ
    SEQ --> EM
    EM --> INT
    EM --> IOM
    IOM --> HW["Physical I/O and field devices"]
    COMM --> EM
```

**Design principles typically stated in the SDS:**

| Principle | Meaning |
| --- | --- |
| **Separation of concerns** | Sequence logic requests actions; equipment modules enforce modes, interlocks, and feedback; I/O mapping stays at the boundary |
| **Reusability** | One tested block per equipment type, instantiated many times |
| **Encapsulation** | Block internals are hidden behind a defined interface (command, status, parameters) |
| **Single source of truth** | Each parameter and signal is defined once and referenced by name |
| **Fail-safe by design** | Defined safe states for bad quality, communication loss, and restart |
| **Determinism** | Predictable scan behavior, with no unbounded loops or blocking operations |
| **Testability** | Logic can run against simulated inputs without field hardware |

#### Development Environment and Tools

Document the target PLC family and firmware baseline, engineering software and version, HMI/SCADA software and version, simulation tools, version control system, static-analysis or code-review tools, and any code generators or import scripts. Pinning versions matters because project files and library behavior can change between software releases. [Inference] Behavior differences between firmware and engineering software versions are common enough that the SDS should record the validated combination.

#### Project and Program Organization

Define the project structure: program organization units (POUs), folders or namespaces, task assignment, and file or library layout.

| Element | Typical SDS content |
| --- | --- |
| **Programs** | Top-level units per area or equipment group, each assigned to a task |
| **Function blocks** | Reusable blocks with internal state (motors, valves, PID wrappers, sequences) |
| **Functions** | Stateless calculations (scaling, limit checks, conversions) |
| **User-defined types (UDTs / structures)** | Standard data structures for equipment, I/O, alarms, and parameters |
| **Global tag groups** | Controller-scoped data, grouped by purpose |
| **Libraries** | Version-controlled, shared blocks with documented interfaces |

An example hierarchy:

```text
Project
├── Libraries
│   ├── Lib_Motor        (FB_Motor, UDT_Motor)
│   ├── Lib_Valve        (FB_Valve2Pos, FB_ValveMod, UDT_Valve)
│   ├── Lib_Analog       (FB_AnalogIn, FB_Scale, UDT_AIn)
│   ├── Lib_Alarm        (FB_Alarm, UDT_Alarm)
│   └── Lib_Common       (FB_Debounce, FB_Pulse, FC_Limit)
├── IO_Mapping           (maps physical I/O to equipment tags)
├── Equipment
│   ├── Pumps            (instances of FB_Motor)
│   ├── Valves           (instances of FB_Valve2Pos)
│   └── Loops            (instances of FB_PID wrapper)
├── Units
│   ├── Unit_T201        (sequence and coordination)
│   └── Unit_LS01        (lift station control)
├── Alarms_Events
├── Comms
└── Diagnostics
```

Organization varies by platform. Some platforms use programs, routines, and tasks, and others use organization blocks and function blocks, so the SDS maps the generic structure onto the selected platform.

#### Tasks, Scheduling, and Execution Model

Define how code executes: cyclic tasks, periodic tasks, event-driven tasks, and priorities.

| Task | Type | Period / trigger | Priority | Content |
| --- | --- | --- | --- | --- |
| Fast_IO | Periodic | 10 ms | High | Fast discrete handling, high-speed counters, safety-adjacent monitoring |
| Main | Periodic | 50 ms | Medium | Equipment modules, sequences, interlocks |
| Slow | Periodic | 500 ms | Low | Analog filtering, totalizers, trending data preparation |
| Comms | Periodic or event | 100 ms | Low | Data exchange with external devices |
| Startup | On initialization | Once at start | N/A | Initialization and restart behavior |
| Fault | Event | On major fault | N/A | Fault handler and diagnostics |

Task count, priorities, and behaviors differ by controller. The values above are illustrative.

**Scan time budget.** The total execution time of tasks sharing a CPU should leave margin below the task period:

$$U = \sum_{k} \frac{t_{\text{exec},k}}{T_k} \le U_{\max}$$

where $t_{\text{exec},k}$ is the worst-case execution time of task $k$, $T_k$ is its period, and $U_{\max}$ is the maximum acceptable processor utilization (for example, 0.5 to 0.7, depending on owner standards and the controller). [Inference] The appropriate $U_{\max}$ depends on the controller's scheduler and the allowance for communications and system overhead, so it should be verified by measurement on the target hardware.

**Example:** Three periodic tasks with worst-case execution times of 4 ms every 10 ms, 12 ms every 50 ms, and 30 ms every 500 ms:

$$U = \frac{4}{10} + \frac{12}{50} + \frac{30}{500} = 0.40 + 0.24 + 0.06 = 0.70$$

At 70 % utilization, little margin remains for communications and diagnostics, so the design may require task rebalancing or a faster controller.

**Execution-order rules typically stated:**

1. Inputs are read and conditioned **before** equipment logic.
2. Equipment logic runs **before** output mapping.
3. Outputs are written **once** per scan from a single location, to avoid multiple-writer conflicts.
4. Cross-task data is exchanged through defined, consistent interfaces to prevent partially updated values (data coherency).

#### Memory and Resource Budget

Estimate and track program memory, data memory, retentive memory, communication connections, and task time.

| Resource | Estimate basis | Budget at FAT | Growth allowance |
| --- | --- | --- | --- |
| Program memory | Block count and complexity | Less than 60 % used | 40 % free (example) |
| Data memory | Tag and UDT counts | Less than 60 % used | 40 % free |
| Retentive memory | Setpoints, recipes, totalizers | Defined list | Per owner standard |
| Communication connections | Peers, HMI, SCADA, drives | Less than 80 % of limit | Per vendor limits |
| Task utilization | Measured execution times | Less than 70 % | Margin for additions |

Values are illustrative. Limits come from the controller datasheet.

#### Data Model: Tags, Data Types, and UDTs

A defined data model keeps the program, HMI, alarm system, and historian aligned.

**Principles:**

- Use **structured types** (UDTs) per equipment class so that a motor, valve, or analog input has the same member layout everywhere.
- Separate **command**, **status**, **parameter**, and **configuration** members so that the interface is clear and permissions can be assigned.
- Use the most compact suitable data type, and consistent units (engineering units in REAL values with the unit stated in documentation).
- Group HMI-facing data so that the HMI reads one structure per device, reducing communication load.

**Example UDT for a motor (generic notation):**

```iecst
TYPE UDT_Motor :
STRUCT
    (* --- Commands (from HMI / sequence) --- *)
    Cmd_Start        : BOOL;     (* request run *)
    Cmd_Stop         : BOOL;     (* request stop *)
    Cmd_Reset        : BOOL;     (* fault reset *)
    Cmd_AutoMode     : BOOL;     (* select Auto *)
    Cmd_ManMode      : BOOL;     (* select Manual *)

    (* --- Status (to HMI / sequence) --- *)
    Sts_Running      : BOOL;
    Sts_Stopped      : BOOL;
    Sts_Faulted      : BOOL;
    Sts_Auto         : BOOL;
    Sts_Ready        : BOOL;     (* all permissives satisfied *)
    Sts_BlockedBy    : INT;      (* code of first unsatisfied permissive *)
    Sts_RunHours     : REAL;

    (* --- Configuration (engineering) --- *)
    Cfg_StartTimeout : TIME;
    Cfg_StopTimeout  : TIME;
    Cfg_MinOffTime   : TIME;
    Cfg_HasFeedback  : BOOL;

    (* --- Alarm bits --- *)
    Alm_FailToStart  : BOOL;
    Alm_FailToStop   : BOOL;
    Alm_Overload     : BOOL;
END_STRUCT
END_TYPE
```

Type definitions, memory layout, and alignment rules vary by platform. Verify the syntax and member ordering against the target controller.

**Data-type conventions table (example):**

| Quantity | Type | Convention |
| --- | --- | --- |
| Discrete status and command | `BOOL` | `x` or `b` prefix or `Sts_` / `Cmd_` member naming, per standard |
| Counts, step numbers, codes | `INT` / `DINT` | Enumerations or named constants for step and code values |
| Analog values | `REAL` | Engineering units |
| Durations | `TIME` | Never raw milliseconds in integers unless platform-required |
| Text | `STRING` | Length-limited; used only where necessary |
| Timestamps | Platform date-time type | Time source defined in architecture |

#### Naming Conventions

Consistent names let readers locate and interpret code without a lookup table. The SDS should define:

| Element | Convention example |
| --- | --- |
| **Tags** | `[Area]_[Equipment]_[Function]`, for example `LS1_P101_Run` |
| **Function blocks** | `FB_` prefix, for example `FB_Motor` |
| **Functions** | `FC_` prefix, for example `FC_ScaleLinear` |
| **UDTs** | `UDT_` prefix, for example `UDT_Motor` |
| **Programs / routines** | Area or unit prefix, for example `PRG_Unit_T201` |
| **Constants** | Uppercase with underscores, for example `STEP_FILL` |
| **Parameters / setpoints** | `Par_` or `Cfg_` prefix |
| **Local variables** | Prefix by scope (input, output, internal) per standard |
| **Alarms** | `Alm_` prefix with condition suffix |

Names should match the I/O list and HMI tag database wherever they refer to the same signal. Platform restrictions (maximum length, allowed characters, case sensitivity) apply, so confirm them before finalizing the convention.

#### Library and Reusable Block Design

A library strategy is one of the most valuable SDS decisions. Each reusable block should have a **documented interface table**, a **behavior description**, a **version**, and **test evidence**.

**Example block interface table: `FB_Motor`**

| Name | Direction | Type | Description |
| --- | --- | --- | --- |
| `Enable` | Input | BOOL | Block enabled |
| `ReqStart` | Input | BOOL | Start request from sequence (Auto mode) |
| `ReqStop` | Input | BOOL | Stop request from sequence |
| `Permissive` | Input | BOOL | All start permissives satisfied |
| `Interlock` | Input | BOOL | TRUE when the motor must be stopped (trip) |
| `RunFb` | Input | BOOL | Run feedback from starter |
| `OverloadOK` | Input | BOOL | Overload relay healthy (NC contact, TRUE = healthy) |
| `RemoteSel` | Input | BOOL | Remote selector from field |
| `Cfg` | In/Out | `UDT_Motor` | Configuration, commands, and status structure |
| `StartCmd` | Output | BOOL | Output to the starter |
| `Fault` | Output | BOOL | Motor fault summary |

**Block behavior statements** reference FDS requirements. For example: "FB_Motor shall remove `StartCmd` and set `Alm_FailToStart` if `RunFb` is not TRUE within `Cfg_StartTimeout` of the start command [FS-PMP-007]."

**Library management rules:**

1. Libraries are **versioned** and released under change control.
2. Instances are updated deliberately, not silently, when a library changes.
3. Libraries **do not** contain project-specific logic.
4. Each block is **tested in isolation** before release.
5. Interface changes follow a documented deprecation path.

[Inference] Many teams find that a mature, tested library reduces defects and commissioning time, but the effort to build and maintain it is justified mainly when the same equipment types recur many times.

#### Equipment Module Design

An **equipment module** wraps one device or small group of devices (for example, a pump with its starter, feedback, and alarms) and provides a standard interface to the sequence layer. The module is responsible for:

- Mode handling (Local, Manual, Auto).
- Permissive and interlock enforcement.
- Feedback supervision (fail to start, fail to stop, unexpected stop).
- Alarm generation.
- Output generation, from a single point.
- Status reporting to the HMI.

The equipment module **does not** know about the process sequence. It only responds to commands and reports status.

**Priority of command sources (typical rule, stated in the SDS):**

| Priority | Condition | Effect |
| --- | --- | --- |
| 1 (highest) | Hardwired safety or emergency stop | Output removed by circuit, software reports status |
| 2 | Interlock / trip | Stop, block start, latch as specified |
| 3 | Local selection | PLC does not command, or follows rules defined in the FDS |
| 4 | Manual (operator command) | Operator start and stop, subject to permissives |
| 5 (lowest) | Auto (sequence request) | Sequence-driven start and stop |

#### Sequence and State Machine Design

Sequences implement the FDS control narratives. The SDS defines the **pattern** used, so all sequences are written the same way.

**Common implementation patterns:**

| Pattern | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **SFC (Sequential Function Chart)** | Graphical steps and transitions | Maps directly to narrative; clear to non-programmers | Availability and debugging features vary by platform |
| **Structured Text `CASE` state machine** | Integer step variable with a case per step | Flexible, portable, easy to version-control | Needs strong conventions to stay readable |
| **Ladder-based sequencer** | Latched step bits | Familiar to maintenance technicians | Harder to scale and review for long sequences |
| **ISA-88 / PackML state model** | Standard states and transitions | Interoperability and consistent operator experience | Added structure and overhead |

**Typical state-machine design rules:**

1. One step variable per sequence, with **named constants** for steps (never raw numbers).
2. Each step has **entry actions**, **active actions**, **exit conditions**, a **timeout**, and a **fault response**.
3. Transitions are evaluated from **confirmed feedback**, not only from commands.
4. A **common fault and abort handler** drives outputs to safe states.
5. Step transitions occur in **one place** per scan to avoid race conditions.
6. Each sequence exposes **status** (current step, step time, blocked-by reason) to the HMI.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: Start command AND permissives OK
    Starting --> Running: Feedback confirmed in time
    Starting --> Faulted: Timeout or trip
    Running --> Stopping: Stop command or end condition
    Running --> Held: Hold command or recoverable fault
    Held --> Running: Resume command
    Running --> Faulted: Trip or critical fault
    Stopping --> Idle: Stopped confirmed
    Faulted --> Idle: Cause cleared AND reset
```

**Example state-machine skeleton (vendor-neutral Structured Text).** Timer and retentive memory behavior vary by platform and configuration, so verify against the target controller's documentation.

```iecst
(* FS-SEQ-001..005: T-201 sequence; see FDS 5.3 *)
VAR CONSTANT
    ST_IDLE : INT := 0;
    ST_FILL : INT := 10;
    ST_MIX  : INT := 30;
    ST_FAULT: INT := 99;
END_VAR

(* Single place for step timer; reset on every step change *)
IF iStep <> iStepPrev THEN
    StepTimerIn := FALSE;      (* force timer reset on step change *)
    iStepPrev   := iStep;
ELSE
    StepTimerIn := TRUE;
END_IF;
StepTimer(IN := StepTimerIn, PT := tStepTimeout);

CASE iStep OF

    ST_IDLE:
        Req_InletOpen := FALSE;
        Req_AgitatorRun := FALSE;
        IF Cmd_Start AND Sts_Auto AND Sts_PermissivesOK THEN
            tStepTimeout := Par_FillTimeout;
            iStep := ST_FILL;
        END_IF;

    ST_FILL:
        Req_InletOpen := TRUE;                     (* request only; the valve module enforces interlocks *)
        IF Level_PV >= Par_FillLevel THEN
            Req_InletOpen := FALSE;
            tStepTimeout := Par_MixTime;
            iStep := ST_MIX;
        ELSIF StepTimer.Q THEN
            Alm_FillTimeout := TRUE;
            iStep := ST_FAULT;
        END_IF;

    ST_FAULT:
        Req_InletOpen   := FALSE;                  (* safe-state requests *)
        Req_AgitatorRun := FALSE;
        IF Cmd_Reset AND Sts_CauseCleared THEN
            Alm_FillTimeout := FALSE;
            iStep := ST_IDLE;
        END_IF;

END_CASE;
```

The sequence only sets **request** variables. Equipment modules decide whether the request is permitted, which keeps interlock logic in one place.

#### Mode and Command Handling

The SDS defines how commands from the HMI, sequences, and external systems are arbitrated.

| Topic | Design content |
| --- | --- |
| **Command arbitration** | Which source may command at a given mode, and how conflicts are resolved |
| **Edge versus level commands** | HMI commands are typically **pulsed** and consumed by the receiving block, which then clears them |
| **Mode transitions** | Bumpless transfer for loops, defined output behavior for sequences |
| **Command validation** | Commands rejected when permissives are false, with a reason code |
| **Access control** | Which commands require a higher user level |
| **Confirmation** | Commands that require confirmation dialogs (for example, abort) |

#### Interlocks, Trips, and Safety-Related Logic

The SDS defines **where** and **how** interlock logic is implemented, using the FDS interlock tables and cause-and-effect matrices as the logic source.

**Design rules typically specified:**

1. Interlocks are implemented **inside equipment modules** (or in a dedicated interlock layer) so that no code path can bypass them.
2. Each interlock has a **latching type** and **reset rule** matching the FDS.
3. **Bad-quality inputs** trigger the defined fail-safe response.
4. **Bypass** capability is implemented with access control, annunciation, and logging.
5. Hardwired and software interlocks are documented together to avoid conflict.
6. Safety functions are executed by the **certified safety controller or safety-rated function blocks**, and the standard PLC program only monitors and reports them. Integrity levels (SIL or PL) and safety logic come from the Safety Requirements Specification, not from the SDS author.

**Generic interlock evaluation pattern:**

$$\text{Trip}_j = \bigvee_{i \in S_j} T_i, \qquad \text{Latch}_j(t) = \left(\text{Latch}_j(t-1) \lor \text{Trip}_j\right) \land \lnot R_j$$

where $T_i$ are the conditioned cause signals mapped to effect $j$, and $R_j$ is a reset accepted only when all contributing causes have cleared. Reset priority and scan-order effects should be verified on the target platform.

#### Analog Processing and Control Loops

Specify standard handling for analog signals and regulatory control.

| Topic | Design content |
| --- | --- |
| **Scaling** | Linear scaling from raw counts to engineering units, with range checks |
| **Quality** | Under-range, over-range, open-wire, and rate-of-change detection, with a quality flag propagated with the value |
| **Filtering** | Filter type and time constant, with the rationale |
| **Alarm limits** | Limits, deadband, and on-delay, linked to the alarm list |
| **Selection logic** | Median select, high select, or low select for redundant transmitters |
| **PID wrapper** | Standard loop block including mode, setpoint limits, output clamps, anti-windup, bumpless transfer, and bad-PV handling |
| **Tuning parameters** | Initial values and storage; adjustment access level |

**Linear scaling:**

$$EU = EU_{\min} + \frac{Raw - Raw_{\min}}{Raw_{\max} - Raw_{\min}} \left(EU_{\max} - EU_{\min}\right)$$

**First-order filter (discrete implementation):**

$$y_n = y_{n-1} + \alpha \left(x_n - y_{n-1}\right), \qquad \alpha = \frac{\Delta t}{\tau + \Delta t}$$

where $x_n$ is the raw sample, $y_n$ is the filtered value, $\Delta t$ is the execution period, and $\tau$ is the filter time constant.

**Discrete PI controller (velocity or positional form, illustrative positional form):**

$$u_n = K_p \, e_n + K_p \frac{\Delta t}{T_i} \sum_{k=0}^{n} e_k$$

where $e_n$ is the error, $K_p$ the proportional gain, and $T_i$ the integral time. The SDS should state whether the platform's built-in PID instruction or a custom block is used, along with anti-windup and bumpless-transfer behavior. Vendor PID blocks differ in algorithm form, units, and parameter meaning, so tuning values are not directly portable between platforms. [Inference] Final tuning values are normally established during commissioning.

#### Alarm and Event Handling

Describe the alarm architecture so alarms are generated consistently.

| Topic | Design content |
| --- | --- |
| **Alarm generation location** | In equipment modules (standard blocks), not scattered through sequences |
| **Alarm structure** | Standard `UDT_Alarm` with condition, acknowledgment, priority, timestamp, and shelving status |
| **Alarm source** | Controller-based alarms versus HMI/SCADA-based alarms, and why |
| **Timestamping** | Source of timestamps (controller or SCADA), and time synchronization |
| **First-out** | Capture of the first alarm in a trip group |
| **Suppression** | State-based suppression to avoid alarm floods (for example, suppress low-flow alarm when the pump is stopped) |
| **Priority and classification** | Linked to the ISA-18.2 alarm philosophy |
| **Events** | Operator actions and sequence milestones logged as events, not alarms |

#### Error Handling and Diagnostics

| Topic | Design content |
| --- | --- |
| **Major / minor fault handling** | Controller fault routines, defined safe outputs, and logging |
| **Module and network diagnostics** | I/O module faults, communication status, and watchdogs, mapped to alarms |
| **Heartbeat / watchdog** | Exchange of live counters with supervisory systems or peer controllers, with a defined timeout response |
| **Divide-by-zero and range protection** | Guard conditions on calculations |
| **Array bounds** | Index validation to prevent out-of-range access |
| **Invalid command protection** | Rejected with a reason code |
| **Diagnostic data** | Scan time, memory usage, system clock, and firmware version made visible to the HMI |
| **Self-test** | Checks performed at startup |

#### Startup, Shutdown, and Restart Behavior

Implement the FDS power-up and restart requirements.

| Event | Typical software behavior (defined by the FDS) |
| --- | --- |
| **Cold start** | Initialize all states to Idle and outputs to safe values, load defaults |
| **Warm start / restart after power loss** | Retain defined data; return sequences to Idle or to a safe-to-resume state; require operator confirmation where specified |
| **Program download** | Defined behavior for outputs and retained data during and after download |
| **Mode change to Run** | Execute the initialization routine once, then enter normal scan |
| **Retentive data** | Explicit list of retained values (setpoints, recipe, totalizers, run hours) with persistence method |

#### Communications and Interfaces

Document every data exchange with external systems and devices.

| Field | Example |
| --- | --- |
| **Counterpart** | `VFD-101` |
| **Protocol / connection type** | Ethernet-based fieldbus or industrial protocol (project specific) |
| **Direction** | Bidirectional |
| **Data items** | Control word, speed reference, status word, actual speed, fault code |
| **Data type and scaling** | `INT` 0-16384 = 0-100 % (vendor specific) |
| **Update rate** | 50 ms |
| **Handshake / heartbeat** | Live counter incremented every second; timeout 5 s |
| **Loss-of-communication behavior** | Drive ramps to stop; PLC raises COMM FAULT alarm; value quality set to bad |
| **Ownership** | Which party defines and maintains the data map |

For each interface, provide a **mapping table** that links external data points to internal tags, including byte order, bit positions, and engineering-unit conversion. [Inference] Data formats, scaling, and update behavior depend on the specific device profile and network configuration, so they should be confirmed from device documentation.

**Handshake pattern (illustrative request/acknowledge):**

```mermaid
sequenceDiagram
    participant A as Requesting System
    participant B as PLC
    A->>B: Set Request = 1 and write data
    B->>B: Validate data and conditions
    B-->>A: Set Acknowledge = 1 (or Error code)
    A->>A: Detect Acknowledge
    A->>B: Clear Request = 0
    B-->>A: Clear Acknowledge = 0
    Note over A,B: Timeout on either side raises a communication alarm
```

#### Data Logging, Recipes, and Persistence

Specify how recipe data, batch records, totalizers, and logged values are stored, validated, and transferred. Define recipe structures (UDTs), range validation on download, version identifiers, and behavior on invalid data. For regulated systems, describe audit trail, user attribution, and data integrity controls in line with the applicable regulation.

#### Security and Access Control

Define the software-side measures aligned to the owner's OT security policy and ISA/IEC 62443 concepts:

- User roles and the commands and setpoints each role may change.
- Controller-side protections (program password, source protection, mode switch policy).
- Disabling unused services and ports, as supported by the platform.
- Logging of configuration changes and operator actions.
- Firmware and software patch policy, and how it is validated.
- Handling of default accounts and credentials.

### HMI / SCADA Software Design

The SDS should describe how the supervisory layer is organized.

| Topic | Design content |
| --- | --- |
| **Tag architecture** | Structured tags mirroring controller UDTs; one structure per device where possible |
| **Faceplates and templates** | Standard faceplate per equipment type, bound to UDT instances |
| **Screen hierarchy and navigation** | Overview, area, equipment, and detail levels; navigation rules |
| **Alarm configuration** | Priorities, colors, acknowledgment rules, and summaries per the alarm philosophy |
| **Trends and historian** | Tag selection, sample rate, deadband, and retention |
| **User management** | Roles, permissions, and audit |
| **Graphics standards** | Color, symbol, and layout rules (for example, ISA-101 or owner standard) |
| **Performance** | Screen call-up targets and communication load limits |
| **Redundancy** | Server redundancy and client behavior, if used |
| **Reports** | Report content, scheduling, and storage |

Generating HMI tags from the same source as the PLC data model, such as the master I/O list and UDT definitions, can reduce transcription errors. [Inference] The benefit depends on the platforms' import capabilities and the project's workflow.

### Coding Standards and Style Rules

State rules that make the code consistent and reviewable.

| Area | Typical rules |
| --- | --- |
| **Language selection** | Which IEC 61131-3 languages are used for which tasks (for example, ST for calculations and state machines, FBD or LD for interlocks and maintenance-facing logic) |
| **Comments** | Header comment per block (purpose, author, revision, FDS reference), and comments citing requirement IDs |
| **Naming** | As defined in the naming convention |
| **Single writer** | Each output or tag is written from exactly one location |
| **No magic numbers** | Named constants or parameters instead of literal numbers |
| **Initialization** | All variables initialized explicitly |
| **Complexity limits** | Maximum rung, network, or function size; maximum nesting depth |
| **Forbidden constructs** | Unbounded loops, jumps into other logic, hidden side effects, reliance on undefined scan order |
| **Indirect addressing** | Restricted and range-checked |
| **Timers and counters** | Standard usage and reset conventions |
| **Dead code** | Removed, not left commented out |
| **Layout** | Consistent formatting and ordering of sections |
| **Safety code** | Additional restrictions per the safety standard and certified tool rules |

A short example of a requirement-referenced comment style:

```iecst
(* FS-PMP-006: Pump minimum off time permissive
   Source: FDS 5.2.2   Block: FB_Motor   Rev: C *)
OffTimer(IN := NOT Sts_Running, PT := Cfg_MinOffTime);
Sts_MinOffOK := OffTimer.Q;
```

### Version Control, Build, and Release

| Topic | Design content |
| --- | --- |
| **Repository** | Version control system and structure, including how binary or proprietary project files are handled |
| **Branching and merging** | Rules for parallel development by multiple programmers, and how conflicts are resolved |
| **Versioning scheme** | Software version numbering (for example, major.minor.patch), tied to document revisions |
| **Release process** | Review, build or verify, test, approval, and archive |
| **Backups** | Frequency and storage of project backups and controller uploads |
| **Online changes** | Rules for making online edits, and how they are recorded and synchronized back to the master project |
| **Change control** | Link between change requests, code changes, and test updates |
| **As-built baseline** | The archived project that matches the running controller |

```mermaid
flowchart TD
    A["Change request approved"] --> B["Branch / working copy from baseline"]
    B --> C["Implement change with requirement ID reference"]
    C --> D["Peer code review against SDS and standards"]
    D --> E{"Review passed?"}
    E -- "No" --> C
    E -- "Yes" --> F["Unit and simulation tests"]
    F --> G{"Tests passed?"}
    G -- "No" --> C
    G -- "Yes" --> H["Merge to release candidate"]
    H --> I["Integration test and FAT regression"]
    I --> J["Approve and tag release"]
    J --> K["Download to controller and record version"]
    K --> L["Archive as-built project and upload from controller"]
```

### Testing Strategy

The SDS should describe how the software is verified at each level, and how test cases trace to requirements.

| Level | Scope | Method |
| --- | --- | --- |
| **Unit / block test** | One function block or function | Run against test harness or simulated inputs; check outputs for each interface case |
| **Module test** | One equipment module or unit program | Simulation with I/O forcing or software simulators |
| **Integration test** | Interaction between modules, sequences, HMI, and interfaces | Simulation or emulated field devices |
| **Code review** | Static inspection against standards | Checklist-based peer review |
| **FAT** | Complete system with simulated process | Test procedures derived from the FDS |
| **SAT** | Installed system with real equipment | Point-to-point and functional tests |
| **Regression test** | After any change | Re-run affected tests plus a core set |

**Representative unit test table for `FB_Motor`:**

| Test ID | Condition | Stimulus | Expected result |
| --- | --- | --- | --- |
| UT-MTR-01 | Auto, permissive TRUE | `ReqStart` = TRUE | `StartCmd` = TRUE |
| UT-MTR-02 | Auto, permissive FALSE | `ReqStart` = TRUE | `StartCmd` = FALSE, `Sts_BlockedBy` identifies the permissive |
| UT-MTR-03 | Running | `Interlock` = TRUE | `StartCmd` = FALSE, fault latched per configuration |
| UT-MTR-04 | `StartCmd` TRUE, `RunFb` FALSE | Wait longer than `Cfg_StartTimeout` | `Alm_FailToStart` = TRUE, `StartCmd` = FALSE |
| UT-MTR-05 | Latched fault, cause cleared | `Cmd_Reset` pulse | Fault cleared, motor idle |
| UT-MTR-06 | `OverloadOK` = FALSE (open wire) | None | Treated as tripped, `Alm_Overload` = TRUE |

**Coverage measures.** Test planning can track the proportion of requirements and interface cases covered:

$$C_{\text{req}} = \frac{N_{\text{requirements with at least one test}}}{N_{\text{requirements}}} \times 100\,\%$$

[Inference] Statement or branch coverage tools are not available for all PLC platforms, so requirement-based and interface-based coverage is commonly used instead.

**Simulation.** Simulation of field devices, either through the vendor's simulation tool or through simulation blocks inside the controller, allows most functional behavior to be exercised before hardware is available. Simulation code must be clearly separated and removable, so it cannot reach production. Simulated behavior may differ from real equipment, so site acceptance testing remains necessary.

### Worked Example: Lift Station Software Design Excerpt

The following illustrates style and structure. It is not a complete or site-specific specification, and all values are examples.

**Example**

```markdown
#### 5.7 Pump Equipment Module (FB_Pump)

SW-EM-001  Each pump (P-101, P-102) shall be an instance of FB_Pump with a
           UDT_Motor structure. [FS-PMP-001]
SW-EM-002  FB_Pump shall support Local, Manual, and Auto modes as defined in
           FDS 5.2.2, with mode status reported in Sts_Auto and Sts_Local.
SW-EM-003  FB_Pump shall enforce the minimum off time (Cfg_MinOffTime,
           default 120 s) before accepting a start request. [FS-PMP-006]
SW-EM-004  FB_Pump shall set Alm_FailToStart and remove StartCmd if RunFb is
           not TRUE within Cfg_StartTimeout (default 5 s) of StartCmd.
           [FS-PMP-007]
SW-EM-005  FB_Pump shall generate StartCmd from a single code location.
SW-EM-006  FB_Pump shall present the reason for a rejected start in
           Sts_BlockedBy using the enumeration defined in Appendix B.

#### 5.8 Lead/Lag Coordination (FB_DutyStandby)

SW-DS-001  FB_DutyStandby shall select lead and lag pumps from the Sts_Ready
           status of each FB_Pump and the run-hour or alternation rule.
           [FS-PMP-005]
SW-DS-002  Lead/lag selection shall skip any pump that is not Ready or is in
           Local mode.
SW-DS-003  FB_DutyStandby shall issue only ReqStart / ReqStop requests; it
           shall not write any output directly.
SW-DS-004  Staggered starts shall be enforced by a start-delay timer
           (Par_StartStagger, default 10 s). [FS-PMP-009]

#### 5.12 Level Input Processing (FB_AnalogIn)

SW-AI-001  LIT-101 shall be processed by FB_AnalogIn with linear scaling
           0.0 to 5.0 m and a first-order filter (default 2 s).
SW-AI-002  FB_AnalogIn shall set Quality = BAD on under-range (below the
           configured threshold), over-range, or module open-wire diagnostic.
SW-AI-003  When Quality = BAD, FB_DutyStandby shall switch to float-based
           control per FDS requirement FS-PMP-008.
```

**Traceability (illustrative):**

| FDS requirement | SDS requirement | Design element | Unit test | FAT test |
| --- | --- | --- | --- | --- |
| FS-PMP-006 | SW-EM-003 | FB_Pump.MinOff | UT-MTR-07 | FAT-PMP-07 |
| FS-PMP-007 | SW-EM-004 | FB_Pump.StartSupervision | UT-MTR-04 | FAT-PMP-08 |
| FS-PMP-005 | SW-DS-001 | FB_DutyStandby.Alternation | UT-DS-02 | FAT-PMP-05 |
| FS-PMP-008 | SW-AI-003 | FB_AnalogIn.Quality, FB_DutyStandby.FloatMode | UT-AI-03 | FAT-PMP-11 |

### Traceability

A requirements traceability matrix links the chain from owner need to verification.

```mermaid
flowchart LR
    URS["URS ID"] --> FDS["FDS requirement ID"]
    FDS --> SDS["SDS design element"]
    SDS --> CODE["Code block / UDT / routine"]
    CODE --> UT["Unit / module test"]
    SDS --> FAT["FAT test"]
    FDS --> SAT["SAT test"]
```

Bidirectional checks should confirm that **no FDS requirement lacks a design element**, **no design element lacks a source requirement**, and **every design element has a verification method**.

### Software Design Specification Representation Techniques

| Technique | Best for | Strengths | Limitations |
| --- | --- | --- | --- |
| **Block / layered diagrams** | Overall architecture | Quick understanding | No behavioral detail |
| **Interface tables** | Function block and module definitions | Precise, reviewable, and directly testable | Do not show behavior |
| **State diagrams** | Sequences and mode logic | Show all states and transitions | Large systems require hierarchical grouping |
| **Sequence diagrams** | Interface handshakes and message flow | Show timing and ordering between parties | Not suitable for continuous logic |
| **Data model tables / UDT listings** | Tag structure | Exact definitions | Dense for large systems |
| **Pseudocode / structured text excerpts** | Algorithms and key patterns | Clarifies intent | Risk of duplicating code and drifting out of sync |
| **Flowcharts** | Decision logic | Visual clarity | Unwieldy at scale |
| **Cause-and-effect matrices** | Trip and interlock logic | Compact, bidirectional review | Cannot express sequences |

### Tools and Practices

- **PLC engineering environments** provide libraries, UDTs, cross-reference tools, simulation, and comparison features.
- **Version control systems** (for example, Git with text-exportable project formats, or vendor-integrated change management) provide history and reviews. [Inference] Support for diffing proprietary project files varies, and some platforms offer text-based export formats that improve diff and review.
- **Static analysis and rule checkers** (vendor or third-party) can enforce naming and complexity rules on supported platforms.
- **Code generators and import scripts** create tags, UDT instances, and HMI bindings from structured data such as the I/O list, reducing manual repetition.
- **Simulation and virtual commissioning tools** allow software testing before hardware and process availability.
- **Requirements management tools** support traceability from requirement to design to test.
- **Document control systems** manage SDS revisions and approvals.

### Industry Variations

| Context | Emphasis in the SDS |
| --- | --- |
| **Discrete / machine control** | Fast tasks, motion and axis control structure, PackML states, safety program separation, fault recovery and jog modes |
| **Process control** | Control module and loop libraries, interlock layers, startup and shutdown sequences, alarm structure |
| **Batch** | ISA-88 equipment and procedural models, phase interfaces, recipe handling |
| **Water / wastewater** | Duty/standby logic, remote telemetry, communication-loss handling, power-failure restart |
| **Building automation** | Standard sequences of operation, schedule and setpoint management, protocol gateways |
| **Regulated (GAMP 5)** | Formal design reviews, risk-based testing, audit trail, strict version and change control |
| **Brownfield / migration** | Legacy code analysis, behavior preservation, phased cutover, address and tag mapping |

### Development and Review Process

```mermaid
flowchart TD
    A["1. Gather inputs: FDS, I/O list, HDS, standards, library catalog"] --> B["2. Define architecture, task model, and data model"]
    B --> C["3. Define naming, coding, and library standards"]
    C --> D["4. Design equipment modules and sequences against FDS"]
    D --> E["5. Define interfaces, alarms, diagnostics, and restart behavior"]
    E --> F["6. Draft SDS and traceability matrix"]
    F --> G["7. Peer and stakeholder review"]
    G --> H{"Comments resolved?"}
    H -- "No" --> D
    H -- "Yes" --> I["8. Approve and baseline"]
    I --> J["9. Implement and test per SDS"]
    J --> K["10. Change control during build and commissioning"]
    K --> L["11. Update to as-built at handover"]
```

Recommended practices:

1. **Review the SDS with the people who will program, test, operate, and maintain the system**, not only with its author.
2. **Prototype risky design elements early**, such as communications with unfamiliar devices, performance-critical tasks, or novel libraries.
3. **Write interface tables first**, since they are the contract between modules and between programmers.
4. **Keep the SDS and code synchronized.** Design changes must update the SDS, and code changes that alter design must go through change control.
5. **Avoid duplicating the FDS.** Reference requirement IDs.
6. **Record design decisions and rationale**, including rejected alternatives, so later maintainers understand why.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Programming starts without an agreed architecture | Inconsistent code, rework, difficult maintenance | Approve the SDS (at least architecture, data model, and standards) before bulk programming |
| Duplicating FDS content in the SDS | Documents diverge | Reference FDS IDs and describe only the design response |
| Sequence logic writes outputs directly | Bypassed interlocks and conflicting writers | Sequences issue requests; equipment modules own outputs |
| Multiple writers to the same tag | Unpredictable values | Enforce the single-writer rule and check by cross-reference |
| No defined interface for blocks | Integration errors | Interface tables for every reusable block |
| Unversioned or uncontrolled libraries | Silent behavior changes across instances | Versioned libraries with release control |
| Magic numbers and hidden setpoints | Hard-to-maintain code and inconsistent values | Named constants and a parameter table |
| Poor data coherency across tasks | Partially updated values and glitches | Defined data exchange mechanism between tasks |
| Scan time not budgeted | Overruns and watchdog faults | Task budget and measured utilization |
| Bad quality and communication loss unhandled | Unpredictable response to failures | Standard quality and heartbeat handling |
| Restart behavior left to default | Surprises after power loss or download | Define and test initialization and restart |
| Online changes not recorded | Running code differs from the archived project | Strict online-change procedure and upload comparison |
| Simulation code left in production | Unintended behavior | Separate, removable simulation code with release check |
| Over-specified code-level detail | Document becomes a code copy and soon outdated | Specify architecture, interfaces, and rules, not statements |
| Safety logic mixed into standard code | Compromised safety integrity | Follow the SRS and separate safety program and I/O |
| HMI and PLC tag mismatches | Broken displays and wrong data | Generate HMI tags from the controller data model |
| No review or code-standard enforcement | Style drift, defects | Checklist-based code reviews and automated checks where available |

### Software Design Specification Quality Checklist

- [ ] Scope, references, assumptions, and document revisions are recorded.
- [ ] The architecture shows layers, modules, and their relationships.
- [ ] The development environment, platform, and firmware versions are recorded.
- [ ] The task model, priorities, and scan time budget are defined.
- [ ] A memory and resource budget with growth allowance is documented.
- [ ] The data model defines UDTs, data types, units, and persistence.
- [ ] Naming conventions are defined and consistent with the I/O list and HMI.
- [ ] Reusable blocks have interface tables, behavior descriptions, versions, and tests.
- [ ] Equipment modules own mode handling, interlocks, feedback supervision, and outputs.
- [ ] Sequences use a defined pattern with timeouts, fault handling, and safe states.
- [ ] Command arbitration and access control rules are defined.
- [ ] Interlock and trip logic implementation matches the FDS and C&E matrices.
- [ ] Analog processing covers scaling, quality, filtering, and bad-PV handling.
- [ ] Alarm generation, suppression, timestamping, and first-out are defined.
- [ ] Error handling, diagnostics, heartbeat, and watchdog behavior are specified.
- [ ] Startup, shutdown, restart, and retentive data behavior are defined.
- [ ] All interfaces list data maps, scaling, update rate, handshake, and loss-of-communication behavior.
- [ ] Safety-related software references the SRS and is segregated from standard logic.
- [ ] Security and access control measures are specified.
- [ ] HMI/SCADA design covers tags, faceplates, navigation, alarms, and trends.
- [ ] Coding standards are defined and enforceable by review.
- [ ] Version control, release, backup, and online-change procedures are defined.
- [ ] The testing strategy covers unit, integration, FAT, SAT, and regression.
- [ ] Traceability exists from URS and FDS through design to tests.
- [ ] Review by programming, control, operations, maintenance, test, and safety personnel is recorded.
- [ ] Revision history and approvals are recorded, and an as-built update is planned.

**Conclusion**

A Software Design Specification defines how PLC and HMI/SCADA software is architected so that the functional requirements are implemented consistently, tested thoroughly, and maintained over the system's life. Its strength lies in a layered architecture, a clear task and data model, reusable and well-specified libraries, equipment modules that own interlocks and outputs, standard state-machine and alarm patterns, defined interfaces and restart behavior, enforceable coding standards, controlled versioning, and a testing strategy tied to requirement traceability. When it references the FDS rather than duplicating it, is reviewed by those who will build and maintain the software, and is kept in step with the code through change control and an as-built update, the SDS reduces rework, shortens commissioning, and gives future engineers a dependable guide to the delivered system.

**Related Topics**

- Functional Design Specification structure and requirement traceability
- Hardware Design Specification and controller platform selection
- IEC 61131-3 programming languages and program organization units
- Function block and equipment module library design
- User-defined types and tag database architecture
- State-machine patterns, SFC, and GRAFCET
- ISA-88 batch modeling and PackML state models
- Alarm philosophy and implementation (ISA-18.2)
- HMI design and faceplate standards (ISA-101)
- Interlock, permissive, and cause-and-effect matrix implementation
- Functional safety software requirements (IEC 61511, IEC 61508)
- Version control, change management, and as-built documentation
- Simulation, virtual commissioning, and FAT/SAT test development
- PLC cybersecurity and access control (ISA/IEC 62443)