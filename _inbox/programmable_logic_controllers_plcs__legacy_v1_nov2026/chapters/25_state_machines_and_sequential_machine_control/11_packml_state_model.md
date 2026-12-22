## PackML State Model

### Overview

The **PackML State Model** is a standardized finite state machine that defines the operational states, the commands that move a machine between those states, and the rules governing each transition. It is part of **PackML (Packaging Machine Language)**, originally developed by the OMAC Packaging Workgroup and published as **ISA-TR88.00.02** (*Machine and Unit States: An Implementation Example of ISA-88*). Although created for packaging, it is widely used for any discrete or batch machine, such as fillers, cappers, case packers, labelers, and assembly cells.

A **finite state machine (FSM)** is a control model in which a system is always in exactly one state out of a finite set, and moves to another state only when a defined trigger occurs. A PLC typically evaluates this once per scan cycle, which is the repeated read-inputs / execute-logic / write-outputs loop.

The PackML state model provides:

- A **common vocabulary** (Idle, Execute, Held, Aborted, etc.) shared by machine builders, integrators, and end users.
- **Predictable behavior** during startup, normal production, interruptions, and faults.
- A **consistent data interface** to HMIs, SCADA, MES, and OEE systems.
- **Reusable code structure**, since each state maps to a code routine or sequence.

### Standards Background

| Item | Description |
| --- | --- |
| ISA-TR88.00.02 | The technical report defining the PackML state model, unit modes, and tag structure. Revised several times (for example 2008, 2015, 2022; exact numbering and revision details vary by edition). |
| ISA-88 (IEC 61512) | Batch control standard whose physical and procedural models inspired PackML's *unit* concept. |
| OMAC | Organization for Machine Automation and Control, which originated PackML and PackTags. |
| PackTags | The standardized tag naming and data structure for exchanging state, mode, command, and admin data. |
| OPC UA PackML companion specification | An OPC Foundation information model for exposing PackML data via OPC UA ([Unverified] exact specification number, commonly cited as OPC 30050). |

**Note:** PackML defines behavior and data structure, not the internal logic of each state. The machine builder writes what actually happens inside each state.

### Core Concepts

#### State Types

PackML classifies the 17 states into two categories:

- **Wait States**: stable states in which the machine remains until a command arrives. No automatic transition occurs out of a wait state. The wait states are Stopped, Idle, Suspended, Held, Complete, and Aborted.
- **Acting States**: states in which the machine performs active work. They exit automatically when the work finishes, signalled by **State Complete (SC)**. The acting states are Resetting, Starting, Execute, Completing, Holding, Unholding, Suspending, Unsuspending, Stopping, Aborting, and Clearing.

**State Complete (SC)** is an internal event, raised by the logic of an acting state, that means "the work in this state is finished; proceed to the next state."

Execute is a special acting state. In continuous production it may run indefinitely, and it exits to Completing only when its production objective is met (for example, a batch count is reached) or when a command interrupts it.

#### Commands

Commands are operator, HMI, or supervisory requests to change state. PackML defines nine:

| Command | Numeric Value | Purpose |
| --- | --- | --- |
| Reset | 1 | Prepare the machine for production from Stopped or Complete |
| Start | 2 | Begin production from Idle |
| Stop | 3 | Controlled, orderly stop |
| Hold | 4 | Pause production because of an internal condition (typically an equipment issue) |
| Unhold | 5 | Resume production after Held |
| Suspend | 6 | Pause production because of an external condition (upstream/downstream) |
| Unsuspend | 7 | Resume production after Suspended |
| Abort | 8 | Fast, emergency-style stop to a safe condition |
| Clear | 9 | Clear fault conditions after Aborted |

(Value 0 is Undefined. Many implementations also assign 10 to State Complete.)

### The 17 States in Detail

#### Wait States

| State | Meaning | Typical Machine Condition |
| --- | --- | --- |
| **Stopped** | Machine is powered, at rest, and has completed its stop sequence. Awaiting Reset. | Drives disabled or held, outputs in safe state, alarms visible |
| **Idle** | Machine has been reset and is ready; it waits for a Start command. | Axes homed, guards closed, air and power OK, no production motion |
| **Suspended** | Production is paused because of an external process condition (such as starved infeed or blocked outfeed). | Machine ready to resume, often with reduced motion or idle conveyors |
| **Held** | Production is paused because of an internal condition or operator request. | Product often retained in process; machine awaiting Unhold |
| **Complete** | Normal production objective finished. Awaiting Reset. | Batch counted, last product cleared |
| **Aborted** | Machine stopped abnormally because of a fault or Abort command. Awaiting Clear. | Outputs safe, fault latched, minimal activity |

#### Acting States

| State | Entered From | Purpose | Exits To (on SC) |
| --- | --- | --- | --- |
| **Resetting** | Stopped, Complete | Return mechanisms to home, clear state data, prepare for production | Idle |
| **Starting** | Idle | Pre-production sequence: warning horn, drive enable, ramp-up, interlock checks | Execute |
| **Execute** | Starting, Unholding, Unsuspending | Normal production operation | Completing |
| **Completing** | Execute | Wind down: finish in-process product, flush, final counts | Complete |
| **Holding** | Execute (see note) | Orderly transition into a paused internal-condition state | Held |
| **Unholding** | Held | Re-establish conditions to resume production | Execute |
| **Suspending** | Execute | Orderly transition into a paused external-condition state | Suspended |
| **Unsuspending** | Suspended | Restore production conditions | Execute |
| **Stopping** | Nearly any state (Stop command) | Controlled deceleration and stop; complete in-process motions where practical | Stopped |
| **Aborting** | Nearly any state (Abort command) | Fastest practical stop to a safe condition | Aborted |
| **Clearing** | Aborted | Clear fault conditions, verify the machine can leave the abort condition | Stopped |

**Note on Hold origin:** The standard's diagram centers Hold on Execute. Some editions and implementations also permit Hold from Starting or Idle. This is edition-dependent, so verify against the specific edition and library in use.

### State Model Diagram

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting: Reset
    Resetting --> Idle: SC
    Idle --> Starting: Start
    Starting --> Execute: SC
    Execute --> Completing: SC
    Completing --> Complete: SC
    Complete --> Resetting: Reset

    Execute --> Holding: Hold
    Holding --> Held: SC
    Held --> Unholding: Unhold
    Unholding --> Execute: SC

    Execute --> Suspending: Suspend
    Suspending --> Suspended: SC
    Suspended --> Unsuspending: Unsuspend
    Unsuspending --> Execute: SC

    Stopping --> Stopped: SC

    Aborting --> Aborted: SC
    Aborted --> Clearing: Clear
    Clearing --> Stopped: SC

    note right of Stopping
        Stop command is accepted from most
        states (see Global Transitions)
    end note

    note right of Aborting
        Abort command is accepted from most
        states (see Global Transitions)
    end note
```

### Transition Rules

| From State | Trigger | To State |
| --- | --- | --- |
| Stopped | Reset | Resetting |
| Resetting | SC | Idle |
| Idle | Start | Starting |
| Starting | SC | Execute |
| Execute | SC | Completing |
| Completing | SC | Complete |
| Complete | Reset | Resetting |
| Execute | Hold | Holding |
| Holding | SC | Held |
| Held | Unhold | Unholding |
| Unholding | SC | Execute |
| Execute | Suspend | Suspending |
| Suspending | SC | Suspended |
| Suspended | Unsuspend | Unsuspending |
| Unsuspending | SC | Execute |
| Any state except Stopped, Stopping, Aborting, Aborted, Clearing | Stop | Stopping |
| Stopping | SC | Stopped |
| Any state except Aborting, Aborted | Abort | Aborting |
| Aborting | SC | Aborted |
| Aborted | Clear | Clearing |
| Clearing | SC | Stopped |

### Global Transitions: Stop and Abort

Stop and Abort are **global** commands. They are not tied to a single source state; they override the normal flow.

```mermaid
flowchart TD
    A[Any active or waiting state] -->|Stop command| B[Stopping]
    A -->|Abort command or critical fault| C[Aborting]
    B -->|SC| D[Stopped]
    C -->|SC| E[Aborted]
    E -->|Clear| F[Clearing]
    F -->|SC| D
    B -.->|Abort during stopping| C
```

Key rules:

- **Abort outranks Stop.** If both are requested in the same scan, Abort wins. An Abort issued during Stopping is normally honored.
- **Stop is not accepted** while already Stopped, Stopping, Aborted, or Aborting. Whether it is accepted in Clearing varies by implementation.
- **Abort is not accepted** while already Aborting or Aborted. Whether it is accepted in Clearing is implementation-dependent, and many implementations allow it.
- After Abort, the only path back to production is **Clear → Stopped → Reset → Idle → Start**. There is deliberately no shortcut.

**Behavioral disclaimer:** Exact accept/reject rules for Stop and Abort in borderline states (such as Clearing or Resetting) can differ between standard editions and vendor libraries.

### Stop vs. Hold vs. Suspend vs. Abort

| Aspect | Stop | Hold | Suspend | Abort |
| --- | --- | --- | --- | --- |
| Cause | Operator end-of-run, planned stop | Internal issue (jam, low consumable, operator pause) | External condition (upstream starved, downstream blocked) | Fault, emergency, critical alarm |
| Speed of action | Controlled, orderly | Orderly | Orderly | As fast as safely possible |
| Resume path | Reset → Start | Unhold (back to Execute) | Unsuspend (back to Execute, often automatic) | Clear → Reset → Start |
| Product handling | Product run out or cleared | Product typically retained | Product typically retained | Product may be scrapped |
| Typical initiator | Operator / MES | Operator / machine logic | Automatic process logic | Safety event or fault logic |

### Unit Modes

A **Unit Mode** defines the *purpose* of operation. Each mode uses the same state model, but the actual behavior inside the states differs, and a mode may disable some states.

| Mode | Value | Description |
| --- | --- | --- |
| Undefined | 0 | No mode selected |
| Producing | 1 | Automatic production |
| Maintenance | 2 | Maintenance-oriented operation, often with enabled motions the operator controls |
| Manual | 3 | Manual jog / individual equipment control |
| User-defined | 4–31 | Machine-specific (for example Clean Out, Set Up, Empty Out; suggested names vary by edition) |

**Mode-change rule (typical):** Mode changes are generally permitted only in a quiescent state such as Stopped (and often Aborted). The PLC should reject mode-change requests in other states and expose a `ModeChangeInProcess` flag while switching.

#### Illustrative Mode / State Availability Matrix

This matrix is illustrative only. Actual availability is machine-specific.

| State | Producing | Maintenance | Manual |
| --- | --- | --- | --- |
| Stopped | Yes | Yes | Yes |
| Resetting | Yes | Yes | Optional |
| Idle | Yes | Yes | Optional |
| Starting | Yes | Yes | Optional |
| Execute | Yes | Yes (operator-driven) | Yes (jog) |
| Completing / Complete | Yes | No | No |
| Holding / Held / Unholding | Yes | Optional | No |
| Suspending / Suspended / Unsuspending | Yes | No | No |
| Stopping | Yes | Yes | Yes |
| Aborting / Aborted / Clearing | Yes | Yes | Yes |

### Numeric State Encoding

PackML tags expose the state as an integer (`StateCurrent`), enabling HMIs and historians to decode it without strings:

| Value | State | Value | State |
| --- | --- | --- | --- |
| 0 | Undefined | 9 | Aborted |
| 1 | Clearing | 10 | Holding |
| 2 | Stopped | 11 | Held |
| 3 | Starting | 12 | Unholding |
| 4 | Idle | 13 | Suspending |
| 5 | Suspended | 14 | Unsuspending |
| 6 | Execute | 15 | Resetting |
| 7 | Stopping | 16 | Completing |
| 8 | Aborting | 17 | Complete |

### PackTags Data Structure

PackTags organize data into three groups:

| Group | Prefix | Direction | Content (examples) |
| --- | --- | --- | --- |
| **Command** | `Cmd` | Supervisory/HMI → machine | `UnitModeChangeRequest`, `CntrlCmd`, `CmdChangeRequest`, `MachSpeed`, `Parameter[]`, `Product[]`, `Ingredients[]` |
| **Status** | `Status` | Machine → supervisory/HMI | `UnitModeCurrent`, `StateCurrent`, `StateRequested`, `ModeChangeInProcess`, `MachSpeed`, `CurMachSpeed`, `MaterialInterlock` |
| **Admin** | `Admin` | Machine → supervisory/HMI | `ModeCurrentTime[]`, `StateCurrentTime[]`, `ModeStateTime[][]`, `StopReason`, `Alarm[]`, `AlarmExtent`, `Warning[]`, `ProdConsumedCount[]`, `ProdProcessedCount[]`, `ProdDefectiveCount[]` |

The command interface commonly uses a **change-request handshake**: the client writes the command value and then sets `CmdChangeRequest` (or the equivalent) to TRUE. The machine accepts the command, executes the transition, and clears the request bit. Vendors implement this handshake with some variation.

### PLC Implementation Architecture

A common structure separates the logic into three layers:

```mermaid
flowchart TD
    A[HMI / SCADA / MES] -->|Cmd tags| B[Command Arbitration]
    C[Physical buttons: Start, Stop, Reset] -->|Cmd tags| B
    D[Fault and alarm logic] -->|Abort / Stop / Hold requests| B
    B --> E[PackML State Engine]
    E -->|StateCurrent, UnitModeCurrent| F[State Routines]
    F -->|State Complete| E
    F --> G[Equipment Modules / Control Modules]
    G --> H[Drives, valves, actuators]
    E -->|Status and Admin tags| A
```

1. **Command arbitration**: merges requests from the HMI, hardwired pushbuttons, MES, and fault logic, and applies priority (Abort > Stop > others).
2. **State engine**: holds `StateCurrent`, validates commands against the transition table, and advances state on SC.
3. **State routines**: per-state logic (often one routine per state per mode) that drives equipment modules and generates SC.

#### Example: State Engine in Structured Text

**Example**



```
(* Global constants *)
VAR_GLOBAL CONSTANT
    ST_CLEARING    : INT := 1;
    ST_STOPPED     : INT := 2;
    ST_STARTING    : INT := 3;
    ST_IDLE        : INT := 4;
    ST_SUSPENDED   : INT := 5;
    ST_EXECUTE     : INT := 6;
    ST_STOPPING    : INT := 7;
    ST_ABORTING    : INT := 8;
    ST_ABORTED     : INT := 9;
    ST_HOLDING     : INT := 10;
    ST_HELD        : INT := 11;
    ST_UNHOLDING   : INT := 12;
    ST_SUSPENDING  : INT := 13;
    ST_UNSUSPENDING: INT := 14;
    ST_RESETTING   : INT := 15;
    ST_COMPLETING  : INT := 16;
    ST_COMPLETE    : INT := 17;

    CMD_RESET   : INT := 1;
    CMD_START   : INT := 2;
    CMD_STOP    : INT := 3;
    CMD_HOLD    : INT := 4;
    CMD_UNHOLD  : INT := 5;
    CMD_SUSPEND : INT := 6;
    CMD_UNSUSPEND : INT := 7;
    CMD_ABORT   : INT := 8;
    CMD_CLEAR   : INT := 9;
END_VAR

FUNCTION_BLOCK FB_PackMLStateEngine
VAR_INPUT
    bStateComplete : BOOL;      // SC raised by the active state routine
    bCriticalFault : BOOL;      // Forces Abort
END_VAR
VAR_IN_OUT
    iCntrlCmd : INT;            // Consumed (reset to 0) when accepted
END_VAR
VAR_OUTPUT
    iStateCurrent : INT := 2;   // Power-up in Stopped
END_VAR
VAR
    bGlobalTaken : BOOL;
END_VAR

bGlobalTaken := FALSE;

// ---- 1. Global transitions (highest priority first) ----
IF (iCntrlCmd = CMD_ABORT OR bCriticalFault)
   AND iStateCurrent <> ST_ABORTING AND iStateCurrent <> ST_ABORTED THEN
    iStateCurrent := ST_ABORTING;
    iCntrlCmd := 0;
    bGlobalTaken := TRUE;

ELSIF iCntrlCmd = CMD_STOP
   AND iStateCurrent <> ST_STOPPED  AND iStateCurrent <> ST_STOPPING
   AND iStateCurrent <> ST_ABORTING AND iStateCurrent <> ST_ABORTED
   AND iStateCurrent <> ST_CLEARING THEN
    iStateCurrent := ST_STOPPING;
    iCntrlCmd := 0;
    bGlobalTaken := TRUE;
END_IF

// ---- 2. Normal transitions ----
IF NOT bGlobalTaken THEN
    CASE iStateCurrent OF

        ST_STOPPED:
            IF iCntrlCmd = CMD_RESET THEN
                iStateCurrent := ST_RESETTING; iCntrlCmd := 0;
            END_IF

        ST_RESETTING:
            IF bStateComplete THEN iStateCurrent := ST_IDLE; END_IF

        ST_IDLE:
            IF iCntrlCmd = CMD_START THEN
                iStateCurrent := ST_STARTING; iCntrlCmd := 0;
            END_IF

        ST_STARTING:
            IF bStateComplete THEN iStateCurrent := ST_EXECUTE; END_IF

        ST_EXECUTE:
            IF iCntrlCmd = CMD_HOLD THEN
                iStateCurrent := ST_HOLDING; iCntrlCmd := 0;
            ELSIF iCntrlCmd = CMD_SUSPEND THEN
                iStateCurrent := ST_SUSPENDING; iCntrlCmd := 0;
            ELSIF bStateComplete THEN
                iStateCurrent := ST_COMPLETING;
            END_IF

        ST_HOLDING:
            IF bStateComplete THEN iStateCurrent := ST_HELD; END_IF

        ST_HELD:
            IF iCntrlCmd = CMD_UNHOLD THEN
                iStateCurrent := ST_UNHOLDING; iCntrlCmd := 0;
            END_IF

        ST_UNHOLDING:
            IF bStateComplete THEN iStateCurrent := ST_EXECUTE; END_IF

        ST_SUSPENDING:
            IF bStateComplete THEN iStateCurrent := ST_SUSPENDED; END_IF

        ST_SUSPENDED:
            IF iCntrlCmd = CMD_UNSUSPEND THEN
                iStateCurrent := ST_UNSUSPENDING; iCntrlCmd := 0;
            END_IF

        ST_UNSUSPENDING:
            IF bStateComplete THEN iStateCurrent := ST_EXECUTE; END_IF

        ST_COMPLETING:
            IF bStateComplete THEN iStateCurrent := ST_COMPLETE; END_IF

        ST_COMPLETE:
            IF iCntrlCmd = CMD_RESET THEN
                iStateCurrent := ST_RESETTING; iCntrlCmd := 0;
            END_IF

        ST_STOPPING:
            IF bStateComplete THEN iStateCurrent := ST_STOPPED; END_IF

        ST_ABORTING:
            IF bStateComplete THEN iStateCurrent := ST_ABORTED; END_IF

        ST_ABORTED:
            IF iCntrlCmd = CMD_CLEAR THEN
                iStateCurrent := ST_CLEARING; iCntrlCmd := 0;
            END_IF

        ST_CLEARING:
            IF bStateComplete THEN iStateCurrent := ST_STOPPED; END_IF
    END_CASE
END_IF
```

**Implementation notes:**

- Invalid commands (for example, Start while Stopped) remain unconsumed and should be cleared or flagged by the arbitration layer so they do not linger and fire unexpectedly later.
- The code that raises `bStateComplete` must drop it when the state changes. Otherwise a stale SC can skip the next acting state in the following scan. A common technique is to latch a "state entered" one-shot and ignore SC on the first scan of a new state.
- Syntax for constants and `VAR_IN_OUT` varies between vendors' IEC 61131-3 dialects, so adapt as needed.

#### Example: State Routine Dispatch

**Example**



```
CASE iStateCurrent OF

    ST_RESETTING:
        // Move axes to home, clear sequence step counters
        Axis1_Home := TRUE;
        Axis2_Home := TRUE;
        bStateComplete := Axis1_Homed AND Axis2_Homed AND AirPressureOK;

    ST_STARTING:
        // Sound horn for 3 s, then enable conveyor
        tHorn(IN := TRUE, PT := T#3s);
        HornOutput := NOT tHorn.Q;
        ConveyorRun := tHorn.Q;
        bStateComplete := tHorn.Q AND ConveyorAtSpeed;

    ST_EXECUTE:
        // Run production sequence
        ProductionSequence();
        bStateComplete := (ProdProcessedCount >= BatchTarget);

    ST_HOLDING:
        // Pause infeed, finish current cycle
        InfeedEnable := FALSE;
        bStateComplete := CycleIdle;

    ST_STOPPING:
        // Controlled decel, then disable
        ConveyorRun := FALSE;
        bStateComplete := ConveyorStopped;

    ST_ABORTING:
        // Immediate safe condition (non-safety-rated control logic)
        AllOutputsSafe();
        bStateComplete := AllOutputsSafeConfirmed;

END_CASE
```

### Walk-Through: Bottle Filling Machine

**Example**

A filler runs a 5,000-bottle batch in Producing mode.

| Step | Event | State Sequence |
| --- | --- | --- |
| 1 | Machine powers up | Stopped |
| 2 | Operator presses Reset | Stopped → Resetting → Idle |
| 3 | Operator presses Start | Idle → Starting → Execute |
| 4 | Capper runs out of caps (internal issue) | Execute → Holding → Held |
| 5 | Operator refills caps, presses Unhold | Held → Unholding → Execute |
| 6 | Infeed conveyor starves for 20 s (external cause) | Execute → Suspending → Suspended |
| 7 | Bottles return, automatic Unsuspend | Suspended → Unsuspending → Execute |
| 8 | Count reaches 5,000 | Execute → Completing → Complete |
| 9 | Operator presses Reset for next batch | Complete → Resetting → Idle |
| 10 | Motor overload fault during next run | Execute → Aborting → Aborted |
| 11 | Maintenance fixes fault and presses Clear | Aborted → Clearing → Stopped |

**Output** (illustrative `StateCurrent` values observed on an HMI for steps 1–5):



```
2  (Stopped)
15 (Resetting)
4  (Idle)
3  (Starting)
6  (Execute)
10 (Holding)
11 (Held)
12 (Unholding)
6  (Execute)
```

### Interfacing with Other Systems

#### HMI

- Display `StateCurrent` by name and color (a common convention is green for Execute, yellow for Held/Suspended, red for Aborted/Aborting, and grey or blue for Stopped/Idle).
- Enable only the command buttons that are valid in the current state (for example, show Unhold only in Held).
- Display `UnitModeCurrent` and prevent mode changes outside permitted states.

#### Equipment Modules and Control Modules

An **equipment module** is a functional grouping of control modules (valves, motors, drives) that performs a defined task, such as a filler head or a capper. Each module can implement its own state-aware behavior by receiving `StateCurrent` as an input. Passing the machine state down lets modules behave uniformly. For example, a conveyor module runs in Execute, decelerates in Stopping, and de-energizes in Aborting.

#### Alarms and Stop Reasons

- Populate `StopReason` (and any alarm arrays) whenever the machine leaves Execute for Holding, Stopping, or Aborting. This preserves the cause for downtime analysis.
- Map alarm severity to the command it should generate. For example: warning, no state change; recoverable process fault, Hold; critical equipment fault, Abort.

#### Multi-Unit Machines

Large lines often use a hierarchy in which a **line controller** holds a master PackML state model and each sub-machine has its own. State propagation rules (such as "line Stop propagates to all units" and "unit Hold causes upstream Suspend") are defined by the line integrator and are not fully prescribed by the standard.

### OEE and State Time Tracking

Because every machine uses the same states, state-time accumulators enable consistent OEE (Overall Equipment Effectiveness) calculation. OEE is the product of availability, performance, and quality:

$$OEE = A \times P \times Q$$

with

$$A = \frac{T_{execute}}{T_{planned}}, \qquad P = \frac{N_{total} \cdot t_{ideal}}{T_{execute}}, \qquad Q = \frac{N_{good}}{N_{total}}$$

where $T_{execute}$ is time spent in Execute, $T_{planned}$ is scheduled production time, $N_{total}$ is total units produced, $t_{ideal}$ is the ideal cycle time per unit, and $N_{good}$ is the count of good units.

A typical classification of state time for downtime analysis:

| Category | States |
| --- | --- |
| Productive | Execute |
| Internal downtime | Holding, Held, Unholding, Aborting, Aborted, Clearing |
| External downtime | Suspending, Suspended, Unsuspending |
| Planned/transition | Stopped, Resetting, Idle, Starting, Completing, Complete, Stopping |

The exact mapping of states to OEE loss categories is a site policy decision [Inference: it varies by organization].

### Safety Considerations

- **PackML is not a safety standard.** The Abort state is a *control-system* concept. It does not replace safety-rated emergency stop circuits, safety relays, safety PLCs, or functional safety standards (such as ISO 13849-1 and IEC 62061).
- Hardware-level safety functions (for example, STO, safe torque off) must act independently of the PackML state machine. A typical design lets an E-stop event trigger the safety circuit directly and also notify the standard PLC, which then moves the state machine to Aborting.
- Do not rely on state logic alone to protect personnel. Safety-critical outputs must be controlled by validated safety logic.

### Design Best Practices

- **Keep the state engine generic and separate** from machine-specific logic. This allows reuse across projects.
- **Make Stopping and Aborting robust.** They must be able to complete from any machine condition, including mid-cycle.
- **Define explicit SC conditions** for every acting state, with timeouts where a state could otherwise hang (for example, an axis that never reaches home). Route a timeout to Hold or Abort with a clear alarm message.
- **Use Hold vs. Suspend consistently**: Hold for internal causes and Suspend for external ones, so that downtime data is meaningful.
- **Use Aborted for faults only** and require an explicit Clear plus Reset sequence.
- **Initialize to Stopped at power-up**, regardless of the state before power loss, unless a documented restart strategy applies.
- **Avoid multiple writers to `CntrlCmd`.** Funnel all sources through one arbitration routine.
- **Document each state routine** with entry conditions, actions, and the exact SC condition.
- **Expose state names and numbers** to the HMI from a single source of truth to avoid mismatch.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Stale SC bit carried into the next state | A state is skipped | Clear SC on state entry; use one-shots |
| Commands left latched | Unexpected transition later | Clear commands when consumed; reject invalid commands |
| Abort/Stop ordering ambiguity | Wrong state on simultaneous requests | Fixed priority: Abort > Stop > others |
| Using Hold for external starvation | Misleading downtime statistics | Use Suspend for external conditions |
| No SC timeouts | Machine stuck in an acting state | Add watchdog timers feeding alarms |
| Treating Abort as the safety function | Safety non-compliance | Implement safety separately in safety-rated hardware/logic |
| Mode change in a running state | Inconsistent behavior | Restrict mode changes to Stopped (and Aborted) |
| Modifying the transition table per machine | Loss of standard compatibility | Customize state *content*, not transitions |

### Testing and Commissioning

1. **Transition coverage:** Exercise every row of the transition table and confirm the resulting `StateCurrent`.
2. **Negative tests:** Issue invalid commands (for example, Start in Held) and confirm they are rejected without side effects.
3. **Global command tests:** Issue Stop and Abort from every state, including during other acting states.
4. **Priority tests:** Issue Stop and Abort in the same scan.
5. **Power-cycle tests:** Verify the machine returns to Stopped (or the documented restart state).
6. **SC timeout tests:** Block each acting state's completion and verify the watchdog behavior.
7. **Mode tests:** Verify state availability and mode-change restrictions for each mode.
8. **Data integrity:** Confirm `StateCurrentTime`, counters, and `StopReason` populate correctly for the OEE/MES interface.

### Common Library Implementations

Many PLC vendors and third parties provide PackML libraries or templates. These typically include a state engine, mode manager, and PackTags data types. Examples include Rockwell Automation PackML templates for Studio 5000, B&R mapp PackML, Siemens TIA Portal PackML libraries, and Beckhoff TwinCAT PackML libraries. Product names, features, and licensing terms vary by version and should be verified in current vendor documentation.

**Key Points**

- PackML defines **17 states** (6 wait states and 11 acting states), **9 commands**, and **unit modes** for a consistent machine behavior model based on ISA-TR88.00.02.
- **Acting states** finish automatically via State Complete (SC); **wait states** require a command to exit.
- **Stop** and **Abort** are global commands. Abort has the highest priority and leads to Aborted, which can only be left via Clear → Stopped → Reset → Idle → Start.
- **Hold** handles internal causes; **Suspend** handles external causes. Using them correctly yields meaningful downtime and OEE data.
- **Unit modes** (Producing, Maintenance, Manual, and user-defined) reuse the same state model with different behavior and available states.
- The **PackTags** structure (Command, Status, Admin) standardizes HMI, SCADA, and MES integration.
- PackML is **not a safety system**. Safety functions must be implemented independently with safety-rated components.
- Implementation details, such as accepted-command rules in borderline states and the Hold origin states, vary by standard edition and vendor library.

**Related Topics**

- PackTags data structure and naming conventions
- ISA-88 physical and procedural models (units, equipment modules, control modules)
- Sequential Function Chart (SFC) implementation of state routines
- Command arbitration and HMI/MES command interface handshakes
- OEE calculation and downtime categorization from PackML state times
- OPC UA information model for PackML
- Alarm management and stop-reason classification
- Functional safety integration with machine state control
- Line-level state coordination across multi-machine packaging lines
- Fault recovery strategies and automatic restart logic