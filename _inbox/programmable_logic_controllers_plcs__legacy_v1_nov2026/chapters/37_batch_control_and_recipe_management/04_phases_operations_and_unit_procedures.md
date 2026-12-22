## Phases, Operations, and Unit Procedures


### Overview

ISA-88 (ANSI/ISA-88, adopted internationally as IEC 61512) organizes batch sequencing into a four-level **Procedural Control Model**:

| Level | Scope | Executes On |
| --- | --- | --- |
| Procedure | Strategy for making a batch in a process cell | Process cell |
| **Unit Procedure** | Ordered set of operations that carries out a contiguous process in a single unit | Unit |
| **Operation** | Ordered set of phases that accomplishes a major processing activity | Unit (or equipment module) |
| **Phase** | Smallest element of procedural control that accomplishes a process-oriented task | Unit or equipment module |

The same hierarchy applies to both **recipe procedural elements** (product knowledge: what to make, with what parameters) and **equipment procedural elements** (equipment capability: how to dose, heat, or transfer safely). The two are linked at the phase level through a phase identifier, a parameter list, and a report list.

**Key Points**

- A **phase** is the main interface between recipe logic and PLC code. It is parameterized by the recipe, follows a standard state model, and knows nothing about which product is being made.
- An **operation** sequences phases to accomplish a major task (Charge, Heat and React, Discharge).
- A **unit procedure** sequences operations within one unit and is the natural scope for unit allocation: the unit is acquired at the start and released at the end.
- Sequencing belongs to the operation and unit procedure levels. Phases do not call other phases.
- Hold, restart, stop, and abort behavior is designed into each phase, not added during commissioning.
- Procedural elements are data and structure. A new product should be a new recipe table, not new PLC logic.

### Hierarchy and Execution Scope

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img">
<title>Unit Procedure, Operation, and Phase Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Unit Procedure, Operation, and Phase Hierarchy (svg_diagram)</text>
<rect x="300" y="48" width="260" height="46" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="430" y="76" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Procedure: Make Detergent Base</text>
<rect x="120" y="140" width="260" height="46" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="250" y="168" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Unit Procedure: React in R101</text>
<rect x="480" y="140" width="260" height="46" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="610" y="168" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Unit Procedure: Finish in B201</text>
<rect x="30" y="240" width="170" height="46" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="268" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Operation: Charge</text>
<rect x="220" y="240" width="190" height="46" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="315" y="268" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Operation: Heat and React</text>
<rect x="520" y="240" width="170" height="46" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="605" y="268" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Operation: Blend</text>
<rect x="700" y="240" width="140" height="46" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="770" y="268" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Operation: Discharge</text>
<rect x="20" y="350" width="90" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="65" y="372" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Phase:</text>
<text x="65" y="388" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Add Material</text>
<rect x="120" y="350" width="90" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="165" y="372" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Phase:</text>
<text x="165" y="388" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Add Material</text>
<rect x="225" y="350" width="90" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="270" y="372" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Phase:</text>
<text x="270" y="388" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Heat to SP</text>
<rect x="325" y="350" width="90" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="370" y="372" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Phase:</text>
<text x="370" y="388" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Agitate Hold</text>
<line x1="430" y1="94" x2="250" y2="140" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="430" y1="94" x2="610" y2="140" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="220" y1="186" x2="115" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="280" y1="186" x2="315" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="580" y1="186" x2="605" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="640" y1="186" x2="770" y2="240" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="90" y1="286" x2="65" y2="350" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="140" y1="286" x2="165" y2="350" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="290" y1="286" x2="270" y2="350" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<line x1="340" y1="286" x2="370" y2="350" stroke="#111111" stroke-width="2" marker-end="url(#arr4)" />
<text x="430" y="440" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Each unit procedure executes on one unit. Phases are reused with different parameters.</text>
</svg>

### Phases

#### Definition

A phase is the lowest level of procedural control that accomplishes a process-oriented task. Examples: Add Material, Heat to Setpoint, Agitate and Hold, Transfer Out, Pressurize, Vent, CIP Rinse.

Phases exist in two forms:

| Form | Where It Lives | Content |
| --- | --- | --- |
| Recipe phase | In the recipe | Phase identifier, parameter values, and report requirements |
| Equipment phase | In the PLC, DCS, or batch controller | Executable logic with state model, hold, restart, stop, and abort behavior |

The batch manager links them: when execution reaches a recipe phase, it finds the named equipment phase on the allocated unit, writes the parameters, and issues commands.

#### Phase Interface

| Element | Direction | Notes |
| --- | --- | --- |
| Command | Batch manager to phase | Start, Hold, Restart, Stop, Abort, Reset |
| State | Phase to batch manager | Idle, Running, Complete, Holding, Held, and so on |
| Parameters | Batch manager to phase | Written before Start and latched when the phase leaves Idle |
| Reports | Phase to batch manager | Actual values, valid at Complete and snapshotted on Hold and Abort |
| Failure code | Phase to batch manager | Reason for a Hold or an Abort |
| Mode and owner | Both | Who currently controls the phase: batch manager or operator |

#### Parameter and Report Categories

| Category | Direction | Examples |
| --- | --- | --- |
| Process input | Into the process | Material identity and target quantity |
| Process parameter | Control setting | Setpoint, speed, duration, rate |
| Process output | Out of the process | Expected yield, quality target |
| Report parameter | Equipment to recipe | Actual mass added, actual time, peak temperature |

#### Phase State Model

The commonly used ISA-88-style state set follows. Exact states and transitions vary by implementation and by the applicable technical report (such as ISA-TR88.00.02), so confirm against the project's batch software.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Run logic done
    Running --> Pausing: Phase pause request
    Pausing --> Paused: Pause done
    Paused --> Running: Condition cleared
    Running --> Holding: Hold or failure
    Pausing --> Holding: Hold
    Paused --> Holding: Hold
    Holding --> Held: Hold done
    Held --> Restarting: Restart
    Restarting --> Running: Restart done
    Running --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Stop done
    Running --> Aborting: Abort
    Held --> Aborting: Abort
    Stopping --> Aborting: Abort
    Aborting --> Aborted: Abort done
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

| State | Type | Meaning |
| --- | --- | --- |
| Idle | Wait | Ready, not executing |
| Running | Active | Performing its task |
| Complete | Wait | Finished normally, waiting for Reset |
| Pausing / Paused | Active / Wait | Phase-initiated suspension, for example waiting for a process condition |
| Holding / Held | Active / Wait | Orderly suspension on command or detected failure; can resume |
| Restarting | Active | Returning from Held to Running |
| Stopping / Stopped | Active / Wait | Orderly termination, normally without resuming |
| Aborting / Aborted | Active / Wait | Fast shutdown to a safe state |

**Hold versus Stop versus Abort**

| Command | Intent | Speed | Resumable |
| --- | --- | --- | --- |
| Hold | Suspend in a controlled way so the batch can continue | Orderly | Yes (Restart) |
| Stop | End the phase in an orderly way | Orderly | Normally no |
| Abort | Reach a safe state as quickly as possible, for example after a major fault | Fast | No |

#### Phase Design Rules

1. **Generic and parameterized.** "Add Material" takes material, target, and tolerance as parameters. It does not exist as "Add Water" and "Add Surfactant".
2. **Right-sized.** A phase accomplishes a process-oriented task. A single device action (Open Valve XV101) is a control module command. A whole processing stage is an operation or unit procedure.
3. **Product-independent.** No product names, formulas, or recipe-specific branches inside a phase.
4. **Self-protecting.** It supervises its own task (for example no-flow, timeout, limit violation) and requests a Hold on failure. The control and equipment modules beneath it still enforce interlocks.
5. **Complete state behavior.** Each output has a defined condition in Holding, Held, Stopping, Aborting, and on restart.
6. **Parameters latched at Start.** Changes during Running do not take effect unless the design explicitly allows "download during run" parameters.
7. **No phase-to-phase calls.** Sequencing and coordination live above the phase.

#### Phase Library Examples

| Phase | Typical Parameters | Typical Reports | Typical Failures |
| --- | --- | --- | --- |
| Add Material | Material ID, target mass, pre-act, tolerance | Actual mass | No flow, supply empty, over-target |
| Heat to Setpoint | Target temperature, max time, ramp limit | Final temperature, elapsed time | Timeout, over-temperature |
| Agitate and Hold | Speed, duration | Actual duration, average speed | Motor fault, low speed |
| Transfer Out | Destination, mass or volume limit | Mass transferred | Route not available, pump fault |
| Pressurize | Target pressure, rate | Final pressure | Leak, timeout |
| CIP Rinse | Volume, conductivity limit | Final conductivity | Return conductivity not reached |

#### Phase Design Table

Create one design record per phase, and treat it as the specification for both the PLC code and the recipe tooling.

| Field | Content |
| --- | --- |
| Phase name and ID | Add Material (ID 1) |
| Parameters | Name, units, range, default, scalable or not |
| Reports | Name, units, when captured |
| Failure codes | Code, text, trigger, default action |
| Running behavior | Outputs and supervision |
| Holding behavior | How outputs reach the hold condition |
| Restart behavior | What is rechecked, what is recalculated |
| Stop behavior | Orderly ending actions |
| Abort behavior | Fast safe-state actions |
| Interlocks used | Permissives from equipment and control modules |

### Phase Implementation in Structured Text

#### Types

```iecst
TYPE E_PhaseState :
(
    PS_IDLE       := 0,
    PS_RUNNING    := 1,
    PS_COMPLETE   := 2,
    PS_PAUSING    := 3,
    PS_PAUSED     := 4,
    PS_HOLDING    := 5,
    PS_HELD       := 6,
    PS_RESTARTING := 7,
    PS_STOPPING   := 8,
    PS_STOPPED    := 9,
    PS_ABORTING   := 10,
    PS_ABORTED    := 11
);
END_TYPE

TYPE E_PhaseCmd :
(
    PC_NONE    := 0,
    PC_START   := 1,
    PC_HOLD    := 2,
    PC_RESTART := 3,
    PC_STOP    := 4,
    PC_ABORT   := 5,
    PC_RESET   := 6
);
END_TYPE

TYPE ST_PhaseIF :
STRUCT
    eCmd     : E_PhaseCmd;                 // written by the executor
    eState   : E_PhaseState;               // written by the phase block
    rParam   : ARRAY[1..4] OF REAL;        // recipe parameters
    rReport  : ARRAY[1..2] OF REAL;        // report parameters
    iFault   : INT;                        // failure code
END_STRUCT
END_TYPE

TYPE ST_RecipeStep :
STRUCT
    iPhaseId : INT;                        // which equipment phase to call
    rParam   : ARRAY[1..4] OF REAL;        // parameters for that call
END_STRUCT
END_TYPE
```

Enumeration names are prefixed to avoid collisions. Some platforms require qualified names (for example `E_PhaseState.PS_IDLE`), so adjust to your compiler.

#### Reusable Phase State Engine

```iecst
FUNCTION_BLOCK FB_PhaseStateEngine
VAR_INPUT
    eCmd         : E_PhaseCmd;
    xRunDone     : BOOL;    // phase-specific logic finished its work
    xPauseReq    : BOOL;    // phase-internal pause request
    xPauseDone   : BOOL;
    xHoldDone    : BOOL;    // outputs are in the hold condition
    xRestartDone : BOOL;
    xStopDone    : BOOL;
    xAbortDone   : BOOL;
    xFailure     : BOOL;    // detected failure, requests a hold
END_VAR

VAR_OUTPUT
    eState       : E_PhaseState := PS_IDLE;
END_VAR

VAR
    xStoppable   : BOOL;
    xAbortable   : BOOL;
END_VAR

xStoppable := (eState = PS_RUNNING) OR (eState = PS_PAUSING) OR (eState = PS_PAUSED)
              OR (eState = PS_HOLDING) OR (eState = PS_HELD) OR (eState = PS_RESTARTING);
xAbortable := xStoppable OR (eState = PS_STOPPING);

// Abort has priority, then Stop
IF (eCmd = PC_ABORT) AND xAbortable THEN
    eState := PS_ABORTING;
ELSIF (eCmd = PC_STOP) AND xStoppable THEN
    eState := PS_STOPPING;
ELSE
    CASE eState OF

        PS_IDLE:
            IF eCmd = PC_START THEN
                eState := PS_RUNNING;
            END_IF

        PS_RUNNING:
            IF xRunDone THEN
                eState := PS_COMPLETE;
            ELSIF (eCmd = PC_HOLD) OR xFailure THEN
                eState := PS_HOLDING;
            ELSIF xPauseReq THEN
                eState := PS_PAUSING;
            END_IF

        PS_PAUSING:
            IF eCmd = PC_HOLD THEN
                eState := PS_HOLDING;
            ELSIF xPauseDone THEN
                eState := PS_PAUSED;
            END_IF

        PS_PAUSED:
            IF eCmd = PC_HOLD THEN
                eState := PS_HOLDING;
            ELSIF NOT xPauseReq THEN
                eState := PS_RESTARTING;
            END_IF

        PS_HOLDING:
            IF xHoldDone THEN
                eState := PS_HELD;
            END_IF

        PS_HELD:
            IF eCmd = PC_RESTART THEN
                eState := PS_RESTARTING;
            END_IF

        PS_RESTARTING:
            IF (eCmd = PC_HOLD) OR xFailure THEN
                eState := PS_HOLDING;
            ELSIF xRestartDone THEN
                eState := PS_RUNNING;
            END_IF

        PS_STOPPING:
            IF xStopDone THEN
                eState := PS_STOPPED;
            END_IF

        PS_ABORTING:
            IF xAbortDone THEN
                eState := PS_ABORTED;
            END_IF

        PS_COMPLETE, PS_STOPPED, PS_ABORTED:
            IF eCmd = PC_RESET THEN
                eState := PS_IDLE;
            END_IF

    END_CASE
END_IF
```

#### Equipment Phase: Heat to Setpoint

This phase enables a temperature loop and completes when the temperature has stayed within a band for a settling time. It demonstrates non-trivial hold and restart behavior.

```iecst
FUNCTION_BLOCK FB_Ph_HeatToSP
VAR_INPUT
    eCmd       : E_PhaseCmd;
    rSetpoint  : REAL;                 // degC, recipe parameter
    rBand      : REAL := 1.0;          // degC, in-band tolerance
    tSettle    : TIME := T#60S;        // time in band to declare complete
    tMaxTime   : TIME := T#60M;        // maximum allowed time
    rTemp      : REAL;                 // degC, measured
END_VAR

VAR_OUTPUT
    eState     : E_PhaseState;
    xLoopEn    : BOOL;                 // to the PID control module
    rLoopSP    : REAL;                 // to the PID control module
    rFinalTemp : REAL;                 // report parameter
    tElapsed   : TIME;                 // report parameter
    iFault     : INT;                  // 1 = timeout
END_VAR

VAR
    fbEngine   : FB_PhaseStateEngine;
    tonSettle  : TON;
    tonMax     : TON;
    xInBand    : BOOL;
    rSPLatched : REAL;
    xFailure   : BOOL;
    xRunDone   : BOOL;
END_VAR

// latch the parameter while idle so later changes do not alter a running phase
IF fbEngine.eState = PS_IDLE THEN
    rSPLatched := rSetpoint;
    iFault := 0;
END_IF

xInBand := ABS(rTemp - rSPLatched) <= rBand;

// settling timer counts only while Running and in band
tonSettle(IN := (fbEngine.eState = PS_RUNNING) AND xInBand, PT := tSettle);
// overall time limit counts while the phase is active
tonMax(IN := (fbEngine.eState = PS_RUNNING) OR (fbEngine.eState = PS_RESTARTING), PT := tMaxTime);

xRunDone := tonSettle.Q;

IF tonMax.Q THEN
    xFailure := TRUE;
    iFault   := 1;
ELSE
    xFailure := FALSE;
END_IF

// hold, stop, abort: loop disabled in every state except Running (and Restarting)
// the loop module itself drives its output to its defined hold value
fbEngine(eCmd         := eCmd,
         xRunDone     := xRunDone,
         xHoldDone    := NOT xLoopEn,
         xRestartDone := TRUE,
         xStopDone    := NOT xLoopEn,
         xAbortDone   := NOT xLoopEn,
         xFailure     := xFailure);

eState  := fbEngine.eState;
xLoopEn := (eState = PS_RUNNING) OR (eState = PS_RESTARTING);
rLoopSP := rSPLatched;

IF (eState = PS_RUNNING) OR (eState = PS_COMPLETE) THEN
    rFinalTemp := rTemp;
END_IF
```

**Key Points**

- Disabling the loop on Hold is a design choice. Some processes require the loop to keep running during a Hold (to maintain temperature), so the **hold condition** for each output must come from the phase design table and the process requirements.
- The elapsed-time limit uses a TON that resets when the phase leaves the active states. A real design also needs to decide whether time spent in Held counts toward the limit.
- Failure latching: here the timeout request remains while the timer output stays true. A production phase should latch the failure and clear it on Reset or Restart.

### Operations

#### Definition

An operation is an independent processing activity made of an ordered set of phases. It accomplishes a major task in a unit, such as Charge, Heat and React, Cool, Discharge, or Clean.

| Property | Description |
| --- | --- |
| Content | Ordered (and possibly parallel) phases with parameters |
| Scope | A single unit (or an equipment module within it) |
| Independence | Can in principle be started, held, and restarted as a whole |
| Typical boundary | A natural place to pause between major steps, or for an operator confirmation |
| Equipment-side counterpart | An equipment operation, supported by some platforms, that the recipe refers to by name |

#### Sequencing Constructs

| Construct | Meaning | Example |
| --- | --- | --- |
| Sequence | Steps run one after another | Add Water, then Add Surfactant |
| Transition condition | A step starts only when a condition is true | Start Heat when the charge is complete and the level is above minimum |
| Parallel branch | Several phases run at the same time | Agitate while Heating |
| Selection (branch) | One of several paths based on a condition | Add colorant only if the recipe option is set |
| Loop | A group of steps repeats | Repeat rinse until conductivity is in range |
| Operator prompt | The sequence waits for operator action or confirmation | Confirm material lot before charging |

These constructs are commonly drawn as a **sequential function chart (SFC)**, which is the usual graphical language for recipe procedures and operations (IEC 61131-3 SFC, and the procedural function chart concept in ISA-88).

```mermaid
flowchart TD
    S([Start Operation: Heat and React]) --> T1[Phase: Heat to Setpoint]
    S --> T2[Phase: Agitate]
    T1 --> J{Both in required state?}
    T2 --> J
    J -- Yes --> H[Phase: Hold at Temperature]
    H --> Q{Sample required?}
    Q -- Yes --> P[Operator prompt: take sample]
    P --> E([End Operation])
    Q -- No --> E
```

#### Operation Execution Rules

- The operation starts a phase only if the phase is in Idle and the unit is acquired.
- Phase parameters are written before the Start command.
- A step completes when its phase reports Complete (or when the transition condition after it is true).
- A Hold applied to the operation is propagated to all active phases. A Restart is propagated to all Held phases. Abort propagates immediately to everything active.
- Parallel phases need rules for what happens if one fails: the usual choice is to hold all of them so the unit remains in a coherent state.

#### Operation Failure Handling Options

| Strategy | Description | Use When |
| --- | --- | --- |
| Hold and wait | Hold the operation and wait for operator action | Most failures; recoverable problems |
| Retry | Repeat the failed step a limited number of times | Transient problems (for example a failed vent) |
| Branch to a recovery path | Jump to a defined exception sequence | Known, scripted recoveries |
| Abort | Stop everything and go to safe state | Safety-related or unrecoverable failures |

### Unit Procedures

#### Definition

A unit procedure is an ordered set of operations that executes within a **single unit**. It is the natural scope for the batch manager to acquire and release the unit.

| Property | Description |
| --- | --- |
| Content | Operations with transitions, usually in sequence |
| Scope | One unit, for the entire time the unit holds the batch |
| Allocation | The unit is acquired when the unit procedure starts and released when it ends (or later if cleaning or holding is required) |
| Parallelism | Different unit procedures (on different units) may run in parallel, subject to the recipe procedure |
| Typical content | Charge, process, and discharge operations for one vessel |

#### Allocation Lifecycle

```mermaid
sequenceDiagram
    participant BM as Batch Manager
    participant U as Unit R101
    participant OP as Operations and Phases
    BM->>U: Acquire unit for batch 4711
    U-->>BM: Acquired (owner 4711)
    BM->>OP: Execute operation Charge
    OP-->>BM: Complete
    BM->>OP: Execute operation Heat and React
    OP-->>BM: Complete
    BM->>OP: Execute operation Discharge
    OP-->>BM: Complete
    BM->>U: Release unit
    U-->>BM: Released
```

#### Binding

| Binding Time | Description |
| --- | --- |
| At recipe design | Unit procedure is fixed to a specific unit |
| At batch creation | Unit chosen when the control recipe is created |
| At unit procedure start | Unit chosen dynamically from an equipment class when the unit procedure begins |

Dynamic binding improves utilization but requires that all candidate units provide the phases the recipe needs.

#### Coordination Between Unit Procedures

The **procedure** (the top level) coordinates unit procedures across units. Typical coordination points:

- **Material transfer:** the source unit procedure's Discharge operation and the destination unit procedure's Receive operation must run together, with a shared transfer module allocated to both.
- **Synchronization:** one unit procedure waits for another to reach a defined step.
- **Overlap:** the downstream unit procedure starts while the upstream one is still finishing (for example, start the blender while the reactor discharge runs).

These coordination points are in the recipe procedure, not inside phases.

### Unit Procedure Executor in Structured Text

The executor walks a table of steps, writes parameters, issues commands, supervises the active phase, and handles Hold, Restart, Stop, and Abort. This version adds explicit Hold and Restart handling and failure reporting.

```iecst
FUNCTION_BLOCK FB_UnitProcedure
VAR_INPUT
    xStart     : BOOL;      // pulse
    xHold      : BOOL;      // pulse
    xRestart   : BOOL;      // pulse
    xStop      : BOOL;      // pulse
    xAbort     : BOOL;      // pulse
    xReset     : BOOL;      // pulse
    iStepCount : INT;
END_VAR

VAR_IN_OUT
    aSteps     : ARRAY[1..20] OF ST_RecipeStep;
    aPhase     : ARRAY[1..10] OF ST_PhaseIF;
END_VAR

VAR_OUTPUT
    iStepIdx   : INT;
    xRunning   : BOOL;
    xHeld      : BOOL;
    xComplete  : BOOL;
    xStopped   : BOOL;
    xAborted   : BOOL;
    iFaultCode : INT;       // copied from the active phase on Hold or Abort
END_VAR

VAR
    iExec      : INT := 0;
    iPh        : INT;
END_VAR

CASE iExec OF

    0: // IDLE
        xComplete := FALSE;
        xStopped  := FALSE;
        xAborted  := FALSE;
        xHeld     := FALSE;
        iFaultCode := 0;
        IF xStart AND (iStepCount > 0) THEN
            iStepIdx := 1;
            xRunning := TRUE;
            iExec    := 10;
        END_IF

    10: // write parameters first, then Start
        iPh := aSteps[iStepIdx].iPhaseId;
        aPhase[iPh].rParam := aSteps[iStepIdx].rParam;
        aPhase[iPh].eCmd   := PC_START;
        iExec := 20;

    20: // wait for the phase to accept the Start
        IF aPhase[iPh].eState <> PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 30;
        END_IF

    30: // supervise the active phase
        IF xAbort THEN
            aPhase[iPh].eCmd := PC_ABORT;
            iExec := 80;
        ELSIF xStop THEN
            aPhase[iPh].eCmd := PC_STOP;
            iExec := 85;
        ELSIF xHold AND (aPhase[iPh].eState = PS_RUNNING) THEN
            aPhase[iPh].eCmd := PC_HOLD;
        ELSIF aPhase[iPh].eState = PS_HELD THEN
            // covers an operator Hold and a failure-initiated Hold
            aPhase[iPh].eCmd := PC_NONE;
            iFaultCode := aPhase[iPh].iFault;
            xHeld := TRUE;
            iExec := 35;
        ELSIF aPhase[iPh].eState = PS_COMPLETE THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 40;
        END_IF

    35: // HELD: wait for operator decision
        IF xAbort THEN
            aPhase[iPh].eCmd := PC_ABORT;
            xHeld := FALSE;
            iExec := 80;
        ELSIF xStop THEN
            aPhase[iPh].eCmd := PC_STOP;
            xHeld := FALSE;
            iExec := 85;
        ELSIF xRestart THEN
            aPhase[iPh].eCmd := PC_RESTART;
            xHeld := FALSE;
            iExec := 36;
        END_IF

    36: // wait for the phase to leave Held
        IF aPhase[iPh].eState <> PS_HELD THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 30;
        END_IF

    40: // wait for Idle, then advance
        IF aPhase[iPh].eState = PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            IF iStepIdx >= iStepCount THEN
                xRunning  := FALSE;
                xComplete := TRUE;
                iExec     := 50;
            ELSE
                iStepIdx := iStepIdx + 1;
                iExec    := 10;
            END_IF
        END_IF

    50: // COMPLETE: wait for acknowledgment
        IF xReset THEN
            iExec := 0;
        END_IF

    80: // ABORTING
        IF aPhase[iPh].eState = PS_ABORTED THEN
            xRunning := FALSE;
            xAborted := TRUE;
            iExec    := 90;
        END_IF

    85: // STOPPING
        IF aPhase[iPh].eState = PS_STOPPED THEN
            xRunning := FALSE;
            xStopped := TRUE;
            iExec    := 90;
        END_IF

    90: // ABORTED or STOPPED: wait for reset
        IF xReset THEN
            aPhase[iPh].eCmd := PC_RESET;
            iExec := 95;
        END_IF

    95: // wait for the phase to return to Idle
        IF aPhase[iPh].eState = PS_IDLE THEN
            aPhase[iPh].eCmd := PC_NONE;
            iExec := 0;
        END_IF

END_CASE
```

**Key Points**

- The executor is generic. It contains no product knowledge, so a new product is a new `aSteps` table.
- A phase's `PS_HELD` state, whether caused by an operator command or by a failure inside the phase, brings the executor to a decision state where the operator can Restart, Stop, or Abort.
- The step index `iStepIdx` and executor state `iExec` should be retentive (or reconstructable) so a controller restart does not lose the position in the recipe.
- This executor runs one phase at a time. Parallel phases require an array of active phase indices, or an SFC with parallel branches.

#### Wiring Phases to the Interface Array

```iecst
// in the unit's main program, once per scan
fbHeat(eCmd      := aPhase[2].eCmd,
       rSetpoint := aPhase[2].rParam[1],
       rBand     := aPhase[2].rParam[2],
       rTemp     := rReactorTemp);

aPhase[2].eState     := fbHeat.eState;
aPhase[2].rReport[1] := fbHeat.rFinalTemp;
aPhase[2].iFault     := fbHeat.iFault;
```

#### Example Step Table

| Step | iPhaseId | Phase | Param 1 | Param 2 | Param 3 |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | Add Material (Water) | 650.0 kg | 2.0 kg pre-act | 0 |
| 2 | 1 | Add Material (Surfactant) | 250.0 kg | 1.0 kg pre-act | 0 |
| 3 | 2 | Heat to Setpoint | 60.0 °C | 1.0 °C band | 0 |
| 4 | 3 | Agitate and Hold | 120 rpm | 1800 s | 0 |
| 5 | 4 | Transfer Out | 0 (destination code) | 0 | 0 |

### Recipe Procedure Representation

Recipes are commonly represented with a **procedural function chart (PFC)**, derived from SFC concepts.

```mermaid
flowchart TD
    A([Begin Procedure]) --> B[Unit Procedure: React in R101]
    B --> B1[Operation: Charge]
    B1 --> B2[Operation: Heat and React]
    B2 --> C{Blender B201 available?}
    C -- No --> W[Wait or arbitrate]
    W --> C
    C -- Yes --> D[Unit Procedure: Finish in B201]
    D --> D1[Operation: Blend]
    D1 --> D2[Operation: Discharge]
    D2 --> E([End Procedure])
```

### Parameters, Scaling, and Reports

A recipe parameter passed to a phase may be scaled with the batch size:

$$Q^{batch} = Q^{master} \cdot \frac{S_{batch}}{S_{master}}$$

where $S_{master}$ is the nominal batch size of the master recipe and $S_{batch}$ the actual batch size. Mark each parameter as **scalable** (material quantities) or **fixed** (temperatures, speeds). Time parameters may scale by a rule from process engineering.

**Example**

Master recipe nominal size 1000 kg, batch size 1500 kg:

| Parameter | Master Value | Scalable | Batch Value |
| --- | --- | --- | --- |
| Water target | 650 kg | Yes | 975 kg |
| Heat setpoint | 60 °C | No | 60 °C |
| Agitation speed | 120 rpm | No | 120 rpm |
| Hold time | 30 min | Rule-dependent | 30 min (fixed by rule) |

Reports flow back and are stored in the batch record. For a phase with reported actual $A$ and target $T$:

$$\varepsilon = \frac{A - T}{T} \times 100\%$$

A deviation $\varepsilon$ beyond the recipe tolerance triggers a deviation record or a Hold, depending on the recipe.

### Time and Duration Estimates

For a unit procedure with $n$ sequential operations and operation times $t_i$, the occupation time of the unit is:

$$T_{UP} = \sum_{i=1}^{n} t_i + t_{acquire} + t_{release}$$

With parallel phases inside an operation, the operation time is the maximum of the parallel branch times plus any synchronization wait:

$$t_{op} = \max_j(t_j) + t_{sync}$$

**Example**

Reactor unit procedure: Charge 20 min, Heat and React 70 min (60 min heat-and-hold in parallel with a 70 min agitate), Discharge 15 min.

$$T_{UP} = 20 + \max(60,70) + 15 = 105\ \text{min}$$

The longest branch dominates. Shortening the heat time alone would not change the result until the agitation branch is also shortened. These are planning estimates, and real durations vary with equipment and material.

### Exception Handling

| Situation | Detected By | Typical Response |
| --- | --- | --- |
| Device fault | Control module | Latch fault, report up, phase requests Hold |
| Process deviation (timeout, out of range) | Phase | Hold with a failure code |
| Operator Hold | Operator or batch manager | Orderly Hold of all active phases |
| Interlock trip | Control or equipment module, or a safety system | Abort (or independent safety action) |
| Loss of communication to the batch manager | Phase or unit | Defined safe behavior: hold or continue to a safe point |
| Controller restart | Unit | Restore retained state or force Held or Aborted, with operator verification |

**Exception strategy by level**

| Level | Responsibility |
| --- | --- |
| Phase | Detect task-level failure, request Hold, define output states for each state |
| Operation | Propagate Hold, Restart, Stop, and Abort to all active phases; coordinate parallel phases |
| Unit procedure | Own the unit during the exception; define recovery paths and when to release the unit |

Safety functions that need a defined integrity level (for example emergency shutdown or high-high trips) belong in a safety-rated system designed under a risk assessment (for example following IEC 61511 in process industries). The batch state model complements these functions and does not replace them.

### Restart and Recovery Design

Restarting a phase after a Hold is rarely just "turn the outputs back on". Each phase must define what it rechecks and recalculates.

| Phase | Restart Behavior |
| --- | --- |
| Add Material | Recompute the remaining quantity from the actual delivered amount, and continue to the original target |
| Heat to Setpoint | Re-enable the loop, restart the settling timer, and keep the elapsed total |
| Agitate and Hold | Resume with remaining time, or restart the timer, according to the process rule |
| Transfer Out | Re-verify the route and the remaining quantity before restarting the pump |

For power loss and controller restart:

1. Retain the unit owner, the step index, and each phase state and key actuals.
2. On startup, force active phases to **Held** (or **Aborted** for unsafe cases) and keep outputs in their defined safe state.
3. Require operator verification of the physical process state before Restart.

### Naming and Documentation

| Object | Pattern | Example |
| --- | --- | --- |
| Unit procedure | `<Unit>_UP_<Name>` | `R101_UP_React` |
| Operation | `<Unit>_OP_<Name>` | `R101_OP_Charge` |
| Equipment phase | `<Unit>_PH_<Action>` | `R101_PH_ADD` |
| Recipe step | Step number plus phase name | `Step 3: Heat to Setpoint` |
| Failure code | Numeric code plus text | `201: Heat timeout` |

### Design Procedure

1. **List the process actions** from the process description, and group them into operations and stages.
2. **Define unit procedures** around the units that hold the batch for each stage.
3. **Define the phase library**: one generic, parameterized phase per kind of task.
4. **Write a design record** for each phase (parameters, reports, failures, behavior in every state).
5. **Implement phases** on a reusable state engine and test each in isolation.
6. **Define operations** as phase sequences with transitions, parallel branches, and prompts.
7. **Define the executor** (table-driven or SFC) and the Hold, Restart, Stop, and Abort propagation rules.
8. **Define allocation points** for units and shared equipment modules.
9. **Define reports** and the data the batch record needs.
10. **Test** with simulated I/O, then with water or a surrogate material, then with real product.

### Testing Strategy

| Level | What to Test | Method |
| --- | --- | --- |
| Phase | Every state and transition, parameters latched, reports captured, failure detection | Simulated equipment, forced inputs, command injection |
| Operation | Sequence order, parallel branches, Hold and Restart propagation | Test harness acting as batch manager |
| Unit procedure | Allocation and release, full run, Abort at each step, recovery after restart | Water batch |
| Integrated | Multi-unit coordination, shared equipment arbitration, communication loss | Water batch, then pilot batch |

**Output** (example test log for the Add Material phase):

| Test | Stimulus | Expected | Result |
| --- | --- | --- | --- |
| Normal run | Start with target 100 kg | Valve opens, closes near 98 kg with 2 kg pre-act, Complete | Pass |
| Hold and Restart | Hold at 40 kg, then Restart | Valve closes, state Held, resumes to target | Pass |
| No flow | Supply closed | Hold with failure code after the timeout | Pass |
| Abort | Abort during Running | Valve closed, state Aborted, report captured | Pass |
| Reset | Reset after Complete | State Idle, ready for the next Start | Pass |

### Common Mistakes

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Phases that are single device actions | Very long recipes, poor readability | Move device actions into control modules |
| Phases that are whole stages | No reuse, awkward Hold and Restart | Split into operation-level phases |
| Product-specific logic inside phases | New products need PLC changes | Keep phases generic and parameterized |
| Phases calling other phases | Tight coupling, unclear Hold and Abort behavior | Sequence at the operation or unit procedure level |
| Parameters changed after Start | Unpredictable behavior and records | Latch parameters at Start |
| No restart design | Every disturbance forces an abort | Define restart behavior per phase |
| Report values captured only at Complete | Data lost on Hold or Abort | Capture at Complete, Hold, and Abort |
| Unit acquired for the whole recipe | Poor utilization of units | Acquire at unit procedure start and release at its end |
| Missing retained step state | Cannot recover after a controller restart | Retain the step index and phase states, or force a verified recovery |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Phase will not start | Phase not Idle, unit not acquired, unit mode not Automatic | Check state, owner, and mode |
| Executor stuck waiting for Idle after Reset | Reset command cleared too early, phase waiting on a condition | Trace the command and the state handshake |
| Phase stuck in Holding | Hold-done condition never true | Review the hold logic and device feedback |
| Phase stuck in Aborting | Abort logic waits on something that cannot happen | Make abort logic unconditional and fast |
| Wrong quantity delivered after Restart | Remaining quantity not recomputed | Review restart logic and actual capture |
| Parameter has an old value | Parameter written after Start | Write before Start and latch on leaving Idle |
| Recipe step skipped | Transition condition true from a previous step | Reset transition flags at step entry |
| Report values zero | Report read after Reset | Capture at Complete, Hold, and Abort |
| Batch cannot continue after controller restart | State not retained | Add retentive data or a defined recovery routine |

### Best Practices

- Keep recipes as data, and keep phases recipe-independent.
- Use one tested state engine for every phase so behavior is uniform.
- Complete the phase design record (including Hold, Restart, Stop, and Abort behavior) before coding.
- Write parameters before Start, latch them, and capture reports on Complete, Hold, and Abort.
- Place sequencing, branching, and coordination in operations and unit procedures, not in phases.
- Propagate Hold, Restart, Stop, and Abort from the unit procedure down through operations to every active phase.
- Acquire units at the start of the unit procedure and release them at its end, with defined handling for cleaning.
- Give every failure a specific code and message that an operator can act on.
- Retain step index, phase states, and key actuals, and define an operator-verified recovery.
- Keep safety functions in a separate, risk-assessed safety system.
- Test phases in isolation before assembling operations and unit procedures.

**Conclusion**

Phases, operations, and unit procedures are the executable core of ISA-88 procedural control. Phases are generic, parameterized, state-driven units of equipment capability with defined Hold, Restart, Stop, and Abort behavior. Operations arrange phases into major processing activities with sequencing, transitions, and parallel branches. Unit procedures group operations for a single unit and define the span over which the unit is allocated to a batch. Keeping product knowledge in recipe data and sequencing above the phase level makes the structure reusable, testable, and recoverable, and it supports consistent batch records across products and equipment.

**Related Topics**

- Phase state models and ISA-TR88.00.02 machine and unit states
- Sequential function charts and procedural function charts for recipe procedures
- Recipe types, formula, and equipment requirements
- Equipment classes, allocation, and arbitration of shared resources
- Batch server software and PLC phase interfaces (for example PhaseManager, FactoryTalk Batch, SIMATIC BATCH)
- Parallel phase coordination and synchronization between units
- Recipe scaling, parameter categories, and report parameters
- Batch records, deviations, and electronic signatures
- Alarm and failure code design for batch equipment (ISA-18.2)
- Process safety integration with batch control (IEC 61511)