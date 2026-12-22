## Error States and Recovery


### Overview

An **error state** is a defined condition in a PLC state machine that represents a detected abnormality: a failed actuator, a missing sensor confirmation, a timeout, an operator abort, a lost permissive, or an internal inconsistency. **Recovery** is the controlled path from that condition back to a known, safe, and usable operating state.

A **state machine** is a control structure in which the program occupies exactly one of a finite set of states at any time, and transitions between states occur only when defined conditions are true. In sequential machine control, an error path is not an afterthought. It is a first-class part of the state model, designed with the same rigor as the normal production path.

Well-designed error handling answers six questions for every sequence:

1. **Detect**: How is the abnormality recognized (timeout, sensor conflict, drive fault, safety trip)?
2. **Contain**: What outputs and motions are stopped or forced to a safe condition immediately?
3. **Annunciate**: How is the cause communicated to the operator and to higher-level systems?
4. **Latch**: How is the fault retained until acknowledged so transient faults are not lost?
5. **Reset**: Who or what may clear the fault, and under which conditions?
6. **Recover**: How does the machine return to production (restart in place, resume mid-cycle, or return to the initial state)?

**Key Points**

- Every active state should have a defined exit to a fault state. Supervision (timeouts, sensor checks, permissives) is evaluated in every state, not only in a handful.
- Faults are **latched**. A fault that disappears by itself must still require a deliberate acknowledgment and reset before the machine may restart.
- Reset clears the fault condition and returns the state machine to a defined state. It must never start motion by itself.
- Outputs in a fault state default to a **safe condition**, which depends on the process (de-energize, hold, or drive to a safe position) and is determined by risk assessment.
- Recovery strategy (restart, resume, or return to initial state) is a design decision that depends on process safety, product-in-process, and mechanical condition.
- Functional safety (emergency stop, guard interlocks, safe torque off) is implemented by certified safety hardware or safety-rated logic. Standard PLC fault handling supplements, but does not replace, those functions.
- Behavior of fault bits, retentive memory, and restart modes differs between PLC platforms and firmware versions, so verify against the specific controller documentation.

### Classification of Faults

Classifying faults drives the response. A common scheme uses severity, source, and recoverability.

#### By Severity

| Class | Description | Typical response | Example |
| --- | --- | --- | --- |
| Information | Notable event, no action needed | Log only | Production count reached |
| Warning | Abnormal trend, machine can continue | Annunciate, continue running | Low lubricant level, filter near limit |
| Cycle fault (soft) | Current cycle cannot complete, machine is safe | Stop sequence, hold or return to safe step | Part not detected at pick station |
| Machine fault (hard) | Machine cannot continue until corrected | Stop all sequences, safe outputs, latch | Drive fault, axis following-error |
| Safety fault / trip | Safety function activated | Safe state enforced by safety system, controlled restart required | E-stop pressed, guard opened |
| Critical / system fault | Controller or hardware integrity compromised | Controller-defined stop state, possible hardware restart | I/O module loss, watchdog trip |

#### By Source

| Source | Examples |
| --- | --- |
| Process | Pressure out of range, temperature limit, level low |
| Sequence | Step timeout, unexpected sensor state, interlock lost |
| Equipment | Motor overload, drive fault, valve failed to shift |
| Communication | Fieldbus node lost, heartbeat timeout, bad data quality |
| Operator | Abort command, invalid mode request |
| Safety | Emergency stop, light curtain, guard door |
| Controller | Scan-time overrun, memory fault, battery low |

#### By Recoverability

- **Auto-recoverable**: A condition clears and the machine may resume automatically after a delay (for example, a temporary upstream blockage). Use with caution and only where a restart is demonstrably safe.
- **Operator-recoverable**: A person must inspect, correct, and acknowledge (for example, a jam).
- **Service-recoverable**: A technician must repair or replace a component before reset is accepted.

### Fault Detection Techniques

| Technique | Mechanism | Typical use |
| --- | --- | --- |
| Step timeout (watchdog) | Timer started on step entry, fault if the expected condition does not occur in time | Cylinder travel, valve shift, axis moves |
| Sensor plausibility | Detect impossible combinations | Both end-position sensors TRUE simultaneously |
| Command/feedback mismatch | Output commanded but feedback absent after allowed time | Contactor, valve, clamp |
| Following-error monitoring | Compare commanded and actual position | Servo axes |
| Range checking | Analog value outside limits, or out of valid signal range | 4-20 mA below 3.6 mA indicates a broken wire |
| Rate-of-change checking | Value changing faster than physically possible | Noisy or failed sensors |
| Heartbeat / watchdog | Peer must toggle a counter within a set time | PLC-to-PLC, PLC-to-HMI, PLC-to-robot |
| State consistency check | State variable outside valid enumeration range | Memory corruption or logic defect |
| Permissive monitoring | Required conditions must remain true while a state is active | Air pressure, guards, power |
| Cycle-time monitoring | Overall sequence duration exceeds a limit | Detects slow degradation |

#### Timeout Sizing

A step timeout should exceed the normal duration with margin but remain short enough to protect equipment:

$$t_{timeout} = k \cdot t_{nominal} + t_{margin}$$

where $t_{nominal}$ is the measured normal step time, $k$ is typically between 1.5 and 3, and $t_{margin}$ covers jitter such as pneumatic supply variation. [Inference: appropriate values vary by process and should be validated by measurement during commissioning.]

**Example**

A pneumatic clamp closes in a measured 0.4 s. Using $k = 2.0$ and $t_{margin} = 0.3$ s:

$$t_{timeout} = 2.0 \cdot 0.4 + 0.3 = 1.1\ \text{s}$$

A timeout of 1.1 s is configured. If the clamped-sensor is not TRUE within 1.1 s of the close command, the sequence raises a "clamp failed to close" fault.

#### Analog Wire-Break Detection

For a 4 to 20 mA input scaled to engineering units, a raw current below approximately 3.6 mA (or the module's configured underrange threshold) typically indicates a broken wire or failed transmitter. Treat this as a sensor fault, not as a valid zero reading. Thresholds and diagnostic behavior are module-specific.

### Fault Latching, Acknowledgment, and Reset

These three actions are distinct and should not be merged.

| Action | Purpose | Performed by |
| --- | --- | --- |
| **Latch** | Retain the fault even if the cause disappears | PLC logic (automatic) |
| **Acknowledge** | Operator confirms the fault was seen, stopping the horn and flashing | Operator (HMI or button) |
| **Reset** | Clear latched faults once causes are gone and return to a defined state | Operator or technician, with conditions |

#### Reset Rules

1. Reset is a **rising-edge** command, so a stuck button cannot hold the machine in repeated reset.
2. Reset is accepted only if the fault cause is no longer present and safety permissives are healthy. Otherwise the fault re-latches immediately.
3. Reset **never** initiates motion or restarts production. A separate, deliberate start command is required afterward.
4. Safety-related resets (for example, after an emergency stop) use a dedicated reset device located so the operator has a view of the hazard zone, as determined by risk assessment.
5. Faults needing technician attention (e.g., a safety-rated drive fault) may require a higher access level to reset.

### Error State Architecture Patterns

#### Pattern 1: Single Global Fault State

All sequences transition to one machine-wide FAULT state.

- **Pros**: Simple, easy to validate, a single reset path.
- **Cons**: Context is lost unless the failing step and cause are stored separately. Recovery is generally "return to initial state".

#### Pattern 2: Per-Step Fault Exit

Each step has its own error transition to a fault state that records *where* the error occurred.

- **Pros**: Precise diagnostics, supports resume or step-specific recovery.
- **Cons**: More transitions to maintain and test.

#### Pattern 3: Hierarchical (Supervisor and Sub-Sequences)

A supervisory state machine owns machine-level states (Stopped, Starting, Running, Faulted, Resetting), while sub-sequences run beneath it. A fault in a sub-sequence is escalated to the supervisor.

- **Pros**: Scales to large machines, isolates unit faults from the whole line.
- **Cons**: Needs clear escalation rules to avoid unnecessary line stops.

#### Pattern 4: Class-Based Responses

Faults are mapped to a response class (warning, cycle stop, machine stop, safety stop), and a single handler executes the response for that class.

- **Pros**: Consistent behavior, centralized change management.
- **Cons**: Needs a well-maintained fault table.

### Machine-Level State Model

A widely used machine-level model is the **PackML** state model, which defines standardized states such as Aborting, Aborted, Clearing, Stopping, Stopped, Resetting, Idle, Starting, Execute, and Holding, with Aborted and Stopped as terminal fault-handling states. Whether the full PackML model is adopted or not, the following structure illustrates the common principles.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting : Reset command, no active faults
    Resetting --> Idle : Reset complete
    Idle --> Starting : Start command, permissives OK
    Starting --> Execute : Startup complete
    Execute --> Holding : Hold or minor fault
    Holding --> Execute : Condition cleared, restart command
    Execute --> Stopping : Stop command or cycle fault
    Holding --> Stopping : Stop command
    Starting --> Stopping : Stop command
    Stopping --> Stopped : Motion at standstill
    Idle --> Aborting : Machine fault or E-stop
    Starting --> Aborting : Machine fault or E-stop
    Execute --> Aborting : Machine fault or E-stop
    Holding --> Aborting : Machine fault or E-stop
    Stopping --> Aborting : Machine fault or E-stop
    Aborting --> Aborted : Safe state reached
    Aborted --> Clearing : Clear command
    Clearing --> Stopped : Faults cleared
```

### Normal Path with Error Exits

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Sequence with Error Exits (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Sequence with Error Exits (svg_diagram)</text>
<rect x="20" y="60" width="100" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="86" text-anchor="middle" fill="currentColor">Step 10: Feed</text>
<rect x="180" y="60" width="100" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="230" y="86" text-anchor="middle" fill="currentColor">Step 20: Clamp</text>
<rect x="340" y="60" width="100" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="86" text-anchor="middle" fill="currentColor">Step 30: Process</text>
<rect x="500" y="60" width="100" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="550" y="86" text-anchor="middle" fill="currentColor">Step 40: Release</text>
<line x1="120" y1="82" x2="180" y2="82" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="82" x2="340" y2="82" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="82" x2="500" y2="82" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="150" y="210" width="340" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="320" y="232" text-anchor="middle" font-weight="bold" fill="currentColor">FAULT STATE</text>
<text x="320" y="250" text-anchor="middle" fill="currentColor">Latch, safe outputs, record step and cause</text>
<line x1="70" y1="104" x2="70" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="230" y1="104" x2="230" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="390" y1="104" x2="390" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="550" y1="104" x2="550" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="70" y1="150" x2="550" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="320" y1="150" x2="320" y2="210" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="332" y="185" fill="currentColor">Timeout / sensor conflict / lost permissive / abort</text>
</svg>

### Structured Text Implementation

#### Fault Code and State Definitions

```pascal
TYPE E_SeqState :
(
    S_IDLE      := 0,
    S_FEED      := 10,
    S_CLAMP     := 20,
    S_PROCESS   := 30,
    S_RELEASE   := 40,
    S_COMPLETE  := 90,
    S_FAULT     := 100,
    S_RESETTING := 110
) INT;
END_TYPE

TYPE E_FaultCode :
(
    F_NONE              := 0,
    F_ESTOP             := 1,
    F_AIR_PRESSURE_LOW  := 2,
    F_FEED_TIMEOUT      := 10,
    F_CLAMP_TIMEOUT     := 20,
    F_CLAMP_SENSOR_CONFLICT := 21,
    F_PROCESS_TIMEOUT   := 30,
    F_RELEASE_TIMEOUT   := 40,
    F_INVALID_STATE     := 90
) INT;
END_TYPE
```

#### Sequence Function Block with Supervision, Latching, and Reset

```pascal
FUNCTION_BLOCK FB_ClampSequence
VAR_INPUT
    bStart          : BOOL;
    bResetCmd       : BOOL;
    bSafetyOK       : BOOL;   // from safety system (e-stop, guards)
    bAirOK          : BOOL;
    bPartPresent    : BOOL;
    bClampClosed    : BOOL;
    bClampOpen      : BOOL;
    bProcessDone    : BOOL;
END_VAR

VAR_OUTPUT
    bCloseClamp     : BOOL;
    bRunProcess     : BOOL;
    bFeedPart       : BOOL;
    bFaultActive    : BOOL;
    eFaultCode      : E_FaultCode;
    iFaultStep      : INT;    // step in which the fault occurred
    bCycleDone      : BOOL;
END_VAR

VAR
    eState          : E_SeqState := S_IDLE;
    rtStart         : R_TRIG;
    rtReset         : R_TRIG;
    tonStep         : TON;
    tStepTimeout    : TIME;
    ePrevState      : E_SeqState;
END_VAR

// ---------- Edge detection ----------
rtStart(CLK := bStart);
rtReset(CLK := bResetCmd);

// ---------- Step timeout selection ----------
CASE eState OF
    S_FEED:     tStepTimeout := T#3S;
    S_CLAMP:    tStepTimeout := T#1S100MS;
    S_PROCESS:  tStepTimeout := T#10S;
    S_RELEASE:  tStepTimeout := T#1S100MS;
ELSE
    tStepTimeout := T#0S;
END_CASE

// Timer runs only while the state is a supervised step. Restart on state change.
IF eState <> ePrevState THEN
    tonStep(IN := FALSE);            // reset timer
END_IF
tonStep(IN := (tStepTimeout > T#0S), PT := tStepTimeout);
ePrevState := eState;

// ---------- Global supervision (all active steps) ----------
IF (eState >= S_FEED) AND (eState <= S_RELEASE) THEN
    IF NOT bSafetyOK THEN
        iFaultStep := eState; eFaultCode := F_ESTOP;
        eState := S_FAULT;
    ELSIF NOT bAirOK THEN
        iFaultStep := eState; eFaultCode := F_AIR_PRESSURE_LOW;
        eState := S_FAULT;
    END_IF
END_IF

// ---------- State logic ----------
CASE eState OF

S_IDLE:
    bCycleDone := FALSE;
    IF rtStart.Q AND bSafetyOK AND bAirOK AND bClampOpen AND NOT bFaultActive THEN
        eState := S_FEED;
    END_IF

S_FEED:
    IF bPartPresent THEN
        eState := S_CLAMP;
    ELSIF tonStep.Q THEN
        iFaultStep := S_FEED; eFaultCode := F_FEED_TIMEOUT;
        eState := S_FAULT;
    END_IF

S_CLAMP:
    IF bClampClosed AND bClampOpen THEN                 // impossible combination
        iFaultStep := S_CLAMP; eFaultCode := F_CLAMP_SENSOR_CONFLICT;
        eState := S_FAULT;
    ELSIF bClampClosed THEN
        eState := S_PROCESS;
    ELSIF tonStep.Q THEN
        iFaultStep := S_CLAMP; eFaultCode := F_CLAMP_TIMEOUT;
        eState := S_FAULT;
    END_IF

S_PROCESS:
    IF bProcessDone THEN
        eState := S_RELEASE;
    ELSIF tonStep.Q THEN
        iFaultStep := S_PROCESS; eFaultCode := F_PROCESS_TIMEOUT;
        eState := S_FAULT;
    END_IF

S_RELEASE:
    IF bClampOpen THEN
        eState := S_COMPLETE;
    ELSIF tonStep.Q THEN
        iFaultStep := S_RELEASE; eFaultCode := F_RELEASE_TIMEOUT;
        eState := S_FAULT;
    END_IF

S_COMPLETE:
    bCycleDone := TRUE;
    IF NOT bStart THEN
        eState := S_IDLE;
    END_IF

S_FAULT:
    bFaultActive := TRUE;           // latched
    // Reset only when the cause is gone and safety is healthy
    IF rtReset.Q AND bSafetyOK AND bAirOK THEN
        eState := S_RESETTING;
    END_IF

S_RESETTING:
    // Drive actuators to a defined initial condition via a bounded recovery routine,
    // then clear the latch. Here: wait until clamp reports open.
    IF bClampOpen THEN
        bFaultActive := FALSE;
        eFaultCode   := F_NONE;
        iFaultStep   := 0;
        eState       := S_IDLE;     // no automatic restart
    END_IF

ELSE
    // Invalid state value: should never occur
    iFaultStep := eState; eFaultCode := F_INVALID_STATE;
    eState := S_FAULT;
END_CASE

// ---------- Output logic: safe by default ----------
bFeedPart   := (eState = S_FEED);
bCloseClamp := (eState = S_CLAMP) OR (eState = S_PROCESS);
bRunProcess := (eState = S_PROCESS);
// In S_FAULT and S_RESETTING all outputs are FALSE (de-energized).
```

Implementation notes:

- Outputs are derived from the **state** after all transitions are evaluated, so a fault transition takes effect on the same scan. This avoids driving a stale output for one extra cycle.
- The failed step is recorded in `iFaultStep` before the state changes, preserving diagnostics for the HMI and for recovery decisions.
- The default `ELSE` branch catches an invalid state value, which protects against memory corruption and logic defects.
- "De-energize on fault" is shown for illustration. Some processes (for example, a vertical axis with gravity load, a hot press, or a spring-return valve) require a different safe state, which must be determined by the risk assessment.
- Retentive behavior of `eState` and `bFaultActive` across a power cycle depends on the variable declarations and the PLC platform.

**Output**

Example trace when the clamp fails to close:

| Time | State | Event | Outputs |
| --- | --- | --- | --- |
| t0 | S_IDLE | Start rising edge, permissives OK | None |
| t0 + 10 ms | S_FEED | Feed active | bFeedPart = TRUE |
| t0 + 1.2 s | S_CLAMP | Part present | bCloseClamp = TRUE |
| t0 + 2.3 s | S_FAULT | Clamp timeout (1.1 s elapsed, no closed signal) | All FALSE, iFaultStep = 20, eFaultCode = 20 |
| later | S_FAULT | Operator clears jam, presses reset | Remains latched until reset conditions are satisfied |
| later + 50 ms | S_RESETTING | Reset accepted | All FALSE |
| later + 0.5 s | S_IDLE | Clamp reports open, fault cleared | Ready for a new start command |

### Safe State Definition

A **safe state** is the output and motion condition that minimizes hazard when a fault occurs. It must be defined per actuator and approved through risk assessment.

| Actuator type | Typical safe state | Rationale |
| --- | --- | --- |
| Motor contactor | De-energized (stop) | Removes motion energy |
| Servo axis | Controlled stop, then torque off, or hold with brake engaged | Depends on whether a stopping ramp or immediate torque removal is safer |
| Vertical axis with gravity load | Brake engaged, torque held until brake closes | Prevents falling |
| Single-acting spring-return cylinder | Valve de-energized, spring returns | Defined fail-safe position |
| Double-acting cylinder | Hold last position or controlled vent, per risk assessment | Sudden vent could drop the load |
| Heater | Off | Prevents overtemperature |
| Hazardous fluid valve | Closed (fail-closed) or open (fail-open for relief) | Application-dependent |
| Alarm output | Active | Announces the fault |

Designing the hardware so that **loss of signal or power produces the safe state** (fail-safe design, NC wiring, de-energize-to-trip) reduces reliance on software.

### Stop Categories and Fault Response

IEC 60204-1 defines stop categories used to describe how motion is stopped. They are commonly used when deciding the response to a fault.

| Category | Description |
| --- | --- |
| Stop category 0 | Immediate removal of power to the actuators (uncontrolled stop) |
| Stop category 1 | Controlled stop with power available to achieve the stop, then power removal |
| Stop category 2 | Controlled stop with power remaining available to the actuators |

The category applied to a particular fault is a design decision supported by risk assessment. Safety-rated functions (for example, safe torque off, safe stop 1) are implemented by certified safety devices, not by standard PLC logic.

### Recovery Strategies

After a fault is cleared, the machine can return to production in several ways. The choice depends on process safety, the product in process, and mechanical state.

| Strategy | Description | Suitable when | Risks |
| --- | --- | --- | --- |
| **Restart (return to initial)** | Reset the sequence to its first step after returning all actuators to home | Product can be discarded or reworked, process is not time-critical | Scrap, longer recovery |
| **Resume (continue from fault step)** | Re-enter the step where the fault happened | Step is idempotent and the physical state is verified | Resuming from an invalid physical state can cause damage |
| **Step-back (rewind)** | Return to a defined earlier step, then continue | Part is safe to redo from an earlier step | Needs verified step re-entry conditions |
| **Skip and complete** | Operator confirms the step was done manually, sequence advances | Manual intervention completed the action | Relies on operator input, needs access control |
| **Manual recovery mode** | Operator moves actuators individually using interlocked manual commands | Complex jams, mid-cycle stops | Requires interlocks and restricted speeds |
| **Controlled purge** | Run a dedicated routine to clear product from the process | Continuous process, batch lines | Needs a validated purge sequence |

#### Resume Guard Conditions

Before resuming, verify:

1. The fault cause is eliminated and reset is accepted.
2. All actuators and sensors are in a state consistent with the step being re-entered.
3. Process variables (temperature, pressure, level) are within limits.
4. An operator has explicitly commanded the restart.
5. The first motion after restart is started only after a deliberate, safe command, and a start warning (horn or beacon) is given where required.

#### Initial-State Recovery

For sequences without a validated resume path, recovery routes through a **return-to-initial-state** routine. This routine drives each actuator to its defined home condition in a collision-safe order, confirms with sensors and timeouts, and only then permits the sequence to restart from step 1. In GEMMA terms this corresponds to mode A6 (putting the machine into its initial state), while A5 (preparation for restart after failure) handles the situation where parts or process material remain in the machine.

```mermaid
flowchart TD
    A[Fault detected] --> B[Safe outputs and latch]
    B --> C[Record step, cause, timestamp]
    C --> D[Annunciate and wait]
    D --> E{Cause removed and reset requested?}
    E -- No --> D
    E -- Yes --> F{Product or process state known?}
    F -- Yes, verified --> G[Resume or step-back]
    F -- No --> H[Manual recovery or purge]
    H --> I[Return to initial state]
    G --> J[Operator start command]
    I --> J
    J --> K[Normal sequence]
```

### Interaction with Operating Modes

Fault handling behaves differently in each mode.

| Mode | Fault behavior |
| --- | --- |
| Automatic | Full supervision, fault latches, sequence halts |
| Semi-automatic / single cycle | Same supervision, the cycle ends at fault |
| Manual / jog | Individual actuator interlocks remain active, sequence supervision is suspended, safety and travel limits remain active |
| Maintenance / setup | Reduced speed or hold-to-run, additional access control, selected bypasses logged |
| Simulation / dry-run | Outputs inhibited, faults generated for test |

Mode changes during a fault are blocked or restricted so an operator cannot bypass a fault by switching modes.

### Fault Table Design

A centralized fault table keeps behavior consistent and documentation accurate.

| ID | Text | Class | Source | Response | Reset | Auto-recover |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Emergency stop active | Safety | Safety | Aborting | Safety reset device | No |
| 2 | Air pressure low | Machine | Process | Stop, safe outputs | Operator after restoration | No |
| 10 | Feed timeout | Cycle | Sequence | Hold, return to safe step | Operator | No |
| 20 | Clamp failed to close | Cycle | Equipment | Stop cycle, vent clamp | Operator | No |
| 21 | Clamp sensor conflict | Machine | Equipment | Stop all, service alert | Technician | No |
| 100 | Fieldbus node lost | Machine | Communication | Stop affected zone | Operator | Optional |

Each fault entry should define:

- A unique numeric ID, stable across software versions.
- A clear operator-facing message that states the symptom, location, and suggested action.
- A severity class and response.
- Reset authority and whether auto-recovery is allowed.
- Whether the fault needs service or may be reset by the operator.

#### Alarm Handling in Data Structures

A bit-array or structure approach scales well:

```pascal
TYPE ST_Fault :
STRUCT
    bActive      : BOOL;       // condition currently present
    bLatched     : BOOL;       // retained until reset
    bAcked       : BOOL;       // operator acknowledged
    dtFirstOn    : DT;         // timestamp of first activation
    iCount       : UDINT;      // occurrence counter
END_STRUCT
END_TYPE

VAR
    aFaults : ARRAY[1..128] OF ST_Fault;
    iFirstOutFault : INT;      // first-out indication
END_VAR
```

**First-out detection** records the *first* fault in a cascade. After one fault occurs, other faults often follow as consequences. Latching the first, together with its timestamp, directs troubleshooting to the root cause rather than the downstream effects.

```pascal
FOR i := 1 TO 128 DO
    aFaults[i].bLatched := aFaults[i].bLatched OR aFaults[i].bActive;
    IF aFaults[i].bActive AND (iFirstOutFault = 0) AND NOT aFaults[i].bLatched_prev THEN
        iFirstOutFault := i;
    END_IF
END_FOR
// iFirstOutFault is cleared during the reset sequence.
```

### Fault Escalation and Containment

Large machines isolate faults so that a failure in one unit does not stop unrelated units unnecessarily.

| Scope | Behavior |
| --- | --- |
| Device | Single actuator faulted, other devices continue if safe |
| Unit / station | Station halts, upstream and downstream stations follow a defined policy (starve, block, or hold) |
| Zone | All units inside a safety zone stop |
| Machine | Complete machine enters stop or abort |
| Line | Coordinated stop propagated between machines |

Escalation rules should be explicit. For example: if a station fault persists beyond $t_{escalate}$ without operator reset, escalate to a machine stop. Cross-station dependencies (for example, a downstream blockage that backs up upstream stations) should be handled by defined **starved/blocked** states rather than by raising false faults.

### Retry Logic

Some faults are transient (for example, a part not seated on first attempt). A bounded retry avoids unnecessary stops.

```pascal
S_CLAMP:
    IF bClampClosed THEN
        iRetryCount := 0;
        eState := S_PROCESS;
    ELSIF tonStep.Q THEN
        IF iRetryCount < iMaxRetries THEN
            iRetryCount := iRetryCount + 1;
            eState := S_CLAMP_RETRY;    // open, wait, re-close
        ELSE
            iFaultStep := S_CLAMP; eFaultCode := F_CLAMP_TIMEOUT;
            eState := S_FAULT;
        END_IF
    END_IF
```

Rules for retry:

- Use a **small, fixed** retry limit, commonly 1 to 3.
- Retries must be safe. Do not retry actions that could damage a part or tool, or endanger personnel.
- Log every retry in a diagnostic counter, because a rising retry rate indicates degradation before a hard fault occurs.
- Never retry a safety-related fault automatically.

### Power Loss, Restart, and Retention

| Scenario | Design consideration |
| --- | --- |
| Power loss mid-cycle | State and process data may be lost. Decide which variables are retentive. |
| Controller STOP to RUN | The machine should come up in a defined state (typically Stopped or Aborted), never mid-sequence. |
| Warm vs. cold restart | Retentive variable behavior differs, so verify platform behavior. |
| Incremental-encoder axes | Reference is lost on power loss, so homing is required before position-based motion. |
| Fault code retention | Retain the last fault and first-out data so post-mortem diagnostics survive restart. |

A common rule is that after any restart the machine **assumes it is not in a known physical state**. It enters a stopped state, requires the operator to confirm and reset, and runs a return-to-initial-state routine before production resumes. Restoring a mid-sequence state from retentive memory should be done only when the physical state can be verified, because the actuators may have moved while the controller was off.

### Communication and Heartbeat Faults

A **heartbeat** is a value that one device toggles or increments, and a peer checks for change. If no change occurs within the watchdog time, the link is considered failed.

```pascal
// Peer heartbeat supervision
IF diPeerHeartbeat <> diPrevHeartbeat THEN
    diPrevHeartbeat := diPeerHeartbeat;
    tonHbWatchdog(IN := FALSE);
ELSE
    tonHbWatchdog(IN := TRUE, PT := T#2S);
END_IF

bCommFault := tonHbWatchdog.Q;
```

Behavior on loss of communication must be defined per signal: hold last value (rarely safe), force to a safe default, or stop the dependent function. Distinguish a **bad-quality** value (communication loss) from a **valid-but-out-of-range** value (process fault).

### Diagnostics and HMI Integration

Effective recovery depends on clear information for the operator.

| Element | Purpose |
| --- | --- |
| Fault banner / alarm list | Active faults, with timestamp, text, and class |
| First-out indicator | Root-cause highlight |
| Step and state display | Where the sequence stopped |
| Suggested action | Short corrective text or link to a procedure |
| Sensor/actuator status view | Live I/O mapping to the mechanics |
| History log | Event sequence with timestamps for analysis |
| Reset / acknowledge buttons | Separate controls with correct permissions |
| Recovery menu | Offers valid recovery options (restart, resume, manual) based on conditions |

Use the PLC clock for event timestamps, and synchronize it where multiple controllers are correlated. High-speed events may need controller-level time stamping or sequence-of-events (SOE) modules rather than HMI-level stamping.

### Testing and Validation

#### Fault Injection Test Plan

| Test | Method | Expected result |
| --- | --- | --- |
| Step timeout | Block actuator or disconnect sensor | Correct fault code, safe outputs, latch |
| Sensor conflict | Force both end-position inputs TRUE | Conflict fault |
| Loss of permissive mid-step | Remove air or open guard during cycle | Immediate fault, safe state |
| Safety trip | Press E-stop at each step | Safe state, controlled restart only |
| Reset without cause removed | Press reset with fault still present | Reset rejected, fault re-latches |
| Reset button held | Hold reset | Single reset action, no automatic start |
| Power loss mid-cycle | Remove power | Defined state after restore, no motion without start |
| Fieldbus loss | Disconnect node | Communication fault, defined output behavior |
| Invalid state | Force state variable to an illegal value | Fault with code F_INVALID_STATE |
| Retry exhaustion | Hold fault until retry limit | Fault after final retry |
| Mode change during fault | Attempt switching modes | Blocked or restricted as designed |

#### Review Checklist

1. Every active state has a timeout or other supervised exit condition.
2. Every fault has an ID, class, response, and reset rule defined.
3. Outputs are in the defined safe state in every fault state.
4. Faults latch and need a deliberate reset.
5. Reset never causes motion, and a separate start is needed.
6. First-out information is captured and displayed.
7. Recovery strategies are defined and validated for each sequence.
8. Restart behavior after power loss and controller mode change has been tested.
9. The safety system is independent of standard PLC logic and verified separately.
10. The fault table and documentation match the delivered software version.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Steps without timeouts | Machine hangs silently | Supervise every step |
| Fault not latched | Intermittent faults vanish, hard to diagnose | Latch and require reset |
| Reset restarts the machine | Unexpected motion, injury risk | Separate reset and start |
| Outputs not forced safe in fault | Actuators remain energized | Derive outputs from state, default OFF |
| Resuming without checking physical state | Collisions, damaged parts | Verify the state, or return to initial |
| Only the last fault shown | Root cause hidden | Implement first-out |
| Retry without limit | Endless cycling, damage | Bound retries and log them |
| Relying on PLC logic for safety functions | Safety integrity not achieved | Use certified safety devices |
| Restoring retained step after power loss blindly | Machine acts on stale state | Force a stopped state and reinitialize |
| Fault text vague ("Error 7") | Slow recovery | Write symptom, location, and action |
| Mode switch bypasses fault | Faults ignored | Block mode changes during active faults |
| Overly broad auto-recovery | Unsafe unattended restarts | Limit to documented, risk-assessed cases |

**Conclusion**

Error states and recovery turn a sequential control program from a happy-path script into a dependable machine controller. The core method is consistent. Supervise every active state (timeouts, plausibility, permissives), contain the fault by forcing a defined safe output state, latch the fault with first-out information, require a deliberate acknowledgment and reset that never starts motion, and then recover through a strategy matched to the physical situation (restart from the initial state, verified resume, step-back, or manual recovery). A fault table, a hierarchical escalation scheme, bounded retries, and fault-injection testing keep the behavior predictable and maintainable. Safety functions remain the responsibility of certified safety hardware and a documented risk assessment, and platform-specific behaviors (retentive memory, restart modes, diagnostic bits) should be verified against the controller documentation in use.

**Related Topics**

- PackML state model and machine-level mode and state management
- GEMMA operating-mode guide and initial-state preparation modes
- Homing and referencing sequences after faults and power loss
- First-out alarm annunciation and ISA-18.2 alarm management
- Safety functions (emergency stop, safe torque off, safe stop) and risk assessment
- Watchdog timers, heartbeat supervision, and fieldbus diagnostics
- Sequence-of-events (SOE) recording and time synchronization
- Manual and maintenance modes, interlock bypass control
- Retentive memory strategy and warm/cold restart behavior
- Fault injection testing and commissioning validation