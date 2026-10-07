## Phase Logic and State Models


### Overview

A **phase** is the lowest-level procedural element in a batch or sequential control system: a self-contained task with a clear start and end, such as adding a material, heating to a temperature, agitating for a time, or transferring a quantity. Each equipment phase is implemented in PLC or DCS code as a **finite state machine (FSM)**. It reports which state it is in, accepts a small, fixed set of commands, and moves between states according to defined rules.

State models matter because real processes do not always run from start to finish. Operators hold a batch, a sensor fails mid-dose, a downstream unit is not ready, or an emergency requires a fast shutdown. A phase written as a simple linear sequence handles only the normal path. A phase built on a state model has a defined, testable behavior for every command in every state.

This reference covers the theory of state machines as used in PLC phase logic, the state model commonly used for ISA-88 batch phases, the PackML/ISA-TR88.00.02 machine state model, the command and status interface, the design of state action logic (hold, restart, stop, abort, failure handling), a complete Structured Text example, implementation alternatives, and testing. State names, transition sets, and interface details vary by manufacturer and batch product, so confirm them against the platform documentation and the current edition of the standard.

**Safety note:** A phase state machine is a *sequencing* mechanism, not a safety function. Hold, Stop, and Abort commands are software commands with latency, so they cannot replace hardwired emergency stops, safety instrumented functions (IEC 61511 / IEC 61508), or independent interlocks. Design the phase so its safe states are reached even if the batch engine or network fails, and keep protective functions independent of phase logic.

### Foundations

#### Refresher: Where Phases Sit

ISA-88 (IEC 61512) is the batch control standard that separates recipes (what is made) from equipment (what makes it). Its procedural control model has four levels: procedure, unit procedure, operation, and phase. A *recipe phase* names a task and its parameters, and the matching *equipment phase* in the PLC performs it. The batch engine (or another supervisory layer) tells the equipment phase when to start, hold, or stop, and the equipment phase reports its state and results.

#### Finite State Machines

An FSM is defined by:

$$M = (S, \Sigma, \delta, s_0, \lambda)$$

where $S$ is a finite set of states, $\Sigma$ is the set of input events (commands and internal conditions), $\delta : S \times \Sigma \to S$ is the transition function, $s_0$ is the initial state, and $\lambda$ maps states to outputs.

| Concept | Meaning in PLC phase logic |
| --- | --- |
| **State** | A named condition of the phase, held in a single variable such as an enumeration |
| **Event** | A command from the batch engine, an internal condition (for example a fault), or a completion signal |
| **Transition** | A rule "in state A, on event E, go to state B" |
| **Action** | Logic executed while in a state, or on entering or leaving it |
| **Guard** | An extra condition that must be true for a transition to be taken |
| **Moore-style outputs** | Outputs determined by the current state only ($\lambda : S \to O$) |
| **Mealy-style outputs** | Outputs depend on state and current input |

**Moore style is preferred for phase logic.** When each state fully determines its outputs, the outputs in any state can be read directly from the code and verified during testing. It also gives a clear answer to "what is the equipment doing in state X?", which is essential for defining safe states.

**Scan-based execution.** A PLC evaluates the state machine once per scan. A transition triggered during scan $n$ takes effect in that scan or the next, depending on code order, and only one transition should occur per scan per machine. Timing behavior therefore depends on scan time and on where the state logic sits in the program, and it varies by platform.

#### Acting and Wait States

Phase state models divide states into two types.

| Type | Behavior | Examples |
| --- | --- | --- |
| **Acting state** | Executes logic, and ends when that logic finishes (a *state complete*, SC, condition) | Running, Holding, Restarting, Stopping, Aborting |
| **Wait state** | Persists until a command or condition triggers a transition; the equipment sits in a defined condition | Idle, Complete, Held, Stopped, Aborted |

The state complete (SC) event is generated *internally* by the acting-state logic and is not a command. For example, Holding is complete when the valves are closed, and the phase then moves to Held on its own.

### The ISA-88 Phase State Model

The state model below is the one commonly documented for ISA-88 batch procedural elements and used by batch products. Vendors implement variations (for example whether Pausing/Paused exist, or which commands are valid in which state), so verify against the standard edition and product documentation.

#### States

| State | Type | Meaning | Typical equipment condition |
| --- | --- | --- | --- |
| **Idle** | Wait | Ready to start; also the state after Reset | Outputs off, accumulators cleared |
| **Running** | Acting | Normal execution of the phase logic | Performing the task |
| **Complete** | Wait | Finished normally; waiting for Reset | Outputs off, reports available |
| **Pausing** | Acting | Phase-initiated move to Paused because an internal condition needs waiting | Moving to a resumable safe condition |
| **Paused** | Wait | Waiting for the internal condition to clear | Resumable |
| **Holding** | Acting | Command- or exception-initiated move to a resumable safe condition | Closing valves, stopping additions |
| **Held** | Wait | Hold achieved; waiting for Restart, Stop, or Abort | Safe, resumable |
| **Restarting** | Acting | Preparing to resume from Held | Re-establishing conditions |
| **Stopping** | Acting | Orderly termination; not intended to resume | Normal shutdown sequence |
| **Stopped** | Wait | Stop achieved; waiting for Reset | Outputs off |
| **Aborting** | Acting | Fast termination to a safe condition | Immediate safe outputs |
| **Aborted** | Wait | Abort achieved; waiting for Reset | Safe, non-resumable |

#### Commands

| Command | Purpose | Accepted from (typical) |
| --- | --- | --- |
| **Start** | Begin the phase | Idle |
| **Hold** | Suspend execution in a resumable safe condition | Running, Restarting |
| **Restart** | Resume after a hold | Held |
| **Stop** | Orderly end of the phase | Running, Pausing, Paused, Holding, Held, Restarting |
| **Abort** | Immediate move to a safe condition | Every state except Idle, Aborting, Aborted (vendor-dependent) |
| **Reset** | Return to Idle | Complete, Stopped, Aborted |

#### State Diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: SC
    Complete --> Idle: Reset
    Running --> Pausing: Pause condition
    Pausing --> Paused: SC
    Paused --> Restarting: Condition cleared
    Running --> Holding: Hold
    Holding --> Held: SC
    Held --> Restarting: Restart
    Restarting --> Running: SC
    Restarting --> Holding: Hold
    Running --> Stopping: Stop
    Pausing --> Stopping: Stop
    Paused --> Stopping: Stop
    Holding --> Stopping: Stop
    Held --> Stopping: Stop
    Restarting --> Stopping: Stop
    Stopping --> Stopped: SC
    Stopped --> Idle: Reset
    Running --> Aborting: Abort
    Holding --> Aborting: Abort
    Held --> Aborting: Abort
    Stopping --> Aborting: Abort
    Aborting --> Aborted: SC
    Aborted --> Idle: Reset
    note right of Aborting
        Abort is accepted from every state except Idle, Aborting and Aborted
    end note
```

SC means *state complete*, the internal signal that an acting state has finished its logic. The diagram shows the principal transitions, and the precise set varies by implementation.

#### Priority Rules

Commands that make the equipment safer take priority:

1. **Abort** overrides everything except being already Aborting or Aborted.
2. **Stop** overrides Hold, Restart, and normal progress.
3. **Hold** overrides normal Running progress.
4. Ordinary progress (SC, Start, Restart, Reset) is evaluated last.

A phase must accept Abort at any time, including while an acting state's logic is midway, and Abort logic must not depend on the same conditions that may have caused the problem (for example a lost communication link or failed instrument).

#### Distinguishing Hold, Pause, Stop, and Abort

|  | Hold | Pause | Stop | Abort |
| --- | --- | --- | --- | --- |
| **Initiator** | Operator, batch engine, or exception logic | Phase's own internal logic | Operator or batch engine | Operator, engine, or exception logic |
| **Intent** | Temporarily suspend and continue later | Wait for a condition, then continue automatically | Orderly end of the task | Reach safety as fast as possible |
| **Resumable** | Yes (Restart) | Yes (automatic) | No | No |
| **Speed** | Normal | Normal | Normal, orderly | Fastest safe |
| **Typical outputs** | Additions stopped, agitation may continue | Waiting output state | Normal shutdown sequence | Immediate safe output states |

### The PackML Machine State Model

ISA-TR88.00.02 (Machine and Unit States) describes an implementation of the ISA-88 state concept for machines and units, widely used in packaging and adopted through the PackML guideline from OMAC. It has more states than the batch phase model and a different emphasis: continuous production and recovery from starvation, blockage, and faults.

| State | Type | Meaning |
| --- | --- | --- |
| **Aborted** | Wait | Machine in a safe, non-running condition after an abort or power-up |
| **Clearing** | Acting | Clearing faults after an abort |
| **Stopped** | Wait | Machine stopped, awaiting Reset |
| **Resetting** | Acting | Preparing to return to Idle |
| **Idle** | Wait | Ready to start |
| **Starting** | Acting | Preparing to produce |
| **Execute** | Acting | Producing (normally a continuing state until an event leaves it) |
| **Completing** | Acting | Finishing production normally |
| **Complete** | Wait | Production finished |
| **Holding / Held / Unholding** | Acting / Wait / Acting | Operator-driven suspension and recovery |
| **Suspending / Suspended / Unsuspending** | Acting / Wait / Acting | Suspension due to external process conditions (starved or blocked), and automatic recovery |
| **Stopping** | Acting | Orderly stop |
| **Aborting** | Acting | Fast safe shutdown |

**Commands:** Reset, Start, Stop, Hold, Unhold, Suspend, Unsuspend, Abort, Clear, and State Complete.

**Unit control modes.** PackML defines modes such as Producing, Maintenance, and Manual, and each mode can use a different subset of states and different logic. The mode selection determines which behavior is available, while the state model governs sequencing within the mode.

```mermaid
stateDiagram-v2
    [*] --> Aborted
    Aborted --> Clearing: Clear
    Clearing --> Stopped: SC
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
    Execute --> Stopping: Stop
    Stopping --> Stopped: SC
    Execute --> Aborting: Abort
    Aborting --> Aborted: SC
    note right of Aborting
        Stop and Abort are accepted from most states
    end note
```

#### Comparison of the Two Models

| Aspect | ISA-88 batch phase model | PackML machine model |
| --- | --- | --- |
| **Typical scope** | Equipment phase in a batch process | Machine or unit (often packaging) |
| **Main working state** | Running | Execute |
| **Hold recovery** | Held → Restarting → Running | Held → Unholding → Execute |
| **Automatic wait for conditions** | Pausing / Paused | Suspending / Suspended (external conditions) |
| **Post-abort recovery** | Reset to Idle | Clear, then Reset |
| **Normal completion** | Running → Complete | Execute → Completing → Complete |
| **Modes** | Automatic, semi-automatic, manual (ownership) | Producing, Maintenance, Manual, and user-defined modes |

Both models share the same idea of acting and wait states, prioritized Stop and Abort, and internally generated state-complete events. In a plant that uses both, the machine model often governs a packaging line while the batch phase model governs process equipment.

### The Phase Interface

The value of a phase library comes from a consistent interface, so a batch engine can drive any phase in the same way.

| Interface element | Direction | Content |
| --- | --- | --- |
| **Command** | Engine to phase | Start, Hold, Restart, Stop, Abort, Reset |
| **Command sequence** | Engine to phase | Counter to identify a new command reliably |
| **Parameters** | Engine to phase | Setpoints, target quantities, times, tolerances, material IDs |
| **State** | Phase to engine | Current state code |
| **Command acknowledgement / result** | Phase to engine | Echo of the processed command and accept/reject result |
| **Reports** | Phase to engine | Actual quantities, times, and final values for the batch record |
| **Failure / hold reason** | Phase to engine | Code identifying why the phase held, failed, or aborted |
| **Mode / ownership** | Both | Which authority (batch engine, operator, local) controls the phase |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, sans-serif" font-size="12">
<title>Equipment Phase Interface (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Equipment Phase Interface (svg_diagram)</text>
<rect x="20" y="50" width="170" height="210" fill="#eef2ff" stroke="#333333" />
<text x="105" y="76" text-anchor="middle" font-weight="bold" fill="#111111">Batch engine</text>
<text x="105" y="94" text-anchor="middle" fill="#333333">or unit supervision</text>
<text x="105" y="130" text-anchor="middle" fill="#333333">Sends commands</text>
<text x="105" y="148" text-anchor="middle" fill="#333333">and parameters</text>
<text x="105" y="180" text-anchor="middle" fill="#333333">Reads state, reports,</text>
<text x="105" y="198" text-anchor="middle" fill="#333333">and failure codes</text>
<rect x="300" y="50" width="200" height="210" fill="#e8f5e9" stroke="#333333" />
<text x="400" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Equipment phase (PLC)</text>
<rect x="315" y="90" width="170" height="70" fill="#ffffff" stroke="#333333" />
<text x="400" y="114" text-anchor="middle" font-weight="bold" fill="#111111">State manager</text>
<text x="400" y="132" text-anchor="middle" fill="#333333">Transitions, priorities,</text>
<text x="400" y="148" text-anchor="middle" fill="#333333">command handshake</text>
<rect x="315" y="175" width="170" height="70" fill="#ffffff" stroke="#333333" />
<text x="400" y="199" text-anchor="middle" font-weight="bold" fill="#111111">State action logic</text>
<text x="400" y="217" text-anchor="middle" fill="#333333">Per-state outputs,</text>
<text x="400" y="233" text-anchor="middle" fill="#333333">exception detection</text>
<line x1="400" y1="160" x2="400" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<rect x="610" y="50" width="150" height="210" fill="#fff3e0" stroke="#333333" />
<text x="685" y="76" text-anchor="middle" font-weight="bold" fill="#111111">Equipment and</text>
<text x="685" y="92" text-anchor="middle" font-weight="bold" fill="#111111">control modules</text>
<text x="685" y="130" text-anchor="middle" fill="#333333">Valves, pumps,</text>
<text x="685" y="148" text-anchor="middle" fill="#333333">drives, PID loops</text>
<text x="685" y="180" text-anchor="middle" fill="#333333">Interlocks and</text>
<text x="685" y="198" text-anchor="middle" fill="#333333">device alarms</text>
<line x1="190" y1="115" x2="300" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<text x="245" y="104" text-anchor="middle" font-size="11" fill="#333333">commands,</text>
<text x="245" y="132" text-anchor="middle" font-size="11" fill="#333333">parameters</text>
<line x1="300" y1="205" x2="190" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<text x="245" y="194" text-anchor="middle" font-size="11" fill="#333333">state, reports,</text>
<text x="245" y="222" text-anchor="middle" font-size="11" fill="#333333">failure code</text>
<line x1="500" y1="115" x2="610" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<text x="555" y="104" text-anchor="middle" font-size="11" fill="#333333">enables,</text>
<text x="555" y="132" text-anchor="middle" font-size="11" fill="#333333">setpoints</text>
<line x1="610" y1="205" x2="500" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<text x="555" y="194" text-anchor="middle" font-size="11" fill="#333333">feedback,</text>
<text x="555" y="222" text-anchor="middle" font-size="11" fill="#333333">status</text>
<text x="390" y="295" text-anchor="middle" fill="#111111">Commands flow down to the equipment, and state and results flow back up.</text>
<text x="390" y="313" text-anchor="middle" fill="#111111">The phase owns its sequencing, and modules own device-level protection.</text>
</svg>

#### Reliable Command Handshake

Sending a command as a momentary pulse over a network risks losing it (if it is shorter than the polling cycle) or repeating it. Two common patterns:

| Pattern | Description | Trade-off |
| --- | --- | --- |
| **Level command with acknowledgement** | Engine holds the command until the phase reports the resulting state, then clears it | Simple, but the engine must handle stale levels and clearing |
| **Command plus sequence counter** | Engine writes the command and increments a counter; the phase acts when the counter differs from the last one it processed and echoes the counter as an acknowledgement | Robust against missed or repeated commands; the phase acts exactly once per command |

```mermaid
sequenceDiagram
    participant BE as Batch engine
    participant PH as Equipment phase
    BE->>PH: Write parameters
    BE->>PH: Write cmd = Start, cmdSeq = 7
    PH->>PH: Scan detects cmdSeq differs from lastSeq
    PH-->>BE: cmdAck = 7, cmdResult = 0, state = Running
    Note over BE,PH: Engine treats the command as accepted when cmdAck equals cmdSeq
    PH-->>BE: Reports and state updates each scan
    BE->>PH: Write cmd = Hold, cmdSeq = 8
    PH-->>BE: cmdAck = 8, state = Holding then Held
```

The engine writes **parameters before the Start command**, and the phase should *latch* (copy) the parameters when it leaves Idle, so later changes do not silently alter a running phase.

**Command latency.** The worst-case time before a phase acts on a command is approximately:

$$T_{cmd} \le T_{engine} + T_{comm} + T_{scan} + T_{action}$$

**Example:** engine polling 500 ms, communication update 100 ms, PLC scan 20 ms, and a safe-state action of 200 ms give $T_{cmd} \le 820\ ms$. If the process needs a faster response than this, use a hardwired or safety-rated path, and do not rely on a software phase command.

#### Modes and Ownership

Phases and their parent equipment usually support three control modes.

| Mode | Behavior |
| --- | --- |
| **Automatic** | The batch engine issues commands and parameters, and operator commands are not accepted |
| **Semi-automatic** | The engine and operator share control, for example the operator confirms or triggers steps |
| **Manual** | The operator commands the phase or equipment directly, and the engine does not |

Only one authority should own the phase at a time. Changes of ownership while Running need explicit rules (typically permitted only in wait states, or forcing a Hold), and every mode change should be logged because it affects batch record integrity.

### Designing State Action Logic

State action logic is where the process behavior lives. These principles apply to most phases.

#### Default Outputs to Safe Values

Every scan, set each output to its safe value first, then energize outputs only in the states that need them. This Moore-style pattern guarantees an output cannot remain on because a state's branch forgot to turn it off.

#### Define the Safe State for Each Acting State

| State | Design question |
| --- | --- |
| **Running** | What outputs are active, and which conditions cause an internal hold or abort? |
| **Holding** | Which outputs stop, and which must keep running (for example agitation)? What is "safe and resumable" for this equipment? |
| **Restarting** | What must be re-established before Running resumes (for example a flow reaching setpoint)? |
| **Stopping** | What is the orderly shutdown sequence? |
| **Aborting** | What is the *fastest* safe condition, and does it avoid dependence on the failed element? |

#### Preserve Progress Across Hold

A phase that is held and restarted must continue, not start over. Keep the progress data separate from the state variable and never reset it on the Hold transition:

- **Accumulated quantity or time.** Keep the totalizer baseline and accumulated seconds, so Restart continues the same dose or hold time.
- **Step index.** If Running contains sub-steps (for example heat, then soak), keep a step counter. The ISA-88 state is the outer machine, and the step index is inner state that survives Hold and Restart.
- **Reset only in Idle** (or on entering Running from Idle), so progress is cleared once per phase execution.

Time accumulation should integrate elapsed time only while the counting condition is true. A standard on-delay timer resets when its input drops, which loses progress, so an accumulator is often used instead:

$$T_{acc} = \sum_{k} \Delta t_k \cdot \mathbb{1}\left[\text{condition}_k\right]$$

where $\Delta t_k$ is the elapsed time of scan $k$ and $\mathbb{1}[\cdot]$ is 1 when the counting condition holds and 0 otherwise. Whether time should continue counting during a hold is a process decision that should be defined in the phase specification.

#### Classify Exceptions

| Condition | Typical response | Reason |
| --- | --- | --- |
| Recoverable, operator can fix (bad sensor quality, timeout reaching a setpoint) | Automatic Hold with a failure code | Progress is preserved and the operator can restart |
| Unsafe or non-recoverable (over-temperature, over-pressure) | Automatic Abort | Fast safe condition, non-resumable |
| Operator-decided (product deviation) | Hold, with the decision made by the engine or operator | Requires judgment |
| Impossible or illegal command | Reject with a result code | Do not change state |

Exception detection sets a *request* (hold or abort) that the state manager converts to a transition, so all transitions pass through one place with one priority scheme. A hardwired or SIS trip must still exist independently for hazardous conditions.

#### Watchdogs on Acting States

An acting state that never finishes leaves the equipment in limbo. A dwell-time watchdog is a common guideline:

$$T_{dwell} = t_{now} - t_{entry} > T_{max,state} \Rightarrow \text{escalate}$$

Typical escalation: a Holding state that has not reached Held within a set time raises an alarm and requests Abort. Choose $T_{max,state}$ from the equipment's real safe-state time plus margin.

#### Power Loss and Restart Policy

After a controller power loss or restart, a phase that was Running should not silently resume. Common policies are to move to Held (if the process can be safely resumed after a review) or to Aborted (if it cannot). Which policy applies depends on the process hazard analysis, and retentive memory behavior varies by platform, so confirm how state variables persist. [Inference] Requiring an explicit operator or engine decision after power restoration is generally the more conservative choice.

### Implementation Example

The following IEC 61131-3 Structured Text is illustrative. Enumeration syntax, timing data, and function-block calling conventions vary by platform, so adapt them to the target controller. It uses the ISA-88 batch phase states and a command sequence counter.

#### Types

```iecst
TYPE E_PhaseState :
(
    ST_IDLE := 0, ST_RUNNING := 1, ST_COMPLETE := 2,
    ST_PAUSING := 3, ST_PAUSED := 4,
    ST_HOLDING := 5, ST_HELD := 6, ST_RESTARTING := 7,
    ST_STOPPING := 8, ST_STOPPED := 9,
    ST_ABORTING := 10, ST_ABORTED := 11
);
END_TYPE

TYPE E_PhaseCmd :
(
    CMD_NONE := 0, CMD_START := 1, CMD_HOLD := 2,
    CMD_RESTART := 3, CMD_STOP := 4, CMD_ABORT := 5, CMD_RESET := 6
);
END_TYPE
```

#### Reusable State Manager

This function block owns all transitions. It ignores a stale command at power-up, acts once per new sequence number, gives Abort and Stop priority, and reports whether each command was accepted.

```iecst
FUNCTION_BLOCK FB_PhaseStateMgr
VAR_INPUT
    cmd          : E_PhaseCmd;   (* command written by the batch engine *)
    cmdSeq       : UINT;         (* incremented by the engine for every new command *)
    scDone       : BOOL;         (* state complete: acting-state logic has finished *)
    reqPause     : BOOL;         (* internal condition that pauses the phase *)
    reqAutoHold  : BOOL;         (* internal exception: request a hold *)
    reqAutoAbort : BOOL;         (* internal exception: request an abort *)
END_VAR
VAR_OUTPUT
    state     : E_PhaseState := ST_IDLE;
    cmdAck    : UINT;            (* echo of the last processed cmdSeq *)
    cmdResult : INT;             (* 0 = accepted, 1 = rejected in the current state *)
END_VAR
VAR
    initDone : BOOL;
    lastSeq  : UINT;
    newCmd   : BOOL;
    eff      : E_PhaseCmd;
    prev     : E_PhaseState;
END_VAR

(* Ignore any stale command present at power-up *)
IF NOT initDone THEN
    lastSeq  := cmdSeq;
    cmdAck   := cmdSeq;
    initDone := TRUE;
END_IF;

(* Detect a new external command exactly once *)
eff    := CMD_NONE;
newCmd := (cmdSeq <> lastSeq);
IF newCmd THEN
    lastSeq := cmdSeq;
    cmdAck  := cmdSeq;
    eff     := cmd;
END_IF;

(* Internal exception requests act as commands; abort wins *)
IF reqAutoAbort THEN
    eff := CMD_ABORT;
ELSIF reqAutoHold AND (eff <> CMD_ABORT) AND (eff <> CMD_STOP) THEN
    eff := CMD_HOLD;
END_IF;

prev := state;

IF (eff = CMD_ABORT) AND (state <> ST_IDLE) AND (state <> ST_ABORTING)
                     AND (state <> ST_ABORTED) THEN
    state := ST_ABORTING;
ELSIF (eff = CMD_STOP) AND ((state = ST_RUNNING) OR (state = ST_PAUSING)
        OR (state = ST_PAUSED) OR (state = ST_HOLDING) OR (state = ST_HELD)
        OR (state = ST_RESTARTING)) THEN
    state := ST_STOPPING;
ELSIF (eff = CMD_HOLD) AND ((state = ST_RUNNING) OR (state = ST_RESTARTING)) THEN
    state := ST_HOLDING;
ELSE
    CASE state OF
        ST_IDLE:
            IF eff = CMD_START THEN state := ST_RUNNING; END_IF;
        ST_RUNNING:
            IF reqPause THEN
                state := ST_PAUSING;
            ELSIF scDone THEN
                state := ST_COMPLETE;
            END_IF;
        ST_PAUSING:
            IF scDone THEN state := ST_PAUSED; END_IF;
        ST_PAUSED:
            IF NOT reqPause THEN state := ST_RESTARTING; END_IF;
        ST_HOLDING:
            IF scDone THEN state := ST_HELD; END_IF;
        ST_HELD:
            IF eff = CMD_RESTART THEN state := ST_RESTARTING; END_IF;
        ST_RESTARTING:
            IF scDone THEN state := ST_RUNNING; END_IF;
        ST_STOPPING:
            IF scDone THEN state := ST_STOPPED; END_IF;
        ST_ABORTING:
            IF scDone THEN state := ST_ABORTED; END_IF;
        ST_COMPLETE, ST_STOPPED, ST_ABORTED:
            IF eff = CMD_RESET THEN state := ST_IDLE; END_IF;
    END_CASE;
END_IF;

(* A new external command that changed nothing was rejected *)
IF newCmd THEN
    IF state <> prev THEN
        cmdResult := 0;
    ELSE
        cmdResult := 1;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

#### Example Phase: Heat and Hold

The phase heats a vessel to a setpoint and holds it within a tolerance band for a required time. It reports the accumulated time at temperature and a failure code. The heater is enabled only through a request to a temperature-control module, and an independent over-temperature protection is assumed to exist outside this code.

```iecst
FUNCTION_BLOCK FB_PH_HeatHold
VAR_INPUT
    cmd         : E_PhaseCmd;
    cmdSeq      : UINT;
    p_SP        : REAL;     (* parameter: temperature setpoint, deg C *)
    p_Tol       : REAL;     (* parameter: allowed deviation, deg C *)
    p_Hold_s    : REAL;     (* parameter: required time at temperature, s *)
    p_MaxHeat_s : REAL;     (* parameter: maximum time to reach temperature, s *)
    p_MaxTemp   : REAL;     (* parameter: over-temperature abort limit, deg C *)
    pv          : REAL;     (* measured temperature, deg C *)
    pvValid     : BOOL;     (* measurement quality *)
    scan_s      : REAL;     (* elapsed scan time in seconds, platform-specific source *)
END_VAR
VAR_OUTPUT
    state          : E_PhaseState;
    cmdAck         : UINT;
    cmdResult      : INT;
    heaterEn       : BOOL;   (* request to the temperature-control module *)
    spOut          : REAL;   (* setpoint to the temperature-control module *)
    rep_HoldDone_s : REAL;   (* report: accumulated time at temperature *)
    failCode       : INT;    (* 0 none, 1 heat-up timeout, 2 over-temperature, 3 bad PV *)
END_VAR
VAR
    sm         : FB_PhaseStateMgr;
    prevState  : E_PhaseState;
    scDone     : BOOL;
    reqHold    : BOOL;
    reqAbort   : BOOL;
    atTemp     : BOOL;
    heatTime_s : REAL;
    l_SP, l_Tol, l_Hold_s, l_MaxHeat_s, l_MaxTemp : REAL;   (* latched parameters *)
END_VAR

(* 1. State manager: uses scDone and requests produced in the previous scan *)
sm(cmd := cmd, cmdSeq := cmdSeq, scDone := scDone, reqPause := FALSE,
   reqAutoHold := reqHold, reqAutoAbort := reqAbort);
state     := sm.state;
cmdAck    := sm.cmdAck;
cmdResult := sm.cmdResult;

(* 2. Latch parameters on the Idle-to-Running transition *)
IF (prevState = ST_IDLE) AND (state = ST_RUNNING) THEN
    l_SP := p_SP;  l_Tol := p_Tol;  l_Hold_s := p_Hold_s;
    l_MaxHeat_s := p_MaxHeat_s;  l_MaxTemp := p_MaxTemp;
END_IF;
prevState := state;

(* 3. Clear one-scan flags and default outputs to their safe values *)
scDone   := FALSE;
reqHold  := FALSE;
reqAbort := FALSE;
heaterEn := FALSE;
atTemp   := pvValid AND (ABS(pv - l_SP) <= l_Tol);

(* 4. State action logic *)
CASE state OF
    ST_IDLE:
        heatTime_s     := 0.0;
        rep_HoldDone_s := 0.0;
        failCode       := 0;

    ST_RUNNING:
        heaterEn   := TRUE;
        spOut      := l_SP;
        heatTime_s := heatTime_s + scan_s;
        IF atTemp THEN
            rep_HoldDone_s := rep_HoldDone_s + scan_s;   (* time counts only in band *)
        END_IF;

        IF NOT pvValid THEN
            failCode := 3;  reqHold := TRUE;             (* recoverable: hold *)
        ELSIF pv > l_MaxTemp THEN
            failCode := 2;  reqAbort := TRUE;            (* unsafe: abort *)
        ELSIF (rep_HoldDone_s <= 0.0) AND (heatTime_s > l_MaxHeat_s) THEN
            failCode := 1;  reqHold := TRUE;             (* never reached temperature *)
        END_IF;

        IF rep_HoldDone_s >= l_Hold_s THEN
            scDone := TRUE;                              (* normal completion *)
        END_IF;

    ST_RESTARTING:
        heatTime_s := 0.0;      (* fresh heat-up window after a restart *)
        failCode   := 0;        (* engine has logged the reason while Held *)
        scDone     := TRUE;

    ST_HOLDING, ST_PAUSING, ST_STOPPING, ST_ABORTING:
        scDone := TRUE;         (* outputs are already in their safe state *)

    ST_HELD, ST_PAUSED, ST_COMPLETE, ST_STOPPED, ST_ABORTED:
        ;                       (* wait states: nothing to do *)
END_CASE;
END_FUNCTION_BLOCK
```

**Output (expected behavior).** With a setpoint of 80 °C, tolerance of 1 °C, and a required hold time of 600 s, a typical execution looks like this:

| Event | State | Heater request | `rep_HoldDone_s` |
| --- | --- | --- | --- |
| Parameters written, Start received | Running | On | 0 |
| PV enters the band after heat-up | Running | On | Counting up |
| Hold received after 200 s in band | Holding, then Held | Off | Frozen at 200 |
| Restart received | Restarting, then Running | On | Resumes from 200 when PV is back in the band |
| 600 s accumulated | Complete | Off | 600 (reported to the batch record) |
| Reset received | Idle | Off | Cleared to 0 |

If the PV never reaches the band within `p_MaxHeat_s`, the phase raises failure code 1 and moves to Held for operator action. If PV exceeds `p_MaxTemp`, it raises code 2 and aborts. A real implementation would add deviation monitoring after the band is reached, ramp-rate limits, alarm generation, and a state-dwell watchdog. Timing, scaling, and interface behavior may differ on each platform.

**Design notes on the example:**

- All transitions occur in one function block, so the priority rules are stated once.
- The exception logic only sets *requests*, so hold and abort triggers cannot bypass the state manager.
- Exceptions take effect one scan after detection, which is normally acceptable but should be included in latency calculations.
- The Held state keeps its report values so the engine can log them, and only Idle clears them.
- The state manager is generic, and only the action logic changes between phase types, which is what makes a phase library reusable.

### Alternative Implementation Styles

| Style | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **CASE statement in Structured Text** | State variable plus `CASE`, as shown above | Compact, easy to review and test, portable | Transition logic can become scattered without discipline |
| **Sequential Function Chart (SFC)** | Steps and transitions drawn graphically; steps carry actions | Clear picture of sequence; natural for step sequences | Modeling Hold, Stop, and Abort across all steps is awkward and often needs extra structure; behavior of SFC features (for example step reset, flags) varies by platform |
| **Transition table (data-driven)** | An array of (state, event, next state) entries interpreted by a generic engine | Behavior visible as data; changes need no logic edits | More indirection; harder to trace guards; needs careful validation |
| **Object-oriented (methods per state)** | Function block with methods or actions per state | Encapsulation and reuse where the platform supports it | Availability depends on the IEC 61131-3 edition and vendor |
| **Vendor batch/phase templates** | Library phase blocks provided by a batch product | Matches the batch engine interface exactly | Product-specific; less control over internals |

A common hybrid is an ST state manager for the outer ISA-88 states, with SFC or ST step logic inside Running. Whichever style is used, keep the state manager separate from the process-specific action logic.

### Coordinating Multiple Phases

Units usually run several phases, sometimes concurrently (for example agitation and dosing). Each phase has its own state machine and instance, and coordination follows a few rules:

- **Independent instances.** Each running phase has its own state, progress, and latched parameters.
- **Command fan-out.** A unit-level Hold, Stop, or Abort is sent to every active phase, and the unit state can be derived from the phase states (for example "unit is Held when all active phases are Held").
- **Shared equipment.** Phases that use the same equipment module need exclusive-use or shared-use rules, and Hold logic must not release a resource another phase still needs. Allocation and arbitration are typically handled by the unit supervision layer.
- **Failure propagation.** Decide whether one phase's failure holds only that phase, or the whole unit procedure. This is part of the recipe and unit design.

### Diagnostics and Testing

#### Test Matrix

For a model with $n_s$ states and $n_c$ commands, the command-versus-state matrix has:

$$N_{cells} = n_s \times n_c$$

For the 12-state ISA-88 model and 6 commands this is $12 \times 6 = 72$ cells. Every cell should be tested and should have a defined result: either an expected transition or an explicit rejection. Internal events (state complete, auto-hold, auto-abort, pause condition) add further cases.

| Test category | What to verify |
| --- | --- |
| **Legal transitions** | Each accepted command produces the expected next state and outputs |
| **Illegal commands** | Rejected commands change nothing and return the rejection result |
| **Priority** | Abort during Holding, Stop during Restarting, and simultaneous commands resolve by priority |
| **Acting-state interruption** | Hold, Stop, and Abort issued at each point in Running and in each acting state |
| **Progress preservation** | Quantity, accumulated time, and step index survive Hold and Restart |
| **Output safety** | In every state, outputs match the specified safe or active values |
| **Exception handling** | Each failure condition produces the specified hold or abort and failure code |
| **Handshake** | Repeated, missed, and rolled-over sequence numbers; power-up with a stale command |
| **Communication loss** | Phase reaches and stays in a defined state if the engine disappears |
| **Power cycle** | State and progress behavior matches the defined restart policy |
| **Timing** | Command latency and acting-state dwell times fall within specification |

Fault injection (forcing sensor faults, blocking feedback signals, dropping communications) verifies that the exception paths work, and should be done in a test or simulation environment, never by forcing I/O on a running process without authorization.

#### Diagnostics in Operation

- **State-change log.** Record each transition with a timestamp, the triggering command or event, the previous and new state, and any failure code. This is the primary tool for reconstructing what happened.
- **Dwell-time statistics.** Track $T_{state} = t_{exit} - t_{entry}$ for acting states, and trend increases as an early sign of equipment wear (for example a Holding state taking longer as valves slow).
- **HMI faceplate.** Show state, mode, failure reason in plain language, and only the commands valid in the current state.
- **Reject counters.** Frequent rejected commands usually indicate an engine or recipe design problem.

### Common Pitfalls

- **Modeling only the normal path.** A phase with no defined Hold, Stop, or Abort behavior fails during real operation.
- **Multiple places changing the state variable.** Scattered writes create race conditions and untestable priority. Route all transitions through one state manager.
- **Losing progress on Hold.** Resetting accumulators or step counters when entering Holding makes Restart repeat work, for example dosing twice.
- **Unsafe defaults.** Leaving outputs at their last value in wait states can keep a valve open. Default outputs to safe values every scan.
- **Abort depending on the fault.** Abort logic that waits for a failed instrument or lost communication never completes.
- **Acting states that never end.** Missing dwell-time watchdogs leave the phase stuck in Holding or Aborting.
- **Pulse commands over networks.** Missed or duplicated commands. Use a sequence counter or a level command with acknowledgement.
- **Parameters read live.** Values changing mid-execution alter the phase silently. Latch at Start.
- **Treating SC as a command.** State-complete is generated inside the phase and should not be writable by the engine.
- **Silent resumption after power loss.** A phase resuming Running without a decision can be hazardous.
- **Assuming state names and transitions are identical across vendors.** Product-specific models (Pausing/Paused, Clearing, restart behavior) differ.
- **Relying on the phase for safety.** Protective functions belong in independent interlocks or a safety system.
- **Wrong scan-time basis.** Integrating time with an assumed constant scan instead of a measured elapsed time causes inaccurate hold times.

**Key Points**

- A phase is the lowest procedural element, implemented as a finite state machine with a fixed interface of commands, state, parameters, reports, and failure reasons.
- The ISA-88 batch phase model uses acting states (Running, Pausing, Holding, Restarting, Stopping, Aborting) and wait states (Idle, Complete, Paused, Held, Stopped, Aborted), with commands Start, Hold, Restart, Stop, Abort, and Reset.
- The PackML (ISA-TR88.00.02) model extends the idea for machines, adding Clearing, Suspend states, and unit control modes.
- State complete (SC) is an internal event generated by acting-state logic, and not a command.
- Abort has the highest priority and must always be available and independent of the conditions that caused the problem. Stop outranks Hold, and Hold outranks normal progress.
- Use Moore-style logic: default all outputs to safe values, and energize them only in the states that need them.
- Preserve progress (quantities, accumulated time, step index) across Hold and Restart, and clear it only in Idle.
- Latch parameters at Start, and use a command sequence counter for reliable handshakes.
- Classify exceptions into recoverable (hold), unsafe (abort), and rejected (illegal command), and add dwell-time watchdogs to acting states.
- Test every cell of the command-by-state matrix and every exception and power-loss path.
- State machines sequence the process, but they are not safety functions. Keep interlocks and safety systems independent, and confirm vendor-specific state models against product documentation.

**Conclusion**

Phase logic and state models give sequential control a disciplined answer to the hardest question in batch and machine automation: what should the equipment do when things do not go as planned? By encoding every command and event as an explicit transition, defining a safe output set for every state, preserving process progress across interruptions, and exposing a consistent interface to the supervisory layer, engineers turn each phase into a reusable, testable building block. The ISA-88 phase model and the PackML machine model share the same principles, and choosing between them depends on whether the equipment runs recipes or continuous production. Applied consistently, these models reduce commissioning effort, make abnormal-situation behavior predictable, and keep the software structure understandable years after it was written.

**Related Topics**

- ISA-88 physical, procedural, and recipe models
- Equipment phase libraries and standard phase parameter interfaces
- Sequential Function Charts (SFC) and IEC 61131-3 state-machine patterns
- PackML implementation and machine modes
- Batch exception handling, hold logic, and failure recovery
- Allocation, arbitration, and shared-resource management
- Command handshaking and industrial protocol interfaces (OPC UA)
- Batch records, event logging, and data integrity
- Functional safety and independent protection layers (IEC 61511)
- Testing and simulation of sequential control software
- Retentive memory and restart policies after power loss
- HMI faceplate design for phase control