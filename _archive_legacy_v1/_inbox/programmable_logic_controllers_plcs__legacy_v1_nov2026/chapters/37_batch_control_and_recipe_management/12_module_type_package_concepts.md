## Module Type Package Concepts


### Overview

A **Module Type Package (MTP)** is a vendor-neutral, machine-readable description of a process module, such as a skid, package unit, or modular process unit. It lets a higher-level system integrate that module with minimal custom engineering. In modular plants the module is called a **Process Equipment Assembly (PEA)**. The higher-level system is the **Process Orchestration Layer (POL)**, usually a DCS, batch system, or MES. The PEA keeps its own controller, interlocks, and safe-state logic, and it exposes its functions as **services** over OPC UA. The MTP file tells the POL what the module offers: services and their parameters, operator-interface objects, alarms, diagnostics, and communication addresses.

In a PLC-based batch environment, an MTP-enabled PEA is a packaged equipment phase provider. Its **services** are standardized equipment phases, and the POL's recipe engine sequences those services. This topic covers the architecture, standards context, MTP contents, data assemblies, the service state model and command handling, implementing a PEA in a PLC, engineering workflow, orchestration, runtime communication, alarms and HMI, batch concerns (holds, materials, records, equipment status), recovery, security, certification, versioning, failure handling, and validation.

### Foundational Concepts

#### ISA-88 Refresher

ISA-88 (IEC 61512) models a process physically (Enterprise, Site, Area, Process Cell, Unit, Equipment Module, Control Module) and procedurally (Procedure, Unit Procedure, Operation, Phase). A **phase** is the lowest procedural element, implemented in controller code with a state model. The **recipe procedure** (what to do) belongs to the batch layer, and **equipment control** (how to do it) belongs to the controller. The phase is the boundary between them. MTP applies this separation at module level: the POL owns the procedure above the service, and the PEA owns everything inside it.

#### Key Terms

| Term | Meaning |
| --- | --- |
| MTP | Module Type Package: the machine-readable, manufacturer-independent description of a PEA, delivered as a package file |
| PEA | Process Equipment Assembly: the physical module with its own control system and OPC UA server |
| POL | Process Orchestration Layer: the superordinate system that imports MTP files, orchestrates services, and provides the operator interface |
| Service | A process-oriented function of a PEA (for example, dosing, heating, filtration, cleaning) with a standardized state model |
| Procedure | A selectable mode of a service (for example, Dosing by mass or by volume) |
| Data assembly | A standardized, typed group of OPC UA variables representing a device, parameter, indicator, or controller |
| Service parameter | A value given to or reported by a service (configuration, procedure, process value in/out, report) |
| Operation mode | Who may command an object: Offline, Operator, or Automatic |
| Source mode | In Automatic, whether commands come from the internal PEA logic or the external POL |
| Module type vs. instance | The MTP describes a module *type*; the plant engineering creates *instances* of it |
| Plug and produce | Integrating a module by importing its MTP, with little or no manual interface engineering |
| Self-completing service | A service that ends by itself when its task is done, as opposed to one that runs until commanded |
| Orchestration | Sequencing of service calls across modules according to a recipe |
| WQC | Worst Quality Code: the quality/validity indicator attached to data assembly values |

#### What an MTP Is and Is Not

| In scope | Out of scope |
| --- | --- |
| Interface to services, states, commands, and parameters | The recipe or product knowledge of the plant |
| Description of operator-interface objects and their data links | Control logic inside the module |
| Alarm, diagnostic, and communication descriptions | Safety instrumented functions (they stay in the module's safety system) |
| Module metadata (type, version, documentation references) | Plant-wide scheduling, ERP integration, and genealogy |

**Key Points**

- The MTP is an interface description. It does not execute anything, and the PEA keeps full responsibility for local interlocks and safe states.
- The POL never reaches into devices. It writes only the standardized command, mode, procedure, and parameter variables of the defined interface objects.
- Standardization is at the *application* level (services, states, parameters), not merely at the protocol level. OPC UA alone gives connectivity but not a common meaning.

### Standards, Governance, and Versions

| Item | Role |
| --- | --- |
| VDI/VDE/NAMUR 2658 | The original German guideline series that defined MTP |
| MTP Specification 2.0 | PROFIBUS & PROFINET International (PI) published MTP Specification 2.0 in January 2026. It is intended as a consistent document set that succeeds VDI/VDE/NAMUR 2658, written in the wording style of IEC documents. |
| Profiles in 2.0 | The 2.0 work introduced profiles, an approach used in other PI technologies, to reduce implementation complexity. |
| IEC 63280 | PI aims to establish MTP as the international IEC 63280 standard. [Unverified] Confirm the current publication status and edition before citing it in project documents. |
| NAMUR documents (for example NE 185 PEA qualification, NE 187 POL requirements) | NAMUR work includes recommendations on PEA qualification and on requirements for the POL. |
| OPC UA (IEC 62541) | The runtime communication technology |
| AutomationML (IEC 62714) | Engineering data exchange format used for the MTP file [Inference: verify the exact file structure for the specification version you target] |
| ISA-88 / ISA-95 | Batch and enterprise-integration models used by the POL for recipes and scheduling [2026 03 20 MTP One Pager EN +4](https://www.spiratec.com/wp-content/uploads/2026_03_20-MTP-One-Pager_EN.pdf) |

When an MTP file is imported into the POL, offline service engineering and the OPC UA communication configuration are performed; where batch engineering applies, ISA-88 is used. PI also manages the MTP rights, certification of MTP products, and marketing. [controleng](https://www.controleng.com/?p=120242)[profibus](https://www.profibus.com/technologies/mtp)

[Unverified] Document part numbers, numeric codes, attribute names, and profile definitions differ between the VDI/VDE/NAMUR 2658 series and MTP Specification 2.0. The examples below use widely documented names and values. Verify every identifier against the specification edition your POL and PEA vendors claim.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" role="img" aria-label="MTP Architecture (svg_diagram)">
<title>MTP Architecture: POL and PEAs (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">MTP Architecture: POL and PEAs (svg_diagram)</text>
<rect x="40" y="44" width="700" height="116" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="56" y="64" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Process Orchestration Layer (POL)</text>
<rect x="56" y="76" width="150" height="66" rx="6" fill="none" stroke="currentColor" />
<text x="131" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Module Library</text>
<text x="131" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">(imported MTP files)</text>
<rect x="216" y="76" width="150" height="66" rx="6" fill="none" stroke="currentColor" />
<text x="291" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Plant Engineering</text>
<text x="291" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">(instances, topology)</text>
<rect x="376" y="76" width="150" height="66" rx="6" fill="none" stroke="currentColor" />
<text x="451" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Recipe / Batch Engine</text>
<text x="451" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">(service orchestration)</text>
<rect x="536" y="76" width="190" height="66" rx="6" fill="none" stroke="currentColor" />
<text x="631" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">HMI, Alarms, Diagnostics</text>
<text x="631" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">(generated from MTP)</text>
<rect x="40" y="190" width="700" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="390" y="217" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">OPC UA runtime: one client session per PEA (commands, parameters, states, alarms)</text>
<line x1="140" y1="160" x2="140" y2="188" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<line x1="390" y1="160" x2="390" y2="188" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<line x1="640" y1="160" x2="640" y2="188" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<line x1="140" y1="234" x2="140" y2="262" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<line x1="390" y1="234" x2="390" y2="262" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<line x1="640" y1="234" x2="640" y2="262" stroke="currentColor" stroke-width="2" marker-start="url(#arrMtp)" marker-end="url(#arrMtp)" />
<rect x="40" y="264" width="200" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">PEA A: Feed Module</text>
<text x="140" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">OPC UA server</text>
<text x="140" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Services + data assemblies</text>
<text x="140" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Module control and interlocks</text>
<text x="140" y="372" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Own safe-state logic</text>
<rect x="290" y="264" width="200" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">PEA B: Reactor Module</text>
<text x="390" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">OPC UA server</text>
<text x="390" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Services + data assemblies</text>
<text x="390" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Module control and interlocks</text>
<text x="390" y="372" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Own safe-state logic</text>
<rect x="540" y="264" width="200" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">PEA C: Filtration Module</text>
<text x="640" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">OPC UA server</text>
<text x="640" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Services + data assemblies</text>
<text x="640" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Module control and interlocks</text>
<text x="640" y="372" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Own safe-state logic</text>
<rect x="40" y="414" width="700" height="28" rx="6" fill="none" stroke="currentColor" />
<text x="390" y="433" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Field devices: valves, pumps, scales, transmitters (inside each PEA)</text>
<path d="M 40 330 L 20 330 L 20 108 L 38 108" fill="none" stroke="currentColor" stroke-dasharray="5 4" marker-end="url(#arrMtp)" />
<text x="20" y="462" font-family="sans-serif" font-size="11" fill="currentColor">Dashed path (offline engineering): each PEA vendor exports an MTP file that is imported into the POL module library.</text>
</svg>

#### Responsibilities

| Layer | Responsibility |
| --- | --- |
| POL | Module library, plant engineering, recipes and scheduling, orchestration, operator interface, plant-level alarm handling, records |
| Communication | OPC UA sessions, subscriptions, status codes, security |
| PEA control | Service state machines, parameters, interlocks, device control, local safe state, local operation |
| Field | Instruments and actuators |

#### Mapping to ISA-88

| ISA-88 Concept | MTP Counterpart |
| --- | --- |
| Unit or equipment module | PEA (or a service-providing portion of it) |
| Equipment phase | Service (with one or more procedures) |
| Phase state model | Service state machine |
| Phase input/output/report parameters | Procedure parameters, process values in/out, report values |
| Control module | Data assembly (valve, drive, sensor, controller) |
| Control recipe step | Service call in the POL recipe |
| Equipment arbitration | POL reservation of PEAs, with mode and ownership checks at the PEA |

The mapping is conceptual. State names, state counts, and transition rules differ slightly from the generic ISA-88 phase model, so a POL must implement the MTP model rather than assume the generic one.

### Contents of an MTP

#### Facets

The MTP describes a process module independently of the manufacturer, with facets for HMI, process control, maintenance and diagnostics, safety and security, and alarm management. [profibus](https://www.profibus.com/technologies/mtp)

| Facet | Content | Used By |
| --- | --- | --- |
| Process control (services) | Services, procedures, parameters, state and command interface | Recipe engine |
| HMI | Pictures or P&ID-style views, object positions, links from each graphic object to a data assembly | Generated operator displays |
| Alarm management | Monitoring data assemblies, limits, priorities, alarm texts | Alarm system |
| Maintenance and diagnostics | Health and diagnostic indicators, maintenance-related counters and states | Asset and maintenance tools |
| Safety and security | Documented safety-related behavior, security expectations, and module responsibilities | Engineering review, qualification |
| Communication | OPC UA endpoint, namespace, node identifiers for each data assembly attribute | Communication configuration |

#### Package Contents

An MTP is delivered as a single package file, typically one engineering file in AutomationML (CAEX) format plus referenced resources such as HMI images [Inference: the exact container and extension depend on the specification edition]. It contains:

1. **Module metadata:** manufacturer, module type, MTP version, description.
2. **Communication description:** OPC UA server address model and a list of node identifiers.
3. **Instance hierarchy:** the data assemblies the module exposes, each with its type and the node identifiers of its attributes.
4. **Service description:** services, procedures, and the parameters of each.
5. **HMI description:** visual objects with references to data assemblies.
6. **Text and source lists:** alarm texts, enumerations, and mapped signal sources.

#### Type vs. Instance

The MTP describes a **module type**. When the POL engineer places the module in the plant, an **instance** is created and bound to an actual OPC UA endpoint. Several instances of one type share one MTP. Changing the logic of a module type requires a new MTP version, and every instance must be re-imported or re-validated against it.

### Data Assemblies

A **data assembly** is a standardized set of OPC UA variables with defined names, data types, and semantics. Because each type behaves the same in every PEA, the POL can generate faceplates and logic from the type alone.

| Category | Examples | Purpose |
| --- | --- | --- |
| Indicators (views) | Analog, binary, integer, and string views | Read-only process values with scale, units, and quality |
| Operator-settable values | Analog, binary, and integer manual-value objects | Values set by operator or automation with mode handling |
| Active elements | Valves (binary, monitored, analog), drives (binary, analog), controllers | Commandable devices with operation and source modes |
| Monitoring | Analog, binary, and integer limit monitors | Alarm and warning generation |
| Service parameters | Analog, binary, integer, and string service parameters | Parameters of a service or procedure |
| Service control | Service control object | Commands, state, procedure, and enabling of a service |
| Diagnostic | Health state and diagnostic objects | Maintenance-oriented state |

The names above are descriptive. The standardized identifiers (and their exact attribute lists) come from the specification. Controller vendors, for example Beckhoff, ship function block libraries that implement these interface types and expose them in a compliant way over OPC UA. [beckhoff](https://www.beckhoff.com/fr-fr/products/automation/twincat/texxxx-twincat-3-engineering/te8400.html)[beckhoff](https://www.beckhoff.com/tf8400)

#### Common Attributes

| Attribute | Meaning |
| --- | --- |
| Tag name, description | Identification shown in the POL |
| WQC | Worst Quality Code: validity of the value and its sources. A Bad value must be treated as unknown |
| Value and scale | Process value with unit and scaling limits |
| OSLevel | Operator station level or access level needed for operator actions |
| State/Mode variables | Current operation or source mode, with request variables for each source |

#### Operation Modes and Source Modes

Active objects and services accept commands only from the source that is currently permitted.

| Mode | Behavior |
| --- | --- |
| Offline | No source may command the object; it stays in a defined condition |
| Operator | Only operator commands are processed (local or through the POL HMI) |
| Automatic, internal source | Only the PEA's own logic commands the object |
| Automatic, external source | Only the POL's commands are processed |

Requests from non-permitted sources are ignored. The object publishes its actual mode so every participant sees who is in control.

#### Two-Step Parameter Application

A service parameter applies a new value in two steps: the value is first prepared through the operator, internal, or external value input (limited by the parameter's range), and then applied through a separate apply request that depends on the service mode. The actual output value follows the requested value only after a successful apply. This prevents half-written or out-of-range values from reaching a running process, and the POL can read back the prepared value before it triggers the apply. [beckhoff](https://infosys.beckhoff.com/content/1033/tf8400_tc3_mtp_runtime/15139578507.html)

**Key Points**

- Treat any value with Bad or Uncertain quality as unknown, never as zero or FALSE.
- Mode and source handling are explicit in the interface, so a local operator can take a module away from the POL without ambiguity.
- Because objects are typed, an HMI for a PEA can be generated rather than hand-drawn.

### Services, Procedures, and Parameters

#### Service Structure

A service has a service control object plus parameter objects. A service may offer several procedures, and exactly one is active for a given execution.

| Element | Description |
| --- | --- |
| Service control | Command variables per source, current state, enabled commands, requested and current procedure |
| Procedures | Alternative variants of the service. One may be marked as default, and each may be self-completing |
| Configuration parameters | Service-level settings that apply independently of the procedure, set before start |
| Procedure parameters | Inputs of the selected procedure (targets, tolerances) |
| Process values in | Continuous inputs adjustable during execution (for example, a flow setpoint) |
| Process values out | Continuous outputs and measurements published during execution |
| Report values | Results captured for the record (final mass, duration, maximum temperature) |
| Operator interaction | Question and answer identifiers for prompting the operator through the POL |

#### Service State Model

The service state machine is related to the ISA-88 and PackML state models. It has **waiting states** (stable, wait for a command) and **acting states** (logic runs and ends by a completion condition).

| State | Type | Numeric Code (bit-coded) |
| --- | --- | --- |
| Undefined | Waiting | 1 |
| Idle | Waiting | 2 |
| Starting | Acting | 4 |
| Execute | Acting | 8 |
| Completing | Acting | 16 |
| Completed | Waiting | 32 |
| Resuming | Acting | 64 |
| Paused | Waiting | 128 |
| Pausing | Acting | 256 |
| Holding | Acting | 512 |
| Held | Waiting | 1024 |
| Unholding | Acting | 2048 |
| Stopping | Acting | 4096 |
| Stopped | Waiting | 8192 |
| Aborting | Acting | 16384 |
| Aborted | Waiting | 32768 |
| Resetting | Acting | 65536 |

| Command | Numeric Code |
| --- | --- |
| Reset | 1 |
| Start | 2 |
| Stop | 4 |
| Hold | 8 |
| Unhold | 16 |
| Pause | 32 |
| Resume | 64 |
| Restart | 128 |
| Abort | 256 |
| Complete | 512 |

[Unverified] These bit-coded values follow the widely documented VDI/VDE/NAMUR 2658 interface. Confirm them against the specification edition you implement.

Because state and command codes are bit-coded, the PEA can publish a single **enabled-commands mask** whose set bits tell the POL which commands are valid right now.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting : Start
    Starting --> Execute : Starting logic done
    Execute --> Completing : Complete or self-completion
    Completing --> Completed : Completing logic done
    Completed --> Resetting : Reset
    Resetting --> Idle : Resetting logic done
    Execute --> Pausing : Pause
    Pausing --> Paused : Pausing logic done
    Paused --> Resuming : Resume
    Resuming --> Execute : Resuming logic done
    Execute --> Holding : Hold or exception
    Holding --> Held : Holding logic done
    Held --> Unholding : Unhold
    Unholding --> Execute : Unholding logic done
    Held --> Starting : Restart
    Paused --> Starting : Restart
    Execute --> Stopping : Stop
    Held --> Stopping : Stop
    Paused --> Stopping : Stop
    Stopping --> Stopped : Stopping logic done
    Stopped --> Resetting : Reset
    Execute --> Aborting : Abort
    Starting --> Aborting : Abort
    Holding --> Aborting : Abort
    Held --> Aborting : Abort
    Stopping --> Aborting : Abort
    Aborting --> Aborted : Aborting logic done
    Aborted --> Resetting : Reset
```

The diagram shows the principal transitions. The full permitted transition set is defined in the specification and may differ in detail between editions.

**Key Points**

- **Abort has priority.** It is accepted from nearly every non-terminal state, because an abnormal condition can need immediate action.
- **Hold** keeps the position within the service so execution can continue. **Stop** ends execution in an orderly way and requires a reset before the next start.
- Every acting state needs a **completion condition and a timeout** in the PEA logic. A service stuck in an acting state blocks the entire plant orchestration.
- **Self-completing services** go from Execute to Completing on their own. **Continuous services** (for example, temperature control) stay in Execute until the POL commands Complete or Stop.
- The POL decides *what* to command. The PEA decides *whether* the command is valid and how to execute it safely.

#### Command Handshake Pattern

The command variable of each source is written by the commander, **consumed** by the service control object (which resets the variable to zero), and answered by changes in the current-state and enabled-command variables. A command that is not enabled in the current state is not executed. [Inference] Because a subscription can coalesce fast changes, the POL should confirm an executed command by observing the resulting state change, not by watching the command variable return to zero.

### Implementing a PEA Service in a PLC

The following IEC 61131-3 Structured Text sketch implements the *concepts* of a service control object: mode and source arbitration, enabled-command mask, command consumption, and the acting-state sequencing driven by completion flags from the module's application logic. It is **not** a conformant implementation. Production PEAs should use a vendor MTP library that generates the OPC UA mapping, node identifiers, and MTP file. Data types, bit operations on `DWORD`, and `VAR_IN_OUT` handling vary by platform.

**Example**

```iecst
FUNCTION_BLOCK FB_ServiceControl
VAR_INPUT
    OpModeAct      : INT;        // 0=Offline 1=Operator 2=Automatic
    SrcExtAct      : BOOL;       // Automatic mode: TRUE=POL commands, FALSE=internal logic
    ProcReq        : DINT;       // Procedure requested; applied on Start
    SelfCompleting : BOOL;
    // Completion flags from the application logic for each acting state
    StartingDone   : BOOL;
    ExecDone       : BOOL;       // Task finished (used if self-completing)
    CompletingDone : BOOL;
    HoldingDone    : BOOL;
    UnholdingDone  : BOOL;
    PausingDone    : BOOL;
    ResumingDone   : BOOL;
    StoppingDone   : BOOL;
    AbortingDone   : BOOL;
    ResettingDone  : BOOL;
    ExcHold        : BOOL;       // Application exception requesting a hold
    ExcAbort       : BOOL;       // Application exception requesting an abort
END_VAR
VAR_IN_OUT
    CmdOp  : DWORD;              // Written by operator; consumed here
    CmdInt : DWORD;              // Written by internal logic; consumed here
    CmdExt : DWORD;              // Written by the POL over OPC UA; consumed here
END_VAR
VAR_OUTPUT
    StateCur    : DWORD;         // Bit-coded state
    CmdEn       : DWORD;         // Bit mask of currently enabled commands
    ProcCur     : DINT;          // Procedure in use
    Rejected    : BOOL;          // One-scan pulse when a command was not enabled
    RejectedCmd : DWORD;
END_VAR
VAR CONSTANT
    S_UNDEF : DWORD := 1;     S_IDLE  : DWORD := 2;      S_STARTING : DWORD := 4;
    S_EXEC  : DWORD := 8;     S_COMPLETING : DWORD := 16; S_COMPLETED : DWORD := 32;
    S_RESUMING : DWORD := 64; S_PAUSED : DWORD := 128;   S_PAUSING : DWORD := 256;
    S_HOLDING : DWORD := 512; S_HELD : DWORD := 1024;    S_UNHOLDING : DWORD := 2048;
    S_STOPPING : DWORD := 4096; S_STOPPED : DWORD := 8192;
    S_ABORTING : DWORD := 16384; S_ABORTED : DWORD := 32768; S_RESETTING : DWORD := 65536;

    C_RESET : DWORD := 1;   C_START : DWORD := 2;   C_STOP : DWORD := 4;
    C_HOLD  : DWORD := 8;   C_UNHOLD : DWORD := 16; C_PAUSE : DWORD := 32;
    C_RESUME : DWORD := 64; C_RESTART : DWORD := 128; C_ABORT : DWORD := 256;
    C_COMPLETE : DWORD := 512;
END_VAR
VAR RETAIN
    State : DWORD := 2;            // Idle; retained so a restart can be detected and handled
END_VAR
VAR
    cmd : DWORD;
END_VAR

Rejected := FALSE;

// 1. Enabled commands depend only on the state (simplified)
CASE State OF
    S_IDLE:      CmdEn := C_START;
    S_STARTING:  CmdEn := C_STOP OR C_ABORT;
    S_EXEC:      CmdEn := C_STOP OR C_ABORT OR C_HOLD OR C_PAUSE;
                 IF NOT SelfCompleting THEN CmdEn := CmdEn OR C_COMPLETE; END_IF;
    S_COMPLETED: CmdEn := C_RESET OR C_ABORT;
    S_HELD:      CmdEn := C_UNHOLD OR C_RESTART OR C_STOP OR C_ABORT;
    S_PAUSED:    CmdEn := C_RESUME OR C_RESTART OR C_STOP OR C_ABORT;
    S_STOPPED:   CmdEn := C_RESET OR C_ABORT;
    S_ABORTED:   CmdEn := C_RESET;
    ELSE         CmdEn := C_ABORT;           // Acting states: only abort
END_CASE;
IF OpModeAct = 0 THEN CmdEn := 0; END_IF;     // Offline: nothing accepted

// 2. Take the command from the permitted source only; discard the others
cmd := 0;
IF OpModeAct = 1 THEN
    cmd := CmdOp;
ELSIF OpModeAct = 2 AND SrcExtAct THEN
    cmd := CmdExt;
ELSIF OpModeAct = 2 AND NOT SrcExtAct THEN
    cmd := CmdInt;
END_IF;
CmdOp := 0;  CmdInt := 0;  CmdExt := 0;       // Consume every source each scan

// 3. Exceptions from the application logic
IF ExcAbort AND State <> S_ABORTING AND State <> S_ABORTED AND State <> S_IDLE THEN
    State := S_ABORTING;
ELSIF ExcHold AND State = S_EXEC THEN
    State := S_HOLDING;
END_IF;

// 4. Command execution
IF cmd <> 0 THEN
    IF (cmd AND CmdEn) <> 0 THEN
        CASE cmd OF
            C_START:    ProcCur := ProcReq;  State := S_STARTING;
            C_RESTART:  State := S_STARTING;
            C_COMPLETE: State := S_COMPLETING;
            C_HOLD:     State := S_HOLDING;
            C_UNHOLD:   State := S_UNHOLDING;
            C_PAUSE:    State := S_PAUSING;
            C_RESUME:   State := S_RESUMING;
            C_STOP:     State := S_STOPPING;
            C_ABORT:    State := S_ABORTING;
            C_RESET:    State := S_RESETTING;
        END_CASE;
    ELSE
        Rejected := TRUE;  RejectedCmd := cmd;
    END_IF;
END_IF;

// 5. Acting states end through the application's completion flags
CASE State OF
    S_STARTING:   IF StartingDone   THEN State := S_EXEC;      END_IF;
    S_EXEC:       IF SelfCompleting AND ExecDone THEN State := S_COMPLETING; END_IF;
    S_COMPLETING: IF CompletingDone THEN State := S_COMPLETED; END_IF;
    S_HOLDING:    IF HoldingDone    THEN State := S_HELD;      END_IF;
    S_UNHOLDING:  IF UnholdingDone  THEN State := S_EXEC;      END_IF;
    S_PAUSING:    IF PausingDone    THEN State := S_PAUSED;    END_IF;
    S_RESUMING:   IF ResumingDone   THEN State := S_EXEC;      END_IF;
    S_STOPPING:   IF StoppingDone   THEN State := S_STOPPED;   END_IF;
    S_ABORTING:   IF AbortingDone   THEN State := S_ABORTED;   END_IF;
    S_RESETTING:  IF ResettingDone  THEN State := S_IDLE;      END_IF;
END_CASE;

StateCur := State;
```

Usage in a heating service with two procedures:

```iecst
// Application logic reads the service state and procedure; it never receives raw commands
Heat_Svc(OpModeAct := Svc_OpMode, SrcExtAct := Svc_SrcExt, ProcReq := Svc_ProcReq_Ext,
         SelfCompleting := (Heat_Svc.ProcCur = 1),     // Procedure 1 heats to target, then completes
         StartingDone := Heat_PrecheckOK, ExecDone := Heat_AtTarget,
         CompletingDone := TRUE, HoldingDone := Heat_OutputsSafe, UnholdingDone := TRUE,
         PausingDone := Heat_OutputsSafe, ResumingDone := TRUE,
         StoppingDone := Heat_OutputsSafe, AbortingDone := Heat_OutputsSafe, ResettingDone := TRUE,
         ExcHold := Heat_ExcHold, ExcAbort := Heat_ExcAbort,
         CmdOp := Svc_CmdOp, CmdInt := Svc_CmdInt, CmdExt := Svc_CmdExt);

CASE Heat_Svc.StateCur OF
    8:  // Execute: run the active procedure
        CASE Heat_Svc.ProcCur OF
            1: Heat_Ctl_SP := Proc1_TargetTemp;          // Heat to target, self-completing
            2: Heat_Ctl_SP := PV_In_TempSP;              // Hold temperature at POL-adjustable setpoint
        END_CASE;
    512, 4096, 16384:                                    // Holding, Stopping, Aborting
        Heat_Enable := FALSE;                            // Defined module-specific safe state
END_CASE;
```

**Key Points**

- Commands from a non-permitted source are **consumed and ignored**, so a stale command cannot fire when the mode later changes.
- A command that is not enabled in the current state is **rejected and flagged**, never partially executed.
- Outputs are driven from the **state**, and acting-state completion is confirmed by **feedback** flags (for example, valve closed feedback), not by commands.
- The procedure is **latched at Start** (`ProcCur := ProcReq`), so edits to the requested procedure while running cannot change the active one.
- The state is retained for illustration. After a controller restart, active services should come up in a safe, held or aborted condition and never resume unattended, as with any equipment phase. Retention behavior varies by controller.
- A real implementation adds an escalation timer for each acting state, a communication supervision input, parameter apply handshakes, OPC UA variable mapping, and event records.

### Engineering Workflow

MTP separates engineering into two largely independent streams that meet at the MTP file.

```mermaid
flowchart TD
    PD["Process design: P&ID, required services and parameters"] --> SPEC["Module specification: functions, performance, interfaces"]
    SPEC --> ME["Module engineering at PEA vendor: control logic, services, data assemblies"]
    ME --> GEN["Generate MTP file and OPC UA configuration from engineering"]
    GEN --> QUAL["Module qualification: MTP vs. runtime consistency, FAT"]
    QUAL --> LIB["Import into POL module library"]
    LIB --> PLE["Plant engineering: instances, topology, process connections"]
    PLE --> REC["Recipe and orchestration engineering: service sequences"]
    REC --> COM["Commissioning: connect endpoints, verify services, SAT"]
    COM --> OPS["Operation: plug, produce, rearrange"]
    OPS -.->|"Module change"| ME
```

| Stage | Owner | Output |
| --- | --- | --- |
| Specification | Plant operator and module supplier | Required services, parameters, ranges, performance and availability |
| Module engineering | PEA vendor | PLC logic, OPC UA mapping, data assemblies, service definitions |
| MTP generation | PEA vendor, via engineering tool | MTP file with consistent node identifiers |
| Module qualification | Vendor and operator | Evidence that MTP and runtime agree |
| Plant engineering | System integrator or operator | Module instances, process topology, HMI placement |
| Orchestration | Process engineer | Recipes built from service calls |
| Commissioning | Operator and vendors | Verified endpoints, service tests, tuned parameters |

The customers of module manufacturers define the functions and services they want, while the manufacturers implement them and generate the MTP file for integration; the MTP can be obtained from the module's automation engineering with little effort. Several controller vendors integrate MTP generation into their engineering tools, for example TwinCAT MTP engineering, B&R's module designer workflow, and CODESYS-based generation. [www.profibus.com +3](https://www.profibus.com/technologies/mtp)

**Key Points**

- **Generate** the MTP from the same engineering source as the PLC logic. A hand-edited MTP drifts from the runtime and is the most common cause of integration failures.
- Treat the MTP file as a **controlled, versioned deliverable** with its own acceptance test.
- Specify the **service catalog** in procurement documents. If users do not require an MTP, suppliers will not deliver one.

#### Designing Services

| Guideline | Reason |
| --- | --- |
| Make services process-oriented (dose, heat, filter, clean), not device-oriented | The POL should orchestrate process functions and not valves |
| Keep each service self-contained: the PEA makes it safe and complete without the POL | Module autonomy and safe behavior on communication loss |
| Use procedures for variants of one function (by mass or by volume) | Reuse of one service with different internal logic |
| Choose self-completing for bounded tasks, continuous for control tasks | Clear end conditions for recipe steps |
| Expose targets and limits as parameters, not constants in PLC logic | Recipe flexibility without PLC changes |
| Publish results as report values at completion | Batch records and genealogy |
| Define the safe state of each service explicitly for Hold, Stop, and Abort | The POL cannot know module-specific hazards |

### Orchestration and Recipes

#### POL Side Behavior

The POL turns the MTP into a recipe-ready equipment model. A recipe step calls a service with a procedure and parameters. The step ends when the service reaches a target state (Completed for self-completing services, or a condition on process values for continuous ones).

1. **Reserve** the PEA for the batch (arbitration), and confirm that mode and ownership allow automatic operation.
2. **Verify readiness:** equipment status, calibration, and service state Idle.
3. **Write parameters** (value input), read them back, and **apply** them.
4. **Select the procedure** and wait until it is reflected as requested.
5. **Command Start** and watch the state change.
6. **Track** process values and alarms while Execute runs.
7. **Collect report values** at Completed and store them in the batch record.
8. **Command Reset** and release the PEA.

**Example**

A vendor-neutral orchestrated recipe fragment:

```yaml
recipe: SYRUP-BASE-A
version: "3.2"
steps:
  - id: S10
    module: FeedModule01
    service: Dosing
    procedure: DoseByMass
    parameters:
      Target_kg: 500.0
      Rate_kgh: 1200.0
      MaterialLot: "RM-A-1234"          # Bound at run time after verification
    wait_for: Completed
    capture_reports: [Actual_kg, Duration_s]
  - id: S20
    parallel:
      - module: ReactorModule02
        service: TempControl
        procedure: HoldAtSetpoint
        process_values_in: {TempSP_C: 80.0}
        wait_for: Execute                  # Continuous service; stays running
      - module: ReactorModule02
        service: Mixing
        procedure: Continuous
        parameters: {Speed_rpm: 120}
        wait_for: Execute
  - id: S30
    module: ReactorModule02
    service: TempControl
    command: Complete                      # End the continuous service when the hold time elapsed
    wait_for: Completed
on_exception:
  default: hold_batch_and_prompt_operator
```

A POL-side client sketch using OPC UA. The node identifiers come from the imported MTP file, and the attribute names follow the commonly documented service control interface. Verify them against your edition.

```python
import asyncio
from asyncua import Client, ua   # one open-source OPC UA client; APIs vary by version

STATE = {2: "Idle", 4: "Starting", 8: "Execute", 16: "Completing", 32: "Completed",
         512: "Holding", 1024: "Held", 4096: "Stopping", 8192: "Stopped",
         16384: "Aborting", 32768: "Aborted", 65536: "Resetting"}
CMD_START, CMD_RESET, CMD_ABORT = 2, 1, 256

class MtpService:
    def __init__(self, client, nodes):
        self.c, self.n = client, nodes            # nodes: dict of attribute name -> NodeId string

    def node(self, key):
        return self.c.get_node(self.n[key])

    async def state(self):
        return await self.node("StateCur").read_value()

    async def set_param(self, name, value, vtype):
        # Two-step: prepare the external value, read it back, then apply
        await self.node(f"{name}.VExt").write_value(value, vtype)
        back = await self.node(f"{name}.VExt").read_value()
        if abs(back - value) > 1e-6:
            raise RuntimeError(f"Read-back mismatch on {name}")
        await self.node(f"{name}.ApplyExt").write_value(True, ua.VariantType.Boolean)

    async def command(self, cmd):
        en = await self.node("CommandEn").read_value()
        if not (en & cmd):
            raise RuntimeError(f"Command {cmd} not enabled (mask {en})")
        await self.node("CommandExt").write_value(cmd, ua.VariantType.UInt32)

    async def wait_state(self, target, timeout=60.0):
        loop = asyncio.get_running_loop()
        end = loop.time() + timeout
        while loop.time() < end:
            s = await self.state()
            if s == target:
                return s
            if s in (32768, 8192) and target not in (32768, 8192):   # Aborted or Stopped unexpectedly
                raise RuntimeError(f"Service ended in {STATE.get(s, s)}")
            await asyncio.sleep(0.2)
        raise TimeoutError(f"Timeout waiting for state {target}")

async def run_dosing(url, nodes):
    async with Client(url=url) as client:
        svc = MtpService(client, nodes)
        if await svc.state() != 2:
            raise RuntimeError("Service not Idle")
        await svc.node("ProcedureExt").write_value(1, ua.VariantType.UInt32)   # DoseByMass
        await svc.set_param("Target", 500.0, ua.VariantType.Float)
        await svc.command(CMD_START)
        await svc.wait_state(32, timeout=900)                                  # Completed
        actual = await svc.node("Report.Actual_kg").read_value()
        print("Dosed", actual, "kg")
        await svc.command(CMD_RESET)
        await svc.wait_state(2)
```

```mermaid
sequenceDiagram
    participant POL as POL Recipe Engine
    participant PEA as PEA Service Control
    participant PH as Module Logic
    POL->>PEA: Write procedure and parameter values (external source)
    POL->>PEA: Read back values, then write apply
    POL->>PEA: Check CommandEn, write CommandExt = Start
    PEA->>PEA: Validate mode, source, state, enabled commands
    PEA->>PH: State Starting, procedure latched
    PH-->>PEA: Starting logic done
    PEA-->>POL: StateCur = Execute (subscription)
    PH-->>PEA: Task done (self-completing)
    PEA-->>POL: StateCur = Completed, report values published
    POL->>PEA: Write CommandExt = Reset
    PEA-->>POL: StateCur = Idle
```

**Output**

```text
06:02:10.112Z  B-2026-0431  FeedModule01   Dosing  PARAM   Target=500.0 kg  readback OK  APPLIED
06:02:10.190Z  B-2026-0431  FeedModule01   Dosing  PROC    DoseByMass
06:02:10.231Z  B-2026-0431  FeedModule01   Dosing  CMD     Start  (enabled mask=0x0002)
06:02:10.304Z  B-2026-0431  FeedModule01   Dosing  STATE   Idle -> Starting -> Execute
06:04:31.870Z  B-2026-0431  FeedModule01   Dosing  STATE   Execute -> Holding -> Held  (module exception: scale quality)
06:06:12.400Z  B-2026-0431  FeedModule01   Dosing  CMD     Unhold  operator=asmith
06:09:40.020Z  B-2026-0431  FeedModule01   Dosing  STATE   Execute -> Completing -> Completed
06:09:40.060Z  B-2026-0431  FeedModule01   Dosing  REPORT  Actual_kg=500.3  Duration_s=450  (tol 1.0%: PASS)
06:09:40.110Z  B-2026-0431  FeedModule01   Dosing  CMD     Reset  ->  Idle
```

**Key Points**

- The POL checks the **enabled-command mask** before it writes a command, and still treats the resulting **state change** as the real confirmation.
- A **controller-initiated** state change (Execute to Held by an exception) is normal. The POL must subscribe to the state and react.
- Parameters are written, read back, and applied, so partial writes and out-of-range values do not reach the process.
- Recipes call services by **name and procedure**, so the same recipe step works with any conforming module that offers the service.

### Runtime Communication

#### OPC UA Use

MTP applies OPC UA information models to create standardized application-level descriptions of process equipment, and OPC UA client-server communication carries the runtime data. The PEA hosts the OPC UA server and the POL acts as the client. [controleng](https://www.controleng.com/?p=120242)

| Aspect | Practice |
| --- | --- |
| Status codes | Treat every value with Bad or Uncertain quality as unknown |
| Subscriptions | Subscribe to state, mode, alarms, and process values. Poll slow or rarely changing items |
| Session loss | Detect via keep-alive, reconnect, recreate subscriptions, and re-read all states before commanding |
| Source time stamps | Use the PEA's source time stamp for process events, not the arrival time at the POL |
| Namespace | Take node identifiers only from the MTP file. Do not infer them from naming conventions |
| Structure writes | Verify whether multi-field writes are atomic on the platform; if not, rely on the last-written command as the validity signal |
| Security | Use signed and encrypted sessions with certificates and a trust list |

#### Timing and Load Estimates

The time between writing a command and seeing it reflected in the POL is approximately:

$$T_{\text{ack}} \approx T_{\text{write}} + T_{\text{scan}} + T_{\text{pub}}$$

where $T_{\text{write}}$ is the write latency including network and server processing, $T_{\text{scan}}$ is the PEA controller scan time, and $T_{\text{pub}}$ is the subscription publishing interval. Command and state timeouts should come from measured worst-case values plus margin.

The number of monitored items the POL carries is approximately:

$$N_{\text{mon}} = \sum_{m=1}^{M} N_{\text{DA},m} \cdot n_{\text{attr}}$$

For example, 12 modules with 60 data assemblies each and 8 monitored attributes per assembly give $12 \times 60 \times 8 = 5760$ monitored items. Subscriptions transmit only changes, but alarm bursts or a reconnect cause a full refresh, so test the worst case.

Each service call adds protocol overhead of roughly two acknowledgment times (one for the command, one for the resulting state). For a sequence of $n$ services executed in series, the batch duration is:

$$T_{\text{seq}} = \sum_{k=1}^{n}\left(T_{\text{start},k} + T_{\text{exec},k} + T_{\text{compl},k} + T_{\text{reset},k} + 2\,T_{\text{ack},k}\right)$$

For parallel branches, the duration is set by the **critical path**:

$$T_{\text{batch}} = \max_{p \in \text{paths}} \sum_{k \in p}\left(T_{\text{start},k} + T_{\text{exec},k} + T_{\text{compl},k} + T_{\text{reset},k} + 2\,T_{\text{ack},k}\right)$$

Transfer between two modules should close its mass balance within an approved tolerance:

$$m_{A,\text{sent}} = m_{B,\text{received}} + m_{\text{line}} + \varepsilon, \qquad |\varepsilon| \le \varepsilon_{\max}$$

where $m_{\text{line}}$ is line hold-up and $\varepsilon$ is the unexplained residual. A residual outside its limit should raise a deviation.

### Alarms, HMI, and Diagnostics

| Topic | Practice |
| --- | --- |
| Alarm interface | The PEA publishes alarms through monitoring data assemblies with priority, limits, and texts. MTP 2.0 has a dedicated alarm part [Unverified: scope per edition] |
| Alarm philosophy | Align module alarm priorities, shelving, and suppression with the plant alarm philosophy. Do not let each module bring its own priorities |
| Alarm suppression by state | Alarms that are expected consequences of a Hold or Stop (for example, low flow after a pump is intentionally stopped) should be suppressed or shelved under documented rules |
| Generated HMI | The POL builds faceplates and module overview graphics from the MTP's HMI description, so operators see consistent displays |
| Diagnostics | Health and diagnostic objects use NAMUR NE 107 style status classes (failure, function check, out of specification, maintenance required) [Inference: verify per edition] |
| Local vs. remote operation | The PEA mode shows whether it is under local, operator, or automatic control, and the POL display reflects it |

**Key Points**

- Alarms originate in the module, but the **alarm philosophy belongs to the plant**. Agree on priority mapping during specification.
- Generated displays reduce engineering, but they still need **qualification**: verify that every object is bound to the right node and unit.

### Batch Concerns

#### Holds, Exceptions, and Restart

An MTP service exposes the standard hold, stop, and abort behavior, but **the module defines the safe state**.

| Event | PEA Behavior | POL Behavior |
| --- | --- | --- |
| Module exception (instrument fault, device trip) | Service moves to Holding/Held (or Aborting), with a cause visible through alarms and state | Subscribes, logs the cause, applies batch-level hold propagation to dependent modules, prompts the operator |
| Operator hold at the POL | Hold command is accepted if enabled | Holds dependent services per recipe rules |
| Local takeover (mode set to Operator or Offline) | Rejects POL commands, publishes mode | Holds the recipe step, records the takeover |
| Restart after hold | Unhold resumes execution if conditions are valid, or Restart begins again from the start | Requires authorization, and re-verification for long holds |
| Abort | Safe state reached, outputs de-energized per design | Marks the step failed, prompts for disposition (rework, scrap, reclean) |

Hold propagation between modules (for example, hold a heating service when a mixing service holds) can run in the POL, but couplings that affect safety or quality should also exist inside the module so they work without the POL.

#### Materials, Records, and Traceability

| Need | MTP-Based Approach |
| --- | --- |
| Material actuals | The service publishes quantities as report values, latched at completion |
| Lot binding | The POL verifies the lot at point of use and passes the lot identifier in the batch record. The PEA publishes the actual mass or volume. [Inference] Binding of the lot to the measurement happens in the POL's record |
| Genealogy | The POL records the service calls, parameter sets, module identity, MTP version, and report values per batch |
| Time stamps | Use the PEA's source time stamps and the POL's journal sequence numbers |
| Record completeness | Resynchronize after any connection loss by reading the current state and report values. [Inference] The interface is state and subscription based, so a PEA does not by itself guarantee a replay of every missed event. If gap-free event capture is required, add a PEA-side event buffer or historian and specify it contractually |

**Example**

```sql
CREATE TABLE pea_module_type (
    module_type_id  VARCHAR(32) PRIMARY KEY,
    vendor          VARCHAR(64) NOT NULL,
    mtp_version     VARCHAR(16) NOT NULL,
    mtp_file_hash   CHAR(64)    NOT NULL,       -- Integrity of the imported package
    imported_utc    TIMESTAMP   NOT NULL
);

CREATE TABLE pea_instance (
    pea_id          VARCHAR(32) PRIMARY KEY,
    module_type_id  VARCHAR(32) NOT NULL REFERENCES pea_module_type(module_type_id),
    endpoint_url    VARCHAR(256) NOT NULL,
    equipment_status VARCHAR(16) NOT NULL       -- DIRTY, CLEAN, STERILE, IN_USE, OUT_OF_SERVICE
);

CREATE TABLE service_call_log (
    call_id        BIGSERIAL PRIMARY KEY,
    batch_id       VARCHAR(32) NOT NULL,
    pea_id         VARCHAR(32) NOT NULL REFERENCES pea_instance(pea_id),
    service_name   VARCHAR(48) NOT NULL,
    procedure_name VARCHAR(48),
    param_set_hash CHAR(64)    NOT NULL,        -- Proves which parameter values were applied
    start_utc      TIMESTAMP   NOT NULL,
    end_utc        TIMESTAMP,
    final_state    VARCHAR(12),
    operator_id    VARCHAR(16),
    mtp_version    VARCHAR(16) NOT NULL,
    UNIQUE (batch_id, pea_id, service_name, start_utc)
);
```

#### Equipment Status and Cleaning

A cleaning function of a module (for example, a CIP or SIP skid) can itself be offered as a service, with report values for the critical parameters (exposure time at valid conditions, final rinse conductivity, sterilization temperature at the coldest point). The POL then updates the **equipment status** (Dirty, Clean, Sterile, expired hold time) from the service's completion and report values, and it inhibits production steps on a module whose status is invalid. If the PEA is the authority on its own physical cleaning evidence, record that evidence with the batch.

#### Arbitration and Ownership

The POL reserves PEAs for batches, allocating all required modules together (or in a defined global order) to avoid deadlocks. The PEA's mode and source variables act as the controller-side enforcement: a module in Operator or Automatic-internal mode rejects POL commands. After a POL restart, the POL rebuilds reservations from its database and the modules' published modes and states before accepting new allocations.

### Communication Loss, Recovery, and Resynchronization

| Situation | Recommended Behavior |
| --- | --- |
| POL link lost while a service is in Execute | The PEA applies a **per-service policy** defined during specification: continue to completion, hold, or go to a defined safe state. Interlocks continue regardless |
| POL restart or failover | The POL reconnects, re-creates subscriptions, reads state, mode, procedure, and parameters of every service, then reconciles them with its database before commanding anything |
| PEA controller restart | Active services come up held or in a safe state, never resumed automatically. The POL detects the state change and requires re-verification |
| State disagreement (POL expects Execute, PEA shows Completed) | Accept the PEA's physical state, collect report values, advance the recipe, log the reconciliation |
| Unknown or unexpected state on a module | Raise an exception for the operator and block commands to that module |
| Duplicate commands after reconnect | Rely on enabled-command masks and states. Verify the state before resending |

[Inference] The PEA is authoritative for **physical state and module-level execution**, and the POL is authoritative for **recipe progress, procedural history, and operator authorization**. Recovery logic should follow this split.

### Safety and Security

| Topic | Practice |
| --- | --- |
| Safety functions | Implemented in the module's independent safety system, never in the service state machine or the POL |
| Hold and abort | Process responses, not safety functions. They can complement but never replace safety interlocks |
| Fail-safe positions | Defined for each service and each device. Communication loss must lead to the documented condition |
| Session security | Authenticated, encrypted OPC UA sessions with certificate management, aligned with the plant's security standard (for example, IEC 62443) |
| Least privilege | The POL accounts can write only the standardized command, mode request, procedure, and parameter variables. Engineering access is separate |
| Network segmentation | Separate module networks from enterprise networks, with controlled paths to the POL |
| Certificate lifecycle | Track expiry dates and renew early. An expired certificate looks like a communication loss |
| Supply chain | Verify the MTP file source and integrity (hash or signature) before import |
| Operator attribution | The POL authenticates the user and records the identity. The PEA sees the POL session, so audit trails must carry the person at the POL |

### Qualification, Certification, and Versioning

| Activity | Purpose |
| --- | --- |
| MTP vs. runtime consistency check | Every node in the MTP exists with the right type and access rights in the PEA |
| Service functional test | Each service, procedure, state transition, and parameter behaves as specified |
| PEA qualification | Module-level testing against operator requirements (NE 185 style) [Unverified: confirm the current NAMUR documents] |
| POL requirements check | The POL implements the MTP model correctly (NE 187 style) [Unverified] |
| Interoperability test | Different vendors' PEAs and POLs work together |
| Certification | PI planned test specifications and tools for conformance testing, so approved test labs can perform certification tests. |
| Computer system validation | Required for regulated industries; covers logic, recipes, records, security, and audit trails |
| Change control | Any change to services, parameters, states, or node identifiers changes the MTP version and triggers impact assessment [profibus](https://www.profibus.com/newsroom/press-news/full-scope-of-functions-available-with-mtp-20) |

**Versioning rules**

- Give the **MTP file** and the **PEA application** explicit versions, and record both in the batch record.
- Keep a **compatibility matrix** (module type version, MTP specification edition, POL version).
- Prefer adding parameters with defaults over changing the meaning of existing ones.
- Treat the **MTP file hash** as part of the module's configuration baseline.

### Relationship to Other Technologies

| Technology | Relationship |
| --- | --- |
| ISA-88 | MTP's service model fits the equipment phase concept. The POL uses ISA-88 for recipes |
| ISA-95 / B2MML | Plant-level scheduling, material and production exchange with ERP and MES |
| PackML / OPC UA for Machinery | Related machine state and information-model approaches, mainly for discrete and packaging machines |
| Asset Administration Shell | Industry commentary describes MTP as being to modular automation what the Asset Administration Shell is to Industry 4.0 components: a standardized digital description. The two can be linked, but they solve different problems |
| Vendor-native phase interfaces | Proprietary and tightly integrated, but lock the plant to one vendor. MTP trades some depth for interoperability |
| Control component profiles from research projects (for example, BaSys/Eclipse BaSyx) | Similar goals with other facet-based profiles and service interfaces [wago](https://www.wago.com/at/digitalisierung/wandlungsfaehigkeit/mit-mtp-der-zeit-voraus) |

### Failure Handling

| Failure Scenario | Recommended Design |
| --- | --- |
| MTP and runtime out of sync | Block import into production. Run the consistency check as part of FAT |
| Wrong node identifier or data type | Typed writes with result checks. Fail the step and log it |
| Command not enabled | Reject and log. The POL re-reads state and decides. It does not retry blindly |
| Command acknowledged late | Verify state before resending |
| Service stuck in an acting state | Acting-state timeout in the PEA with escalation to Abort and an alarm |
| Parameter apply never confirmed | Timeout, read-back, and step failure with a clear reason |
| Source mode mismatch (POL expects Automatic external) | Block start and prompt for mode correction |
| Module taken to Offline or Operator mid-batch | POL holds the step, records the takeover, and requires explicit return |
| POL link lost | Per-service communication policy executes. Both sides log the loss |
| Reconnect after loss | Full resynchronization before commands are accepted |
| Bad-quality process value | Treat as unknown, block steps that depend on it, and apply the module's exception logic |
| Alarm flood after a hold | State-based suppression under the alarm philosophy |
| Certificate expired | Early warning, controlled renewal, communication-loss policy if it lapses |
| Module replaced by another vendor's unit | New MTP import, compatibility check, and re-qualification of the affected recipes |
| Two POLs commanding one module | Single external source by design. Mode and ownership rejection as a backstop |

### Design Procedure

1. **Define the module scope:** functions, boundaries, utilities, and process connections.
2. **Specify the service catalog:** services, procedures, parameters (with units and ranges), report values, and exceptions.
3. **Define behavior per service:** safe state for Hold, Stop, and Abort, restart rules, self-completing or continuous, and communication-loss policy.
4. **Define the alarm and diagnostic content** using the plant's alarm philosophy.
5. **Design the HMI description:** overview, service displays, and the data assembly links.
6. **Implement the PEA logic** with a standard service template or vendor MTP library.
7. **Generate the MTP** from the engineering source, with controlled versions.
8. **Qualify the module:** consistency check, service tests, failure tests, FAT.
9. **Import into the POL,** instantiate, and verify the generated displays.
10. **Engineer orchestration:** recipes built from service calls, with hold propagation and exception handling.
11. **Test at plant level** (SAT), including concurrent services, recovery, and communication loss.
12. **Control changes** and review diagnostics and alarm statistics after go-live.

### Validation and Testing

| Test Case | Expected Result |
| --- | --- |
| Import of the MTP into the POL | Module appears with all services, parameters, and displays. Hash recorded |
| Consistency check of every node | All nodes exist with correct type and access rights |
| Normal self-completing service | Idle, Starting, Execute, Completing, Completed. Report values correct |
| Continuous service stopped by Complete | Ends cleanly. No residual outputs |
| Command not enabled in the current state | Rejected and logged. State unchanged |
| Command from a non-permitted source | Ignored. No state change |
| Mode switch to Operator during a run | POL commands rejected. POL holds the step and records the takeover |
| Parameter written out of range | Held at its limit or rejected. Not applied |
| Parameter prepared but not applied | Running service unaffected |
| Hold from the POL, Unhold | Safe hold state reached, execution resumes from the correct point |
| Module exception while Execute | Service goes to Held or Aborted with cause. POL reacts |
| Abort in each state where it is allowed | Safe state reached. Reset needed before reuse |
| Acting-state timeout | Escalation to Abort with alarm |
| POL link loss with each communication policy | Behavior matches the documented policy. Events logged on both sides |
| POL restart mid-batch | State reconciled from PEA. No duplicate or lost commands |
| PEA controller power cycle during Execute | Service comes up held or safe. Does not resume unattended |
| Bad-quality value | Treated as unknown. Dependent steps blocked |
| Alarm priority and text mapping | Matches the alarm philosophy |
| Generated HMI object binding | Each object shows the correct node and unit |
| Cross-vendor interoperability | Service orchestration works with modules from different vendors |
| Security tests (untrusted client, expired certificate) | Denied and logged. Policy applied |
| Mass balance across a module-to-module transfer | Residual within limit |
| MTP version change | Impact assessment, regression tests, and updated baseline |

### Best Practices and Common Pitfalls

**Best Practices**

- Specify the **MTP and service catalog as a purchase requirement**, with acceptance criteria.
- **Generate** the MTP from the same engineering source as the PLC logic, and keep it under version control.
- Keep services **process-oriented and autonomous**, with explicit safe states.
- Make **parameters, limits, and targets data**, not constants in module logic.
- Use the **two-step parameter apply** and read back before applying.
- Use **mode and source handling** to make control authority explicit.
- Treat **state changes** as confirmation of commands, and handle controller-initiated state changes in the POL.
- Define a **communication-loss policy per service** from hazard and quality assessment.
- Implement **resynchronization** before commands are accepted after any outage or restart.
- Align alarms with the **plant philosophy** and use state-based suppression.
- Secure sessions with **certificates, least privilege, and segmentation**, and track certificate expiry.
- Record **MTP version, module version, and parameter set** with every service call.
- Test **failure and recovery paths** as deliberately as normal operation.

**Common Pitfalls**

- Treating an MTP as a replacement for module safety logic.
- Hand-editing the MTP so it no longer matches the runtime.
- Exposing device-level objects instead of process-level services.
- Writing parameters without a read-back and apply step.
- Assuming a written command executed, instead of checking the state.
- Ignoring Bad or Uncertain quality values.
- Leaving acting states without timeouts, which stalls the orchestration.
- Resuming services unattended after a controller restart.
- Letting each module define its own alarm priorities.
- Assuming a subscription delivers every intermediate event.
- Changing module logic without issuing a new MTP version and re-qualifying.
- Relying on bit codes, attribute names, or profiles from a different specification edition.
- Not defining who is the authoritative source after a state disagreement.
- Mixing units or data types between the MTP, the PEA, and the recipe.
- Overlooking certificate expiry until a session fails in production.

**Conclusion**

Module Type Package concepts bring plug-and-produce integration to modular process plants by standardizing the application-level interface of a module. The PEA hosts services with a defined state model, typed data assemblies, and an OPC UA server, and it keeps all interlocks, safe states, and safety functions. The POL imports the MTP, generates its engineering and operator displays, and sequences service calls under ISA-88-style recipes. Reliable designs use explicit modes and sources, two-step parameter handling, state-confirmed commands, defined communication-loss policies, full resynchronization after outages, versioned and generated MTP files, secure sessions, and thorough testing of failure and recovery paths. Specification editions, identifiers, and profiles evolve, so verify details against the edition that your POL and PEA vendors support.

**Related Topics**

- ISA-88 Phase State Model and Phase Logic Design
- Batch Server and Controller Integration
- Batch Exceptions and Hold Logic
- Equipment Arbitration and Resource Allocation in Batch Systems
- OPC UA Information Modeling, Subscriptions, and Security
- AutomationML and Engineering Data Exchange
- PackML and OPC UA for Machinery
- Asset Administration Shell and Digital Twin Concepts
- ISA-95 and MES Integration with ERP and LIMS
- NAMUR Recommendations for Modular Plants (NE 148, NE 185, NE 187) [Unverified: confirm current numbers]
- Alarm Management and ISA-18.2 Alarm Philosophy
- Clean in Place and Sterilize in Place Sequences
- Material and Ingredient Tracking
- Computerized System Validation and Interface Qualification
- IEC 62443 Industrial Cybersecurity for Modular Plants