## Error and Abort Handling in SFC


### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that lets control pass from its preceding steps to its following steps. A transition is *enabled* when all its preceding steps are active, and it is *cleared* (fired) when it is enabled and its condition is `TRUE`. An **action** is the logic or output attached to a step through a qualifier such as `N` (non-stored), `S` (set), or `R` (reset).

An SFC describes the *intended* path through a process. Real machines depart from that path: sensors fail, actuators stick, material jams, operators press stop, and power is lost. **Error handling** is the set of design measures that detect such departures and move the chart and the process into a defined condition. **Abort handling** is the deliberate termination of the running sequence, whether triggered by a fault, an operator command, or a higher-level supervisor, followed by a controlled return to a safe state.

A chart without these measures stalls silently in a wait step, leaves outputs energized, or restarts from an inconsistent state. This reference covers fault classification, detection mechanisms, abort topologies, the abort sequence, fault latching and acknowledgment, recovery strategies, power-loss behavior, vendor-specific controls, and common errors.

**Error handling in SFC is functional control logic and is not a safety function.** Protection of people and equipment must be implemented with a safety-rated architecture (for example, safety relays, or a safety PLC with e-stop and guard interlocks) that acts independently of the standard program. Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

---

### Fault Classification

Different faults need different responses. Classifying them first keeps the chart structure simple.

| Class | Examples | Typical response | Chart reaction |
| --- | --- | --- | --- |
| **Process timeout** | Level not reached, cylinder does not extend | Stop the step's actuators, raise an alarm | Branch to a fault step |
| **Equipment fault** | Motor overload, drive fault, valve feedback mismatch | Stop the affected equipment | Branch to a fault step or abort |
| **Sensor fault** | Wire break, implausible value, contradictory sensors | Use a degraded mode or stop | Branch to a fault step |
| **Operator stop** | Stop button, mode change | Controlled stop | Abort to a safe step |
| **Emergency stop** | E-stop, guard open | Safety circuit removes energy independently | Chart aborts and then waits for a controlled restart |
| **Communication fault** | Lost fieldbus node, supervisor timeout | Hold or stop, depending on process | Abort or hold |
| **Programming or runtime error** | Division by zero, array index out of range, chart in an impossible marking | Runtime-specific handling | Detected through monitoring logic or the runtime error flag |
| **Power loss** | Brown-out, shutdown | Depends on retention | Restart logic decides where the chart resumes |

Severity should also be defined. A common scheme:

| Severity | Meaning | Typical handling |
| --- | --- | --- |
| **Warning** | Process continues, operator is informed | Alarm only, no abort |
| **Cycle fault** | Current cycle cannot complete | Finish or abort the cycle, then wait for acknowledgment |
| **Machine fault** | Equipment cannot continue | Abort to a safe step, require acknowledgment and recovery |
| **Critical fault** | Hazard or damage risk | Abort immediately, latch, require authorized reset |

---

### Fault Detection Mechanisms

Faults are detected either inside the chart, through transition conditions, or outside the chart, in supervisory logic whose result is fed back into the transitions.

#### Step Timeout (Step Watchdog)

The step elapsed time `StepName.T` is the primary in-chart detector. A step that waits for a process event is paired with a timeout branch:

```iecst
TRANSITION T_OK      FROM Extend TO Extended   := Cyl_Extended;                                END_TRANSITION
TRANSITION T_Timeout FROM Extend TO Extend_Fault := (Extend.T >= T#5s) AND NOT Cyl_Extended;   END_TRANSITION
```

The `AND NOT Cyl_Extended` term keeps the two branches **mutually exclusive**, so the result does not depend on evaluation order. The limit should reflect the expected duration plus a margin, and the exact timeout is also subject to up to one scan time of jitter.

$$t_{\text{limit}} = t_{\text{nominal}} \cdot (1 + m)$$

where $m$ is a design margin (for example 0.5 for 50 percent). Choose $m$ from measured cycle variation rather than guesswork.

#### Supervision Conditions

Some faults are not tied to a single step. A **supervision condition** is a Boolean that must hold for the whole time a group of steps is active. In S7-GRAPH this is built in per step. In other tools it is built with flags:

```iecst
Fault_Overpressure := Pressure > Max_Pressure;
Fault_MotorTrip    := Run.X AND NOT Motor_Feedback;       // commanded on, no feedback
```

#### Feedback Mismatch

Compare the commanded state with the confirmed state after an allowed settling time:

$$\text{Mismatch} = (\text{Cmd} \ne \text{Feedback}) \wedge (\text{Step.T} \ge t_{\text{settle}})$$

```iecst
Fault_ValveFb := Fill.X AND (Fill.T >= T#2s) AND NOT Valve_Open_Fb;
```

#### Plausibility and Contradiction Checks

- Two sensors that cannot both be `TRUE` (for example, extended and retracted limit switches).
- Analog values outside the engineering range (for example, a 4–20 mA signal below 3.6 mA indicates a wire break).
- A rate of change faster than the process can physically produce.

#### Fault Aggregation

Collect individual fault bits into one word or flag so that the chart tests a single condition:

```iecst
Any_Fault := Fault_Overpressure OR Fault_MotorTrip OR Fault_ValveFb OR Fault_Comm;
```

Latch each fault so a momentary glitch is not lost (see the latching section below).

#### Marking Monitoring

A chart with an impossible marking (for example, two steps active in a sequence that should have one) indicates a programming error, a bad forced step, or a runtime fault. A simple monitor counts active steps in a region and compares with the expected value:

```iecst
Active_Count := BOOL_TO_INT(Fill.X) + BOOL_TO_INT(Heat.X) + BOOL_TO_INT(Drain.X);
Fault_Marking := Active_Count > 1;   // valid only for a purely sequential region
```

---

### Abort Topologies

There are several ways to wire an abort into a chart. The choice trades chart clarity against explicitness.

| Topology | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Per-step abort transitions** | Each step has its own transition to the fault or abort step | Explicit, portable, works in any tool | Clutters large charts |
| **Runtime control flag** | A flag (for example `SFCInit`) forces the chart to its initial step | One line of logic | Tool-specific, and bypasses any orderly shutdown sequence |
| **Two-chart supervisor** | A supervisor chart owns modes and faults and commands the process chart | Clean separation, scales well | More structure, needs a defined interface |
| **Fault step in each branch** | Local fault step per parallel branch, converging at a common fault handler | Handles parallel structures correctly | More steps |
| **Common abort sequence** | All aborts lead to one abort sequence that drives the process to a safe state | Single place for shutdown logic | Must work from every possible marking |

#### Per-Step Abort

```iecst
TRANSITION T_AbortFill  FROM Fill  TO Abort_Seq := Abort_Req; END_TRANSITION
TRANSITION T_AbortHeat  FROM Heat  TO Abort_Seq := Abort_Req; END_TRANSITION
TRANSITION T_AbortDrain FROM Drain TO Abort_Seq := Abort_Req; END_TRANSITION
```

Where `Abort_Req` aggregates every abort cause. Because the chart then has several transitions leaving each step (the normal exit and the abort), the conditions must be **exclusive or prioritized**. The usual approach is to give the abort priority by adding `AND NOT Abort_Req` to every normal transition:

$$C_{\text{normal}}' = C_{\text{normal}} \wedge \neg\,\text{Abort\_Req}$$

This guarantees the abort wins even on runtimes that evaluate branches in an unexpected order.

#### Runtime Control Flag

```iecst
SFCInit := Abort_Req;     // CODESYS-style: force chart to its initial step
```

This is compact but has a consequence: the chart jumps to the initial step **without running any shutdown steps**. Any shutdown actions must therefore be executed by logic outside the chart, or by the initial step itself. Also remember that stored (`S`) actions can survive the reset unless the initial step resets them.

#### Two-Chart Supervisor

A supervisor chart models machine states such as `Stopped`, `Running`, `Holding`, `Aborting`, `Aborted`, and `Clearing`. The process chart is enabled only while the supervisor is in `Running`. When the supervisor leaves `Running`, the process chart is held or reset. This is the structure used by many machine-state models, and it keeps fault logic out of the process chart.

(Mermaid) The following diagram shows a supervisor chart that owns abort and recovery states.

```mermaid
flowchart TD
    S0[["S0 Stopped (initial step)"]]
    S1["S1 Running - process chart enabled"]
    S2["S2 Aborting - shutdown sequence"]
    S3["S3 Aborted - latched, outputs safe"]
    S4["S4 Clearing - verify and reset"]

    S0 -->|"T1: Start_PB AND No_Fault AND Ready"| S1
    S1 -->|"T2: Cycle_Complete"| S0
    S1 -->|"T3: Abort_Req OR Any_Fault"| S2
    S2 -->|"T4: Shutdown_Done OR Abort_Timeout"| S3
    S3 -->|"T5: Ack_PB AND Fault_Cleared"| S4
    S4 -->|"T6: Home_OK"| S0
    S4 -->|"T7: Abort_Req OR Any_Fault"| S3
```

---

### The Abort Sequence

An abort should be a **controlled stop**, not just a jump. A common abort sequence has these phases:

| Phase | Purpose | Typical content |
| --- | --- | --- |
| **1. Capture** | Record context for diagnosis | Latch active steps, fault code, timestamp |
| **2. Stop motion** | Remove drive commands | Stop conveyors and axes, release clamps only if safe |
| **3. Safe outputs** | Drive actuators to the safe state | Close inlet valves, de-energize heaters, set alarm |
| **4. Hold** | Wait in a stable fault state | Abort step with no energizing actions |
| **5. Acknowledge** | Operator confirms awareness | Ack button with the cause visible |
| **6. Recover** | Return to a known state | Homing or resume sequence |

The **safe state** is defined per output, and it is not always "off". A spring-return valve may fail closed, a brake output may need to be energized to release, and a clamp holding a part may need to stay closed to avoid dropping it. Document the safe state of every output in a table, and implement it in one place.

| Output | Safe state | Reason |
| --- | --- | --- |
| Inlet valve | Closed | Prevent overfill |
| Heater contactor | Off | Prevent overheat |
| Conveyor motor | Off | Stop motion |
| Mixer motor | Off | Stop motion |
| Clamp cylinder | Hold position | Avoid dropping the part |
| Alarm lamp | On | Inform the operator |

#### Abort Sequence as a Chart Region

```iecst
STEP Abort_Seq:         Capture_Context(P1); END_STEP          // phase 1, once
STEP Abort_Stop:        END_STEP                                // phase 2 and 3, outputs gated
STEP Aborted:           Fault_Lamp(N);       END_STEP          // phase 4, hold

TRANSITION T_A1 FROM Abort_Seq  TO Abort_Stop := TRUE;                                    END_TRANSITION
TRANSITION T_A2 FROM Abort_Stop TO Aborted    := Motion_Stopped OR (Abort_Stop.T >= T#3s); END_TRANSITION
TRANSITION T_A3 FROM Aborted    TO Recover    := Ack_PB AND Fault_Cleared;                 END_TRANSITION
```

`Capture_Context` is an action with the `P1` qualifier, so it executes exactly once when the step activates. The `OR (Abort_Stop.T >= T#3s)` term bounds the abort itself, so an actuator that never confirms stopping cannot hold the chart in the abort sequence forever.

#### Safe Outputs through an Output Stage

The most robust implementation of the safe state is an output stage that forces safe values whenever a fault or abort is active, independent of which step is active:

```iecst
// Outputs written in one place, interlocks and fault state applied last
Inlet_Valve := Fill.X AND NOT Abort_Active AND NOT Level_High;
Heater      := Heat.X AND NOT Abort_Active AND NOT Over_Temp;
Conveyor    := Run.X  AND NOT Abort_Active;
Fault_Lamp  := Abort_Active OR Fault_Latched;
```

Here `Abort_Active := Abort_Seq.X OR Abort_Stop.X OR Aborted.X`. Because the gating does not depend on any step's action list, a forced reset, a bad marking, or a missed transition cannot leave an unsafe output on.

---

### Fault Latching, Acknowledgment, and Reset

A fault that disappears by itself should still be visible to the operator. The standard pattern uses a latch with explicit acknowledgment:

$$\text{Latched}^{+} = \big(\text{Latched} \vee \text{Fault\_Now}\big) \wedge \neg\,\big(\text{Reset\_Cmd} \wedge \neg\,\text{Fault\_Now}\big)$$

```iecst
VAR
    Fault_Latched : BOOL;
    Ack_Edge      : R_TRIG;
END_VAR

Ack_Edge(CLK := Ack_PB);

IF Any_Fault THEN
    Fault_Latched := TRUE;
ELSIF Ack_Edge.Q THEN
    Fault_Latched := FALSE;           // clears only if the fault is gone
END_IF;
```

Design rules:

| Rule | Reason |
| --- | --- |
| Latch faults **outside** the chart | A reset to the initial step must not erase the fault record |
| Require a **rising edge** on acknowledgment | A stuck or held button must not clear faults repeatedly |
| Do not allow acknowledgment to clear a fault that is still present | Prevents restart into an active fault |
| Separate **acknowledge** (operator has seen it) from **reset** (restart permitted) where the process requires it | Matches common alarm-handling practice |
| Record the first-out fault | The first fault is often the cause, and later ones are consequences |
| Log fault code, step, and time | Supports diagnosis |
| Escalate critical faults to require an authorized reset | Prevents casual restart after a hazardous event |

#### First-Out Capture

Latch the identity of the step that was active when the first fault occurred. A simple method uses the step flags:

```iecst
VAR
    Fault_Edge : R_TRIG;
    First_Out_Step : INT;
END_VAR

Fault_Edge(CLK := Any_Fault);
IF Fault_Edge.Q AND (First_Out_Step = 0) THEN
    First_Out_Step :=
          (BOOL_TO_INT(Fill.X)  * 1)
        + (BOOL_TO_INT(Heat.X)  * 2)
        + (BOOL_TO_INT(Drain.X) * 3);
END_IF;
IF Ack_Edge.Q AND NOT Any_Fault THEN
    First_Out_Step := 0;
END_IF;
```

This gives the recovery logic the information it needs to resume sensibly.

---

### Error Handling in Parallel Structures

Parallel branches complicate abort handling, because each branch holds an active step and the convergence needs all of them.

| Situation | Problem | Remedy |
| --- | --- | --- |
| Fault in one branch | The other branches keep running and the convergence never fires | Add a fault step in the faulty branch, and let a global abort stop all branches |
| Jump out of one branch to a fault step | Other branches remain active as orphans | Do not jump out of a single branch. Abort through the supervisor or reset the whole chart |
| Branch waits forever for a missing event | The parallel convergence is blocked | Give every parallel branch a timeout path |
| Abort during partial completion | Some branches finished and wait in end steps, others are mid-operation | The abort must reset the **whole** structure, then the recovery logic must verify each branch's physical state |
| Recovery re-enters one branch only | Marking is partial, and the convergence cannot fire | Re-enter through the parallel divergence, or restart from the initial step |

**Rule:** an abort of a parallel structure must act on the structure as a whole. Either use a reset of the entire chart (a control flag or a supervisor-driven reset), or give every branch its own abort transition to a branch fault step, followed by a **parallel convergence** into a single fault step so the marking becomes a single token again.

(svg_diagram) The following drawing shows a parallel structure where each branch has a local fault path, and the fault steps converge into one common fault step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 470" width="620" height="470" role="img" aria-labelledby="pfTitle">
<title id="pfTitle">Parallel Branches with Local Fault Paths (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Parallel Branches with Local Fault Paths (svg_diagram)</text>

<rect x="250" y="40" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S1 Idle</text>
<line x1="300" y1="74" x2="300" y2="92" stroke="currentColor" stroke-width="2" />
<line x1="285" y1="92" x2="315" y2="92" stroke="currentColor" stroke-width="4" />
<text x="325" y="96" font-family="sans-serif" font-size="11" fill="currentColor">T1: Start_PB</text>
<line x1="300" y1="92" x2="300" y2="110" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="110" x2="450" y2="110" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="115" x2="450" y2="115" stroke="currentColor" stroke-width="2" />

<line x1="150" y1="115" x2="150" y2="134" stroke="currentColor" stroke-width="2" />
<rect x="100" y="134" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="156" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S2 Fill</text>
<line x1="150" y1="168" x2="150" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="135" y1="190" x2="165" y2="190" stroke="currentColor" stroke-width="4" />
<text x="50" y="194" font-family="sans-serif" font-size="11" fill="currentColor">T2: Level_OK</text>
<line x1="150" y1="190" x2="150" y2="212" stroke="currentColor" stroke-width="2" />
<rect x="100" y="212" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="234" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S4 Fill_Done</text>

<line x1="450" y1="115" x2="450" y2="134" stroke="currentColor" stroke-width="2" />
<rect x="400" y="134" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="450" y="156" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S3 Heat</text>
<line x1="450" y1="168" x2="450" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="435" y1="190" x2="465" y2="190" stroke="currentColor" stroke-width="4" />
<text x="475" y="194" font-family="sans-serif" font-size="11" fill="currentColor">T3: Temp_OK</text>
<line x1="450" y1="190" x2="450" y2="212" stroke="currentColor" stroke-width="2" />
<rect x="400" y="212" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="450" y="234" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S5 Heat_Done</text>

<line x1="150" y1="246" x2="150" y2="262" stroke="currentColor" stroke-width="2" />
<line x1="450" y1="246" x2="450" y2="262" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="262" x2="450" y2="262" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="267" x2="450" y2="267" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="267" x2="300" y2="284" stroke="currentColor" stroke-width="2" />
<line x1="285" y1="284" x2="315" y2="284" stroke="currentColor" stroke-width="4" />
<text x="325" y="288" font-family="sans-serif" font-size="11" fill="currentColor">T4: TRUE</text>
<line x1="300" y1="284" x2="300" y2="306" stroke="currentColor" stroke-width="2" />
<rect x="250" y="306" width="100" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="328" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S6 Discharge</text>

<path d="M100,151 L60,151 L60,380 L240,380" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="14" y="270" font-family="sans-serif" font-size="11" fill="currentColor" transform="rotate(-90 14,270)">T_A: Fill timeout</text>
<path d="M500,151 L560,151 L560,380 L360,380" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="572" y="270" font-family="sans-serif" font-size="11" fill="currentColor" transform="rotate(90 572,270)">T_B: Heat timeout</text>

<rect x="240" y="365" width="120" height="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="300" y="387" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S7 Fault_Hold</text>
<text x="20" y="440" font-family="sans-serif" font-size="11" fill="currentColor">Dashed paths: each branch has its own timeout transition. In a full design, a global abort resets every branch together.</text>
<text x="20" y="456" font-family="sans-serif" font-size="11" fill="currentColor">Note: a one-sided fault path alone orphans the other branch. Pair it with a global abort that deactivates all branch steps.</text>
</svg>

---

### Recovery Strategies

After an abort, the marking is no longer trustworthy as a description of the physical process. The recovery strategy decides how the two are brought back into agreement.

| Strategy | Description | Typical use | Risk |
| --- | --- | --- | --- |
| **Return to home** | A homing routine drives the machine to a reference state, then the chart restarts at the initial step | Most machines | Longer recovery time |
| **Resume from first-out step** | Operator confirms, permissives verify the physical state, and the chart continues from the recorded step | Long batch processes | Wrong resume if sensors are ambiguous |
| **Scrap and restart** | Discard the partial product, clear the machine, start a new cycle | Discrete manufacturing | Material loss |
| **Reverse the sequence** | A dedicated undo sequence unwinds the completed steps | Machines with delicate tooling | More chart logic to write and test |
| **Manual recovery** | Operator uses manual mode to move the machine, then requests automatic | Complex jams | Depends on a well-designed resynchronization step |

#### Guarded Recovery Transition

```iecst
TRANSITION T_RecFill  FROM Recover TO Fill  :=
    Restart_PB AND (First_Out_Step = 1) AND Fill_Permissive  AND NOT Any_Fault; END_TRANSITION
TRANSITION T_RecHeat  FROM Recover TO Heat  :=
    Restart_PB AND (First_Out_Step = 2) AND Heat_Permissive  AND NOT Any_Fault; END_TRANSITION
TRANSITION T_RecHome  FROM Recover TO Homing :=
    Restart_PB AND (First_Out_Step = 0 OR Not_Resumable)     AND NOT Any_Fault; END_TRANSITION
```

Each `*_Permissive` verifies that sensor states match the target step. Because `First_Out_Step` takes one value at a time, the conditions are exclusive. The last transition provides a default route to homing so the chart cannot stall.

A restart is accepted only when:

$$\text{Restart\_OK} = \neg\,\text{Any\_Fault} \wedge \text{Ack\_Done} \wedge \text{Permissive} \wedge \neg\,\text{Manual\_Cmd\_Active} \wedge \text{Restart\_Edge}$$

The rising-edge requirement on the restart command prevents the machine from starting unexpectedly because a button was already held when the other conditions became true.

---

### Power Loss and Restart Behavior

What happens when power returns depends on whether the SFC state is **retentive**. The standard allows the implementation to decide.

| Behavior | Meaning | Consequence |
| --- | --- | --- |
| **Cold start** | Variables take initial values, initial step active | Predictable, but the process may be mid-cycle |
| **Warm start with retained marking** | Chart resumes in its previous marking | Marking may not match the physical process after the outage |
| **Warm start with reset** | Chart restarts at the initial step | Safe, but progress is lost |

Design guidance:

1. **Do not resume motion automatically after a power loss** unless the process explicitly allows it. Treat the first scan after a restart as an abort condition, and require an operator action.
2. Detect the restart through a first-scan flag, and force the chart through the abort and recovery path:

```iecst
VAR
    First_Scan : BOOL := TRUE;
END_VAR

IF First_Scan THEN
    Power_Restart_Fault := TRUE;      // raises a latched, acknowledgeable condition
    First_Scan := FALSE;
END_IF;
```

3. Keep the fault and first-out records in retentive memory if they must survive a restart, and keep the stored actions of the chart non-retentive, or reset them in the initial step.
4. Check the physical state with sensors before allowing automatic operation again.

[Inference] Many runtimes provide a system flag or event for cold and warm starts. The name and the exact timing, for example whether it is set before or after initialization of the chart, vary by tool.

---

### Controller and Runtime Errors

Distinguish *process* faults, handled by your chart, from *controller* faults, handled by the runtime.

- **Runtime exceptions** (division by zero, out-of-range array index, watchdog overrun) are handled by the PLC's fault routine or error OB, according to the controller. Depending on configuration, the CPU may stop, log the error, or call a user handler. Configure the behavior deliberately, and make sure the outputs go to their configured safe values when the CPU stops.
- **Scan-time watchdog.** A very large loop or a blocked communication call can exceed the cycle watchdog. Keep SFC action bodies short and deterministic.
- **Output fail-safe settings.** Many I/O systems let you configure whether outputs hold the last value or go to a defined value when the CPU stops or the communication fails. Configure this to match the safe-state table.
- **SFC-specific error flags.** Some tools expose a flag when the chart enters an error condition, for example when a transition or action raises an error, or when a jump target is invalid. CODESYS-style runtimes provide `SFCError` and `SFCQuit` together with `SFCErrorStep`, `SFCErrorPOU`, and related variables to identify the failing element. Verify names and semantics for the target version.

---

### Examples

**Example: Fill Sequence with Timeout, Abort, Latching, and Recovery**

A tank fills, heats, and drains. Every wait step has a timeout. Any fault or abort sends the chart to a controlled abort sequence. Outputs are gated by an output stage, and recovery requires acknowledgment and a permissive check.

```iecst
PROGRAM TankSequence
  VAR_INPUT
    Start_PB      : BOOL;
    Stop_PB       : BOOL;
    Ack_PB        : BOOL;
    Restart_PB    : BOOL;
    Level_High    : BOOL;
    Level_Low     : BOOL;
    Temp_OK       : BOOL;
    Over_Temp     : BOOL;
    Motor_Fb      : BOOL;
    Comm_OK       : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve   : BOOL;
    Heater        : BOOL;
    Drain_Valve   : BOOL;
    Fault_Lamp    : BOOL;
  END_VAR
  VAR
    Any_Fault      : BOOL;
    Abort_Req      : BOOL;
    Abort_Active   : BOOL;
    Fault_Latched  : BOOL;
    Fault_Code     : INT;
    Ack_Edge       : R_TRIG;
    Fault_Edge     : R_TRIG;
    First_Out_Step : INT;
  END_VAR

  // ---------- Fault detection (outside the chart) ----------
  Any_Fault := Over_Temp OR NOT Comm_OK;
  Abort_Req := Stop_PB OR Any_Fault OR Fault_Latched;

  Ack_Edge(CLK := Ack_PB);
  Fault_Edge(CLK := Abort_Req);

  // ---------- Latch and first-out ----------
  IF Fault_Edge.Q AND (First_Out_Step = 0) THEN
      First_Out_Step := (BOOL_TO_INT(Fill.X) * 1)
                      + (BOOL_TO_INT(Heat.X) * 2)
                      + (BOOL_TO_INT(Drain.X) * 3);
      IF Over_Temp   THEN Fault_Code := 10; END_IF;
      IF NOT Comm_OK THEN Fault_Code := 20; END_IF;
  END_IF;

  IF Any_Fault THEN
      Fault_Latched := TRUE;
  ELSIF Ack_Edge.Q THEN
      Fault_Latched := FALSE;
  END_IF;

  // ---------- SFC ----------
  INITIAL_STEP Idle:   END_STEP
  STEP Fill:           END_STEP
  STEP Heat:           END_STEP
  STEP Drain:          END_STEP
  STEP Fill_Timeout:   END_STEP
  STEP Heat_Timeout:   END_STEP
  STEP Abort_Seq:      END_STEP
  STEP Aborted:        END_STEP
  STEP Recover:        END_STEP

  // Normal path, every transition yields to the abort request
  TRANSITION T1  FROM Idle  TO Fill  := Start_PB AND Level_Low AND NOT Abort_Req;           END_TRANSITION
  TRANSITION T2  FROM Fill  TO Heat  := Level_High AND NOT Abort_Req;                       END_TRANSITION
  TRANSITION T3  FROM Heat  TO Drain := Temp_OK AND NOT Abort_Req;                          END_TRANSITION
  TRANSITION T4  FROM Drain TO Idle  := Level_Low AND NOT Abort_Req;                        END_TRANSITION

  // Step timeouts, exclusive with the event and with the abort
  TRANSITION T5  FROM Fill TO Fill_Timeout := (Fill.T >= T#30s) AND NOT Level_High AND NOT Abort_Req; END_TRANSITION
  TRANSITION T6  FROM Heat TO Heat_Timeout := (Heat.T >= T#120s) AND NOT Temp_OK  AND NOT Abort_Req;  END_TRANSITION

  // Timeout steps lead to the abort sequence
  TRANSITION T7  FROM Fill_Timeout TO Abort_Seq := TRUE; END_TRANSITION
  TRANSITION T8  FROM Heat_Timeout TO Abort_Seq := TRUE; END_TRANSITION

  // Abort request from every running step
  TRANSITION T9A FROM Fill  TO Abort_Seq := Abort_Req; END_TRANSITION
  TRANSITION T9B FROM Heat  TO Abort_Seq := Abort_Req; END_TRANSITION
  TRANSITION T9C FROM Drain TO Abort_Seq := Abort_Req; END_TRANSITION
  TRANSITION T9D FROM Idle  TO Aborted   := Abort_Req; END_TRANSITION

  // Abort sequence, bounded by a timer
  TRANSITION T10 FROM Abort_Seq TO Aborted := (Abort_Seq.T >= T#1s); END_TRANSITION

  // Recovery
  TRANSITION T11 FROM Aborted TO Recover := Ack_Edge.Q AND NOT Abort_Req; END_TRANSITION
  TRANSITION T12 FROM Recover TO Idle    := Restart_PB AND Level_Low AND NOT Abort_Req; END_TRANSITION

  // ---------- Output stage: one place, fault gating last ----------
  Abort_Active := Abort_Seq.X OR Fill_Timeout.X OR Heat_Timeout.X OR Aborted.X;

  Inlet_Valve := Fill.X  AND NOT Abort_Active AND NOT Level_High;
  Heater      := Heat.X  AND NOT Abort_Active AND NOT Over_Temp;
  Drain_Valve := Drain.X AND NOT Abort_Active AND NOT Level_Low;
  Fault_Lamp  := Abort_Active OR Fault_Latched OR Recover.X;

  // Clear first-out when the machine is back in Idle with no fault
  IF Idle.X AND NOT Fault_Latched THEN
      First_Out_Step := 0;
      Fault_Code := 0;
  END_IF;
END_PROGRAM
```

Notes on the design:

- **Every normal transition includes `AND NOT Abort_Req`**, so an abort cannot lose to a normal transition, whatever the evaluation order.
- **Every wait step has a timeout**, and the timeout condition includes `AND NOT` of the normal event, which keeps the two exclusive.
- The **abort sequence itself is bounded** by `Abort_Seq.T >= T#1s`, so it cannot hold the chart forever.
- **Outputs are written in one place**, gated by `Abort_Active`, so a timeout or abort always de-energizes them regardless of the step's action list. No step has an action that writes a physical output.
- The **fault latch and first-out capture live outside the chart** and survive a return to the initial step.
- `T11` requires a rising edge on acknowledgment and no active abort request, so a held button or a persistent fault cannot clear the abort.
- The textual SFC syntax shown here varies by tool, and many tools offer only the graphical editor. Treat the code as a structural illustration.

**Example: Compact Abort with a Runtime Flag**

On a tool that provides an initialization flag, a single line can replace the per-step abort transitions. The shutdown must then be done outside the chart:

```iecst
// Shutdown logic outside the chart, active whenever abort is requested
Inlet_Valve := Fill.X AND NOT Abort_Req;
Heater      := Heat.X AND NOT Abort_Req;

// Force the chart to its initial step while abort is requested or a fault is latched
SFCInit := Abort_Req OR Fault_Latched;
```

Because `SFCInit` holds the chart at the initial step while it is `TRUE`, the chart cannot restart until both the abort request and the latch are cleared. Verify the exact semantics of the flag on the target version.

**Output**

Scan-by-scan trace of the tank sequence with a heating timeout. The runtime clears at most one transition per path per scan, the scan time is 100 ms, and times are shown after each scan's evolution.

| Scan | Time | Event / inputs | Active step | `Heater` | `Fault_Latched` | Comment |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.0 s | Initialization | `Idle` | 0 | 0 | Initial step active |
| 1 | 0.1 s | `Start_PB = 1`, `Level_Low = 1` | `Fill` | 0 | 0 | T1 cleared |
| 150 | 15.0 s | `Level_High = 1` | `Heat` | 1 | 0 | T2 cleared, heater on, `Heat.T` restarts |
| 300 | 30.0 s | none | `Heat` | 1 | 0 | Heating, `Heat.T` is about 15 s |
| 1350 | 135.0 s | `Temp_OK` still 0 | `Heat_Timeout` | 0 | 0 | T6 cleared when `Heat.T` reaches 120 s, heater gated off |
| 1351 | 135.1 s | none | `Abort_Seq` | 0 | 0 | T8 cleared, abort sequence starts, context captured |
| 1361 | 136.1 s | none | `Aborted` | 0 | 0 | T10 cleared after 1 s, outputs safe |
| 1400 | 140.0 s | `Ack_PB` rising edge | `Recover` | 0 | 0 | T11 cleared, fault cleared by acknowledgment |
| 1450 | 145.0 s | `Restart_PB = 1`, `Level_High = 1` | `Recover` | 0 | 0 | T12 blocked, tank not at low level |
| 1500 | 150.0 s | `Level_Low = 1`, restart held | `Idle` | 0 | 0 | T12 cleared, chart ready |

Over-temperature path: if `Over_Temp` goes `TRUE` at any time, `Any_Fault` latches `Fault_Latched`, `Abort_Req` becomes `TRUE`, and T9B moves the chart from `Heat` to `Abort_Seq` on the next evolution. The output stage forces `Heater` off in the same scan in which `Abort_Req` is evaluated, because `Heater` is gated by `Over_Temp` directly and by `Abort_Active` one evolution later.

---

### Vendor Implementations

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Whole-chart control | Error-related facilities | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | None defined for abort or fault | Transition conditions, step flags, step timers, qualifiers | The standard leaves fault policy to the program |
| CODESYS / TwinCAT 3 | `SFCInit`, `SFCReset`, `SFCPause`, `SFCError`, `SFCQuit` | Error flag, identification of the failing step or POU, quit to continue | Verify timer behavior during pause and the effect of `SFCReset` on active actions |
| Rockwell Studio 5000 (Logix) | SFC reset and related chart options | Step timeout supervision (preset and elapsed members per step), restart options | Check the controller version for the available members |
| Siemens S7-GRAPH | `INIT_SQ`, `ACK_EF`, `OFF_SQ`, `SW_AUTO`, `SW_MAN` and related parameters | Per-step supervision conditions (error detection) and monitoring times, interlocks, fault acknowledgment | Built-in error display and acknowledgment per step, confirm parameter names and semantics in the manual |
| GRAFCET (IEC 60848) | Forcing orders (`FORCE`, `INIT`, `FREEZE`) | Formal forcing and freezing of situations | A reference model for abort and forcing concepts |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Chart stalls in a wait step with no alarm | No timeout path on the step | Add a timeout branch exclusive with the event |
| Output stays on after an abort | Stored (`S`) action never reset, or output written from several places | Use one output stage gated by the abort state, and reset stored actions in the initial step |
| Abort loses to a normal transition | Normal and abort conditions both true, evaluation order decides | Add `AND NOT Abort_Req` to every normal transition |
| Parallel convergence never fires after a fault | Fault in one branch, the other branch finished or orphaned | Abort the whole structure and recover through the initial step or divergence |
| Fault record disappears after reset | Fault latch lives inside the chart state | Latch faults in variables outside the chart |
| Machine restarts by itself after acknowledgment | Level-sensitive restart and the button still held | Require a rising edge on acknowledgment and on restart |
| Restart into an active fault | Acknowledgment clears the latch regardless of the fault state | Clear only when the fault condition has gone |
| Abort sequence never completes | An actuator never confirms the stop | Bound the abort with a step timer and an `OR` timeout transition |
| Chart resumes mid-cycle after power return | Retentive marking with no restart check | Treat the first scan as a fault, and require operator action and a sensor check |
| Timeout fires too early after a hold or resume | Step timer kept counting during the hold | Use a hold-aware `TON` or check the pause semantics |
| Wrong resume step after recovery | First-out step not captured or overwritten by a later fault | Capture only the first fault, and clear it only after a successful restart |
| Fault checks consume scan time | Heavy logic in actions or in every transition | Keep detection in a short, deterministic routine that produces Boolean flags |
| Behavior differs on a different PLC | Different reset, pause, or retention semantics | Use portable constructs (transition gating, `TON`, explicit latches) and document assumptions |

---

### Best Practices

1. Define a **fault taxonomy** with severities, and decide per class whether the response is warning, cycle abort, machine abort, or critical abort.
2. Give **every wait step a timeout path**, and keep it mutually exclusive with the normal event.
3. Add **`AND NOT Abort_Req`** to normal transitions so an abort always has priority.
4. Document the **safe state of every output** in a table, and implement it in a single output stage that acts in every step and every mode.
5. **Bound the abort sequence** with a timer, so it cannot stall.
6. **Latch faults and first-out information outside the chart**, so a reset of the chart does not erase the evidence.
7. Require a **rising-edge acknowledgment**, and never let acknowledgment clear a fault that is still present.
8. Abort **parallel structures as a whole**, and never jump out of a single branch.
9. Recover through a **defined path** with sensor-based permissives, such as homing, guarded resume, or scrap and restart.
10. Treat a **power restart as an abort condition** unless the process explicitly allows automatic resumption.
11. Configure **controller and I/O fail-safe behavior** to match the safe-state table.
12. Show the **active fault, first-out cause, and abort state** on the HMI, and log faults with a timestamp.
13. Keep stored actions under control by resetting them in the initial step or by preferring `N` actions.
14. **Do not use SFC fault logic as a safety function.** Implement protective functions in a safety-rated system, and review the design against applicable machinery safety standards such as ISO 13849, IEC 62061, and IEC 60204-1.
15. **Test every fault** by injecting it in every step: timeouts, feedback mismatch, communication loss, e-stop, power cycle, and a fault during an abort.
16. Document the target runtime's behavior for reset, pause, retention, error flags, and timers.

---

**Key Points**

- **Error handling** detects departures from the intended sequence, and **abort handling** terminates the sequence in a controlled way and drives the process to a defined safe state.
- The primary in-chart detector is the **step timeout** based on `Step.T`, paired with the normal event in a mutually exclusive alternative branch.
- Make the **abort win** by adding `AND NOT Abort_Req` to every normal transition, or use a runtime control flag such as `SFCInit` or `INIT_SQ`, remembering that a flag skips any shutdown steps.
- Drive outputs from **one output stage** gated by the abort state, so the safe state does not depend on which step's actions happen to run.
- **Latch faults outside the chart**, record the first-out fault, and require a rising-edge acknowledgment that cannot clear a fault still present.
- **Parallel structures** must be aborted as a whole. A fault path in one branch alone orphans the others and blocks the convergence.
- Recovery needs **resynchronization** with sensor permissives, because the marking and the physical process may disagree after an abort.
- Treat **power restart** as an abort condition unless automatic resumption is explicitly allowed.
- Error handling in SFC is functional logic and **not a safety function**. Protection of people and equipment belongs in a safety-rated architecture.

**Conclusion**

Reliable SFC programs are defined as much by how they fail as by how they run. A sound design classifies faults, supervises every wait step with a timeout, gives the abort request priority over normal transitions, drives all outputs through a single gated output stage, bounds its own shutdown sequence, and keeps the fault record outside the chart. Recovery then proceeds through an explicit, sensor-checked path rather than by resuming blindly. Many details, such as how a reset treats stored actions, whether the marking is retentive, and how timers behave during a pause, are implementation-dependent, so they must be tested and documented for the target controller. This logic complements, and never replaces, a properly engineered safety system.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Jumps and Loops
- Step Timers and Step Flags
- Manual Override in SFC
- Actions, Action Blocks, and Qualifiers
- SFC Control Flags (`SFCInit`, `SFCReset`, `SFCPause`, `SFCError`, `SFCQuit`)
- Timeouts and Watchdog Patterns in SFC
- Alarm Management and Fault Logging in PLC Programs
- Machine State Models and Supervisor Charts
- Power-Fail Handling and Retentive Memory
- Machine Safety Functions and Safety PLC Fundamentals