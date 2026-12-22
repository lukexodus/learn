## PackML and Machine State Models


### Overview

A **machine state model** is a formal, finite description of the operating conditions a machine or robotic cell can be in (stopped, starting, producing, held, faulted) and of the commands and events that move it between them. A state model gives every operator, controller, supervisory system, and analytics tool the same vocabulary for "what is the machine doing right now, and what can I ask it to do next?".

**PackML** (Packaging Machine Language) is the best-known state model in discrete manufacturing. It was developed by **OMAC** (Organization for Machine Automation and Control, hosted by PMMI) and codified in the ISA technical report **ISA-TR88.00.02** ("Machine and Unit States: An Implementation Example of ISA-88"). Despite the name, the model is not limited to packaging. It is used on robotic cells, filling lines, converting machines, and general discrete automation. Revision years and tag names differ between releases, so verify against the revision you adopt.

This item covers the PackML state model and its modes, commands, tags, and performance accounting. It also covers implementation patterns (IEC 61131-3 and Python), integration with OPC UA, MES, and ROS 2, and application to robotic cells. Behavior of specific vendor implementations varies, so confirm details against the vendor's documentation.

### Why Machine State Models Matter

| Problem Without a State Model | Benefit With a State Model |
| --- | --- |
| Each machine builder invents its own states and names | Uniform vocabulary across vendors and lines |
| Integrators rewrite supervisory logic for every machine | Reusable line control and HMI templates |
| Downtime reasons are ambiguous or logged inconsistently | Time is classified by state, enabling comparable OEE |
| Startup and shutdown sequences are ad hoc | Defined acting states with explicit completion conditions |
| Unclear which commands are legal when | Transition rules reject illegal commands |
| Hard to commission and test | State coverage and transition tests are straightforward |

### Origins, Standards, and Scope

| Document / Initiative | Role |
| --- | --- |
| **ISA-88 (IEC 61512)** | Batch control standard. Provides the physical model (enterprise, site, area, process cell, unit, equipment module, control module) and procedural concepts that PackML borrows. |
| **ISA-TR88.00.02** | Technical report defining the PackML state model, unit modes, and example tags. It is a technical report (informative guidance), not a normative standard. |
| **OMAC PackML Implementation Guide** | Practical guidance and PackTags (a defined data structure of commands, status, and admin data). |
| **OPC UA for PackML** | OPC Foundation companion specification exposing the model through OPC UA [Unverified: confirm the current specification number and version]. |
| **OPC UA for Machinery** | Generic machinery building blocks including a simplified item state and operation mode model, intended to coexist with richer models such as PackML. |
| **ISA-95 (IEC 62264)** | Enterprise-control integration model. PackML status and counts are typical inputs to MES and OEE functions. |
| **Weihenstephan Standards / umati** | Complementary data-definition efforts for production data in the food, beverage, and machine-tool domains. |

PackML scope is the **unit/machine level**: it defines how a machine presents its state and accepts commands. It does not define the internal control algorithms, the safety functions, or the product recipes.

### Core Concepts

#### Unit, State, Mode, Command

- **Unit (machine):** the controlled entity that owns one state machine (a packaging machine, a robotic cell, a labeler).
- **State:** a condition of the unit with defined behavior. PackML defines 17.
- **Mode:** a selectable operating context (for example Producing, Maintenance, Manual) that determines which states and transitions are active and which behavior each state executes.
- **Command:** a request issued by an operator, HMI, line controller, or MES (Start, Stop, Hold, and so on).
- **State Complete (SC):** an internal event raised by the unit's own logic when an acting state has finished its work. It causes the automatic transition to the next state.

#### Wait States vs. Acting States

| Category | Meaning | States |
| --- | --- | --- |
| **Wait states** | The unit is stable and remains until a command arrives. | Stopped, Idle, Suspended, Complete, Held, Aborted |
| **Acting states** | The unit is actively executing logic and leaves the state automatically on State Complete (or on an overriding command). | Clearing, Starting, Execute, Stopping, Aborting, Holding, Unholding, Suspending, Unsuspending, Resetting, Completing |

Execute is the state in which the unit runs production logic. In production mode it typically remains in Execute until a command (Hold, Suspend, Stop, Abort) arrives or the unit signals State Complete because the production run (for example a batch count) has finished.

#### Relationship to ISA-88 Physical Model

```text
Process Cell / Line          <- line coordination (may have its own state model)
  └── Unit / Machine         <- PackML state machine lives here
        └── Equipment Module <- robot cell, conveyor, vision system (own sequencing)
              └── Control Module <- drive, valve, sensor, I/O point
```

Parent layers command child layers and observe their status. A unit reports State Complete only when its subordinate equipment modules have finished the corresponding work.

### The PackML State Model

#### States

The numeric values below are the ones commonly used in PackML implementations and tag sets. Confirm them against your implementation guide revision.

| # | State | Type | Purpose in a Robotic or Automated Cell |
| --- | --- | --- | --- |
| 0 | Undefined | n/a | Not initialized or invalid |
| 1 | Clearing | Acting | Clears faults and recovers from Aborted (reset of fault conditions, not restart) |
| 2 | Stopped | Wait | Machine is powered but quiescent after a controlled stop, awaiting Reset |
| 3 | Starting | Acting | Prepares to produce: enables drives, ramps up, positions axes |
| 4 | Idle | Wait | Ready, reset, waiting for Start |
| 5 | Suspended | Wait | Production paused because of external conditions (starved or blocked), not a machine fault |
| 6 | Execute | Acting | Normal production |
| 7 | Stopping | Acting | Controlled shutdown after Stop |
| 8 | Aborting | Acting | Fast shutdown after Abort or a serious fault |
| 9 | Aborted | Wait | Machine halted by Abort and holding a safe condition, awaiting Clear |
| 10 | Holding | Acting | Brings the unit to a defined hold condition while preserving the ability to resume |
| 11 | Held | Wait | Hold complete, waiting for Unhold (typically internal machine issue or operator intervention) |
| 12 | Unholding | Acting | Restores the unit to production conditions from Held |
| 13 | Suspending | Acting | Transitions to the suspended condition |
| 14 | Unsuspending | Acting | Restores production after external conditions clear |
| 15 | Resetting | Acting | Prepares a stopped or completed unit to become Idle (homing, clearing counters) |
| 16 | Completing | Acting | Finishes the current production run (flush remaining product, finalize counts) |
| 17 | Complete | Wait | Run finished, awaiting Reset |

#### Commands

| # | Command | Typical Source | Meaning |
| --- | --- | --- | --- |
| 1 | Reset | Operator/HMI, line control | Move Stopped or Complete toward Idle |
| 2 | Start | Operator/HMI, line control | Begin production from Idle |
| 3 | Stop | Operator/HMI, line control | Controlled stop |
| 4 | Hold | Operator/HMI, internal logic | Pause because of an internal condition |
| 5 | Unhold | Operator/HMI | Resume from Held |
| 6 | Suspend | Line control, interlocks | Pause because of an external condition |
| 7 | Unsuspend | Line control, interlocks | Resume from Suspended |
| 8 | Abort | Operator, fault logic | Fast stop to safe condition |
| 9 | Clear | Operator | Clear fault condition after Abort |
| 10 | Complete | Internal logic, some implementations | Signal run complete [Unverified: handling of this command differs between implementations; the base model drives Execute to Completing through State Complete] |

#### Transition Rules

| From | Trigger | To |
| --- | --- | --- |
| Stopped | Reset | Resetting |
| Resetting | State Complete | Idle |
| Idle | Start | Starting |
| Starting | State Complete | Execute |
| Execute | State Complete | Completing |
| Completing | State Complete | Complete |
| Complete | Reset | Resetting |
| Execute | Hold | Holding |
| Holding | State Complete | Held |
| Held | Unhold | Unholding |
| Unholding | State Complete | Execute |
| Execute | Suspend | Suspending |
| Suspending | State Complete | Suspended |
| Suspended | Unsuspend | Unsuspending |
| Unsuspending | State Complete | Execute |
| Most states except Stopped, Stopping, Aborting, Aborted, Clearing | Stop | Stopping |
| Stopping | State Complete | Stopped |
| Any state except Aborting, Aborted | Abort | Aborting |
| Aborting | State Complete | Aborted |
| Aborted | Clear | Clearing |
| Clearing | State Complete | Stopped |

**Key properties of the model:**

- **Abort has the highest priority** and is accepted from nearly every state.
- **Stop is the normal controlled shutdown** and is accepted from the operational states but not from states that are already stopping, aborting, or clearing.
- **Recovery from Aborted always passes through Clearing and Stopped.** Reset and Start are then required, so a fault cannot silently resume production.
- **Hold vs. Suspend** distinguishes the cause of a pause (internal machine condition vs. external upstream/downstream condition), which is essential for correct downtime attribution.

#### State Diagram

```mermaid
stateDiagram-v2
    [*] --> Stopped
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

    state "Most states (not Stopped, Stopping, Aborting, Aborted, Clearing)" as AnyStop
    AnyStop --> Stopping : Stop
    Stopping --> Stopped : SC

    state "Any state (not Aborting, Aborted)" as AnyAbort
    AnyAbort --> Aborting : Abort
    Aborting --> Aborted : SC
    Aborted --> Clearing : Clear
    Clearing --> Stopped : SC
```

`SC` denotes the State Complete event raised by the unit's own logic.

### Unit Modes

A **unit mode** selects which behavior the unit performs in each state and which states are used. Different modes may use the full model or a subset.

| Mode | Typical Meaning | Typical State Subset |
| --- | --- | --- |
| **Producing (Automatic)** | Normal automated production | Full model |
| **Maintenance** | Technician-driven operation, often with relaxed interlocks and manual motion | Reduced: Stopped, Resetting, Idle, Starting, Execute, Stopping, Aborting, Aborted, Clearing, Holding, Held, Unholding |
| **Manual** | Operator jogging or single-step control of individual equipment | Reduced, with Execute meaning "manual control enabled" |

The base model defines Producing, Maintenance, and Manual and allows user-defined modes such as Changeover, Clean-out, Setup, and Dry-run. Numeric mode assignments beyond the first three vary by implementation [Unverified]. Rules commonly applied:

- Mode changes are accepted only in specific wait states (typically Stopped or Aborted in the base model). Some implementations also allow Idle. Confirm in your guide.
- Each mode has its own definitions of what "Starting" or "Execute" does. For example, Execute in Manual mode enables jog controls rather than running an automatic cycle.
- Mode-specific behavior should be configuration-driven (tables or function blocks per mode) rather than scattered conditionals.

### PackTags: Standard Data Interface

PackTags define a common data structure so any HMI or supervisory system can read and command any PackML unit. Names below follow the commonly published layout. Verify exact names and data types in the implementation guide you use.

| Group | Examples | Purpose |
| --- | --- | --- |
| **Command (Cmd)** | `UnitMode`, `UnitModeChangeRequest`, `CntrlCmd`, `CmdChangeRequest`, `MachSpeed`, `MaterialInterlock` | Inputs from HMI, line control, MES |
| **Status (Sts)** | `StateCurrent`, `StateRequested`, `StateChangeInProcess`, `UnitModeCurrent`, `UnitModeRequested`, `MachSpeed`, `CurMachSpeed` | Outputs describing live condition |
| **Admin** | `ProdConsumedCount[]`, `ProdProcessedCount[]`, `ProdDefectiveCount[]`, `StateCumulativeTimes[]`, `ModeCumulativeTimes[]`, `StopReason`, `Alarm[]`, `Warning[]` | Counts, timing, alarms, and diagnostics for OEE and analysis |

Illustrative structure (language-neutral):

```text
PackMLUnit
├── Cmd
│   ├── UnitMode              : INT   (requested mode)
│   ├── UnitModeChangeRequest : BOOL  (rising edge applies mode)
│   ├── CntrlCmd              : INT   (1..10, see command table)
│   ├── CmdChangeRequest      : BOOL  (rising edge applies command)
│   └── MachSpeed             : REAL  (units/min setpoint)
├── Sts
│   ├── StateCurrent          : INT   (0..17)
│   ├── UnitModeCurrent       : INT
│   └── CurMachSpeed          : REAL
└── Admin
    ├── StateCumulativeTimes  : ARRAY[1..17] OF REAL (seconds)
    ├── ProdProcessedCount[]  : array of counters
    ├── StopReason            : struct (ID, text, category)
    └── Alarm[]               : array of struct (ID, message, trigger time, ack time)
```

The **change-request handshake** (a command value paired with a rising-edge request bit) prevents a held command value from being re-applied repeatedly and makes command acceptance explicit.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="100%" role="img" aria-labelledby="pm1">
<title id="pm1">PackML Unit Interface and Layered Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="470" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">PackML Unit Interface and Layered Control Architecture (svg_diagram)</text>
<rect x="200" y="50" width="520" height="80" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="460" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Line Control / MES / SCADA / HMI</text>
<text x="460" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Operators, recipes, line coordination, OEE, historian</text>
<text x="460" y="116" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">(OPC UA, MQTT, fieldbus, PackTags)</text>
<rect x="200" y="190" width="520" height="110" rx="8" fill="#fdf1e0" stroke="#c98a2b" />
<text x="460" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">PackML Unit State Machine</text>
<text x="460" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Mode manager + state manager + command arbitration</text>
<text x="460" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">State and mode timers, counters, stop reasons, alarms</text>
<text x="460" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">17 states, 3+ modes, 10 commands</text>
<rect x="200" y="360" width="520" height="80" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="460" y="388" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Equipment Modules and Control Modules</text>
<text x="460" y="410" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Robot cell, conveyors, vision, grippers, feeders, drives, I/O</text>
<text x="460" y="426" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Own sequencing; report State Complete upward</text>
<rect x="760" y="190" width="180" height="110" rx="8" fill="#f5eefa" stroke="#8a5cb0" />
<text x="850" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Safety System</text>
<text x="850" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Independent, hardwired or</text>
<text x="850" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">safety-rated; not part</text>
<text x="850" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">of the state model</text>
<line x1="360" y1="130" x2="360" y2="188" stroke="#555555" stroke-width="2" marker-end="url(#pa)" />
<text x="352" y="165" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">Cmd: mode, command, speed</text>
<line x1="560" y1="188" x2="560" y2="132" stroke="#555555" stroke-width="2" marker-end="url(#pa)" />
<text x="568" y="165" text-anchor="start" font-family="sans-serif" font-size="11" fill="#333333">Sts: state, mode, counts, alarms</text>
<line x1="360" y1="300" x2="360" y2="358" stroke="#555555" stroke-width="2" marker-end="url(#pa)" />
<text x="352" y="335" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">State commands per module</text>
<line x1="560" y1="358" x2="560" y2="302" stroke="#555555" stroke-width="2" marker-end="url(#pa)" />
<text x="568" y="335" text-anchor="start" font-family="sans-serif" font-size="11" fill="#333333">State Complete, faults</text>
<line x1="760" y1="245" x2="722" y2="245" stroke="#8a5cb0" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#pa)" />
<text x="741" y="182" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Trips to Abort</text>
<rect x="20" y="450" width="920" height="1" fill="#bbbbbb" />
</svg>

**Key Points (architecture)**

- Commands flow down, and status, counts, and State Complete signals flow up.
- The unit state machine arbitrates between competing command sources (local HMI, line controller, MES) so only one authority issues commands at a time.
- The safety system is independent. It may force the unit into Aborting, but the state model never replaces the safety function.

### Implementation Examples

#### Example 1: IEC 61131-3 Structured Text State Manager

Enumerations (prefixed to avoid identifier collisions between states and commands):

```iecst
TYPE E_PackMLState :
(
    S_Undefined    := 0,
    S_Clearing     := 1,
    S_Stopped      := 2,
    S_Starting     := 3,
    S_Idle         := 4,
    S_Suspended    := 5,
    S_Execute      := 6,
    S_Stopping     := 7,
    S_Aborting     := 8,
    S_Aborted      := 9,
    S_Holding      := 10,
    S_Held         := 11,
    S_Unholding    := 12,
    S_Suspending   := 13,
    S_Unsuspending := 14,
    S_Resetting    := 15,
    S_Completing   := 16,
    S_Complete     := 17
) INT;
END_TYPE

TYPE E_PackMLCmd :
(
    C_None      := 0,
    C_Reset     := 1,
    C_Start     := 2,
    C_Stop      := 3,
    C_Hold      := 4,
    C_Unhold    := 5,
    C_Suspend   := 6,
    C_Unsuspend := 7,
    C_Abort     := 8,
    C_Clear     := 9
) INT;
END_TYPE
```

State manager function block:

```iecst
FUNCTION_BLOCK FB_PackMLStateManager
VAR_INPUT
    eCmd            : E_PackMLCmd;      // command value
    bCmdRequest     : BOOL;             // command accepted on rising edge
    bStateComplete  : BOOL;             // SC from equipment logic for the current acting state
END_VAR
VAR_OUTPUT
    eState          : E_PackMLState := E_PackMLState.S_Stopped;
    bCmdRejected    : BOOL;             // pulses for one scan when a command is illegal
END_VAR
VAR
    fbReqTrig       : R_TRIG;
    bStopAllowed    : BOOL;
END_VAR

fbReqTrig(CLK := bCmdRequest);
bCmdRejected := FALSE;

bStopAllowed := NOT (eState = E_PackMLState.S_Stopped
                  OR eState = E_PackMLState.S_Stopping
                  OR eState = E_PackMLState.S_Aborting
                  OR eState = E_PackMLState.S_Aborted
                  OR eState = E_PackMLState.S_Clearing);

// 1) Highest priority: Abort, then Stop
IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Abort
   AND eState <> E_PackMLState.S_Aborting AND eState <> E_PackMLState.S_Aborted THEN
    eState := E_PackMLState.S_Aborting;

ELSIF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Stop AND bStopAllowed THEN
    eState := E_PackMLState.S_Stopping;

ELSE
    // 2) Normal transitions
    CASE eState OF
        E_PackMLState.S_Stopped:
            IF fbReqTrig.Q THEN
                IF eCmd = E_PackMLCmd.C_Reset THEN eState := E_PackMLState.S_Resetting;
                ELSE bCmdRejected := TRUE; END_IF
            END_IF

        E_PackMLState.S_Resetting:
            IF bStateComplete THEN eState := E_PackMLState.S_Idle; END_IF

        E_PackMLState.S_Idle:
            IF fbReqTrig.Q THEN
                IF eCmd = E_PackMLCmd.C_Start THEN eState := E_PackMLState.S_Starting;
                ELSE bCmdRejected := TRUE; END_IF
            END_IF

        E_PackMLState.S_Starting:
            IF bStateComplete THEN eState := E_PackMLState.S_Execute; END_IF

        E_PackMLState.S_Execute:
            IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Hold THEN
                eState := E_PackMLState.S_Holding;
            ELSIF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Suspend THEN
                eState := E_PackMLState.S_Suspending;
            ELSIF bStateComplete THEN
                eState := E_PackMLState.S_Completing;
            ELSIF fbReqTrig.Q THEN
                bCmdRejected := TRUE;
            END_IF

        E_PackMLState.S_Holding:
            IF bStateComplete THEN eState := E_PackMLState.S_Held; END_IF

        E_PackMLState.S_Held:
            IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Unhold THEN
                eState := E_PackMLState.S_Unholding;
            ELSIF fbReqTrig.Q THEN
                bCmdRejected := TRUE;
            END_IF

        E_PackMLState.S_Unholding:
            IF bStateComplete THEN eState := E_PackMLState.S_Execute; END_IF

        E_PackMLState.S_Suspending:
            IF bStateComplete THEN eState := E_PackMLState.S_Suspended; END_IF

        E_PackMLState.S_Suspended:
            IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Unsuspend THEN
                eState := E_PackMLState.S_Unsuspending;
            ELSIF fbReqTrig.Q THEN
                bCmdRejected := TRUE;
            END_IF

        E_PackMLState.S_Unsuspending:
            IF bStateComplete THEN eState := E_PackMLState.S_Execute; END_IF

        E_PackMLState.S_Completing:
            IF bStateComplete THEN eState := E_PackMLState.S_Complete; END_IF

        E_PackMLState.S_Complete:
            IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Reset THEN
                eState := E_PackMLState.S_Resetting;
            ELSIF fbReqTrig.Q THEN
                bCmdRejected := TRUE;
            END_IF

        E_PackMLState.S_Stopping:
            IF bStateComplete THEN eState := E_PackMLState.S_Stopped; END_IF

        E_PackMLState.S_Aborting:
            IF bStateComplete THEN eState := E_PackMLState.S_Aborted; END_IF

        E_PackMLState.S_Aborted:
            IF fbReqTrig.Q AND eCmd = E_PackMLCmd.C_Clear THEN
                eState := E_PackMLState.S_Clearing;
            ELSIF fbReqTrig.Q THEN
                bCmdRejected := TRUE;
            END_IF

        E_PackMLState.S_Clearing:
            IF bStateComplete THEN eState := E_PackMLState.S_Stopped; END_IF
    END_CASE
END_IF
```

**Design notes for the PLC implementation:**

- The state manager is separate from the equipment logic that does the work. The equipment logic reads `eState`, runs the behavior for the current state and mode, and raises `bStateComplete` when finished.
- `bStateComplete` should be cleared whenever the state changes, so a stale completion cannot skip the next acting state.
- Acting states need **timeouts** and fault handling. An equipment module that never reports completion would otherwise leave the unit stuck.
- The enumeration values are placeholders for your target runtime. Qualified enumerations and attribute syntax differ between CODESYS, TwinCAT, and Siemens TIA Portal.

#### Example 2: Python Reference Model with Time Accounting

This model is useful for simulation, digital twins, unit tests, and gateway logic.

```python
from __future__ import annotations
import time
from enum import IntEnum


class State(IntEnum):
    UNDEFINED = 0
    CLEARING = 1
    STOPPED = 2
    STARTING = 3
    IDLE = 4
    SUSPENDED = 5
    EXECUTE = 6
    STOPPING = 7
    ABORTING = 8
    ABORTED = 9
    HOLDING = 10
    HELD = 11
    UNHOLDING = 12
    SUSPENDING = 13
    UNSUSPENDING = 14
    RESETTING = 15
    COMPLETING = 16
    COMPLETE = 17


class Cmd(IntEnum):
    RESET = 1
    START = 2
    STOP = 3
    HOLD = 4
    UNHOLD = 5
    SUSPEND = 6
    UNSUSPEND = 7
    ABORT = 8
    CLEAR = 9


# Command-driven transitions from wait states and Execute
TRANSITIONS = {
    (State.STOPPED,   Cmd.RESET):     State.RESETTING,
    (State.COMPLETE,  Cmd.RESET):     State.RESETTING,
    (State.IDLE,      Cmd.START):     State.STARTING,
    (State.EXECUTE,   Cmd.HOLD):      State.HOLDING,
    (State.HELD,      Cmd.UNHOLD):    State.UNHOLDING,
    (State.EXECUTE,   Cmd.SUSPEND):   State.SUSPENDING,
    (State.SUSPENDED, Cmd.UNSUSPEND): State.UNSUSPENDING,
    (State.ABORTED,   Cmd.CLEAR):     State.CLEARING,
}

# Automatic transitions on State Complete (acting states)
STATE_COMPLETE = {
    State.RESETTING:    State.IDLE,
    State.STARTING:     State.EXECUTE,
    State.EXECUTE:      State.COMPLETING,
    State.COMPLETING:   State.COMPLETE,
    State.HOLDING:      State.HELD,
    State.UNHOLDING:    State.EXECUTE,
    State.SUSPENDING:   State.SUSPENDED,
    State.UNSUSPENDING: State.EXECUTE,
    State.STOPPING:     State.STOPPED,
    State.ABORTING:     State.ABORTED,
    State.CLEARING:     State.STOPPED,
}

STOP_EXCLUDED = {State.STOPPED, State.STOPPING, State.ABORTING,
                 State.ABORTED, State.CLEARING}
ABORT_EXCLUDED = {State.ABORTING, State.ABORTED}


class PackMLUnit:
    def __init__(self, clock=time.monotonic):
        self._clock = clock
        self.state = State.STOPPED
        self._entered = clock()
        self.cumulative = {s: 0.0 for s in State}   # seconds per state
        self.history = []                            # (t, from, to, reason)

    def _enter(self, new: State, reason: str) -> None:
        now = self._clock()
        self.cumulative[self.state] += now - self._entered
        self.history.append((now, self.state, new, reason))
        self.state, self._entered = new, now

    def command(self, cmd: Cmd) -> bool:
        """Apply a command. Returns False if it is illegal in the current state."""
        if cmd is Cmd.ABORT and self.state not in ABORT_EXCLUDED:
            self._enter(State.ABORTING, cmd.name)
            return True
        if cmd is Cmd.STOP and self.state not in STOP_EXCLUDED:
            self._enter(State.STOPPING, cmd.name)
            return True
        target = TRANSITIONS.get((self.state, cmd))
        if target is None:
            return False
        self._enter(target, cmd.name)
        return True

    def state_complete(self) -> bool:
        """Raised by equipment logic when the acting state's work is done."""
        target = STATE_COMPLETE.get(self.state)
        if target is None:
            return False                              # wait states ignore SC
        self._enter(target, "SC")
        return True


if __name__ == "__main__":
    u = PackMLUnit()
    steps = [
        ("cmd", Cmd.START),      # illegal in Stopped
        ("cmd", Cmd.RESET), ("sc", None),
        ("cmd", Cmd.START), ("sc", None),
        ("cmd", Cmd.HOLD),  ("sc", None),
        ("cmd", Cmd.UNHOLD), ("sc", None),
        ("cmd", Cmd.ABORT), ("sc", None),
        ("cmd", Cmd.CLEAR), ("sc", None),
    ]
    print("Start:", u.state.name)
    for kind, arg in steps:
        if kind == "cmd":
            ok = u.command(arg)
            print(f"{arg.name:<8} -> {u.state.name}" if ok
                  else f"{arg.name:<8} rejected in {u.state.name}")
        else:
            u.state_complete()
            print(f"SC       -> {u.state.name}")
```

**Output**

```text
Start: STOPPED
START    rejected in STOPPED
RESET    -> RESETTING
SC       -> IDLE
START    -> STARTING
SC       -> EXECUTE
HOLD     -> HOLDING
SC       -> HELD
UNHOLD   -> UNHOLDING
SC       -> EXECUTE
ABORT    -> ABORTING
SC       -> ABORTED
CLEAR    -> CLEARING
SC       -> STOPPED
```

#### Example 3: Property-Based Transition Tests

```python
import pytest
from packml_model import PackMLUnit, State, Cmd, STOP_EXCLUDED, ABORT_EXCLUDED

@pytest.mark.parametrize("state", [s for s in State
                                   if s not in ABORT_EXCLUDED and s is not State.UNDEFINED])
def test_abort_reachable_from_every_state(state):
    u = PackMLUnit()
    u.state = state
    assert u.command(Cmd.ABORT)
    assert u.state is State.ABORTING

@pytest.mark.parametrize("state", list(STOP_EXCLUDED))
def test_stop_rejected_in_excluded_states(state):
    u = PackMLUnit()
    u.state = state
    assert not u.command(Cmd.STOP)

def test_recovery_from_abort_requires_reset_and_start():
    u = PackMLUnit()
    u.command(Cmd.RESET); u.state_complete()          # Idle
    u.command(Cmd.START); u.state_complete()          # Execute
    u.command(Cmd.ABORT); u.state_complete()          # Aborted
    u.command(Cmd.CLEAR); u.state_complete()          # Stopped
    assert u.state is State.STOPPED                    # not Execute
    assert not u.command(Cmd.START)                    # cannot restart directly
```

### Hierarchical Coordination

Larger systems layer state machines:

- **Line level:** a line controller commands each machine and aggregates their states. Line states are derived (for example "line Execute" only when all machines are in Execute).
- **Machine level:** the PackML unit commands its equipment modules (robot, conveyor, vision).
- **Equipment-module level:** each module may expose a reduced state set (for example Idle, Running, Held, Faulted) that maps onto the unit's acting states.

**Command propagation and aggregation rules (common practice, not mandated):**

| Unit Command | Equipment Module Behavior | Unit Reports State Complete When |
| --- | --- | --- |
| Reset (Resetting) | Home axes, clear counters, verify readiness | All modules report ready |
| Start (Starting) | Enable drives, move to start pose, ramp conveyors | All modules report running or ready |
| Hold (Holding) | Finish or park current motion, preserve process state | All modules reach a stable hold |
| Stop (Stopping) | Controlled deceleration, disable outputs | All modules are stopped |
| Abort (Aborting) | Fast shutdown, de-energize safely | All modules are in safe condition |

**Material and handshake interlocks** (upstream and downstream availability) typically drive Suspend and Unsuspend automatically. For example, a robot palletizer suspends when the infeed is starved and unsuspends when product returns.

### Performance Accounting and OEE

Because every unit time slice belongs to exactly one state, cumulative state timers make **time-based loss accounting** straightforward.

#### Typical Time Classification

The mapping below is a common convention. Individual sites and tools define their own loss trees, so treat it as a starting point [Inference].

| Category | States (typical) | Interpretation |
| --- | --- | --- |
| **Productive** | Execute | Machine is producing |
| **Internal downtime** | Held, Holding, Unholding, Aborted, Aborting, Clearing, Stopped (unplanned) | Machine-caused stoppage |
| **External downtime (blocked/starved)** | Suspended, Suspending, Unsuspending | Waiting on upstream/downstream |
| **Planned/standby** | Idle, Complete, Resetting, Starting, Stopped (planned) | Ready or in changeover |

#### OEE Calculation

Overall Equipment Effectiveness combines availability $A$, performance $P$, and quality $Q$:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{exec}}{T_{planned}}, \qquad P = \frac{N_{total}}{r_{ideal} \cdot T_{exec}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

where $T_{exec}$ is the cumulative time in Execute, $T_{planned}$ is the scheduled production time, $r_{ideal}$ is the ideal rate (units per unit time), $N_{total}$ is the processed count, and $N_{good}$ is the good count (processed minus defective).

**Worked example:** a robotic packing cell is scheduled for 480 min. The state timers show 420 min in Execute. The ideal rate is 60 units/min, the cell processed 22,680 units, and 22,000 were good.

$$A = \frac{420}{480} = 0.875$$



$$P = \frac{22680}{60 \times 420} = 0.90$$



$$Q = \frac{22000}{22680} \approx 0.970$$



$$OEE \approx 0.875 \times 0.90 \times 0.970 \approx 0.764$$

The cell achieves roughly 76.4% OEE. State timers supply $T_{exec}$ automatically, and PackTags counters supply $N_{total}$ and $N_{good}$.

#### Stop Reasons and Alarms

State alone does not explain *why* the unit stopped. Pair state transitions with:

- **Stop reason codes** (hierarchical: category, subcategory, equipment) recorded when entering Held, Stopping, or Aborting.
- **Alarm records** with ID, message, severity, trigger time, and acknowledgement time.
- **Timestamps** from a synchronized clock (NTP or PTP) so events from several machines can be correlated.

### Integration Patterns

| Interface | Pattern |
| --- | --- |
| **OPC UA (PackML companion specification)** | Expose state, mode, commands (as methods or writable variables), counts, and alarms in a standard information model, enabling plug-and-play clients [Unverified: node structure depends on the specification version]. |
| **OPC UA for Machinery** | Expose a coarse item state (such as executing or not executing) and operation mode for generic monitoring. A PackML unit can map its 17 states onto the coarse model while retaining detailed PackML nodes. |
| **MQTT / Sparkplug-style publishing** | Publish `StateCurrent`, mode, counts, and alarms as retained or birth-certificate metrics. Publish state transitions as events and keep counters as periodic metrics. |
| **Fieldbus (EtherNet/IP, PROFINET, EtherCAT)** | Map Cmd and Sts structures into cyclic I/O assemblies for line controllers and HMIs. |
| **MES / ISA-95 Level 3** | Consume state timers, counts, and stop reasons for OEE, order tracking, and genealogy. |
| **Historian / time series platform** | Store state transitions as events and state durations as intervals. |

**Gateway pattern (illustrative):**

```text
PLC (PackTags) ──OPC UA──> Edge gateway ──MQTT──> Broker ──> MES / OEE / Dashboards
                               │
                               └── adds: site/line/machine identity, UTC timestamps,
                                         schema version, edge buffering
```

Publish **transitions as events** (`from`, `to`, `reason`, `timestamp`) in addition to sampling `StateCurrent`. Polling alone can miss short states such as brief Holding episodes.

### Application to Robotics

A robotic cell maps naturally onto PackML. The table shows typical behavior for a pick-and-place robot cell. Real cells vary with application and safety design.

| State | Example Robot-Cell Behavior |
| --- | --- |
| Resetting | Verify tooling, home axes, clear part-presence data, reset counters |
| Idle | Servos enabled or parked in a ready pose, awaiting Start |
| Starting | Enable drives, move to cycle start pose, start vision and conveyors |
| Execute | Run pick-and-place cycles, update counts, monitor quality |
| Holding | Complete or safely park the current motion, preserve part and process state |
| Held | Wait for operator intervention (gripper jam cleared, tool change) |
| Unholding | Re-verify pose and gripper state, resume cycle |
| Suspending | Finish current cycle, park because downstream is blocked |
| Suspended | Wait for downstream readiness |
| Completing | Process remaining parts, finalize batch record |
| Stopping | Controlled deceleration, retreat to a safe pose, disable drives |
| Aborting | Fast stop, brakes engaged, outputs to safe condition |
| Clearing | Reset fault latches, acknowledge alarms, verify safety circuit recovery |

**Design considerations for robotics:**

- **Mode mapping:** Manual mode typically enables jogging and teach functions, Maintenance enables slow-speed or reduced-force motion, and Producing runs the automatic program.
- **Robot controller boundaries:** many industrial robot controllers have their own program-state model. A common architecture runs the PackML state machine on the cell PLC and uses robot controller handshakes (start, pause, program running, fault) as inputs and outputs of the equipment-module logic.
- **Motion-aware acting states:** Holding and Stopping should define explicit motion behavior (finish current move vs. stop immediately) because the right answer depends on process and collision risk.
- **Mobile robots and fleets:** for AMRs, PackML-style states can describe the **vehicle or mission manager** (Idle, Executing mission, Held for obstacle, Suspended for traffic, Aborted on fault), while navigation internals remain in the robot's own software.

#### Relationship to ROS 2 Managed (Lifecycle) Nodes

ROS 2 lifecycle nodes use a different, smaller state model: primary states Unconfigured, Inactive, Active, and Finalized, with transition states such as Configuring, Activating, Deactivating, CleaningUp, ShuttingDown, and ErrorProcessing. The two models serve different purposes. Lifecycle governs **software component readiness**, whereas PackML governs **machine operating behavior**.

| ROS 2 Lifecycle | Possible PackML Correspondence [Inference] |
| --- | --- |
| Unconfigured / Inactive | Stopped, Idle (software loaded but not producing) |
| Activating | Starting |
| Active | Execute |
| Deactivating | Stopping or Holding |
| ErrorProcessing / Finalized | Aborting, Aborted |

A **bridge node** can translate PackML commands into lifecycle transitions of the relevant nodes and aggregate lifecycle states back into State Complete signals. The correspondence is a design choice and not defined by either standard.

### Safety and Fault Handling

- **PackML is not a safety function.** Emergency stop, safeguarding, safe torque off, and speed or force limiting must be implemented with safety-rated hardware and logic according to the applicable machinery and robot safety standards (for example ISO 13849-1, IEC 62061, ISO 10218, ISO 13850).
- **Abort is a control-level response, not an emergency stop.** A safety trip should cut energy independently of the state machine. The state machine then observes the trip and moves to Aborting and Aborted so the control system, HMI, and logs match physical reality.
- **Safe conditions per state:** define explicitly what Holding, Stopping, and Aborting do to each actuator (brake, hold position, de-energize, vent).
- **Fault classification:** map fault severity to the response. Minor process faults may trigger Hold, equipment faults may trigger Stop, and serious or safety-related faults trigger Abort.
- **Recovery discipline:** require Clear, then Reset, then Start after serious faults. Never resume production automatically after an abort or safety trip unless a risk assessment permits it.
- **Watchdogs:** timeouts on acting states, communications watchdogs on remote command sources, and heartbeat monitoring between PLC and supervisory systems.

### Testing and Verification

| Technique | What It Checks |
| --- | --- |
| **Transition-table unit tests** | Every legal transition fires, every illegal command is rejected |
| **Reachability analysis** | All 17 states reachable, and Abort reachable from all states except where excluded |
| **Invariant assertions** | For example "Execute is entered only from Starting, Unholding, or Unsuspending" |
| **Timeout injection** | Equipment modules that never report State Complete trigger a fault, not a hang |
| **Simulation / digital twin** | Run the state machine against a simulated cell to validate sequencing before commissioning |
| **Command-source arbitration tests** | Competing HMI, line controller, and MES commands are resolved deterministically |
| **Fault-injection** | Safety trip during every state results in Aborted without unsafe motion |
| **Interface conformance** | PackTags and OPC UA nodes expose the expected names, types, and semantics |

Behavior can differ between PLC platforms (scan order, edge-detection semantics, retentive memory), so validate on the target hardware.

### Design Guidance

1. **Implement the standard model first,** then add mode-specific behavior. Avoid custom states unless essential, because they break interoperability.
2. **Keep the state manager generic** and put machine-specific behavior in per-state, per-mode equipment logic.
3. **Give every acting state a defined completion criterion** and a timeout.
4. **Use Hold for internal causes and Suspend for external causes** so downtime attribution stays meaningful.
5. **Record transitions as events with reasons and UTC timestamps,** not just current-state snapshots.
6. **Define one command authority at a time** (local vs. remote) and expose it in status.
7. **Retain the minimum necessary state across power cycles,** and decide explicitly whether power-up enters Stopped or Aborted.
8. **Version your interface** (PackTags layout, OPC UA model) and document deviations from the standard.

### Common Pitfalls

1. Treating PackML as a safety mechanism and relying on Abort instead of safety-rated stops.
2. Forgetting to clear `State Complete` between acting states, causing skipped states.
3. Acting states with no timeout, leaving the unit stuck when a module fails.
4. Allowing mode changes in states where it is unsafe or undefined.
5. Merging Hold and Suspend, which makes OEE loss attribution unreliable.
6. Level-triggered commands (held command values) that re-fire after state changes, instead of edge-triggered requests.
7. Multiple command sources writing simultaneously without arbitration.
8. Sampling only `StateCurrent` at a slow rate and missing short-lived states.
9. Resuming production automatically after Abort without Clear, Reset, and Start.
10. Custom, undocumented state names and numbers that defeat the purpose of standardization.

**Key Points**

- PackML defines **17 states** (6 wait, 11 acting), **commands**, and **unit modes**, giving machines a common operating vocabulary.
- **Abort** is accepted from nearly all states, **Stop** from the operational states, and recovery from Aborted always goes through Clearing, Stopped, Reset, and Start.
- **State Complete** drives automatic transitions out of acting states and requires explicit completion logic and timeouts.
- **Hold vs. Suspend** separates internal from external causes of pause and makes downtime accounting meaningful.
- **PackTags** (Cmd, Sts, Admin) standardize the data interface, and cumulative state timers plus counters feed OEE directly.
- PackML integrates with **OPC UA**, MQTT gateways, and MES/ISA-95, and can be bridged to **ROS 2** lifecycle management, but it is not a replacement for either.
- The model governs behavior and reporting. **Safety functions remain independent.**

**Conclusion**

PackML turns an ad hoc collection of machine behaviors into a predictable, observable, and testable state machine. A well-implemented unit enforces legal transitions, exposes a uniform interface for operators and supervisory systems, and records time and events that support OEE and root-cause analysis. For robotics and automation architectures, the most effective approach is to place a standard PackML unit above equipment modules and robot controllers, tie it to independent safety systems, and publish its state and events through standard interfaces such as OPC UA and MQTT. Variation across vendors and revisions is real, so conformance should be validated against the specific implementation guide and platform in use.

**Related Topics**

- ISA-88 physical, procedural, and process models
- ISA-95 (IEC 62264) integration of machine data with MES and ERP
- OPC UA information modeling and the PackML and Machinery companion specifications
- OPC UA for Machinery building blocks (machine identification, item state, operation mode)
- PackTags design and OMAC implementation guides
- OEE, TEEP, and loss-tree analysis from state data
- Sequential Function Chart (SFC) and IEC 61131-3 state machine patterns
- IEC 61499 function-block state machines
- Machine safety architectures (ISO 13849, IEC 62061, ISO 10218) and their relationship to control states
- ROS 2 lifecycle nodes and behavior trees for robot software orchestration
- Line control, material handling interlocks, and multi-machine coordination
- Digital twin and simulation-based validation of machine sequences
- MQTT Sparkplug and event-driven publication of machine state
- Alarm management (ISA-18.2) and stop-reason taxonomies