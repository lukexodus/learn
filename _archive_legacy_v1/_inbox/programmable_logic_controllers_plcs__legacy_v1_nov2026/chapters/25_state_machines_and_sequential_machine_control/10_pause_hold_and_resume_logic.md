## Pause, Hold, and Resume Logic


### Overview

**Pause**, **hold**, and **resume** logic lets a running sequential machine temporarily suspend its normal production activity, retain enough context to continue, and later return to the exact point of interruption without restarting the cycle or losing product.

A **state machine** is a control structure in which the program occupies exactly one of a finite set of states at any time, and transitions occur only when defined conditions are true. A **sequence step** is a single state within a sequential program, usually with entry actions, supervised exit conditions, and outputs. Pause/hold logic adds a **suspended** layer on top of this step structure.

Terminology varies by industry and vendor:

| Term | Typical meaning |
| --- | --- |
| **Pause** | Operator-initiated suspension of automatic operation, often at a convenient point |
| **Hold** | Machine- or process-initiated suspension due to an abnormal-but-recoverable condition (for example, downstream blockage or low material level) |
| **Suspend** | Suspension caused by an external or upstream condition, such as a starved or blocked state |
| **Resume / Restart** | The command or event that re-enters the suspended activity |
| **Stop** | Controlled termination of the cycle, normally requiring a reset before a new start |
| **Abort / Fault** | Unplanned termination due to a fault, handled by error-state logic |

PackML uses the state names **Holding**, **Held**, **Unholding**, **Suspending**, **Suspended**, and **Unsuspending**. In batch control (ISA-88), **Hold** and **Restart** are standard procedural commands. ISA-88 and PackML are general conventions, and the exact semantics should be confirmed in the standard or vendor documentation in use.

**Key Points**

- Pause/hold is **not** a fault. The machine retains its step, process data, and product context so it can continue.
- The defining design question is: *what happens to each output and each motion at the moment of hold, and what must be true before resume?*
- Hold must be **deterministic**. Each step declares whether it is interruptible immediately, at the end of the step, or at the end of the cycle.
- Resume is a **deliberate command**, never an automatic side effect, unless a documented, risk-assessed auto-resume case applies.
- The physical state may change during a hold (parts drift, temperatures change, pressure decays), so resume must verify conditions rather than assume them.
- Emergency stop and safety functions are independent of pause/hold. They are implemented in certified safety hardware or safety-rated logic, and a pause must never be used as a substitute for a safety stop.
- Retentive memory, restart modes, and motion-controller stop behavior vary by platform and firmware, so verify against the specific controller documentation.

### Pause vs. Hold vs. Stop

| Aspect | Pause / Hold | Stop | Abort / Fault |
| --- | --- | --- | --- |
| Trigger | Operator button, process condition, upstream/downstream state | Operator stop command, end of batch | Detected failure, safety trip |
| Sequence position | **Retained** | Typically returns to initial step | Latched at the faulted step, then reset |
| Product in process | Kept | Completed or purged | May be scrapped or purged |
| Return path | Resume command | Reset, then Start | Reset, then recovery strategy |
| Outputs | Per-step hold policy | Safe or idle | Safe state |
| Typical use | Material refill, operator intervention, blocked exit | End of production | Equipment failure |

### Hold Triggers and Sources

| Source | Examples | Typical class |
| --- | --- | --- |
| Operator | Pause button, HMI pause, single-cycle stop | Pause |
| Guard / access request | Operator requests access to a zone with a controlled stop, guard release requested | Pause with controlled stop |
| Process condition | Low hopper level, temperature outside band, pressure drift | Hold |
| Downstream condition | Exit conveyor full (blocked) | Suspend (blocked) |
| Upstream condition | No incoming product (starved) | Suspend (starved) |
| Quality / inspection | Reject rate exceeded, vision system not ready | Hold |
| Material / consumables | Label roll low, film splice pending | Hold |
| Higher-level system | MES or line controller hold request | Hold |
| Scheduled | Planned stop at end of shift, planned maintenance | Pause at cycle end |

A **minor, recoverable fault** can map to a hold, while a **major fault** maps to an abort. The mapping is a design decision recorded in the fault table.

### Hold Policy: Where Can the Machine Stop?

Not every step can be interrupted at any instant. Each step should carry an explicit **hold policy**.

| Policy | Description | Suitable for | Risk if misapplied |
| --- | --- | --- | --- |
| **Immediate** | Freeze the step at once, stop or hold actuators | Conveyors, idle waits, non-critical motion | Product damage if the step is time-critical |
| **End of step** | Allow the current step to finish, then hold | Short pneumatic moves, filling a measured dose | Delay between request and hold |
| **End of cycle** | Finish the entire cycle, then hold | Machines where a mid-cycle stop leaves product in a bad state | Long delay, operator frustration |
| **Not allowed** | Hold request is deferred or rejected | Critical process steps (for example, curing, welding, thermal hold) | Request is ignored for a period, which must be signaled |
| **Controlled ramp** | Decelerate along a profile, then hold | Servo axes, heavy inertia | Needs coordinated stop of all axes |

The step table should state the policy, the hold-time limit, and the safe output condition for each step.

### Output Behavior During Hold

Outputs fall into categories with different hold behavior.

| Output type | Typical hold behavior | Notes |
| --- | --- | --- |
| Conveyor / continuous motor | Stop, or ramp down | Consider restart inertia and product spacing |
| Servo axis (positioning) | Controlled stop (decelerate, hold position with torque) | The target position is retained for resume |
| Pneumatic cylinder | Hold last commanded state or return to a safe position | Depends on whether the part or tool is engaged |
| Heater / temperature loop | Maintain setpoint, or lower to a standby setpoint | Long hold may need a standby profile |
| Mixer / agitator | Continue, or stop, per process | Stopping may cause settling or stratification |
| Dosing pump | Stop, record dispensed quantity | Resume dispenses only the remaining quantity |
| Valves | Hold position, or close | Depends on process containment |
| Alarm / beacon | Indicate hold state | Distinct color or flash pattern recommended |

A consistent method is to define, per output, three values: **normal**, **hold**, and **resume**. The output logic then selects among them based on the machine state.

### Motion and Process Context Capture

To resume reliably, the controller must keep a **context record** of whatever the step needs to continue.

| Context element | Example |
| --- | --- |
| Current step ID | `S_PROCESS` |
| Step elapsed time | 4.2 s of a 10 s process |
| Remaining quantity | 62 mL of 100 mL dose remaining |
| Axis target and mode | Target 250.0 mm, absolute move in progress |
| Setpoints | Temperature setpoint 180 °C |
| Part tracking data | Which pocket holds which part |
| Counters | Parts completed, rejects |
| Hold reason | Operator pause vs. downstream blocked |

#### Timer Handling During Hold

Step timers need a defined policy.

| Policy | Behavior | Use when |
| --- | --- | --- |
| **Freeze** | Elapsed time is retained, timer does not advance during hold | Process time must accumulate only while active (for example, a cure time) |
| **Run** | Timer keeps running during hold | Real-time constraint exists (for example, cooling), or the timeout supervises total elapsed time |
| **Reset** | Timer restarts on resume | Step restarts with a fresh time budget |

A standard IEC 61131-3 `TON` cannot be paused natively. Common patterns are an accumulating timer built from a scan-based counter, or gating the timer input so that elapsed time is stored:

```pascal
// Accumulating active-time timer: advances only when bActive is TRUE
rtCycle(CLK := TRUE);                       // illustrative, see below
IF bActive THEN
    tAccum := tAccum + tScanTime;           // tScanTime = measured task cycle time
END_IF
bTimeDone := (tAccum >= tTarget);
```

The scan-time increment must be taken from a reliable source (a fixed task interval or a measured delta). Accuracy is limited by cycle jitter, so for high-precision timing use a controller timer function or a free-running microsecond counter where available.

### Time-Based Supervision During Hold

Step timeouts exist to detect a failed action. During a hold, these timeouts must not falsely trip.

- **Freeze or reset** step timeouts when entering hold, according to the timer policy.
- Apply a separate **hold-duration limit**. If the hold lasts longer than $t_{hold,max}$, escalate: lower setpoints to standby, close valves, alert the operator, or abort.

$$t_{hold,max} = \min\left(t_{product\_limit},\ t_{process\_limit},\ t_{policy}\right)$$

where $t_{product\_limit}$ is the longest time the product can safely remain in its current state, and $t_{process\_limit}$ is the longest time the process equipment can remain in hold (for example, before a heated nozzle degrades material). [Inference: the specific limits depend on the process and must come from the process specification or validation data.]

**Example**

A filling station dispenses 100 mL in a nominal 5 s using a flow-metered pump. At 3 s, 60 mL has been dispensed when a pause is requested.

- Hold policy: *Immediate* for this step, pump stops.
- Context captured: dispensed = 60 mL, remaining = 40 mL.
- Timer policy: **Freeze**, 3 s accumulated.
- On resume: the pump restarts for the remaining 40 mL only, and the total dispensed is verified at completion.

This avoids both under-fill and over-fill that a naive restart of the step would cause.

### PackML-Style Hold and Suspend State Model

PackML defines distinct state groups for each type of interruption, using *acting* states (transitional, performing an action) and *wait* states (stable, waiting for a command or condition).

| Category | Acting state | Wait state | Return state |
| --- | --- | --- | --- |
| Hold (internal, equipment or operator caused) | Holding | Held | Unholding |
| Suspend (external, process caused) | Suspending | Suspended | Unsuspending |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting : Start command
    Starting --> Execute : Startup complete
    Execute --> Holding : Hold command or hold condition
    Holding --> Held : Hold actions complete
    Held --> Unholding : Resume command, conditions OK
    Unholding --> Execute : Restore complete
    Execute --> Suspending : Upstream or downstream condition
    Suspending --> Suspended : Suspend actions complete
    Suspended --> Unsuspending : Condition cleared
    Unsuspending --> Execute : Restore complete
    Execute --> Completing : Cycle or batch complete
    Completing --> Complete : Done
    Held --> Stopping : Stop command
    Suspended --> Stopping : Stop command
    Execute --> Stopping : Stop command
    Stopping --> Stopped : Standstill
    Held --> Aborting : Fault or E-stop
    Execute --> Aborting : Fault or E-stop
    Aborting --> Aborted : Safe state reached
```

**Holding** and **Unholding** are *acting* states: they run a defined sequence (decelerate, store context, close valves, or reverse those actions) and finish automatically. **Held** is a stable *wait* state with no ongoing motion actions. Keeping the transitional states explicit gives a controlled place for deceleration, context saving, and restoration.

### Hold and Resume Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Hold and Resume Flow (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Hold and Resume Flow (svg_diagram)</text>
<rect x="20" y="50" width="110" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="72" text-anchor="middle" fill="currentColor">EXECUTE</text>
<text x="75" y="88" text-anchor="middle" fill="currentColor">Step N active</text>
<rect x="180" y="50" width="110" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="235" y="72" text-anchor="middle" fill="currentColor">HOLDING</text>
<text x="235" y="88" text-anchor="middle" fill="currentColor">Stop, save context</text>
<rect x="340" y="50" width="110" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="395" y="72" text-anchor="middle" fill="currentColor">HELD</text>
<text x="395" y="88" text-anchor="middle" fill="currentColor">Wait for resume</text>
<rect x="500" y="50" width="120" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="560" y="72" text-anchor="middle" fill="currentColor">UNHOLDING</text>
<text x="560" y="88" text-anchor="middle" fill="currentColor">Verify, restore</text>
<line x1="130" y1="75" x2="180" y2="75" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<line x1="290" y1="75" x2="340" y2="75" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<line x1="450" y1="75" x2="500" y2="75" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<path d="M560,100 L560,170 L75,170 L75,100" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ah)" />
<text x="318" y="164" text-anchor="middle" fill="currentColor">Conditions verified, return to Step N</text>
<text x="235" y="40" text-anchor="middle" fill="currentColor">Hold request</text>
<text x="395" y="40" text-anchor="middle" fill="currentColor">Hold actions done</text>
<text x="560" y="40" text-anchor="middle" fill="currentColor">Resume command</text>
<rect x="150" y="215" width="340" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="320" y="238" text-anchor="middle" font-weight="bold" fill="currentColor">Escalation: hold-time limit exceeded</text>
<text x="320" y="258" text-anchor="middle" fill="currentColor">Standby setpoints, alarm, stop or abort</text>
<line x1="395" y1="100" x2="395" y2="215" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#ah)" />
</svg>

### Resume Guard Conditions

A resume command is accepted only when **all** guards are true. Typical guards:

1. **Cause cleared**: the hold condition (for example, blockage, low level) is no longer present.
2. **Safety healthy**: emergency stops released and reset, guards closed and, where required, safety reset performed.
3. **Drives and devices ready**: no active faults, axes enabled, communication healthy.
4. **Process variables in range**: temperature, pressure, and level within resume limits, not just hold limits.
5. **Physical state consistent**: sensors agree with the saved context (for example, the clamp that was closed is still closed, the part is still present).
6. **Hold duration acceptable**: not past the product or process limit that would require a purge or restart.
7. **Operator command present**: a deliberate resume or start input, with a start warning if required by the risk assessment.
8. **No conflicting mode request**: the machine is still in automatic mode.

If a guard fails, the machine remains held and the HMI displays which guard is blocking, so the operator knows what to correct.

### Resume Strategies

| Strategy | Description | Use when |
| --- | --- | --- |
| **Continue in place** | Re-enter the held step at the saved point (for example, remaining dose) | Step is interruptible and state is verified |
| **Restart step** | Re-execute the current step from its beginning | Step is idempotent and safe to repeat |
| **Rewind** | Go back to a defined earlier step, then continue | The held state degraded a prior step's result |
| **Complete then hold** | Finish the cycle in progress, then hold at a clean boundary | Mid-cycle hold is unsafe or damaging |
| **Purge and restart** | Clear product, return to initial state | Hold exceeded the product limit |
| **Auto-resume** | Resume automatically when the cause clears | Only for documented, risk-assessed cases such as an upstream starved condition on non-hazardous conveying |

Auto-resume of a **held** condition caused by an operator action or safety-related event is generally not acceptable without a risk assessment, because unexpected motion can endanger personnel.

#### Ramped Restart

Motion and thermal systems often resume gradually.

- Servo axes re-enter their motion profile from the stopped position, using normal acceleration limits.
- Conveyor groups restart in **sequence** (downstream first) to avoid collisions and pile-ups.
- Heaters return to their process setpoint under a ramp, to avoid thermal shock.

### Structured Text Implementation

#### Types

```pascal
TYPE E_MachState :
(
    M_IDLE      := 0,
    M_EXECUTE   := 10,
    M_HOLDING   := 20,
    M_HELD      := 30,
    M_UNHOLDING := 40,
    M_STOPPING  := 50,
    M_STOPPED   := 60,
    M_ABORTED   := 99
) INT;
END_TYPE

TYPE E_StepId :
(
    ST_NONE    := 0,
    ST_FEED    := 10,
    ST_FILL    := 20,
    ST_SEAL    := 30,
    ST_EJECT   := 40
) INT;
END_TYPE

TYPE E_HoldReason :
(
    HR_NONE        := 0,
    HR_OPERATOR    := 1,
    HR_DOWNSTREAM  := 2,
    HR_LOW_LEVEL   := 3,
    HR_HIGHER_LVL  := 4
) INT;
END_TYPE
```

#### Pause/Hold/Resume Function Block

This block wraps a three-step filling sequence. Hold stops the pump immediately during the fill step, freezes the fill quantity, and resumes with only the remaining volume.

```pascal
FUNCTION_BLOCK FB_FillMachine
VAR_INPUT
    bStart         : BOOL;
    bPauseReq      : BOOL;    // operator pause
    bResumeReq     : BOOL;    // operator resume
    bStopReq       : BOOL;
    bSafetyOK      : BOOL;
    bLowLevel      : BOOL;    // supply tank low (hold condition)
    bExitBlocked   : BOOL;    // downstream blocked (hold condition)
    bPartPresent   : BOOL;
    bSealDone      : BOOL;
    bEjectDone     : BOOL;
    rDispensed     : LREAL;   // measured volume, mL (cumulative since fill start)
    rTargetVol     : LREAL;   // mL
END_VAR

VAR_OUTPUT
    eState         : E_MachState := M_IDLE;
    eStep          : E_StepId    := ST_NONE;
    eHoldReason    : E_HoldReason;
    bFeed          : BOOL;
    bPump          : BOOL;
    bSeal          : BOOL;
    bEject         : BOOL;
    bBeaconHold    : BOOL;
    sBlockingGuard : STRING(40);
END_VAR

VAR
    rtStart        : R_TRIG;
    rtPause        : R_TRIG;
    rtResume       : R_TRIG;
    eStepSaved     : E_StepId;      // context: step at hold entry
    rVolSaved      : LREAL;         // context: dispensed volume at hold entry
    rVolOffset     : LREAL;         // volume already dispensed before restart
    tonHoldLimit   : TON;
    tHoldMax       : TIME := T#30M;
    bHoldCondition : BOOL;
    bResumeGuards  : BOOL;
END_VAR

// ---- Edge detection ----
rtStart(CLK := bStart);
rtPause(CLK := bPauseReq);
rtResume(CLK := bResumeReq);

// ---- Hold condition aggregation ----
bHoldCondition := bLowLevel OR bExitBlocked;

// ---- Hold-duration supervision (runs only while held) ----
tonHoldLimit(IN := (eState = M_HELD), PT := tHoldMax);

// ---- Resume guards ----
bResumeGuards := bSafetyOK AND NOT bLowLevel AND NOT bExitBlocked;

IF NOT bSafetyOK THEN
    sBlockingGuard := 'Safety circuit not reset';
ELSIF bLowLevel THEN
    sBlockingGuard := 'Supply level low';
ELSIF bExitBlocked THEN
    sBlockingGuard := 'Exit conveyor blocked';
ELSE
    sBlockingGuard := '';
END_IF

// ---- Global transitions out of any active state ----
IF NOT bSafetyOK AND (eState <> M_IDLE) AND (eState <> M_STOPPED) THEN
    eState := M_ABORTED;           // safety trip overrides pause/hold
END_IF

// ---- State machine ----
CASE eState OF

M_IDLE:
    eStep := ST_NONE;
    IF rtStart.Q AND bSafetyOK AND NOT bHoldCondition THEN
        rVolOffset := 0.0;
        eStep  := ST_FEED;
        eState := M_EXECUTE;
    END_IF

M_EXECUTE:
    // --- hold entry conditions ---
    IF rtPause.Q THEN
        eHoldReason := HR_OPERATOR;
        eState := M_HOLDING;
    ELSIF bLowLevel THEN
        eHoldReason := HR_LOW_LEVEL;
        eState := M_HOLDING;
    ELSIF bExitBlocked THEN
        eHoldReason := HR_DOWNSTREAM;
        eState := M_HOLDING;
    ELSIF bStopReq THEN
        eState := M_STOPPING;
    ELSE
        // --- normal step sequencing ---
        CASE eStep OF
        ST_FEED:
            IF bPartPresent THEN
                eStep := ST_FILL;
            END_IF
        ST_FILL:
            IF (rVolOffset + rDispensed) >= rTargetVol THEN
                eStep := ST_SEAL;
            END_IF
        ST_SEAL:
            IF bSealDone THEN
                eStep := ST_EJECT;
            END_IF
        ST_EJECT:
            IF bEjectDone THEN
                eStep := ST_NONE;
                eState := M_IDLE;       // cycle complete
            END_IF
        END_CASE
    END_IF

M_HOLDING:
    // Acting state: capture context, outputs go to hold values, then wait.
    eStepSaved := eStep;
    IF eStep = ST_FILL THEN
        rVolSaved := rVolOffset + rDispensed;   // remember cumulative volume
    END_IF
    eState := M_HELD;

M_HELD:
    IF bStopReq THEN
        eState := M_STOPPING;
    ELSIF tonHoldLimit.Q THEN
        eState := M_STOPPING;                    // escalation: hold too long
    ELSIF rtResume.Q AND bResumeGuards THEN
        eState := M_UNHOLDING;
    END_IF

M_UNHOLDING:
    // Acting state: restore context, verify, then return.
    IF eStepSaved = ST_FILL THEN
        rVolOffset := rVolSaved;                // pump restarts for remaining volume only
    END_IF
    eStep       := eStepSaved;
    eHoldReason := HR_NONE;
    eState      := M_EXECUTE;

M_STOPPING:
    eStep  := ST_NONE;
    eState := M_STOPPED;

M_STOPPED:
    IF rtStart.Q AND bSafetyOK THEN
        eState := M_IDLE;
    END_IF

M_ABORTED:
    // Handled by fault/reset logic (latch, reset, recovery).
    ;

END_CASE

// ---- Output logic: derived from state and step, safe by default ----
bFeed := FALSE; bPump := FALSE; bSeal := FALSE; bEject := FALSE;

IF eState = M_EXECUTE THEN
    bFeed  := (eStep = ST_FEED);
    bPump  := (eStep = ST_FILL);
    bSeal  := (eStep = ST_SEAL);
    bEject := (eStep = ST_EJECT);
END_IF

bBeaconHold := (eState = M_HOLDING) OR (eState = M_HELD) OR (eState = M_UNHOLDING);
```

Implementation notes:

- `rDispensed` is assumed to be a cumulative volume counter that restarts from zero when the pump restarts after a hold. The block tracks the earlier portion in `rVolOffset` so that the fill target is reached across the interruption. If the flow meter totalizer is instead cumulative across the whole cycle, adjust the arithmetic accordingly.
- The `M_ABORTED` branch defers to the machine's error-state logic. Pause/hold logic should not clear a safety trip.
- Outputs are derived at the end of the scan from `eState` and `eStep`, so entering a hold takes effect on the same scan. In `M_HOLDING`, `M_HELD`, and `M_UNHOLDING`, all process outputs default to FALSE. This "stop on hold" behavior suits a pump and a feeder. It is not appropriate for every actuator, so apply the per-output hold policy defined by the process and risk assessment.
- The hold timer `tonHoldLimit` runs only while `M_HELD` is active, so ordinary step timers are unaffected.
- Whether `rtResume` is a rising edge of a dedicated button or a level on an HMI tag depends on the HMI design. A rising edge avoids repeated resume from a stuck input.

**Output**

Example trace with an operator pause during filling:

| Time | State | Step | Event | Pump |
| --- | --- | --- | --- | --- |
| t0 | M_IDLE | none | Start pressed | Off |
| t0 + 0.2 s | M_EXECUTE | ST_FEED | Feed active | Off |
| t0 + 1.0 s | M_EXECUTE | ST_FILL | Part present | On |
| t0 + 3.0 s | M_EXECUTE | ST_FILL | 60 mL dispensed | On |
| t0 + 3.0 s | M_HOLDING | ST_FILL | Pause pressed, context saved (60 mL) | Off |
| t0 + 3.0 s | M_HELD | ST_FILL | Waiting, beacon flashing | Off |
| t0 + 2 min | M_HELD | ST_FILL | Resume pressed, guards OK | Off |
| next scan | M_UNHOLDING | ST_FILL | Offset set to 60 mL | Off |
| next scan | M_EXECUTE | ST_FILL | Pump restarts for remaining 40 mL | On |
| later | M_EXECUTE | ST_SEAL | Total reached 100 mL | Off |

### Controlled Stop of Motion During Hold

For servo-driven axes, the hold action must specify *how* the axis stops, and what it does with the in-progress move.

| Approach | Description | Notes |
| --- | --- | --- |
| **Halt with retained target** | Decelerate to standstill, keep the move's target, then re-issue the move on resume | Common with PLCopen-style halt commands. The exact interaction between halt and the interrupted move depends on the platform. |
| **Stop and abandon** | Stop the axis and discard the move, then command a new move from the held position | Simple, but the step must recompute the move on resume |
| **Hold position with torque** | Keep the axis enabled and holding position | Suitable for vertical axes and load-bearing positions |
| **Torque off with brake** | Remove torque once the brake is engaged | Reduces heat during long holds |

On resume, the controller should:

1. Confirm the axis is enabled, error-free, and at standstill.
2. Compare the actual position with the saved position, and require the difference to be within tolerance.
3. Re-issue the move from the current position to the saved target using normal motion limits.

$$|P_{actual} - P_{saved}| \le \epsilon_{resume}$$

If an axis drifted beyond $\epsilon_{resume}$ (for example, a vertical axis sagging with the brake released), the resume is rejected or the machine takes a recovery path.

### Multi-Station and Multi-Axis Coordination

On a machine with several stations, a hold request must stop all stations to a **mutually consistent state**.

| Concern | Design approach |
| --- | --- |
| Different stations finish at different times | Define a **hold boundary**: each station reaches the end of its interruptible step before the machine reports Held |
| Cam-style or electronically geared motion | Hold the master axis, and slaved axes follow, using a controlled ramp to avoid breaking synchronization |
| Product hand-offs | Block hand-off steps (transfer between stations) from interruption, or complete them first |
| Hold aggregation | The machine-level state is Held only after **all** units report Held. Resume is issued to all in a defined order. |
| Resume ordering | Restart downstream stations first, then upstream, to prevent collisions or pile-ups |

```mermaid
flowchart TD
    A[Hold request] --> B[Broadcast hold to all stations]
    B --> C1[Station 1: finish interruptible step]
    B --> C2[Station 2: finish interruptible step]
    B --> C3[Station 3: finish interruptible step]
    C1 --> D{All stations Held?}
    C2 --> D
    C3 --> D
    D -- No --> D
    D -- Yes --> E[Machine state: Held]
    E --> F{Resume command and guards OK?}
    F -- No --> E
    F -- Yes --> G[Resume downstream station first]
    G --> H[Resume middle station]
    H --> I[Resume upstream station]
    I --> J[Machine state: Execute]
```

### Starved and Blocked Conditions (Suspend)

Material flow conditions are normal, not faults.

| Condition | Definition | Typical response |
| --- | --- | --- |
| **Starved** | Upstream cannot supply product | Suspend, outputs idle, auto-resume when supply returns |
| **Blocked** | Downstream cannot accept product | Suspend, outputs idle, auto-resume when exit clears |

These are generally handled as **automatic** suspend-and-resume cases, because no operator action is needed and no hazard is created by resuming. A debounce or minimum-duration filter prevents rapid chatter:

```pascal
tonBlockedDebounce(IN := bExitBlocked, PT := T#500MS);
tonClearedDebounce(IN := NOT bExitBlocked, PT := T#1S);

IF tonBlockedDebounce.Q THEN
    bBlockedSuspend := TRUE;
ELSIF tonClearedDebounce.Q THEN
    bBlockedSuspend := FALSE;
END_IF
```

Use hysteresis (a longer clear time than set time) to avoid oscillation. Auto-resume from starved or blocked states should be confined to cases where the risk assessment accepts unattended restart, and it should never apply when a person may be in the hazard zone.

### Controlled Stop on Guard-Access Request

Many machines allow an operator to request access to a hazard zone. The sequence is:

1. Operator presses the **access request** button.
2. The PLC brings the machine to a **safe hold** at the next interruptible point, or performs a controlled stop.
3. Once the machine reports a safe condition, the safety system **releases the guard lock**.
4. Operator enters, performs the task, leaves, and closes the guard.
5. A **safety reset** is performed (by a device placed with a view of the zone).
6. The operator issues a resume command, and the machine verifies the resume guards.

The guard-lock release itself is a **safety function** and is implemented in the certified safety system. The standard PLC logic only requests the hold and reports readiness. A hold alone must not be treated as sufficient protection for access.

### Operator Interface (HMI) Considerations

| Element | Purpose |
| --- | --- |
| **State banner** | Shows Execute, Holding, Held, Unholding, Suspended |
| **Hold reason** | Operator pause, low level, downstream blocked |
| **Blocking guard text** | Tells the operator why Resume is not accepted |
| **Resume button state** | Enabled only when guards are satisfied |
| **Hold timer** | Elapsed time and remaining time to the hold limit |
| **Saved context display** | Current step and remaining quantity |
| **Recovery choices** | Resume, restart step, purge and restart, stop |
| **Beacon pattern** | A unique pattern for hold, so it is distinct from running and fault |

Pause, Resume, and Stop controls should be separate, clearly labeled controls. Permissions may restrict who can issue a resume after certain hold reasons.

### Power Loss and Retention During Hold

A machine in a hold may lose power or the controller may change mode.

| Scenario | Design consideration |
| --- | --- |
| Power loss while Held | Physical state may change while unpowered. Do not blindly return to Held and resume. |
| Controller STOP to RUN | Come up in a stopped state, not mid-sequence. |
| Retentive context | Saved context (volume, step) may be retained, but must be **validated** against sensor state before use. |
| Time-sensitive product | A power loss during a hold may exceed the product limit, so treat the elapsed unpowered time as unknown and apply a conservative recovery. |

A conservative rule is that after any power cycle the machine enters a stopped state, requires an operator reset, and either runs a return-to-initial-state routine or presents a **validated recovery menu**. Retentive-memory behavior and warm/cold restart handling are platform-specific and should be confirmed in the controller documentation.

### Relationship to Other Control Concepts

| Concept | Relationship |
| --- | --- |
| **Error states** | A fault transitions to a latched fault state. A hold is recoverable without a reset or fault clear. |
| **Homing** | A hold normally keeps the reference valid. If the hold is accompanied by feedback loss or a drive fault, the homed flag must be invalidated and homing repeated. |
| **Operating modes** | A switch from Automatic to Manual during a hold typically abandons the saved context. A rule is needed for whether the sequence resumes or re-initializes on returning to Automatic. |
| **Safety functions** | Safety stops override holds. A hold must never delay or prevent a safety function. |

### Testing and Validation

#### Test Plan

| Test | Method | Expected result |
| --- | --- | --- |
| Pause in each step | Press pause during every step | Hold policy followed, correct outputs, context saved |
| Resume in each step | Resume after pause | Step continues from saved point, no repeated or skipped action |
| Pause during fill | Pause mid-dose, resume | Total dispensed equals target within tolerance |
| Resume with cause active | Press resume while level low or exit blocked | Resume rejected, blocking guard text shown |
| Hold-time limit | Leave machine held beyond limit | Escalation (standby, alarm, stop) |
| Safety trip while Held | Press E-stop during Held | Safe state, controlled restart required |
| Pause request at cycle boundary | Pause exactly at step transition | No double-step or skipped step |
| Repeated pause/resume | Cycle the pause button rapidly | No state corruption, edge-triggered behavior |
| Power loss while Held | Remove power, restore | Stopped state, no motion, recovery required |
| Axis drift during hold | Move axis by hand within allowed range, then resume | Position check detects drift, resume or reject per tolerance |
| Multi-station hold | Pause with stations in different steps | All stations reach Held before machine reports Held |
| Mode change during hold | Switch to Manual while Held | Context handled per defined rule |

#### Review Checklist

1. Every step has a documented hold policy and a hold-time limit.
2. Every output has defined normal, hold, and resume behavior.
3. Saved context is complete (step, elapsed time, quantities, targets) and validated on resume.
4. Timer policy (freeze, run, reset) is explicit for every supervised step.
5. Resume requires a deliberate command and satisfied guards.
6. Hold has an escalation path for excessive duration.
7. Safety functions are independent of pause/hold logic.
8. Power-loss and restart behavior has been tested.
9. HMI shows the hold reason and the blocking guard clearly.
10. Multi-station hold and resume ordering has been validated.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using a pause as a safety stop | Hazard remains energized, safety not achieved | Use certified safety functions for personnel protection |
| Step timeouts keep running during hold | False timeout faults on resume | Freeze or reset timers, and supervise hold separately |
| Restarting the step from the beginning | Over-fill, duplicate action, scrap | Store context and resume from the saved point |
| Resuming without checking physical state | Collisions, damaged product | Verify sensors and axis positions against saved context |
| Automatic resume after an operator pause | Unexpected motion, injury risk | Require a deliberate resume command |
| No hold-time limit | Product degrades or equipment overheats | Define $t_{hold,max}$ and escalation |
| Hold drives all outputs off blindly | Load drops, process damage | Define per-output hold behavior |
| Stations hold at inconsistent points | Product stranded between stations | Define hold boundaries and uninterruptible hand-offs |
| Pause button not edge-triggered | Repeated commands, state chatter | Use rising-edge detection |
| Retained Held state restored after power loss | Machine acts on stale context | Force a stopped state and validate before resuming |
| Blocked/starved treated as faults | Nuisance alarms, lost throughput | Model as suspend states with debounced auto-resume |
| Resume order ignores material flow | Pile-ups and collisions | Restart downstream first |

**Conclusion**

Pause, hold, and resume logic extends a sequential state machine so it can be interrupted without losing its place. The reliable approach is to state, for each step, where interruption is permitted, to define the behavior of each output during hold, to capture and later validate context (step, quantities, positions), to handle timers explicitly, and to require guarded, deliberate resume commands. Explicit acting and wait states (Holding, Held, Unholding), a hold-duration limit with escalation, and coordinated multi-station behavior keep the machine predictable. Safety stops and fault handling remain separate and take precedence, and platform-specific behavior (retention, motion halt semantics, restart modes) should be verified against the documentation of the controller and drives in use.

**Related Topics**

- PackML state model (Holding, Held, Suspending, Suspended, Unholding, Unsuspending)
- ISA-88 batch control hold and restart commands
- Error states and recovery strategies (latching, reset, resume vs. restart)
- Homing and referencing sequences after interruption
- PLCopen motion control halt and stop behavior (MC_Halt, MC_Stop)
- Starved and blocked state handling in line control
- Safety functions for guard access (guard locking, safe stop, safety reset)
- Retentive memory and warm/cold restart handling
- Operating mode management (automatic, manual, maintenance)
- Accumulating and pausable timer design patterns