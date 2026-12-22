## Equipment Modules and Control Modules


### Introduction

**Equipment Modules (EMs)** and **Control Modules (CMs)** are building blocks of the physical and procedural models defined by **ISA-88** (also published as IEC 61512, the batch control standard). They organize control software to mirror the physical plant: small modules control individual devices, and larger modules coordinate groups of devices to perform defined process functions.

Two foundational concepts are used throughout this topic:

- A **Function Block (FB)** is an IEC 61131-3 Program Organization Unit (POU) that combines an algorithm with per-instance persistent data. **Instance data** is the private memory belonging to one use of such a block (timers, latches, state variables, outputs). Vendor equivalents include the Rockwell Add-On Instruction (AOI), the Siemens FB with an instance data block, and the Schneider Derived Function Block (DFB).
- A **state machine** is a logic structure in which a unit is always in exactly one defined state and moves between states on defined transitions. The ISA-88 state model and ISA-88 Part 2 (IEC 61512-2) define standard state names such as Idle, Running, Held, and Aborted.

The two module types differ in scope:

| Aspect | Control Module (CM) | Equipment Module (EM) |
| --- | --- | --- |
| Scope | A single device or small group acting as one unit | A group of CMs (and sometimes other EMs) performing a minor process activity |
| Typical examples | Motor, on/off valve, modulating valve, PID loop, analog input, discrete input | Transfer, agitate, heat, dose, CIP step, vacuum pump skid |
| Has a procedural state model | Usually no (simple state/mode only) | Yes, commonly with a state machine and phases |
| Responsibility | Executes basic commands, protects the device, reports status | Coordinates CMs, applies interlocks, runs a defined sequence of actions |
| Knows about the process recipe | No | Receives commands and parameters, but contains no recipe logic |
| Reuse | Very high, since the same CM type serves many devices | High, though often tailored to a process function |
| Typical implementation | One FB or AOI per device type | One FB or AOI (or program) per function, containing CM instances |

This topic covers the ISA-88 physical hierarchy, control module design, equipment module design, state and mode handling, command and parameter interfaces, interlocks and permissives, ownership and arbitration, diagnostics and alarms, implementation patterns across platforms, a worked example, testing, and common pitfalls. Terminology and capabilities differ by vendor and by company standard, so confirm details against the project's specification and the target platform's documentation.

### The ISA-88 Physical Model

#### Hierarchy

The ISA-88 physical model arranges equipment in levels:

| Level | Description | Example |
| --- | --- | --- |
| **Enterprise** | The organization | Pharmaceutical company |
| **Site** | A physical location | Manufacturing plant |
| **Area** | A subdivision of a site | Fermentation area |
| **Process Cell** | Equipment needed to make one or more batches | Buffer preparation cell |
| **Unit** | A collection of equipment that carries out one or more major processing activities and stays in one place relative to the material | Mixing tank |
| **Equipment Module** | A functional group of equipment that carries out a finite activity | Agitation, heating, transfer |
| **Control Module** | The lowest grouping that performs basic control | Motor, valve, sensor |

```mermaid
flowchart TD
    SITE["Site"] --> AREA["Area"]
    AREA --> CELL["Process Cell"]
    CELL --> UNIT["Unit: Mixing Tank T101"]
    UNIT --> EM1["Equipment Module: Fill"]
    UNIT --> EM2["Equipment Module: Agitate"]
    UNIT --> EM3["Equipment Module: Drain"]
    EM1 --> CM1["Control Module: Inlet valve XV101"]
    EM1 --> CM2["Control Module: Level transmitter LT101"]
    EM2 --> CM3["Control Module: Agitator motor M101"]
    EM3 --> CM4["Control Module: Outlet valve XV102"]
    EM3 --> CM5["Control Module: Drain pump P101"]
```

#### Why Mirror the Physical Plant

| Benefit | Explanation |
| --- | --- |
| Traceability | A software object maps to a physical object that operators and maintenance staff recognize |
| Reuse | The same CM type serves every valve or motor, and the same EM type serves identical skids |
| Localized change | Replacing a pump affects one CM, not every sequence that uses it |
| Clear responsibility | Device protection belongs to the CM, coordination to the EM, and recipe logic to the layer above |
| Scalability | Adding a tank means instantiating the same modules again |

The ISA-88 **procedural model** (Procedure, Unit Procedure, Operation, Phase) is separate from the physical model. A **Phase** is the lowest procedural element, and it typically commands an Equipment Module or Unit. Many implementations have the phase logic live inside or alongside the EM. The exact split between phase logic and equipment module logic varies between organizations and vendors.

### Control Modules

#### Definition and Responsibilities

A control module is the software representation of one device (or a small tightly coupled group acting as one). It:

1. Accepts **commands** from higher layers (open, close, start, stop, set speed, set position).
2. Accepts **requests from operators or maintenance** (manual commands, simulation, bypass), subject to mode and permissions.
3. Evaluates **interlocks and permissives** that protect the device and the process.
4. Drives the physical **outputs**.
5. Monitors **feedback** and generates **faults** (travel timeout, no run feedback, discrepancy).
6. Reports **status** (position, running, fault, mode, available).
7. Provides an interface for the HMI (faceplate).

A control module does **not** contain process sequence logic. It does not decide when a valve should open as part of a recipe. It only decides whether the commanded action is allowed and carries it out safely.

#### Common Control Module Types

| Type | Typical interface | Typical functions |
| --- | --- | --- |
| **Discrete input (DI)** | Raw signal, debounce time, invert flag | Debounce, invert, force/simulate, alarm on state |
| **Analog input (AI)** | Raw count, engineering range, alarm limits | Scaling, filtering, range check, limit alarms, substitution |
| **On/off valve** | Open/close command, open/closed feedback, travel time | Command, travel supervision, discrepancy alarm |
| **Motor (single speed)** | Start/stop, run feedback, overload, stop circuit | Seal-in, feedback supervision, run-hours |
| **Motor (VFD)** | Start/stop, speed setpoint, drive status | Speed command, drive fault mapping, ramp limits |
| **Modulating valve** | Position setpoint, position feedback | Scaling, limits, deviation alarm |
| **PID loop** | PV, SP, CV, mode, tuning | Closed-loop control, auto/manual, tracking |
| **Totalizer** | Flow, reset | Integration, rollover handling |

#### Control Module Modes

A control module usually has a small set of modes that decide who may command it:

| Mode | Command source | Typical use |
| --- | --- | --- |
| **Auto** (or Program) | Higher-level logic (equipment module or phase) | Normal operation |
| **Manual** (or Operator) | Operator through the HMI | Local control, maintenance, recovery |
| **Out of Service** (or Maintenance) | None | Device isolated, interlocks may be bypassed under control |
| **Simulation** (where used) | Internal simulation | Testing without field equipment |

Mode changes are subject to permission and are typically alarmed or logged when a protective function is bypassed. Names and available modes vary by company standard.

#### Control Module Command Priority

When several sources can command a device, a fixed priority removes ambiguity.

| Priority (high to low) | Source |
| --- | --- |
| 1 | Safety and hard interlocks (always force the safe state) |
| 2 | Process interlocks (force the safe state or block the command) |
| 3 | Manual (operator) command, when in Manual mode |
| 4 | Auto command from the parent module, when in Auto mode |

Safety functions that protect people must be implemented in certified safety logic (for example a safety PLC or safety task) and not left to ordinary control modules. A CM may receive a status from a safety system and respond to it, but it is not a substitute for the safety function.

#### Example: On/Off Valve Control Module

```pascal
FUNCTION_BLOCK FB_CM_Valve
VAR_INPUT
    autoOpen      : BOOL;              (* command from the parent module, used in Auto *)
    permissive    : BOOL := FALSE;     (* process permissive, fail-safe default *)
    forceClose    : BOOL;              (* interlock: forces the valve closed *)
    fbOpen        : BOOL;              (* open limit switch *)
    fbClosed      : BOOL;              (* closed limit switch *)
    hmiOpen       : BOOL;              (* operator open request, one scan pulse *)
    hmiClose      : BOOL;              (* operator close request, one scan pulse *)
    hmiAuto       : BOOL;              (* operator selects Auto *)
    hmiManual     : BOOL;              (* operator selects Manual *)
    faultReset    : BOOL;
    travelTime    : TIME := T#5s;
END_VAR
VAR_OUTPUT
    openCmd       : BOOL;
    isOpen        : BOOL;
    isClosed      : BOOL;
    inAuto        : BOOL;
    fault         : BOOL;
    faultCode     : INT;               (* 0 none, 1 travel timeout, 2 discrepancy *)
END_VAR
VAR
    manualOpenReq : BOOL;
    tonTravel     : TON;
    tonDiscrep    : TON;
    rtReset       : R_TRIG;
    wantOpen      : BOOL;
END_VAR

rtReset(CLK := faultReset);

(* Mode selection: Auto by default after a restart for this example *)
IF hmiManual THEN
    inAuto := FALSE;
ELSIF hmiAuto THEN
    inAuto := TRUE;
END_IF;

(* Operator command memory in Manual *)
IF hmiOpen  THEN manualOpenReq := TRUE;  END_IF;
IF hmiClose THEN manualOpenReq := FALSE; END_IF;

(* Command selection by mode *)
IF inAuto THEN
    wantOpen := autoOpen;
ELSE
    wantOpen := manualOpenReq;
END_IF;

(* Protective layers override the request *)
IF forceClose OR NOT permissive OR fault THEN
    wantOpen := FALSE;
END_IF;

openCmd  := wantOpen;
isOpen   := fbOpen   AND NOT fbClosed;
isClosed := fbClosed AND NOT fbOpen;

(* Travel supervision *)
tonTravel(IN := (openCmd AND NOT isOpen) OR (NOT openCmd AND NOT isClosed),
          PT := travelTime);

(* Discrepancy: both limits active at once *)
tonDiscrep(IN := fbOpen AND fbClosed, PT := T#1s);

IF NOT fault THEN
    IF tonTravel.Q THEN
        fault := TRUE;  faultCode := 1;
    ELSIF tonDiscrep.Q THEN
        fault := TRUE;  faultCode := 2;
    END_IF;
END_IF;

IF rtReset.Q THEN
    fault := FALSE;
    faultCode := 0;
END_IF;
END_FUNCTION_BLOCK
```

In this example, a latched `fault` also forces the valve closed. A fault-driven close is a design choice, and some valves are better held in place or driven to an open fail-safe position, depending on the process. Decide the failure action per device type in the design specification.

### Equipment Modules

#### Definition and Responsibilities

An equipment module coordinates several control modules to carry out one defined activity, such as "transfer material from tank A to tank B." It:

1. Accepts **commands** and **parameters** from a higher layer (an operator, a phase, or a unit procedure).
2. Runs an **internal sequence or state machine** that commands its CMs in the proper order.
3. Applies **equipment-level interlocks and permissives** that involve more than one device.
4. Monitors the activity and detects **equipment-level faults**, such as no flow with the pump running.
5. Reports **status** to the parent and the HMI.
6. Handles **abnormal conditions** (hold, stop, abort) in a defined way.

An equipment module should not hold recipe-specific content (for example a specific product's target volume baked into code). Values like targets, speeds, and times are **parameters** supplied from outside.

#### Equipment Module Types

| Type | Description | Example |
| --- | --- | --- |
| **Fixed-function EM** | Performs one activity with a defined sequence | Vacuum pump skid start-up |
| **Multi-function EM** | Performs several activities selected by a command or mode | Transfer EM supporting fill, recirculate, and drain |
| **Dynamic-allocation EM** | Acquired and released by different units as needed | Shared transfer line or CIP skid |

#### Relationship Between EM and CM

```mermaid
flowchart TD
    PH["Phase or unit procedure"] -->|"commands and parameters"| EM["Equipment Module: Transfer"]
    EM -->|"open/close, start/stop, setpoints"| V1["CM: Source valve"]
    EM --> P1["CM: Transfer pump"]
    EM --> V2["CM: Destination valve"]
    EM --> F1["CM: Flow transmitter"]
    V1 -->|"status, faults"| EM
    P1 --> EM
    V2 --> EM
    F1 --> EM
    EM -->|"status, faults, completion"| PH
```

Commands flow **downward** and status flows **upward**. A parent never bypasses an EM to command its CMs directly during normal operation, since that would defeat the EM's interlocks and sequencing. Maintenance access to CMs in Manual mode is a controlled exception.

#### Equipment Module Command Interface

A common design uses a command word (or enumeration) plus a parameter structure, and returns a status structure.

```pascal
TYPE E_EmCmd :
(
    None   := 0,
    Start  := 1,
    Hold   := 2,
    Restart:= 3,
    Stop   := 4,
    Abort  := 5,
    Reset  := 6
);
END_TYPE

TYPE E_EmState :
(
    Idle     := 0,
    Running  := 1,
    Holding  := 2,
    Held     := 3,
    Restarting := 4,
    Stopping := 5,
    Stopped  := 6,
    Aborting := 7,
    Aborted  := 8,
    Complete := 9
);
END_TYPE

TYPE ST_EmStatus :
STRUCT
    state      : E_EmState;
    busy       : BOOL;
    complete   : BOOL;
    fault      : BOOL;
    faultCode  : INT;
    inAuto     : BOOL;
END_STRUCT
END_TYPE
```

Commands are normally **edge-triggered or latched with acknowledgment** so that a command is not repeated every scan. A frequent design is a command that the EM acknowledges by clearing it, or a handshake in which the parent holds the command until the EM reports that it has been accepted. The handshake choice is a design standard that should be documented.

#### State Models

ISA-88 Part 2 (and the related ISA-TR88.00.02, also called **PackML** in packaging) defines state models for procedural elements. A typical simplified model:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Activity done
    Running --> Holding: Hold or fault
    Holding --> Held: Safe state reached
    Held --> Restarting: Restart
    Restarting --> Running: Ready
    Running --> Stopping: Stop
    Holding --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Safe state reached
    Running --> Aborting: Abort
    Holding --> Aborting: Abort
    Held --> Aborting: Abort
    Stopping --> Aborting: Abort
    Aborting --> Aborted: Aborted
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

| State type | Examples | Meaning |
| --- | --- | --- |
| **Wait states** | Idle, Complete, Held, Stopped, Aborted | Stable states in which the module waits for a command |
| **Acting states** | Running, Holding, Restarting, Stopping, Aborting | Transitional states in which the module performs actions and ends on its own when done |

The number of states and the names differ by implementation. Some projects use a reduced set (for example Idle, Running, Held, Complete, Aborted). The chosen model should be applied consistently across all equipment modules so that parents can treat them uniformly.

| Command | Intended effect |
| --- | --- |
| **Start** | Begin the activity from Idle |
| **Hold** | Suspend safely, keeping the ability to resume |
| **Restart** | Resume after a hold |
| **Stop** | End the activity in an orderly fashion |
| **Abort** | End as fast as safely possible, with minimal orderly action |
| **Reset** | Return to Idle after Complete, Stopped, or Aborted |

#### Modes of an Equipment Module

| Mode | Description |
| --- | --- |
| **Auto** | Commands come from the parent (phase or procedure) |
| **Semi-auto** | The EM runs its sequence but pauses for operator confirmation at defined points |
| **Manual** | The operator drives the EM or its CMs directly, with interlocks still enforced |

Mode changes should be restricted to safe states (for example only in Idle or Held) unless a defined bump-less transfer is available.

#### Interlocks and Permissives

| Concept | Definition | Example |
| --- | --- | --- |
| **Permissive** | A condition required to **start** an action | Pump suction valve open before starting the pump |
| **Interlock** | A condition that **forces or maintains** a safe state while it is active | Low level forces the pump off |
| **Hard interlock** | Cannot be bypassed by an operator | Overpressure trip |
| **Soft interlock** | May be bypassed under controlled authority, with logging | Product-quality interlock |

Interlock levels should be separated by where they live:

| Level | Where it is implemented | Examples |
| --- | --- | --- |
| **Device level** | Control module | Valve travel timeout, motor overload |
| **Equipment level** | Equipment module | No flow with pump running, wrong valve line-up |
| **Unit and process level** | Unit or phase logic | Do not agitate below minimum level |
| **Safety level** | Safety system (certified) | Emergency stop, high-high pressure trip |

An interlock should have a **name, an identifier, a cause, an action, and a reset condition**, and a bypass (where allowed) should require authority and generate an alarm or log entry. The detailed rules are governed by the applicable project, industry, and safety standards.

#### Ownership and Arbitration

When several EMs or units may use the same CM or EM, one owner at a time must control it.

| Mechanism | Description |
| --- | --- |
| **Acquire/release** | A client requests ownership, uses the resource, and releases it |
| **Arbitration** | A shared-resource manager grants ownership to one client |
| **Reservation** | A client reserves the resource before use |
| **Queueing** | Pending requests wait in a defined order |

A CM or EM that can be acquired typically exposes an **owner ID** and rejects commands from non-owners. This prevents two sequences from commanding one valve or one transfer line at the same time. Commanding a shared CM from two places in the same scan is a race condition, and the last writer wins unpredictably.

### Interface Design

#### Parameters, Commands, and Status

| Direction | Content | Example |
| --- | --- | --- |
| **Commands** (parent to module) | Start, Hold, Stop, Abort, Reset, mode requests | `cmd := E_EmCmd.Start` |
| **Parameters** (parent to module) | Setpoints and settings for the activity | Target volume, pump speed, timeout |
| **Status** (module to parent) | State, busy, complete, fault, progress | `status.state` |
| **Diagnostics** (module to parent and HMI) | Fault codes, active interlock IDs, step number | `faultCode`, `interlockWord` |
| **Process values** (module to parent and HMI) | Measured quantities | Flow, level |
| **Configuration** (static) | Limits and times that rarely change | Valve travel time, ramp rate |

Using structured types (`ST_EmCmd`, `ST_EmParam`, `ST_EmStatus`, `ST_EmCfg`) keeps parameter lists short and stable. Adding a member to a structure changes the type but not the wiring.

#### Standardizing Interfaces

| Practice | Benefit |
| --- | --- |
| Same command and state set across all EMs | Parents handle every EM the same way |
| Same status structure | HMI and alarming reuse one design |
| Same fault code convention | One diagnostics display covers all modules |
| Same CM interface per device type | Any valve fits any valve slot |
| Interface documented as a contract | Reviewers and integrators know what to expect |

### Implementation Patterns

#### Pattern 1: One FB or AOI Per Module Type

Each CM type is one FB, and each EM type is one FB (or AOI), instantiated once per physical device or functional group.

```pascal
FUNCTION_BLOCK FB_EM_Transfer
VAR_INPUT
    cmd        : E_EmCmd;
    param      : ST_TransferParam;     (* setpoints from the parent *)
    srcLevelOk : BOOL;                 (* process permissive from the unit *)
    dstLevelOk : BOOL;
END_VAR
VAR_IN_OUT
    srcValve   : FB_CM_Valve;          (* CM instances supplied by the unit program *)
    dstValve   : FB_CM_Valve;
    pump       : FB_CM_Motor;
    flowMeter  : FB_CM_Analog;
END_VAR
VAR_OUTPUT
    status     : ST_EmStatus;
END_VAR
```

The CMs may be owned by the EM (declared as local instances) or supplied by the unit as in-out references. Ownership by the EM keeps the module self-contained. Supplying them through in-outs allows several EMs to share a CM, but then arbitration is needed.

#### Pattern 2: Owned CM Instances Inside the EM

```pascal
FUNCTION_BLOCK FB_EM_Agitate
VAR_INPUT
    cmd     : E_EmCmd;
    speedSp : REAL;
    fbRun   : BOOL;
END_VAR
VAR_OUTPUT
    status  : ST_EmStatus;
    runCmd  : BOOL;
END_VAR
VAR
    mtr     : FB_CM_Motor;             (* child instance: state owned by this EM *)
    state   : E_EmState := E_EmState.Idle;
END_VAR
```

Because nested instances are part of the parent's instance data, each EM instance gets its own CM state, and each child must be called every scan.

#### Pattern 3: State Machine With Step Table

A sequence inside an EM is a state machine with a step variable and a table of actions. The wait states hold until a command arrives, and the acting states run until their completion condition.

```pascal
CASE state OF
    E_EmState.Idle:
        IF cmd = E_EmCmd.Start AND permissivesOk THEN
            state := E_EmState.Running;
            step  := 10;
        END_IF;

    E_EmState.Running:
        CASE step OF
            10: (* open source valve *)
                srcOpenCmd := TRUE;
                IF srcOpen THEN step := 20; END_IF;
            20: (* open destination valve *)
                dstOpenCmd := TRUE;
                IF dstOpen THEN step := 30; END_IF;
            30: (* start pump *)
                pumpStart := TRUE;
                IF pumpRunning THEN step := 40; END_IF;
            40: (* transfer until volume reached *)
                IF delivered >= param.targetVolume THEN step := 50; END_IF;
            50: (* stop pump, then close valves *)
                pumpStart := FALSE;
                IF NOT pumpRunning THEN
                    srcOpenCmd := FALSE;
                    dstOpenCmd := FALSE;
                    state := E_EmState.Complete;
                END_IF;
        END_CASE;
        IF cmd = E_EmCmd.Hold  THEN state := E_EmState.Holding; END_IF;
        IF cmd = E_EmCmd.Stop  THEN state := E_EmState.Stopping; END_IF;
        IF cmd = E_EmCmd.Abort THEN state := E_EmState.Aborting; END_IF;

    (* Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted, Complete
       are handled in the same way, each defining the safe action for its state *)
END_CASE;
```

Each acting state must define its **safe actions** (which devices stop, which valves close, which stay put), because the correct response to Hold, Stop, and Abort differs by process.

#### Pattern 4: Command Handshake

```mermaid
sequenceDiagram
    participant P as Parent (phase)
    participant E as Equipment Module
    P->>E: Command = Start, parameters set
    E-->>P: Command accepted, state = Running
    P->>E: Command cleared
    Note over E: Executes sequence
    E-->>P: State = Complete
    P->>E: Command = Reset
    E-->>P: State = Idle
```

The parent writes parameters **before** the command so that the EM never starts with stale values, and clears the command after acceptance so that the EM does not restart immediately after completing.

#### Pattern 5: Fault Handling and Recovery

| Fault source | Typical EM response |
| --- | --- |
| CM fault (valve travel timeout, motor feedback loss) | Move to Holding, command safe actions, report the CM and fault code |
| Equipment-level fault (no flow) | Move to Holding or Stopping per design |
| Parameter invalid | Refuse to start; report an error without leaving Idle |
| Communication loss with the parent | Defined timeout action, usually Hold or Stop |
| Operator Abort | Move to Aborting, apply the minimum-delay safe state |

Recovery from Held or Aborted should be explicit (Restart, Reset) and should not happen automatically when a fault clears, unless the process requires it and the design says so.

#### Pattern 6: Simulation and Bypass

| Feature | Use |
| --- | --- |
| **CM simulation** | The CM generates its own feedback so logic can be tested without the field device |
| **Interlock bypass** | A controlled, logged override of a soft interlock |
| **Out-of-service flag** | Removes a CM from use, and the EM adapts or refuses to start |

Simulation and bypass must be visible to operators (indication on the HMI) and must reset to safe values on a restart or download, to avoid leaving a device in an unprotected state.

### Platform Notes

| Platform | CM implementation | EM implementation | Notes |
| --- | --- | --- | --- |
| Rockwell Studio 5000 | AOIs (for example motor, valve, analog); Rockwell provides library elements for process objects in some product families | AOI or program containing CM instances; **Logix PhaseManager** supports ISA-88 style equipment phases with a state model | PhaseManager provides built-in states and commands; availability depends on the controller and software version |
| Siemens TIA Portal | Function Blocks with instance DBs, or library types | FB containing CM instances, or an **SFC** type; **SIMATIC BATCH** supports ISA-88 recipes and units | Library types support versioned reuse; **SIMATIC PCS 7** provides process libraries with ISA-88 concepts |
| Schneider Control Expert / EcoStruxure | DFBs | DFBs or sections; **EcoStruxure Process Expert** provides module-based engineering | Capabilities depend on the product line |
| Emerson DeltaV | Control modules and equipment modules are native objects in the configuration system | Equipment modules and phases are native, with built-in state handling | Terminology aligns closely with ISA-88 |
| Honeywell Experion, ABB 800xA, Yokogawa CENTUM | Native or library-based module objects | Native or library-based equipment objects | Object models vary by system |
| CODESYS and TwinCAT | FBs, with methods and interfaces (third edition) | FBs with state machines, or classes with interfaces | PackML and OMAC state-model libraries are commonly used in packaging |
| PackML / OMAC (packaging) | Machine-level modules and unit modes | Unit and state model for machines | Defines standard state names and unit modes for packaging machines |

[Inference] Native ISA-88 support in DCS products tends to be more complete than in general-purpose PLC platforms, where the engineer builds the module structure with FBs, AOIs, and conventions. Confirm the exact capabilities in the vendor documentation.

### Naming and Organization

| Element | Example convention |
| --- | --- |
| Control module type | `FB_CM_Valve`, `FB_CM_Motor`, `FB_CM_AI` |
| Equipment module type | `FB_EM_Transfer`, `FB_EM_Agitate` |
| Instance names (tag-based) | `T101_XV101` (unit, then device), `T101_EM_Fill` |
| Data types | `ST_EmStatus`, `E_EmState`, `ST_CmValve_Cfg` |
| Fault codes | A project-wide table, with ranges per module type |
| Faceplates | One per CM type and per EM type, bound to the status structure |

Instances named after the plant tag (for example the P&ID tag) let operators, maintenance staff, and code reviewers find the object quickly. A consistent scheme across the project matters more than the specific choice.

### Worked Example: Mixing Tank Fill and Agitate

**Example**

A mixing tank has an inlet valve, a level transmitter, an agitator motor, and an outlet valve. The design uses two **equipment modules** (Fill and Agitate) built from **control modules**. A unit-level program commands the equipment modules in sequence.

**Control modules (instances)**

| Instance | Type | Purpose |
| --- | --- | --- |
| `XV101` | `FB_CM_Valve` | Inlet valve |
| `LT101` | `FB_CM_AI` | Level transmitter, 0 to 100 percent |
| `M101` | `FB_CM_Motor` | Agitator |
| `XV102` | `FB_CM_Valve` | Outlet valve |

**Equipment module: Fill**

Parameters: `targetLevel` (percent), `highLimit` (percent).

Logic summary:

| State | Action |
| --- | --- |
| Idle | All outputs de-energized; wait for Start |
| Running | Check permissive (outlet valve closed, no level alarm). Command `XV101` open. When `LT101` is at or above `targetLevel`, command `XV101` closed |
| Complete | `XV101` closed and confirmed; report Complete |
| Holding / Held | `XV101` closed; wait for Restart |
| Stopping / Stopped | Same as Held, then report Stopped |
| Aborting / Aborted | `XV101` closed immediately; report Aborted |

An equipment-level **interlock** forces `XV101` closed if `LT101` exceeds `highLimit`, regardless of the command.

**Equipment module: Agitate**

Parameters: `duration` (time).

| State | Action |
| --- | --- |
| Idle | Motor stopped |
| Running | Permissive: level above the minimum agitation level (from the unit). Start `M101`, run the duration timer |
| Complete | Stop `M101` when the timer elapses |
| Held | Stop `M101`; the elapsed time is retained so a Restart continues from where it stopped |
| Aborted | Stop `M101` immediately |

**Unit sequence (phase logic)**

```pascal
CASE unitStep OF
    0: (* idle *)
        IF startBatch THEN
            fillParam.targetLevel := recipe.fillLevel;     (* parameters first *)
            fillParam.highLimit   := 95.0;
            emFill.cmd            := E_EmCmd.Start;
            unitStep              := 10;
        END_IF;

    10: (* wait for fill to accept and complete *)
        IF emFill.status.state = E_EmState.Running THEN
            emFill.cmd := E_EmCmd.None;                    (* clear command after acceptance *)
        END_IF;
        IF emFill.status.state = E_EmState.Complete THEN
            agiParam.duration := recipe.mixTime;
            emAgitate.cmd     := E_EmCmd.Start;
            unitStep          := 20;
        END_IF;

    20: (* wait for agitation to complete *)
        IF emAgitate.status.state = E_EmState.Running THEN
            emAgitate.cmd := E_EmCmd.None;
        END_IF;
        IF emAgitate.status.state = E_EmState.Complete THEN
            emFill.cmd     := E_EmCmd.Reset;
            emAgitate.cmd  := E_EmCmd.Reset;
            unitStep       := 0;
        END_IF;
END_CASE;
```

The recipe supplies the values (`recipe.fillLevel`, `recipe.mixTime`), so the modules contain no product-specific data.

The fill progress as a percentage of the target is:

$$P = \frac{L - L_0}{L_{target} - L_0} \times 100$$

where $L$ is the current level, $L_0$ is the level at the start of the fill, and $L_{target}$ is the target level. For example, with $L_0 = 10$, $L_{target} = 70$, and $L = 40$, $P = 50.0$ percent.

**Output**

Scripted scenario: `fillLevel = 70`, `mixTime = 60 s`, 20 ms task. The tank starts at 10 percent. Timeout and level events can lag by up to one scan.

| Time (s) | Event | `emFill.state` | `XV101` command | `emAgitate.state` | `M101` command |
| --- | --- | --- | --- | --- | --- |
| 0.0 | Idle | Idle | Closed | Idle | Off |
| 1.0 | Batch start, Fill commanded | Running | Open | Idle | Off |
| 1.0 to 25.0 | Level rises from 10 to 40 percent | Running | Open | Idle | Off |
| 35.0 | Level reaches 70 percent | Complete | Closed | Idle | Off |
| 35.0 | Unit commands Agitate | Complete | Closed | Running | On |
| 60.0 | Operator Hold on Agitate | Complete | Closed | Held | Off |
| 70.0 | Operator Restart | Complete | Closed | Running | On |
| about 105.0 | Remaining agitation time elapses (35 s used before the hold, 25 s after) | Complete | Closed | Complete | Off |
| 106.0 | Unit sends Reset to both | Idle | Closed | Idle | Off |

In this scenario the agitation duration is 60 s, of which 25 s elapsed from 35.0 s to 60.0 s before the hold, and 35 s remain at the restart at 70.0 s, so the module completes at about 105.0 s. The elapsed time is retained across the hold, which is why the final completion time is later than 95.0 s (35.0 s + 60 s). If the level were to exceed the 95 percent high limit while the fill was running, the equipment-level interlock would force `XV101` closed and the module would move to Holding with a fault code, without waiting for any parent command. [Inference] The one-scan timing of the transitions assumes each module is called every scan in the order unit, Fill, Agitate, and CMs; confirm on the target runtime.

### Testing and Commissioning

| Test level | Purpose | Method |
| --- | --- | --- |
| **CM unit test** | Verify each device type in isolation | Drive commands, feedback, and faults; check outputs and fault codes |
| **CM loop check** | Verify wiring and addressing to the field device | Force outputs, observe the device; confirm feedback |
| **EM unit test** | Verify sequences and state transitions | Script commands and CM feedback in simulation |
| **State-model coverage** | Verify every state and transition | Run Start, Hold, Restart, Stop, Abort, and Reset from every allowed state |
| **Interlock test** | Verify every interlock and permissive | Create each condition; confirm the action and the reset behavior |
| **Fault injection** | Verify abnormal handling | Remove feedback, force timeouts, and drop communications |
| **Mode transitions** | Verify bumpless and restricted changes | Change modes in each state; confirm allowed and blocked cases |
| **Ownership and arbitration** | Verify that shared modules reject non-owners | Request a shared module from two clients at once |
| **Restart and power-cycle** | Verify retained data and recovery | Cold and warm restart; confirm safe outputs |
| **Integration (FAT/SAT)** | Verify the whole unit with the sequence | Factory and site acceptance tests with documented results |

Testing demonstrates that the tested conditions behave as designed. It does not prove the absence of defects, and testing of safety functions follows the applicable safety standards and project procedures.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Putting recipe or process sequence logic inside a CM | CM is no longer reusable and is hard to maintain | Keep CMs to device-level behavior |
| Putting device protection only in the EM | Protection is lost when the device is used from another module | Keep protection at CM level |
| Parent commanding CMs directly, bypassing the EM | EM interlocks and sequencing are skipped | Command through the EM; allow Manual access in a controlled way |
| Hard-coded product values in an EM | EM cannot be reused across recipes | Pass values as parameters |
| Inconsistent state models across EMs | Parent logic needs special cases | Adopt one state model and command set |
| Command repeated every scan with no handshake | EM restarts immediately after completion | Use acknowledgment or edge-triggered commands |
| Parameters written after the Start command | EM runs with stale parameters | Write parameters before commanding Start |
| Two clients commanding one shared CM or EM | Race conditions, unpredictable state | Ownership and arbitration |
| Calling a CM or EM instance conditionally | Timers and edge detection freeze or miss transitions | Call every instance every scan; gate behavior with inputs |
| One instance serving several devices | State, timers, and faults are corrupted | One instance per device |
| Undefined Hold, Stop, and Abort actions | Unsafe or inconsistent shutdown | Define the safe action per state and per device |
| Automatic restart after a fault clears | Unexpected motion or flow | Require an explicit operator or parent Restart |
| Bypasses without indication or logging | Hidden loss of protection | Visible indication, authority, and logging |
| Simulation or bypass left active after a restart | Device runs unprotected | Reset to safe values on restart or download |
| Safety functions implemented in ordinary CMs | Not certified; may be altered by accident | Use certified safety logic and treat the CM as a consumer of its status |
| Fault codes defined per module with no common scheme | Diagnostics and HMI become fragmented | Project-wide fault code table |
| Deeply nested modules | Hits platform nesting limits, hard to debug | Keep the hierarchy shallow |
| Interface changed after release without versioning | Breaks callers and instance data | Version and review interface changes |

### Design Guidelines

- **Model the plant.** Let the software hierarchy follow the physical hierarchy and the P&ID.
- **Keep layers disciplined.** Protect devices in CMs, coordinate in EMs, and sequence recipes above them.
- **Standardize.** Use one command set, one state model, one status structure, and one fault code scheme.
- **Parameterize.** Supply setpoints and times from outside, and keep products and recipes out of module code.
- **Design for fail-safe defaults.** Permissives default to not satisfied, and every state defines its safe outputs.
- **Make ownership explicit.** One owner per shared resource, with acquire and release.
- **Plan abnormal situations.** Define Hold, Stop, and Abort actions and recovery paths per module.
- **Call every instance every scan,** in an order in which producers run before consumers.
- **Expose diagnostics.** Fault codes, active interlocks, and step numbers help operators and maintenance.
- **Pair logic with HMI objects.** Use one faceplate per module type, bound to the standard status structure.
- **Manage change.** Version module types, keep a change log, and test interface changes against every instance.
- **Respect safety boundaries.** Keep personnel and critical protection in certified safety systems.

### Conclusion

Control Modules and Equipment Modules organize PLC and DCS software around the physical plant, following the ISA-88 physical model. A control module represents one device and handles its commands, modes, interlocks, feedback supervision, and status. An equipment module coordinates several control modules to perform a defined activity, running a state machine with standard states and commands, applying equipment-level interlocks, and exposing a uniform interface of commands, parameters, and status to its parent. Good designs keep recipe content out of the modules, supply values as parameters, standardize interfaces and fault handling, define safe actions for every state, control ownership of shared resources, and call every instance each scan. Platforms differ in how much of this is built in (native objects in DCS products, PhaseManager in Rockwell, FBs and libraries in CODESYS and Siemens), so confirm the available features and limits in the target platform's documentation and in the project's specification.

**Related Topics**

- ISA-88 (IEC 61512) Physical, Procedural, and Process Models
- Phases, Unit Procedures, and Recipe Management
- Function Blocks and Add-On Instructions as Module Building Blocks
- Instance Data and Reentrancy
- Input, Output, and In Out Parameters
- Reusable Libraries and Versioning
- State Machines and Sequential Function Charts
- PackML and OMAC State Models and Unit Modes
- Interlock, Permissive, and Bypass Design
- Alarm Management and Fault Code Standards
- Faceplates and HMI Object Design
- Safety Systems and Separation of Safety Logic
- Shared Resource Allocation and Arbitration
- Commissioning, FAT, and SAT Procedures