## Packaging Line with PackML States


### Introduction

This capstone project builds the control software for a multi-machine packaging line whose behavior follows the **PackML** (Packaging Machine Language) state model. PackML is an implementation guideline for the ISA-88 state-based machine control concepts, published as ISA-TR88.00.02 and maintained with the OMAC (Organization for Machine Automation and Control) packaging community. It gives every machine on a line the same states, modes, commands, and data tags. That lets operators, line integrators, and MES/OEE systems treat machines from different vendors uniformly.

The line is a six-or-seven-machine bottling and cartoning line. The deliverable is a PLC program (IEC 61131-3 Structured Text) containing:

- A reusable PackML state machine function block (17 states, 10 commands).
- A mode manager.
- Unit-level state logic for each machine.
- A line-level coordinator that sequences start/stop and aggregates state.
- PackTags-style data structures for HMI, OEE, and MES integration.

**Key Points**

- PackML defines **17 states**, **commands** that request transitions, and **modes** that select which states and behaviors are active.
- States are either **acting** (the machine is doing something and ends with a *State Complete* signal) or **wait** (the machine remains until a command arrives).
- Equipment-level logic is written *per state*, not per machine function. The state model is the skeleton and the machine behavior hangs on it.
- **Suspended** is for external causes (starved or blocked), while **Held** is for internal causes (jam, missing consumable). This distinction drives correct downtime and OEE classification.
- PackML is **not a safety function**. E-stop and guarding must be implemented with safety-rated hardware or logic (for example ISO 13849-1 or IEC 62061 compliant) independent of the state model.

---

### Project Scope and Line Description

| Unit # | Machine | Function | Typical Rated Speed (example) |
| --- | --- | --- | --- |
| 1 | Infeed Conveyor / Unscrambler | Orients and meters empty containers | 130 containers/min |
| 2 | Rotary Filler | Fills containers | 120 containers/min |
| 3 | Capper | Applies and torques caps | 120 containers/min |
| 4 | Labeler | Applies pressure-sensitive labels | 120 containers/min |
| 5 | Checkweigher / Reject | Verifies fill weight, rejects defects | 120 containers/min |
| 6 | Case Packer | Groups 12 containers per case | 10 cases/min |
| 7 | Outfeed Conveyor | Accumulates cases for downstream palletizing | 10 cases/min |

Speeds are illustrative design values for the project, not vendor data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 210" width="900" height="210" font-family="Arial, sans-serif" font-size="12">

<text x="450" y="22" text-anchor="middle" font-size="14" font-weight="bold">Packaging Line Layout and Control Layers (svg_diagram)</text>

<rect x="10" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="60" y="76" text-anchor="middle">Infeed</text>

<text x="60" y="94" text-anchor="middle">Unit 1</text>

<rect x="140" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="190" y="76" text-anchor="middle">Filler</text>

<text x="190" y="94" text-anchor="middle">Unit 2</text>

<rect x="270" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="320" y="76" text-anchor="middle">Capper</text>

<text x="320" y="94" text-anchor="middle">Unit 3</text>

<rect x="400" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="450" y="76" text-anchor="middle">Labeler</text>

<text x="450" y="94" text-anchor="middle">Unit 4</text>

<rect x="530" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="580" y="76" text-anchor="middle">Checkweigher</text>

<text x="580" y="94" text-anchor="middle">Unit 5</text>

<rect x="660" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="710" y="76" text-anchor="middle">Case Packer</text>

<text x="710" y="94" text-anchor="middle">Unit 6</text>

<rect x="790" y="50" width="100" height="60" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="840" y="76" text-anchor="middle">Outfeed</text>

<text x="840" y="94" text-anchor="middle">Unit 7</text>

<line x1="110" y1="80" x2="138" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="240" y1="80" x2="268" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="370" y1="80" x2="398" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="500" y1="80" x2="528" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="630" y1="80" x2="658" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="760" y1="80" x2="788" y2="80" stroke="`#333333`" stroke-width="2" marker-end="url(#arrow)" />

<line x1="60" y1="110" x2="60" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="190" y1="110" x2="190" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="320" y1="110" x2="320" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="450" y1="110" x2="450" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="580" y1="110" x2="580" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="710" y1="110" x2="710" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<line x1="840" y1="110" x2="840" y2="150" stroke="`#777777`" stroke-dasharray="4,3" />

<rect x="10" y="150" width="880" height="44" rx="6" fill="`#fff4e0`" stroke="`#333333`" />

<text x="450" y="177" text-anchor="middle" font-size="13">Line Controller: PackML line-level state model, command routing, OEE and MES gateway</text>

<text x="450" y="44" text-anchor="middle" fill="`#555555`">Product flow: left to right</text>

</svg>

---

### Background: ISA-88, ISA-TR88.00.02, and PackML

- **ISA-88 (IEC 61512)** is the batch control standard that introduced the physical model (enterprise, site, area, process cell, unit, equipment module, control module) and procedural state-based control.
- **ISA-TR88.00.02** (the PackML technical report) applies the ISA-88 state concepts to discrete packaging machines. It specifies the state model, modes, commands, and the data tag set (PackTags).
- **PackTags** are the standardized variable names and data types (commonly grouped as *Command*, *Status*, and *Admin* structures, abbreviated Cmd/Sts/Admin) exchanged between the machine, HMI, line controller, and MES.
- **PackXML** is an XML representation of PackTags and state/mode definitions for tool-based configuration and exchange.
- An **OPC UA companion specification for PackML** exists for vendor-neutral data exchange. Verify the current release and version with the OPC Foundation before designing against it.

Exact tag names, enumeration values, and optional features differ between releases of the technical report and between vendor libraries. Verify against the version your project targets.

---

### The PackML State Model

#### State Classification

PackML defines 17 states. Wait states hold until a command arrives, and acting states run logic until the machine signals *State Complete* (SC).

| Value | State | Type | Meaning on the Packaging Line |
| --- | --- | --- | --- |
| 0 | Undefined | n/a | Uninitialized value; never a valid operating state |
| 1 | Clearing | Acting | Reset faults that caused an Abort; verify abort cause removed |
| 2 | Stopped | Wait | Powered, stationary, communications active; awaiting Reset |
| 3 | Starting | Acting | Prepare to produce: ramp conveyors, prime filler, enable heaters/vacuum |
| 4 | Idle | Wait | Reset complete, stable standby, awaiting Start |
| 5 | Suspended | Wait | Waiting on external conditions (starved or blocked) |
| 6 | Execute | Acting | Normal production in Producing mode |
| 7 | Stopping | Acting | Orderly shutdown to Stopped |
| 8 | Aborting | Acting | Fastest safe termination (E-stop or critical fault response) |
| 9 | Aborted | Wait | Machine halted by abort; requires Clear |
| 10 | Holding | Acting | Controlled transition to Held due to an internal cause |
| 11 | Held | Wait | Machine held; awaiting Unhold |
| 12 | Unholding | Acting | Re-prime and return to Execute from Held |
| 13 | Suspending | Acting | Controlled transition to Suspended |
| 14 | Unsuspending | Acting | Return to Execute from Suspended |
| 15 | Resetting | Acting | Home axes, clear completed-batch data, move to Idle |
| 16 | Completing | Acting | Finish the production run in an orderly manner (flush product) |
| 17 | Complete | Wait | Production run finished; awaiting Reset |

The enumeration values above follow the commonly used PackTags numbering. Confirm against your project's reference document if interoperating with third-party tooling.

#### State Diagram (Mermaid source, unrendered)

```mermaid
stateDiagram-v2
    [*] --> Aborted : Power-up
    Aborted --> Clearing : Clear
    Clearing --> Stopped : SC
    Stopped --> Resetting : Reset
    Resetting --> Idle : SC
    Idle --> Starting : Start
    Starting --> Execute : SC
    Execute --> Completing : SC
    Completing --> Complete : SC
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held : SC
    Held --> Unholding : Unhold
    Unholding --> Execute : SC
    Execute --> Suspending : Suspend
    Suspending --> Suspended : SC
    Suspended --> Unsuspending : Unsuspend
    Unsuspending --> Execute : SC
    Execute --> Stopping : Stop
    Stopping --> Stopped : SC
    Execute --> Aborting : Abort
    Aborting --> Aborted : SC
```

The diagram shows Stop and Abort only from Execute for readability. In the full model, Stop is accepted from most non-abort states and Abort from every state except Aborting and Aborted.

#### Commands and Valid Transitions

| Command | Value | Valid From | Result |
| --- | --- | --- | --- |
| Reset | 1 | Stopped, Complete | Resetting |
| Start | 2 | Idle | Starting |
| Stop | 3 | Resetting, Idle, Starting, Execute, Completing, Complete, Holding, Held, Unholding, Suspending, Suspended, Unsuspending | Stopping |
| Hold | 4 | Execute | Holding |
| Unhold | 5 | Held | Unholding |
| Suspend | 6 | Execute | Suspending |
| Unsuspend | 7 | Suspended | Unsuspending |
| Abort | 8 | Any state except Aborting and Aborted | Aborting |
| Clear | 9 | Aborted | Clearing |
| State Complete | 10 | Any acting state | Next state in sequence |

*State Complete* is generated by the machine's own state logic. It is not issued by the operator.

**Key Points**

- Aborted is the usual power-up state, so a machine must be deliberately cleared and reset before it can run [Inference: some implementations power up in Stopped].
- Clear must not succeed while the abort cause (E-stop, critical fault) is still present.
- Hold and Suspend originate only from Execute. Other states cannot be held or suspended.

---

### PackML Modes

Modes select the *behavior set* of the machine. The mode is chosen before running, and it changes which states are used and what the state logic does.

| Value | Mode | Purpose |
| --- | --- | --- |
| 0 | Undefined | Uninitialized |
| 1 | Producing | Automatic production |
| 2 | Maintenance | Technician operation of the machine, often with guards open under defined safe conditions |
| 3 | Manual | Jog and individual actuator control |
| 4 to 7 | Optional examples (Changeover, Clean, Set-up, Empty-out) | Commonly cited user-defined modes |
| 8 and above | User-defined | Project specific |

Optional-mode numbering and naming vary between publications. Treat 4 and above as a project-level design choice.

Each mode may use a subset of the 17 states. A typical design for this project:

| Mode | States Used |
| --- | --- |
| Producing | All 17 |
| Maintenance | Aborted, Clearing, Stopped, Resetting, Idle, Starting, Execute, Stopping, Aborting |
| Manual | Aborted, Clearing, Stopped, Aborting, Stopping (Execute may be used for jog logic) |
| Clean (optional) | Stopped, Resetting, Idle, Starting, Execute, Completing, Complete, Stopping, Aborting, Aborted, Clearing |

This matrix is a design decision, not a mandate of the standard.

**Mode change rule:** mode changes are typically accepted only in Stopped or Aborted so that the machine is never reconfigured while moving [Inference: some implementations also allow Idle].

---

### PackTags Data Structures

A simplified PackTags layout used for the project:

```iecst
TYPE ST_PackCmd :
STRUCT
    UnitMode               : E_PackMLMode;    // Requested mode
    UnitModeChangeRequest  : BOOL;            // Rising edge triggers mode change attempt
    CntrlCmd               : E_PackMLCmd;     // Requested command
    CmdChangeRequest       : BOOL;            // Rising edge triggers command attempt
    MachSpeed              : REAL;            // Setpoint, containers/min
    MaterialInterlock      : UINT;            // Bit-mapped material availability
END_STRUCT
END_TYPE

TYPE ST_PackSts :
STRUCT
    UnitModeCurrent        : E_PackMLMode;
    StateCurrent           : E_PackMLState;
    StateRequested         : E_PackMLState;
    StateChangeInProcess   : BOOL;
    UnitModeChangeInProcess: BOOL;
    CurMachSpeed           : REAL;
    EquipmentInterlock     : BOOL;            // TRUE when blocked/starved
END_STRUCT
END_TYPE

TYPE ST_PackAdmin :
STRUCT
    StopReasonCode         : UINT;            // Last stop/hold cause code
    AlarmActive            : BOOL;
    AlarmCode              : UINT;
    ProdProcessedCount     : UDINT;           // All containers processed
    ProdDefectiveCount     : UDINT;           // Rejected containers
    ProdConsumedCount      : UDINT;           // Raw containers consumed
    StateCumulativeTime    : ARRAY[0..17] OF TIME;
    ModeCumulativeTime     : ARRAY[0..7]  OF TIME;
END_STRUCT
END_TYPE

TYPE ST_PackUnit :
STRUCT
    Cmd   : ST_PackCmd;
    Sts   : ST_PackSts;
    Admin : ST_PackAdmin;
END_STRUCT
END_TYPE
```

Official PackTags include many more fields (parameters, product data, per-state time arrays, warnings). Extend this structure as the project grows.

---

### Control Architecture

```mermaid
flowchart TD
    MES["MES / SCADA / OEE"] --> LC["Line Controller (line state model)"]
    HMI["Line HMI"] --> LC
    LC --> U1["Unit 1 Infeed"]
    LC --> U2["Unit 2 Filler"]
    LC --> U3["Unit 3 Capper"]
    LC --> U4["Unit 4 Labeler"]
    LC --> U5["Unit 5 Checkweigher"]
    LC --> U6["Unit 6 Case Packer"]
    LC --> U7["Unit 7 Outfeed"]
    U2 --> EM2["Equipment Modules: rotary, valves, level control"]
    EM2 --> CM2["Control Modules: drives, valves, sensors"]
    SAFE["Safety PLC / safety relays"] -.->|"E-stop and guard status"| LC
    SAFE -.-> U2
```

Layer responsibilities:

| Layer | Responsibility |
| --- | --- |
| Line controller | Routes line commands, aggregates unit states, sequences start and stop, collects OEE data |
| Unit controller (machine) | Runs its own PackML state model and mode manager, implements state logic |
| Equipment module | Coordinates several control modules (for example a filler product-valve group) |
| Control module | Single device logic (valve, drive, sensor) with its own interlocks |

Each machine can run on its own PLC or share one. The software structure is the same either way.

---

### Implementation: Enumerations

```iecst
TYPE E_PackMLState :
(
    Undefined    := 0,
    Clearing     := 1,
    Stopped      := 2,
    Starting     := 3,
    Idle         := 4,
    Suspended    := 5,
    Execute      := 6,
    Stopping     := 7,
    Aborting     := 8,
    Aborted      := 9,
    Holding      := 10,
    Held         := 11,
    Unholding    := 12,
    Suspending   := 13,
    Unsuspending := 14,
    Resetting    := 15,
    Completing   := 16,
    Complete     := 17
) INT;
END_TYPE

TYPE E_PackMLCmd :
(
    Undefined := 0,
    Reset     := 1,
    Start     := 2,
    Stop      := 3,
    Hold      := 4,
    Unhold    := 5,
    Suspend   := 6,
    Unsuspend := 7,
    Abort     := 8,
    Clear     := 9
) INT;
END_TYPE

TYPE E_PackMLMode :
(
    Undefined   := 0,
    Producing   := 1,
    Maintenance := 2,
    Manual      := 3,
    Changeover  := 4,
    Clean       := 5
) INT;
END_TYPE
```

Enumeration syntax, qualification rules (for example `E_PackMLState.Execute` vs `Execute`), and the implicit enum-to-integer conversion differ between PLC platforms. Adjust to the target runtime.

---

### Implementation: PackML State Machine Function Block

```iecst
FUNCTION_BLOCK FB_PackMLStateModel
VAR_INPUT
    eCmd             : E_PackMLCmd;      // Command from operator/line (return to Undefined after use)
    bStateComplete   : BOOL;             // SC from the active state logic (level)
    bAbortCondition  : BOOL;             // Level: E-stop status, critical fault
END_VAR
VAR_OUTPUT
    eState           : E_PackMLState := E_PackMLState.Aborted;
    eStateOld        : E_PackMLState := E_PackMLState.Undefined;
    bEntry           : BOOL;             // TRUE in the scan a new state is entered
    bCmdRejected     : BOOL;             // TRUE for one scan when a command is invalid here
END_VAR
VAR
    eLastCmd         : E_PackMLCmd := E_PackMLCmd.Undefined;
    bNewCmd          : BOOL;
    bSC              : BOOL;
    bStoppable       : BOOL;
    eNext            : E_PackMLState;
END_VAR

// ---- Command edge detection (command must change to be accepted) ----
bNewCmd  := (eCmd <> eLastCmd) AND (eCmd <> E_PackMLCmd.Undefined);
eLastCmd := eCmd;

// ---- Ignore State Complete on the entry scan to reject stale SC ----
bSC := bStateComplete AND NOT bEntry;

bCmdRejected := FALSE;
eNext        := eState;

bStoppable := (eState = E_PackMLState.Resetting)   OR (eState = E_PackMLState.Idle)
           OR (eState = E_PackMLState.Starting)    OR (eState = E_PackMLState.Execute)
           OR (eState = E_PackMLState.Completing)  OR (eState = E_PackMLState.Complete)
           OR (eState = E_PackMLState.Holding)     OR (eState = E_PackMLState.Held)
           OR (eState = E_PackMLState.Unholding)   OR (eState = E_PackMLState.Suspending)
           OR (eState = E_PackMLState.Suspended)   OR (eState = E_PackMLState.Unsuspending);

// ---- Priority 1: Abort (condition or command) ----
IF (bAbortCondition OR (bNewCmd AND eCmd = E_PackMLCmd.Abort))
   AND (eState <> E_PackMLState.Aborting) AND (eState <> E_PackMLState.Aborted) THEN
    eNext := E_PackMLState.Aborting;

// ---- Priority 2: Stop command ----
ELSIF bNewCmd AND (eCmd = E_PackMLCmd.Stop) AND bStoppable THEN
    eNext := E_PackMLState.Stopping;

// ---- Priority 3: State-specific transitions ----
ELSE
    CASE eState OF

        E_PackMLState.Aborted:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Clear) AND NOT bAbortCondition THEN
                eNext := E_PackMLState.Clearing;
            END_IF

        E_PackMLState.Aborting:
            IF bSC THEN eNext := E_PackMLState.Aborted; END_IF

        E_PackMLState.Clearing:
            IF bSC THEN eNext := E_PackMLState.Stopped; END_IF

        E_PackMLState.Stopped:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Reset) THEN
                eNext := E_PackMLState.Resetting;
            END_IF

        E_PackMLState.Stopping:
            IF bSC THEN eNext := E_PackMLState.Stopped; END_IF

        E_PackMLState.Resetting:
            IF bSC THEN eNext := E_PackMLState.Idle; END_IF

        E_PackMLState.Idle:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Start) THEN
                eNext := E_PackMLState.Starting;
            END_IF

        E_PackMLState.Starting:
            IF bSC THEN eNext := E_PackMLState.Execute; END_IF

        E_PackMLState.Execute:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Hold) THEN
                eNext := E_PackMLState.Holding;
            ELSIF bNewCmd AND (eCmd = E_PackMLCmd.Suspend) THEN
                eNext := E_PackMLState.Suspending;
            ELSIF bSC THEN
                eNext := E_PackMLState.Completing;
            END_IF

        E_PackMLState.Completing:
            IF bSC THEN eNext := E_PackMLState.Complete; END_IF

        E_PackMLState.Complete:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Reset) THEN
                eNext := E_PackMLState.Resetting;
            END_IF

        E_PackMLState.Holding:
            IF bSC THEN eNext := E_PackMLState.Held; END_IF

        E_PackMLState.Held:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Unhold) THEN
                eNext := E_PackMLState.Unholding;
            END_IF

        E_PackMLState.Unholding:
            IF bSC THEN eNext := E_PackMLState.Execute; END_IF

        E_PackMLState.Suspending:
            IF bSC THEN eNext := E_PackMLState.Suspended; END_IF

        E_PackMLState.Suspended:
            IF bNewCmd AND (eCmd = E_PackMLCmd.Unsuspend) THEN
                eNext := E_PackMLState.Unsuspending;
            END_IF

        E_PackMLState.Unsuspending:
            IF bSC THEN eNext := E_PackMLState.Execute; END_IF
    END_CASE
END_IF

// ---- Rejected command detection (valid commands always cause a transition) ----
IF bNewCmd AND (eNext = eState) THEN
    bCmdRejected := TRUE;
END_IF

// ---- Commit the transition ----
bEntry := FALSE;
IF eNext <> eState THEN
    eStateOld := eState;
    eState    := eNext;
    bEntry    := TRUE;
END_IF
END_FUNCTION_BLOCK
```

Design notes:

- **Abort has the highest priority.** It is evaluated before every other transition, as the model requires.
- **Edge-detected commands** prevent a held HMI value from being re-applied after a state change. The HMI or line controller must return the command to `Undefined` after the transition is observed.
- **Stale SC protection:** state logic must drop `bStateComplete` when `bEntry` is TRUE.
- **Scan order:** call the state model first, then the state logic, then the output mapping. Behavior may vary if this order changes.

---

### Implementation: Unit Command Arbiter

The unit accepts commands from three sources: the line controller or HMI, internal process conditions (jam, starved, blocked), and safety. Internal conditions generate Hold and Suspend requests automatically.

```iecst
// Runs before FB_PackMLStateModel each scan
IF eOperatorCmd <> E_PackMLCmd.Undefined THEN
    eCmd := eOperatorCmd;                                   // HMI / line has priority
ELSIF (eState = E_PackMLState.Execute) AND bJamDetected THEN
    eCmd := E_PackMLCmd.Hold;                               // Internal cause -> Hold
ELSIF (eState = E_PackMLState.Execute) AND (bStarved OR bBlocked) THEN
    eCmd := E_PackMLCmd.Suspend;                            // External cause -> Suspend
ELSIF (eState = E_PackMLState.Suspended) AND NOT bStarved AND NOT bBlocked THEN
    eCmd := E_PackMLCmd.Unsuspend;                          // Conditions normal -> resume
ELSE
    eCmd := E_PackMLCmd.Undefined;                          // Release command
END_IF

// Hardwired/safety status drives the abort condition, not the command path
bAbortCondition := NOT bSafetyChainOK OR bCriticalFault;
```

**Key Points**

- Held requires an operator or authorized action to Unhold (for example, jam cleared and acknowledged). Suspended resumes automatically when conditions normalize.
- Add debounce or on-delay timers to starved/blocked inputs to prevent oscillation between Execute and Suspended on sensor flicker.

---

### Implementation: Unit State Logic (Filler Example)

State logic is organized by state. Every output defaults to the safe value each scan and is enabled only where a state requires it.

```iecst
FUNCTION_BLOCK FB_FillerStateLogic
VAR_INPUT
    eState            : E_PackMLState;
    bEntry            : BOOL;
    rSpeedSP          : REAL;      // containers/min
    bAirOK            : BOOL;
    bDriveFault       : BOOL;
    bHomingDone       : BOOL;
    bRampDone         : BOOL;
    bCycleFinished    : BOOL;      // current fill cycle completed
    bPrimed           : BOOL;
    bMotionStopped    : BOOL;
    bContainersClear  : BOOL;      // no containers left in filler
    bBatchTargetMet   : BOOL;
END_VAR
VAR_OUTPUT
    bStateComplete    : BOOL;
    bRotaryRun        : BOOL;
    rRotarySpeed      : REAL;
    bValvesEnable     : BOOL;
    bInfeedGateOpen   : BOOL;
    bHomeCmd          : BOOL;
    bFaultReset       : BOOL;
END_VAR

// Drop SC on entry (prevents stale completion)
IF bEntry THEN
    bStateComplete := FALSE;
END_IF

// Default-deny outputs
bRotaryRun      := FALSE;
rRotarySpeed    := 0.0;
bValvesEnable   := FALSE;
bInfeedGateOpen := FALSE;
bHomeCmd        := FALSE;
bFaultReset     := FALSE;

CASE eState OF

    E_PackMLState.Aborting:
        // Outputs already de-energized; finish when motion is at rest
        IF bMotionStopped THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Clearing:
        bFaultReset := TRUE;
        IF NOT bDriveFault AND bAirOK THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Resetting:
        bHomeCmd := TRUE;
        IF bHomingDone AND bAirOK THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Starting:
        bRotaryRun    := TRUE;
        rRotarySpeed  := rSpeedSP;
        bValvesEnable := TRUE;
        IF bRampDone THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Execute:
        bRotaryRun      := TRUE;
        rRotarySpeed    := rSpeedSP;
        bValvesEnable   := TRUE;
        bInfeedGateOpen := TRUE;
        IF bBatchTargetMet THEN bStateComplete := TRUE; END_IF   // -> Completing

    E_PackMLState.Completing:
        bRotaryRun   := TRUE;                                    // flush remaining containers
        rRotarySpeed := rSpeedSP;
        bValvesEnable:= TRUE;
        IF bContainersClear THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Holding, E_PackMLState.Suspending:
        bRotaryRun   := TRUE;                                    // finish the cycle in progress
        rRotarySpeed := rSpeedSP;
        IF bCycleFinished THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Unholding:
        bValvesEnable := TRUE;                                   // re-prime lines
        IF bPrimed THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Unsuspending:
        bRotaryRun      := TRUE;
        rRotarySpeed    := rSpeedSP;
        bValvesEnable   := TRUE;
        bInfeedGateOpen := TRUE;
        IF bRampDone THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Stopping:
        // Gate closed, ramp down is handled by the drive deceleration ramp
        IF bMotionStopped THEN bStateComplete := TRUE; END_IF

    E_PackMLState.Stopped, E_PackMLState.Idle,
    E_PackMLState.Held, E_PackMLState.Suspended,
    E_PackMLState.Complete, E_PackMLState.Aborted:
        ;  // Wait states: outputs remain at safe defaults
END_CASE
END_FUNCTION_BLOCK
```

#### State-to-Behavior Matrix for the Whole Line

| State | Infeed | Filler | Capper | Labeler | Checkweigher | Case Packer | Outfeed |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Resetting | Home gates | Home rotary, check air | Home chuck | Home web, thread label | Zero scale | Home pick head | Clear photo-eyes |
| Starting | Ramp last | Prime, ramp rotary | Ramp turret | Ramp web | Enable reject | Start first | Run |
| Execute | Meter | Fill | Cap | Label | Weigh | Pack | Accumulate |
| Holding | Close gate | Finish cycle | Finish cap | Finish label | Pass through | Finish case | Run |
| Suspending | Close gate if blocked | Finish cycle | Finish cap | Finish label | Pass through | Finish case | Run |
| Stopping | Stop first | Ramp down | Ramp down | Ramp down | Clear conveyor | Finish case, then stop | Run to clear |
| Aborting | De-energize | Close valves, de-energize | De-energize | De-energize | De-energize | De-energize | De-energize |
| Completing | Gate closed | Flush | Flush | Flush | Flush | Pack last partial case | Run |

This matrix is a design example, and the actual sequence depends on machine hardware.

---

### Implementation: Mode Manager

```iecst
FUNCTION_BLOCK FB_PackMLModeManager
VAR_INPUT
    eReqMode          : E_PackMLMode;
    bModeChangeReq    : BOOL;
    eState            : E_PackMLState;
END_VAR
VAR_OUTPUT
    eMode             : E_PackMLMode := E_PackMLMode.Producing;  // Initial mode is a project decision
    bModeChangeBusy   : BOOL;
    bModeRejected     : BOOL;
END_VAR
VAR
    rtReq             : R_TRIG;
    bAllowedState     : BOOL;
    bValidMode        : BOOL;
END_VAR

rtReq(CLK := bModeChangeReq);
bModeRejected := FALSE;

bAllowedState := (eState = E_PackMLState.Stopped) OR (eState = E_PackMLState.Aborted);
bValidMode    := (eReqMode = E_PackMLMode.Producing)   OR
                 (eReqMode = E_PackMLMode.Maintenance) OR
                 (eReqMode = E_PackMLMode.Manual)      OR
                 (eReqMode = E_PackMLMode.Changeover)  OR
                 (eReqMode = E_PackMLMode.Clean);

IF rtReq.Q THEN
    IF bAllowedState AND bValidMode THEN
        eMode := eReqMode;
    ELSE
        bModeRejected := TRUE;      // surface to HMI as a message
    END_IF
END_IF

bModeChangeBusy := NOT bAllowedState;
END_FUNCTION_BLOCK
```

Maintenance and Manual modes should reduce or disable automatic production behavior. For example, Maintenance may allow reduced speed and guard-open operation only under a safety-rated mode selection and hold-to-run control, which is implemented in the safety system.

---

### Implementation: Line-Level Coordination

#### State Aggregation

The line-level state is derived from the unit states using a priority ladder.

```iecst
FUNCTION F_AnyIn : BOOL
VAR_INPUT
    eS     : E_PackMLState;
END_VAR
VAR_IN_OUT
    aUnits : ARRAY[1..7] OF E_PackMLState;
END_VAR
VAR
    i      : INT;
END_VAR

F_AnyIn := FALSE;
FOR i := 1 TO 7 DO
    IF aUnits[i] = eS THEN
        F_AnyIn := TRUE;
        EXIT;
    END_IF
END_FOR
END_FUNCTION

FUNCTION_BLOCK FB_LineStateAggregator
VAR_IN_OUT
    aUnitState : ARRAY[1..7] OF E_PackMLState;
END_VAR
VAR_OUTPUT
    eLineState : E_PackMLState;
END_VAR

IF    F_AnyIn(E_PackMLState.Aborting,     aUnitState) THEN eLineState := E_PackMLState.Aborting;
ELSIF F_AnyIn(E_PackMLState.Aborted,      aUnitState) THEN eLineState := E_PackMLState.Aborted;
ELSIF F_AnyIn(E_PackMLState.Clearing,     aUnitState) THEN eLineState := E_PackMLState.Clearing;
ELSIF F_AnyIn(E_PackMLState.Stopping,     aUnitState) THEN eLineState := E_PackMLState.Stopping;
ELSIF F_AnyIn(E_PackMLState.Holding,      aUnitState) THEN eLineState := E_PackMLState.Holding;
ELSIF F_AnyIn(E_PackMLState.Held,         aUnitState) THEN eLineState := E_PackMLState.Held;
ELSIF F_AnyIn(E_PackMLState.Resetting,    aUnitState) THEN eLineState := E_PackMLState.Resetting;
ELSIF F_AnyIn(E_PackMLState.Stopped,      aUnitState) THEN eLineState := E_PackMLState.Stopped;
ELSIF F_AnyIn(E_PackMLState.Starting,     aUnitState) THEN eLineState := E_PackMLState.Starting;
ELSIF F_AnyIn(E_PackMLState.Idle,         aUnitState) THEN eLineState := E_PackMLState.Idle;
ELSIF F_AnyIn(E_PackMLState.Unholding,    aUnitState) THEN eLineState := E_PackMLState.Unholding;
ELSIF F_AnyIn(E_PackMLState.Unsuspending, aUnitState) THEN eLineState := E_PackMLState.Unsuspending;
ELSIF F_AnyIn(E_PackMLState.Suspending,   aUnitState) THEN eLineState := E_PackMLState.Suspending;
ELSIF F_AnyIn(E_PackMLState.Suspended,    aUnitState) THEN eLineState := E_PackMLState.Suspended;
ELSIF F_AnyIn(E_PackMLState.Completing,   aUnitState) THEN eLineState := E_PackMLState.Completing;
ELSIF F_AnyIn(E_PackMLState.Complete,     aUnitState) THEN eLineState := E_PackMLState.Complete;
ELSE                                                       eLineState := E_PackMLState.Execute;
END_IF
END_FUNCTION_BLOCK
```

The ladder shows the *most restrictive* unit state as the line state. Policy alternatives exist: for example, report the line as Execute whenever the pacing (bottleneck) machine is in Execute, regardless of a starved upstream unit [Inference: policy depends on plant OEE definitions].

#### Ordered Start and Stop

Start downstream first so product always has a destination. Stop upstream first so product flushes out of the line.

```mermaid
sequenceDiagram
    participant HMI as Operator HMI
    participant LC as Line Controller
    participant OF as Outfeed U7
    participant CP as Case Packer U6
    participant FI as Filler U2
    participant IN as Infeed U1
    HMI->>LC: Start
    LC->>OF: Start
    OF-->>LC: Execute
    LC->>CP: Start
    CP-->>LC: Execute
    Note over LC: Continue through units 5, 4, 3
    LC->>FI: Start
    FI-->>LC: Execute
    LC->>IN: Start
    IN-->>LC: Execute
    LC-->>HMI: Line Execute
```

```iecst
// Ordered start sequencer (units 7 down to 1)
VAR
    bStartSeqActive : BOOL;
    nIdx            : INT := 7;
    tStartTimeout   : TON;
END_VAR

IF bLineStartReq AND NOT bStartSeqActive THEN
    bStartSeqActive := TRUE;
    nIdx := 7;
END_IF

tStartTimeout(IN := bStartSeqActive, PT := T#60s);

IF bStartSeqActive THEN
    IF nIdx >= 1 THEN
        IF aUnitState[nIdx] = E_PackMLState.Idle THEN
            aUnitCmd[nIdx] := E_PackMLCmd.Start;
        ELSIF aUnitState[nIdx] = E_PackMLState.Execute THEN
            aUnitCmd[nIdx] := E_PackMLCmd.Undefined;   // release command
            nIdx := nIdx - 1;
            tStartTimeout(IN := FALSE);                // restart timer for next unit
        END_IF
    ELSE
        bStartSeqActive := FALSE;                      // all units running
    END_IF

    IF tStartTimeout.Q THEN
        bStartSeqActive := FALSE;
        eLineCmdOut     := E_PackMLCmd.Stop;           // start failed: stop the line
        nStopReasonCode := 9001;                       // project-defined: start timeout
    END_IF
END_IF
```

An analogous sequencer for Stop runs from unit 1 up to unit 7. For a fault-driven Stop or any Abort, all units receive the command simultaneously, since delaying an urgent stop to preserve ordering would be unsafe or damaging.

#### Event Propagation Policy

| Event | Unit Response | Line Response |
| --- | --- | --- |
| Infeed starved (no containers) | Infeed Suspend | Downstream units Suspend as product runs out, then Unsuspend when restored |
| Outfeed full (accumulation blocked) | Case Packer Suspend | Upstream units Suspend in cascade |
| Filler jam | Filler Hold | Upstream Suspend (blocked), downstream Suspend (starved) |
| Capper out of caps | Capper Hold | Same as jam, with a consumable stop reason |
| Operator Stop | Stopping | Ordered stop, upstream first |
| E-stop | Aborting (safety-triggered) | All units in the safety zone Abort |
| Batch count reached | Execute to Completing | Ordered flush, then Complete |

---

### Starved, Blocked, and Hold Handling

| Aspect | Suspended | Held |
| --- | --- | --- |
| Cause | External (upstream/downstream condition) | Internal (this machine's fault, consumable, operator hold) |
| Entry | Automatic from process signals | Automatic or operator initiated |
| Exit | Automatic when conditions normalize | Requires Unhold, usually operator acknowledged |
| OEE classification | Typically a line-flow loss, not this machine's downtime [Inference: depends on plant OEE standard] | Typically this machine's downtime |
| Typical stop reasons | Starved, blocked | Jam, no caps, low fill-product level |

---

### Faults, Alarms, and Stop Reasons

| Severity | Example | State Response |
| --- | --- | --- |
| Warning | Label roll at 15% | None; display only |
| Hold-level fault | Capper out of caps, torque out of range | Hold |
| Stop-level fault | Drive trip, lost communications to a unit | Stop |
| Critical / safety | E-stop, guard open, safety PLC fault | Abort |

Rules:

- Every transition to Holding, Stopping, or Aborting should record a **stop reason code** and timestamp for downtime Pareto analysis.
- Fault resets belong in **Clearing** (after Abort) and **Resetting** (after Stop or Complete), never silently while running.
- Alarm acknowledgment does not itself change state. State changes are commands.

---

### Time-in-State, Counters, and OEE

Accumulate time per state and per mode in the Admin structure, and increment counters at defined points (for example the checkweigher exit for processed and defective counts).

OEE is the product of three factors:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}}, \quad P = \frac{N_{total}}{R_{ideal} \times T_{run}}, \quad Q = \frac{N_{good}}{N_{total}}$$

Here $T_{run}$ is the Execute time, $N_{total}$ is the total containers processed, and $R_{ideal}$ is the ideal rate.

**Example**

A 480 minute planned shift has 60 minutes of Held, Aborted, and Stopped downtime, so $T_{run} = 420$ min. The filler processed 44,100 containers, of which 882 were rejected. The ideal rate is 120 containers/min.

$$A = \frac{420}{480} = 0.875$$



$$P = \frac{44100}{120 \times 420} = 0.875$$



$$Q = \frac{44100 - 882}{44100} = 0.98$$



$$OEE = 0.875 \times 0.875 \times 0.98 \approx 0.750$$

**Output**

```plaintext
Availability : 87.5 %
Performance  : 87.5 %
Quality      : 98.0 %
OEE          : 75.0 %
```

State-to-loss mapping used by the project:

| State | Time Category |
| --- | --- |
| Execute | Productive run time |
| Suspended, Suspending, Unsuspending | Flow loss (starved/blocked) |
| Held, Holding, Unholding | Internal downtime |
| Stopped, Stopping, Resetting, Idle, Starting | Planned or changeover-related, by plant policy |
| Aborted, Aborting, Clearing | Fault downtime |
| Complete, Completing | End-of-run |

Classification depends on the plant's OEE standard and is configurable.

---

### HMI Design Guidance

- Show the **current mode**, **current state**, **state elapsed time**, and the **active stop reason** on every screen.
- Enable only commands valid for the current state: Start is available only in Idle, Reset only in Stopped or Complete, Clear only in Aborted, and so on.
- Use consistent state coloring. A common convention is green for Execute, yellow or amber for Held and Suspended, red for Aborted and Stopped, and blue for transitional acting states [Inference: convention, not mandated].
- Provide a line overview screen showing the 7 unit states and the aggregated line state.
- Show rejected-command messages (the `bCmdRejected` and `bModeRejected` outputs) so operators understand why a button had no effect.

---

### Communications and Integration

| Interface | Content | Notes |
| --- | --- | --- |
| Machine to line controller | Cmd, Sts, Admin structures | Cyclic I/O or structured tag exchange |
| Line controller to HMI/SCADA | State, mode, counters, alarms | Visualization tags |
| To MES / OEE | State, mode, time-in-state, counters, product/recipe data | OPC UA is common; PackML companion information models are available |
| MES to line | Product/recipe, batch target, speed setpoint | Download only in Stopped/Idle |

Design guidance:

- Treat the PLC state as the **single source of truth** and have remote systems send command *requests* that the state model validates.
- Use a request/handshake pattern (`CmdChangeRequest` with `StateChangeInProcess`) so slow networks do not cause missed or repeated commands.
- Load recipe and speed parameters only in non-producing states to avoid mid-run changes.

---

### Commissioning and Test Plan

| ID | Test | Expected Result |
| --- | --- | --- |
| T1 | Power-up | State = Aborted |
| T2 | Clear with E-stop still pressed | Command rejected; remains Aborted |
| T3 | Clear after E-stop reset | Clearing, then Stopped |
| T4 | Reset | Resetting, then Idle after homing |
| T5 | Start | Starting, then Execute |
| T6 | Hold during Execute | Holding, Held; no automatic resume |
| T7 | Unhold in Held | Unholding, then Execute |
| T8 | Starve infeed | Suspending, Suspended; automatic Unsuspend on restore |
| T9 | Stop during Execute | Stopping, then Stopped; ordered stop upstream first |
| T10 | E-stop during Execute | Aborting, then Aborted within the safe-stop time |
| T11 | Start in Stopped | Command rejected |
| T12 | Mode change during Execute | Mode change rejected |
| T13 | Batch target reached | Completing, then Complete |
| T14 | Held command re-send (same command held) | No repeated transition |
| T15 | Start sequence timeout (unit fails to reach Execute) | Line Stop with stop reason code |

Also test every invalid command in every state (a full matrix of 10 commands by 17 states), and verify that no sequence can reach Execute without passing through Clear (if power-up Aborted), Reset, and Start.

---

### Common Pitfalls

- **Treating states as modes.** Execute is a state and Producing is a mode.
- **Using Hold for starved or blocked conditions**, which corrupts downtime reporting.
- **Missing SC handling.** If no state logic ever raises State Complete, the machine stalls in an acting state.
- **Stale SC.** Not clearing State Complete on entry causes immediate skipping of the next acting state.
- **Latched commands.** If HMI commands are never released, edge detection prevents the same command from being reused.
- **Aborting and re-clearing into a still-active fault**. Gate Clear on the abort condition being removed.
- **Ignoring safety separation.** The state model must not be the only path to stopping hazardous motion.
- **Mixed-up ordering.** Starting upstream first can push product into a stopped downstream unit.
- **Oscillation.** Without timers, noisy starved/blocked signals toggle Execute and Suspended continuously.

---

### Capstone Deliverables and Evaluation

| Deliverable | Description |
| --- | --- |
| State model FB | Validated against the full transition table |
| Mode manager | Allowed-state restrictions enforced |
| 7 unit logic blocks | State logic with default-deny outputs |
| Line coordinator | Aggregation plus ordered start and stop |
| PackTags UDTs | Cmd, Sts, Admin for each unit |
| OEE calculation | Time-in-state and counters feeding A, P, Q |
| HMI screens | Line overview and per-unit detail |
| Test report | Results for T1 to T15 and the full invalid-command matrix |

Suggested rubric:

| Criterion | Weight |
| --- | --- |
| Correct state and transition behavior | 30% |
| Line-level coordination and sequencing | 20% |
| Fault, hold, and suspend handling | 15% |
| Data structures and OEE | 15% |
| HMI and diagnostics | 10% |
| Documentation and test evidence | 10% |

---

### Example Run Trace

A simulation run of the line from power-up through a batch with a jam.

**Output**

```plaintext
[00:00:00.000] POWER-UP        Line=Aborted(9)     Mode=Producing(1)
[00:00:05.210] CMD Clear       Line=Clearing(1)
[00:00:07.020] SC              Line=Stopped(2)
[00:00:09.500] CMD Reset       Line=Resetting(15)
[00:00:17.340] SC (all units)  Line=Idle(4)
[00:00:20.100] CMD Start       Line=Starting(3)    (start order: U7,U6,U5,U4,U3,U2,U1)
[00:00:31.800] SC (U1 Execute) Line=Execute(6)
[00:12:44.250] U2 jam detected U2=Holding(10)      Line=Holding(10)  StopReason=Filler jam
[00:12:46.900] SC              U2=Held(11)         U1,U3..U7=Suspending(13)
[00:12:49.100] SC              Line=Held(11)
[00:15:03.600] CMD Unhold      U2=Unholding(12)
[00:15:08.300] SC              U2=Execute(6)       U1,U3..U7=Unsuspending(14)
[00:15:12.700] SC              Line=Execute(6)
[02:10:30.000] Batch target    Line=Completing(16)
[02:10:52.400] SC              Line=Complete(17)
```

Times and codes are illustrative of the expected sequencing, not measured data. Actual timing depends on machine mechanics and tuning.

---

**Conclusion**

A packaging line built on the PackML state model separates *what the machine is doing* (the state), *how it is configured to behave* (the mode), and *what is being requested* (the command). A single, tested state machine block reused by every unit, per-state logic with default-deny outputs, a line coordinator that orders start and stop and aggregates state, and consistent Cmd/Sts/Admin tags together yield predictable operation, simple HMIs, and OEE data that can be compared across machines. Safety functions remain independent of this layer and must be designed and validated to the applicable machine safety standards.

**Related Topics**

- ISA-88 physical and procedural models in detail
- PackML Machine Speed, Product, and Parameter tags
- OPC UA information models for PackML
- Safety-rated stop categories and their relationship to Aborting and Stopping
- Changeover and recipe management in Changeover mode
- Accumulation conveyor buffering and line-balancing
- Alarm management (ISA-18.2) for packaging lines
- Downtime tracking and Pareto analysis from stop reason codes
- Line simulation and virtual commissioning of PackML logic
- Palletizer and end-of-line integration into the line state model