## Graceful Degradation and Fallback Modes


Graceful degradation is the design approach in which a PLC-controlled machine or process responds to a fault by reducing its capability in a controlled, predefined way instead of either failing unpredictably or shutting down completely. A fallback mode is a specific, named operating configuration that the controller enters when a fault or loss of capability is detected, such as reduced speed, manual operation, last-known-good control, or a bypass of a failed sensor using a redundant or estimated value. The goal is to preserve as much safe production, process stability, and diagnostic visibility as possible while the fault is repaired, and to stop only when no safe degraded option remains.

### Objectives

- Classify faults by their effect on safety, product quality, and throughput so that each receives a proportionate reaction rather than a blanket stop.
- Define a hierarchy of operating modes, from full automatic operation down to a safe stop, with explicit entry and exit conditions.
- Substitute failed measurements and commands with validated alternatives without hiding the failure.
- Limit the energy, speed, force, or throughput of the machine to values that remain safe under the reduced diagnostic or control capability.
- Prevent mode chatter, uncontrolled automatic recovery, and silent permanent operation in a degraded state.
- Inform operators and maintenance staff clearly about what is degraded, why, and what the machine can still do.

### Core Terminology

| Term | Definition |
| --- | --- |
| **Graceful degradation** | Controlled reduction of function after a fault, in which the system keeps operating at a lower capability level within safe limits. |
| **Fallback mode** | A predefined alternative operating configuration entered when the normal configuration cannot be sustained. |
| **Degraded mode** | A fallback mode in which production continues with reduced speed, capacity, accuracy, or automation level. |
| **Limp-home mode** | A minimal-capability mode that allows the machine to reach a repair position, finish a cycle, or clear the process. The term originates in vehicle control. |
| **Safe stop** | The terminal fallback in which the machine moves to and holds its safe state. |
| **Fail-operational** | A property by which a function continues after a failure, typically through redundancy. |
| **Fail-safe** | A property by which a failure results in a safe state, not necessarily continued operation. |
| **Last known good (LKG)** | The most recent value, setpoint, or configuration that was validated as healthy. |
| **Substitute value** | A replacement value used in place of an invalid measurement, chosen for safe or conservative behavior. |
| **Signal validation** | Checks that decide whether a measurement is trustworthy (range, rate, plausibility, redundancy comparison). |
| **Mode manager** | The program section that owns the active mode and arbitrates mode transitions. |
| **Derating** | Reducing the allowed output, speed, load, or throughput of equipment to stay within limits. |
| **Hysteresis** | A deliberate gap between entry and exit thresholds to prevent mode oscillation. |
| **Dwell time** | The minimum time a condition must be healthy or faulty before a mode transition is permitted. |
| **Recovery** | The controlled return from a fallback mode to a higher capability mode. |

### Relationship to Fail-Safe Design

Graceful degradation sits between full operation and the safe stop.

| Strategy | Behavior after a fault | Typical technique | Typical use |
| --- | --- | --- | --- |
| Fail-safe | Moves to the safe state and stops functioning | De-energize to trip, spring return, output fault modes | Machine safety, burner management |
| Fail-operational | Continues the function with no loss | Redundant controllers, voting (2oo3) | Availability-critical processes |
| Graceful degradation | Continues at reduced capability within safe limits | Mode switching, substitution, derating | Production continuity, process stability |

**Key Points**

- Degradation is allowed only when the remaining system can still keep every identified hazard controlled. A degraded mode that depends on a failed protective function is not a degraded mode but an unsafe one.
- The safe stop remains the terminal state of every degradation path. Each degraded mode needs an exit path toward it.
- A standard (non-safety) PLC program does not qualify as a safety function. Where a degraded mode depends on a safety function, such as reduced speed with monitored limits, the monitoring must be implemented with safety-rated hardware and software. This reference covers the control, availability, and process-protection layer.

### Degradation Concepts

#### Capability Levels

A common structure expresses the machine's state as a ladder of capability levels. The names and the number of levels are design choices.

| Level | Name | Description | Typical constraints |
| --- | --- | --- | --- |
| 0 | Full automatic | All sensors, drives, and communications healthy | None |
| 1 | Degraded automatic | Automatic production continues, with some limitations | Reduced speed or throughput, substituted signals |
| 2 | Restricted automatic | Automatic sequence runs with extra supervision or reduced scope | One line, zone, or station disabled |
| 3 | Manual or semi-manual | Operator controls movement step by step | Hold-to-run, limited speed, interlocks active |
| 4 | Hold or pause | Process held in place, outputs maintained | No motion or controlled recirculation |
| 5 | Safe stop | Safe state reached and latched | Reset required |

#### Types of Degradation

| Type | What is reduced | Example |
| --- | --- | --- |
| **Performance** | Speed, throughput, rate | A packaging line runs at 60% speed when one downstream accumulator is full-stuck. |
| **Accuracy** | Precision or quality grade | A dosing station uses time-based dosing when its load cell fails. |
| **Automation level** | Degree of automatic control | Automatic temperature control reverts to a fixed output percentage with operator adjustment. |
| **Scope** | Number of active units | One of three parallel pumps is locked out and the other two share the load. |
| **Redundancy** | Fault tolerance | A redundant sensor has failed and the machine now relies on a single sensor, with a flag for repair. |
| **Functionality** | Available features | Recipe changeovers are blocked while basic production continues. |

#### Design Workflow

```mermaid
flowchart TD
    A["Enumerate failure modes of sensors, actuators, drives, networks"] --> B["Assess hazard and process effect of each failure"]
    B --> C{"Safe to continue operating?"}
    C -- No --> D["Assign safe stop reaction"]
    C -- Yes --> E["Select degradation strategy: derate, substitute, reduce scope, manual"]
    E --> F["Define limits: speed, force, rate, duration"]
    F --> G["Define entry conditions, exit conditions, dwell, hysteresis"]
    G --> H["Define operator indication and restart rules"]
    H --> I["Implement mode manager and substitution logic"]
    I --> J["Verify by fault injection and review"]
    D --> J
```

### Fault Classification for Degradation

Degradation requires a finer fault taxonomy than a simple "fault or no fault" bit.

| Class | Meaning | Typical reaction |
| --- | --- | --- |
| **Information** | Condition noted, no effect on operation | Log only |
| **Warning** | Early indication, full function still available | Alert, schedule maintenance |
| **Degraded** | Function reduced but safe operation possible | Enter a fallback mode with limits |
| **Critical** | Safe operation cannot be guaranteed | Safe stop, latched |

#### Fault Impact Matrix

Mapping each fault to the capability it affects makes the fallback decisions traceable. The entries below are illustrative.

| Fault | Affected capability | Impact | Fallback |
| --- | --- | --- | --- |
| Primary pressure transmitter fails | Pressure control accuracy | Degraded | Use redundant transmitter, else estimate or hold last known good with limits |
| Both pressure transmitters fail | Pressure monitoring | Critical | Safe stop, vent |
| Drive communication lost (fieldbus) | Speed command | Degraded or critical | Drive runs at preconfigured fallback speed, or stops, depending on hazard |
| Product-detect photoeye fails | Product tracking | Degraded | Switch to time-based indexing at reduced speed |
| Downstream station unavailable | Line throughput | Degraded | Buffer, divert, or slow upstream stations |
| Recipe server unreachable | Recipe changeover | Degraded | Continue with the active recipe, block changeover |
| Redundant pump fault | Redundancy | Degraded | Continue on the remaining pump, alarm, flag reduced redundancy |
| Guard interlock fault | Personnel protection | Critical | Safe stop, no degraded production |
| Temperature sensor out of range (single) | Heating control | Degraded or critical | Switch to over-temperature protection sensor and a limited output |

**Key Points**

- Decide on the fault class for each fault during design, not during commissioning. The reaction is a risk decision as much as a programming one.
- Faults that remove a protective function should almost never lead to a degraded production mode.
- A degradation class should reflect the worst plausible consequence under the reduced capability, not the common case.

### Mode Hierarchy and the Mode Manager

#### Mode State Machine

A mode manager owns the active mode and accepts transition requests with defined priorities. Faults push the machine downward. Recovery climbs upward only after deliberate conditions are met.

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> FULL_AUTO : Initialization complete and no faults
    INIT --> SAFE_STOP : Critical fault present
    FULL_AUTO --> DEGRADED_AUTO : Degraded fault active
    DEGRADED_AUTO --> FULL_AUTO : Fault cleared, dwell elapsed, recovery permitted
    DEGRADED_AUTO --> RESTRICTED : Second degraded fault or severity escalation
    RESTRICTED --> DEGRADED_AUTO : Fault condition improved, dwell elapsed
    RESTRICTED --> MANUAL : Operator selects manual, safe to do so
    DEGRADED_AUTO --> HOLD : Operator pause or supervisory request
    FULL_AUTO --> HOLD : Operator pause
    HOLD --> FULL_AUTO : Resume, conditions healthy
    MANUAL --> RESTRICTED : Operator returns to automatic, conditions healthy
    FULL_AUTO --> SAFE_STOP : Critical fault
    DEGRADED_AUTO --> SAFE_STOP : Critical fault
    RESTRICTED --> SAFE_STOP : Critical fault
    MANUAL --> SAFE_STOP : Critical fault
    HOLD --> SAFE_STOP : Critical fault
    SAFE_STOP --> INIT : Deliberate reset and conditions clear
```

#### Transition Rules

| Rule | Purpose |
| --- | --- |
| **Critical faults override everything** and can be taken from any mode. | The safe stop is always reachable. |
| **Downward transitions are immediate**, or after a short confirmation delay to reject noise. | Fast response to loss of capability. |
| **Upward transitions are delayed and conditional.** | Prevents chatter and premature return to full capability. |
| **Skipping levels upward is not allowed** by default. | Each higher capability level confirms its own preconditions. |
| **Manual selection is an operator decision**, with interlocks that still apply. | Keeps people in control of risky modes. |
| **A mode change is always logged** with cause, time, and previous mode. | Supports diagnostics and review. |

#### Mode Manager Implementation

```pascal
TYPE E_Mode :
(
    MODE_INIT      := 0,
    MODE_FULL_AUTO := 1,
    MODE_DEGRADED  := 2,
    MODE_RESTRICT  := 3,
    MODE_MANUAL    := 4,
    MODE_HOLD      := 5,
    MODE_SAFE_STOP := 6
) INT;
END_TYPE

FUNCTION_BLOCK FB_ModeManager
VAR_INPUT
    CriticalCnt  : INT;                 // number of active critical faults
    DegradedCnt  : INT;                 // number of active degraded faults
    SevereDeg    : BOOL;                // severe degradation (escalation condition)
    ReqManual    : BOOL;                // operator requests manual mode
    ReqHold      : BOOL;                // operator requests hold
    ReqReset     : BOOL;                // deliberate reset (level, edge detected internally)
    ReqResume    : BOOL;                // resume after hold
    RecoverDwell : TIME := T#10s;       // healthy time required before upward transition
    InitDelay    : TIME := T#2s;
END_VAR
VAR_OUTPUT
    Mode        : E_Mode := E_Mode.MODE_INIT;
    PrevMode    : E_Mode;
    ModeChanged : BOOL;                 // one-scan pulse for the logger
    AutoAllowed : BOOL;                 // automatic sequences may run
    MotionAllow : BOOL;                 // motion outputs may be enabled
END_VAR
VAR
    tInit      : TON;
    tRecover   : TON;
    prevReset  : BOOL;
    resetEdge  : BOOL;
    newMode    : E_Mode;
END_VAR

resetEdge := ReqReset AND (NOT prevReset);
prevReset := ReqReset;

tInit(IN := (Mode = E_Mode.MODE_INIT), PT := InitDelay);

// Recovery timer: runs only while no faults of any class are active
tRecover(IN := (CriticalCnt = 0) AND (DegradedCnt = 0), PT := RecoverDwell);

newMode := Mode;

// ---- Critical override from any mode ----
IF CriticalCnt > 0 THEN
    newMode := E_Mode.MODE_SAFE_STOP;
ELSE
    CASE Mode OF
        E_Mode.MODE_INIT:
            IF tInit.Q THEN
                IF DegradedCnt > 0 THEN newMode := E_Mode.MODE_DEGRADED;
                ELSE newMode := E_Mode.MODE_FULL_AUTO; END_IF
            END_IF

        E_Mode.MODE_FULL_AUTO:
            IF ReqHold THEN newMode := E_Mode.MODE_HOLD;
            ELSIF DegradedCnt > 0 THEN newMode := E_Mode.MODE_DEGRADED;
            END_IF

        E_Mode.MODE_DEGRADED:
            IF ReqHold THEN newMode := E_Mode.MODE_HOLD;
            ELSIF SevereDeg THEN newMode := E_Mode.MODE_RESTRICT;
            ELSIF tRecover.Q THEN newMode := E_Mode.MODE_FULL_AUTO;
            END_IF

        E_Mode.MODE_RESTRICT:
            IF ReqManual THEN newMode := E_Mode.MODE_MANUAL;
            ELSIF (NOT SevereDeg) AND (DegradedCnt > 0) THEN newMode := E_Mode.MODE_DEGRADED;
            ELSIF (NOT SevereDeg) AND tRecover.Q THEN newMode := E_Mode.MODE_DEGRADED;
            END_IF

        E_Mode.MODE_MANUAL:
            IF NOT ReqManual THEN newMode := E_Mode.MODE_RESTRICT; END_IF

        E_Mode.MODE_HOLD:
            IF ReqResume AND (NOT ReqHold) THEN
                IF DegradedCnt > 0 THEN newMode := E_Mode.MODE_DEGRADED;
                ELSE newMode := E_Mode.MODE_FULL_AUTO; END_IF
            END_IF

        E_Mode.MODE_SAFE_STOP:
            // critical faults are gone here, and a deliberate reset is required
            IF resetEdge THEN newMode := E_Mode.MODE_INIT; END_IF

        ELSE
            newMode := E_Mode.MODE_SAFE_STOP;   // illegal value falls to the safe stop
    END_CASE
END_IF

// ---- Apply and publish ----
ModeChanged := (newMode <> Mode);
IF ModeChanged THEN
    PrevMode := Mode;
    Mode     := newMode;
END_IF

AutoAllowed := (Mode = E_Mode.MODE_FULL_AUTO) OR (Mode = E_Mode.MODE_DEGRADED)
            OR (Mode = E_Mode.MODE_RESTRICT);
MotionAllow := AutoAllowed OR (Mode = E_Mode.MODE_MANUAL);
```

**Key Points**

- The upward path from RESTRICT goes to DEGRADED, then to FULL_AUTO. Each step has its own preconditions and dwell time.
- The recovery timer starts over whenever any fault returns, so flickering faults do not trigger repeated up-and-down transitions.
- Entry into SAFE_STOP is never conditional on mode and never delayed, apart from the debounce already applied to the fault signals.
- Whether MANUAL is reachable from SAFE_STOP is a risk decision. In the example above it is not, because a deliberate reset to INIT must occur first.
- A mode whose operation depends on a latched fault flag must keep that flag in retentive memory only if the hazard justifies a persistent trip. Never retain a running command or an automatic mode across a power cycle.

### Hysteresis, Dwell, and Chatter Prevention

Without damping, a signal near a threshold causes rapid entry and exit of a degraded mode. Three mechanisms are standard.

| Mechanism | Description | Example |
| --- | --- | --- |
| **Entry confirmation** | A fault must be present for a minimum time before it degrades the mode. | Pressure out of range for 200 ms |
| **Exit dwell** | A condition must stay healthy for a minimum time before recovery. | Healthy for 10 s |
| **Hysteresis band** | Different thresholds for entry and exit. | Enter degraded above 8.0 bar, exit below 7.5 bar |

**Recovery time relationship**

If a transient fault re-occurs with an average interval $T_{fault}$, the recovery dwell $T_{dwell}$ should be longer than a few typical intervals, otherwise the machine oscillates between modes. As a rule of thumb:

$$T_{dwell} \ge k \cdot T_{fault}, \quad k \approx 2 \text{ to } 3 \;\; [\text{Inference, rule of thumb}]$$

The value must still fit the production cost of staying degraded longer. A reasonable approach is also to count mode transitions per hour and raise an escalation alarm if a threshold is exceeded.

```pascal
FUNCTION_BLOCK FB_HystComparator
VAR_INPUT
    Value   : REAL;
    HighOn  : REAL;                    // enter condition above this value
    HighOff : REAL;                    // exit condition below this value (HighOff < HighOn)
    OnDelay : TIME := T#200ms;         // entry confirmation
    OffDelay: TIME := T#5s;            // exit dwell
END_VAR
VAR_OUTPUT
    Active : BOOL;
END_VAR
VAR
    tOn  : TON;
    tOff : TON;
END_VAR

tOn (IN := (Value >= HighOn)  AND (NOT Active), PT := OnDelay);
tOff(IN := (Value <= HighOff) AND Active,       PT := OffDelay);

IF tOn.Q THEN
    Active := TRUE;
ELSIF tOff.Q THEN
    Active := FALSE;
END_IF
```

### Signal Validation and Substitution

Many degradations start with a measurement that can no longer be trusted. Signal validation decides whether a measurement is usable, and substitution decides what to use instead.

#### Validation Checks

| Check | Detects | Typical method |
| --- | --- | --- |
| **Range** | Wire break, short, out-of-span | Raw value outside the valid band (for example 4–20 mA, with NAMUR-style failure thresholds around 3.6 mA and 21 mA, verify against the transmitter documentation) |
| **Rate of change** | Spikes, unrealistic jumps | Change per second above a plausible maximum |
| **Frozen value** | Stuck signal | No change beyond noise for longer than expected |
| **Plausibility** | Wrong but in-range readings | Compare with a model, a related signal, or an interlocked state |
| **Redundancy comparison** | Disagreement between sensors | Difference above a tolerance for longer than a time |
| **Channel diagnostics** | Module-level faults | Wire-break and short-circuit bits from the I/O module |

#### Substitution Hierarchy

The preferred replacement order balances accuracy and risk. Skip a level if it is not available or not appropriate.

| Priority | Source | Notes |
| --- | --- | --- |
| 1 | Primary sensor | Normal operation |
| 2 | Redundant sensor | Direct replacement, flag lost redundancy |
| 3 | Estimated value | Computed from a model or a related measurement, flagged as estimated and valid only for a limited time |
| 4 | Last known good | Held only briefly and only for slow processes, flagged with its age |
| 5 | Safe-side constant | A fixed conservative value chosen for the hazard |
| 6 | Trip | Safe stop when no acceptable substitution exists |

**Key Points**

- The substitute value must be on the **safe side** for the function that consumes it. A high-pressure trip uses a high substitute value, and a low-level trip uses a low one.
- A last known good value must have a maximum age. A value held for too long becomes a guess presented as a measurement.
- Substitution must never be silent. A quality flag travels with the value into the control logic, the HMI, and the log.
- Estimated values should never be used to disable or override the protective function that relies on the original measurement.

#### Signal Selector with Quality Reporting

```pascal
TYPE E_SigSource :
(
    SRC_PRIMARY   := 0,
    SRC_REDUNDANT := 1,
    SRC_ESTIMATE  := 2,
    SRC_LKG       := 3,
    SRC_SAFE_CONST:= 4,
    SRC_NONE      := 5
) INT;
END_TYPE

TYPE E_SigQuality :
(
    Q_GOOD      := 0,
    Q_DEGRADED  := 1,   // valid but redundancy lost or substituted
    Q_BAD       := 2    // no usable value
) INT;
END_TYPE

FUNCTION_BLOCK FB_SignalSelector
VAR_INPUT
    Primary      : REAL;
    PrimaryOk    : BOOL;
    Redundant    : REAL;
    RedundantOk  : BOOL;
    Estimate     : REAL;
    EstimateOk   : BOOL;
    SafeConst    : REAL;            // safe-side constant chosen for the hazard
    AllowLKG     : BOOL := TRUE;
    LkgMaxAge    : TIME := T#10s;
    CompareTol   : REAL := 0.5;     // maximum allowed difference when both sensors are valid
    CompareTime  : TIME := T#2s;
END_VAR
VAR_OUTPUT
    Value       : REAL;
    Source      : E_SigSource;
    Quality     : E_SigQuality;
    Disagree    : BOOL;             // both sensors valid but disagreeing
END_VAR
VAR
    lkg      : REAL;
    lkgValid : BOOL;
    tLkg     : TON;
    tDis     : TON;
END_VAR

// ---- Disagreement monitor ----
tDis(IN := PrimaryOk AND RedundantOk AND (ABS(Primary - Redundant) > CompareTol),
     PT := CompareTime);
Disagree := tDis.Q;

// ---- Selection ----
IF PrimaryOk AND (NOT Disagree) THEN
    Value := Primary;  Source := E_SigSource.SRC_PRIMARY;
    IF RedundantOk THEN Quality := E_SigQuality.Q_GOOD;
    ELSE Quality := E_SigQuality.Q_DEGRADED; END_IF   // running without redundancy
    lkg := Value;  lkgValid := TRUE;

ELSIF Disagree THEN
    // Two valid sensors that disagree: cannot tell which is right, use the safer one
    // (here: the higher value, which suits a high-limit protective function)
    IF Primary >= Redundant THEN Value := Primary; ELSE Value := Redundant; END_IF
    Source := E_SigSource.SRC_PRIMARY;
    Quality := E_SigQuality.Q_DEGRADED;

ELSIF RedundantOk THEN
    Value := Redundant;  Source := E_SigSource.SRC_REDUNDANT;
    Quality := E_SigQuality.Q_DEGRADED;
    lkg := Value;  lkgValid := TRUE;

ELSIF EstimateOk THEN
    Value := Estimate;  Source := E_SigSource.SRC_ESTIMATE;
    Quality := E_SigQuality.Q_DEGRADED;

ELSIF AllowLKG AND lkgValid AND (NOT tLkg.Q) THEN
    Value := lkg;  Source := E_SigSource.SRC_LKG;
    Quality := E_SigQuality.Q_DEGRADED;

ELSE
    Value := SafeConst;  Source := E_SigSource.SRC_SAFE_CONST;
    Quality := E_SigQuality.Q_BAD;
END_IF

// LKG age timer runs whenever LKG is the active source
tLkg(IN := (Source = E_SigSource.SRC_LKG), PT := LkgMaxAge);
```

The block above deliberately returns `Q_BAD` with the safe-side constant when nothing else is usable. The calling logic should treat `Q_BAD` on a safety-relevant signal as a critical condition.

**Output**

Scenario: the primary transmitter fails (wire break) while the redundant one remains healthy, and then the redundant one also fails.

| Step | PrimaryOk | RedundantOk | Source | Quality | Mode manager input |
| --- | --- | --- | --- | --- | --- |
| 1 | TRUE | TRUE | PRIMARY | GOOD | None |
| 2 | FALSE | TRUE | REDUNDANT | DEGRADED | DegradedCnt = 1 |
| 3 | FALSE | FALSE | ESTIMATE, then LKG, then SAFE_CONST as sources expire | DEGRADED, then BAD | CriticalCnt = 1 once `Q_BAD` is reached on a protective signal |

This table is illustrative. Exact behavior depends on the sensor configuration and the application's consumers.

### Fallback Control Strategies

#### Control Fallback

When the regulating signal or a control element degrades, the control strategy itself may be switched.

| Normal strategy | Fallback | Condition |
| --- | --- | --- |
| Closed-loop PID on measured process variable | Fixed output percentage (open loop) with operator adjustment | Measurement invalid, process slow and self-regulating |
| Cascade control | Single-loop control with the outer loop disabled | Outer measurement lost |
| Feed-forward plus feedback | Feedback only | Disturbance measurement lost |
| Model-based or advanced control | Conventional PID with conservative tuning | Model validity lost |
| Closed-loop position with encoder | Open-loop move with slower speed and time limits | Encoder fault, hazard permitting |
| Speed from fieldbus command | Local preset speed | Communication loss, hazard permitting |

**Bumpless transfer** is required so that switching strategy does not create a sudden output step. The standard technique is to initialize the new controller's output or integrator from the current output at the moment of switchover.

```pascal
FUNCTION_BLOCK FB_BumplessSwitch
VAR_INPUT
    SelAuto    : BOOL;         // TRUE = automatic output, FALSE = fallback output
    AutoOut    : REAL;         // output from the normal controller
    FallbackOut: REAL;         // output from the fallback strategy
    RampRate   : REAL := 10.0; // output units per second used to ramp toward the target
    DtSec      : REAL := 0.02; // execution period in seconds
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR
    target : REAL;
    step   : REAL;
    first  : BOOL := TRUE;
END_VAR

IF SelAuto THEN target := AutoOut; ELSE target := FallbackOut; END_IF

IF first THEN
    Out   := target;
    first := FALSE;
END_IF

step := RampRate * DtSec;
IF target > Out + step THEN
    Out := Out + step;
ELSIF target < Out - step THEN
    Out := Out - step;
ELSE
    Out := target;
END_IF
```

The ramp turns an abrupt strategy change into a rate-limited transition. For controllers with integral action, also back-calculate or track the integrator toward the fallback output so that the return to automatic does not cause a bump.

#### Derating Limits per Mode

A table of limits applied by mode keeps degraded behavior consistent and easy to audit.

| Parameter | FULL_AUTO | DEGRADED | RESTRICT | MANUAL |
| --- | --- | --- | --- | --- |
| Max line speed (% of rated) | 100 | 60 | 30 | 10 (hold-to-run) |
| Max acceleration (% of rated) | 100 | 70 | 40 | 20 |
| Max setpoint rate of change | Normal | 50% | 25% | Operator step only |
| Active stations | All | All, with skipping of failed unit | Reduced set | Single, selected |
| Recipe changeover | Allowed | Blocked | Blocked | Blocked |

The values are illustrative. Real limits come from the risk assessment and process engineering.

```pascal
FUNCTION_BLOCK FB_ModeLimits
VAR_INPUT
    Mode : E_Mode;
END_VAR
VAR_OUTPUT
    MaxSpeedPct : REAL;
    MaxAccPct   : REAL;
    ChangeoverOk: BOOL;
END_VAR

CASE Mode OF
    E_Mode.MODE_FULL_AUTO: MaxSpeedPct := 100.0; MaxAccPct := 100.0; ChangeoverOk := TRUE;
    E_Mode.MODE_DEGRADED : MaxSpeedPct :=  60.0; MaxAccPct :=  70.0; ChangeoverOk := FALSE;
    E_Mode.MODE_RESTRICT : MaxSpeedPct :=  30.0; MaxAccPct :=  40.0; ChangeoverOk := FALSE;
    E_Mode.MODE_MANUAL   : MaxSpeedPct :=  10.0; MaxAccPct :=  20.0; ChangeoverOk := FALSE;
    ELSE                   MaxSpeedPct :=   0.0; MaxAccPct :=   0.0; ChangeoverOk := FALSE;
END_CASE
```

Apply the limit by clamping every speed command in one place, just before it is sent to the drive, so no code path can bypass it.

```pascal
FUNCTION LimitSpeed : REAL
VAR_INPUT
    CmdPct   : REAL;
    MaxPct   : REAL;
END_VAR

IF CmdPct > MaxPct THEN
    LimitSpeed := MaxPct;
ELSIF CmdPct < 0.0 THEN
    LimitSpeed := 0.0;
ELSE
    LimitSpeed := CmdPct;
END_IF
```

#### Redundancy Loss Handling

When one unit of a redundant pair fails, the system operates with reduced fault tolerance. This situation is dangerous if left unattended.

- Raise a persistent, visible "redundancy lost" indication.
- Start a **repair-time counter**. Beyond a configured limit, escalate (reduced speed, mandatory repair, or controlled stop) because the exposure to a second failure has grown.
- Prevent restart of a stopped machine with a lost redundancy where the risk assessment requires full redundancy at start.

$$P_{second} \approx 1 - e^{-\lambda \, T_{repair}} \approx \lambda \, T_{repair} \quad (\lambda T_{repair} \ll 1)$$

Here $\lambda$ is the failure rate of the remaining unit and $T_{repair}$ is the time spent without redundancy.

**Example**

With a remaining-unit failure rate $\lambda = 2 \times 10^{-5}$ per hour and a repair time of 72 hours:

$$P_{second} \approx 2 \times 10^{-5} \times 72 = 1.44 \times 10^{-3}$$

The exposure is about 0.14% over that period, and it grows linearly with repair time, which justifies a defined maximum time in the degraded redundancy state.

#### Load Shedding and Scope Reduction

When capacity is lost, the controller can drop low-priority consumers or stations to protect the essential function.

| Priority | Function | Behavior on capacity loss |
| --- | --- | --- |
| 1 | Safety and protective functions | Never shed |
| 2 | Essential process equipment | Preserved |
| 3 | Production output | Throttled |
| 4 | Auxiliary and convenience functions | Shed first |

```pascal
FUNCTION_BLOCK FB_LoadShed
VAR_INPUT
    AvailableKW : REAL;                           // capacity currently available
    DemandKW    : ARRAY[1..4] OF REAL;            // demand per priority level (1 = highest priority)
END_VAR
VAR_OUTPUT
    Granted     : ARRAY[1..4] OF BOOL;
    ShedActive  : BOOL;
END_VAR
VAR
    i      : INT;
    sumKW  : REAL;
END_VAR

sumKW := 0.0;
ShedActive := FALSE;

// Grant demand from highest priority downward while capacity remains
FOR i := 1 TO 4 DO
    IF (sumKW + DemandKW[i]) <= AvailableKW THEN
        Granted[i] := TRUE;
        sumKW := sumKW + DemandKW[i];
    ELSE
        Granted[i] := FALSE;
        ShedActive := TRUE;
    END_IF
END_FOR
```

Because the loop evaluates priorities in order and stops granting once capacity is exceeded for that level, a lower-priority load may still be granted if a higher-priority one was too large. If strict "no lower priority after a shed" behavior is needed, add a flag that blocks all further levels once one is shed. Priority 1 (protective functions) must never be gated by capacity logic, so treat it as always granted and apply the capacity budget to the remaining levels.

### Communication and Subsystem Fallbacks

#### Network and Fieldbus Loss

Define the reaction by consumer and by hazard.

| Consumer | Typical fallback | Notes |
| --- | --- | --- |
| Remote output module | Configured fault-mode value (off, substitute, hold) | Set per module, verify the timeout |
| Drive on fieldbus | Preconfigured fallback speed or stop | Choose by hazard, not by convenience |
| Supervisory system or HMI | Continue the current mode, block mode-increasing changes, alarm | The machine should not depend on the HMI to run safely |
| Peer PLC | Use local defaults, reduce coupling, flag stale data | Mark data quality as stale |
| Recipe or order server | Continue with the active order, block new orders | Cache the active recipe locally |

**Stale data handling**

```pascal
FUNCTION_BLOCK FB_StaleData
VAR_INPUT
    NewValue : REAL;
    Updated  : BOOL;                  // pulse when new data arrives
    MaxAge   : TIME := T#5s;
    Fallback : REAL;
END_VAR
VAR_OUTPUT
    Value : REAL;
    Stale : BOOL;
END_VAR
VAR
    tAge : TON;
    held : REAL;
END_VAR

IF Updated THEN
    held := NewValue;
END_IF

tAge(IN := NOT Updated, PT := MaxAge);   // restarts on every update
Stale := tAge.Q;

IF Stale THEN
    Value := Fallback;
ELSE
    Value := held;
END_IF
```

#### Local Autonomy

A machine that depends on remote data for every cycle has a high exposure to network faults. Good degradation design pushes the data needed for safe continued operation to the local controller.

- Cache the active recipe, setpoints, and limits locally.
- Keep the sequence and interlocks entirely in the local controller.
- Treat remote commands as requests that are validated locally, not as direct outputs.
- Keep a local manual or fallback operating panel for situations where the supervisory layer is lost.

#### Standby and Redundant Controllers

In a redundant controller pair, degradation means running on a single controller after a failure.

| Event | Typical response |
| --- | --- |
| Primary controller fails | Standby takes over (switchover). Alarm the loss of redundancy. |
| Standby unavailable | Primary continues alone. Flag "redundancy lost" and start the repair timer. |
| Synchronization lost | Mark the standby as not ready. Prevent a switchover that would lose state. |
| Both controllers faulted | Outputs go to configured fault-mode states (safe stop). |

Platform redundancy systems implement the switchover, and their behavior and limits differ. Consult the vendor documentation for the available switchover time, synchronized data, and the behavior of I/O during switchover.

### Manual and Semi-Manual Fallback

When automatic control cannot continue, a manual mode allows operators to clear the process or move equipment to a repair position. This mode carries risk because the protective logic of the automatic sequence may no longer constrain the motion.

#### Design Rules

- **Enable devices and hold-to-run controls.** Motion occurs only while the operator holds a control. Release stops the motion.
- **Reduced speed and force** in manual mode, with limits enforced in one place.
- **All protective interlocks stay active.** Manual mode does not bypass guards, limits, or E-stops.
- **Mode selection by key or authorization level.** Do not allow casual selection of modes that reduce protection.
- **One axis or one group at a time** by default.
- **Positional and sequential interlocks** remain, so manual moves cannot cause collisions between machine parts.
- **Automatic return is blocked** until the machine is brought to a defined restart position, and a re-homing or verification step is performed where needed.

```pascal
FUNCTION_BLOCK FB_ManualJog
VAR_INPUT
    ModeManual  : BOOL;           // manual mode active
    ProtectOk   : BOOL;           // protective interlocks healthy
    EnableSw    : BOOL;           // enable device held
    JogFwd      : BOOL;
    JogRev      : BOOL;
    InLimitFwd  : BOOL;           // forward travel limit reached (TRUE = at limit)
    InLimitRev  : BOOL;
    MaxSpeedPct : REAL := 10.0;
END_VAR
VAR_OUTPUT
    SpeedCmdPct : REAL;           // signed speed command
    Active      : BOOL;
END_VAR
VAR
    allow : BOOL;
END_VAR

allow := ModeManual AND ProtectOk AND EnableSw
         AND NOT (JogFwd AND JogRev);          // opposing commands cancel

IF allow AND JogFwd AND (NOT InLimitFwd) THEN
    SpeedCmdPct := MaxSpeedPct;  Active := TRUE;
ELSIF allow AND JogRev AND (NOT InLimitRev) THEN
    SpeedCmdPct := -MaxSpeedPct; Active := TRUE;
ELSE
    SpeedCmdPct := 0.0;          Active := FALSE;
END_IF
```

Where an enabling device or reduced-speed monitoring is a safety function, it must be implemented using safety-rated components. The code above shows only the standard-logic structure.

### Recovery from Degraded Modes

Recovery is where many designs fail. Returning too early causes oscillation or hazards. Never returning means the machine silently runs degraded forever.

#### Recovery Conditions

| Condition | Purpose |
| --- | --- |
| Fault cleared and stable for the dwell time | Rejects flickering faults |
| Substitute signals replaced by healthy primaries | Ensures the control uses real data again |
| Quality flags back to GOOD | Confirms signal integrity |
| Equipment in a known position or state | Avoids resuming with a mismatched state |
| Operator confirmation (where required by risk) | Keeps a person involved in higher-risk recoveries |

| Recovery type | Description | Typical use |
| --- | --- | --- |
| **Automatic** | Controller returns when conditions hold | Low-risk degradations (a communication hiccup, a recovered sensor) |
| **Supervised** | Controller proposes recovery and the operator confirms | Moderate-risk or process-disturbing recoveries |
| **Manual** | Operator performs steps, then requests a return | Recoveries involving repair, resynchronization, or re-homing |

#### Re-Synchronization

After a subsystem returns, the state of the sequence, the products, and the positions must match before full automatic operation continues.

- Compare the expected and observed state of each station and apply a defined restart procedure.
- Re-home axes whose position reference may have been lost.
- Clear or process stranded products according to a defined purge routine.
- Reinitialize controllers (integrators, ramps) bumplessly.

#### Time Limits on Degradation

A degraded mode that lasts too long can become the unacknowledged normal. Define the maximum permitted duration where appropriate.

```pascal
FUNCTION_BLOCK FB_DegradeTimer
VAR_INPUT
    DegradedActive : BOOL;
    MaxDuration    : TIME := T#8h;
    WarnFraction   : REAL := 0.75;     // warn at this fraction of MaxDuration
END_VAR
VAR_OUTPUT
    ElapsedWarn : BOOL;                // warning: approaching the limit
    Expired     : BOOL;                // limit reached, escalate
END_VAR
VAR
    tMax  : TON;
    tWarn : TON;
END_VAR

tMax (IN := DegradedActive, PT := MaxDuration);
tWarn(IN := DegradedActive,
      PT := REAL_TO_TIME(TIME_TO_REAL(MaxDuration) * WarnFraction));

ElapsedWarn := tWarn.Q AND (NOT tMax.Q);
Expired     := tMax.Q;
```

The type-conversion functions in the warning timer vary by platform. Where `TIME_TO_REAL` and `REAL_TO_TIME` are not available, compute the preset in milliseconds with `TIME_TO_DINT` or an equivalent. An `Expired` result should feed the mode manager as a degraded-to-restricted escalation or as a controlled stop, according to the risk assessment.

### Operator Interface and Diagnostics

| Element | Purpose |
| --- | --- |
| **Mode banner** | Always show the active mode and its limitations (for example "DEGRADED: 60% speed, recipe change blocked"). |
| **Cause list** | List the faults responsible for the current degradation, ordered by severity and by time. |
| **Substitution indicators** | Mark any value that is substituted, estimated, or held, with its source and age. |
| **Redundancy status** | Show which redundant units are healthy. |
| **Recovery progress** | Show dwell timers and remaining conditions so operators understand why the machine has not recovered. |
| **Reset and acknowledge** | Separate acknowledging an alarm from resetting a latched trip and from requesting recovery. |
| **Mode history** | Show time-stamped mode transitions with their causes. |
| **Degraded duration** | Show how long the machine has been degraded. |

Every mode transition and every substitution change should be written to a fault or event log with a sequence number and timestamp. A log record may contain the previous mode, the new mode, the cause identifier, and a process snapshot. Time-ordered logging with first-out identification helps distinguish the originating fault from consequential ones.

```pascal
TYPE ST_ModeEvent :
STRUCT
    SeqNo     : UDINT;
    WallClock : DT;
    FromMode  : E_Mode;
    ToMode    : E_Mode;
    CauseId   : INT;        // first or dominant cause, 0 = none
    SpeedPct  : REAL;       // limit in force after the change
END_STRUCT
END_TYPE
```

### Worked Example: Packaging Line with Degradation

A packaging line has a product-detect photoeye ahead of a labeler, a variable-speed conveyor, a pair of redundant air-pressure transmitters, and a supervisory network link to an order server.

#### Degradation Table

| Fault | Class | Fallback | Limits |
| --- | --- | --- | --- |
| Order server link lost | Degraded | Continue the active order, block new orders | Mode DEGRADED, recipe change blocked |
| Photoeye fault | Degraded | Time-based labeling at reduced speed | Speed 40%, quality flag set on labels |
| One air transmitter fails | Degraded | Use the remaining transmitter, flag lost redundancy | Repair counter started |
| Both air transmitters fail | Critical | Safe stop | Vent and stop, reset required |
| Guard interlock fault | Critical | Safe stop | No degraded production |
| Drive fieldbus lost | Critical | Drive stops on its own timeout | Reset required after recovery |

#### Scenario Output

| Step | Event | Mode | Speed limit | Notes |
| --- | --- | --- | --- | --- |
| 1 | Normal production | FULL_AUTO | 100% | All sources GOOD |
| 2 | Order server heartbeat lost | DEGRADED | 100% (changeover blocked) | Active order continues |
| 3 | Photoeye fails while still degraded | RESTRICT (severe escalation configured) | 40% | Time-based indexing, quality flag |
| 4 | Photoeye replaced, valid for the dwell time | DEGRADED | 100% | Order link still lost |
| 5 | Order server restored, dwell elapsed | FULL_AUTO | 100% | Changeover allowed again |
| 6 | Both air transmitters fail | SAFE_STOP | 0% | Vent, latch, reset required |

This table is illustrative. Exact limits, delays, and transitions are design decisions that require risk assessment and process review.

```mermaid
flowchart LR
    A["Fault inputs and quality flags"] --> B["Signal validation and selection"]
    B --> C["Fault classification: info, warning, degraded, critical"]
    C --> D["Mode manager"]
    D --> E["Mode limits: speed, acceleration, scope"]
    E --> F["Control strategy selection and bumpless transfer"]
    F --> G["Output gating and clamps"]
    D --> H["Event log, HMI banner, cause list"]
    C --> H
    G --> I["Actuators and drives"]
```

### Illustration of Capability Ladder

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Capability ladder from full automatic operation to safe stop">
<title>Capability Ladder of Operating Modes (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#bbbbbb" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Capability Ladder of Operating Modes (svg_diagram)</text>
<rect x="40" y="50" width="340" height="44" rx="6" fill="#eaf7ea" stroke="#2ca02c" stroke-width="2" />
<text x="210" y="77" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">FULL AUTO: all functions, 100% rate</text>
<rect x="80" y="104" width="340" height="44" rx="6" fill="#f3f7e6" stroke="#8fb339" stroke-width="2" />
<text x="250" y="131" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">DEGRADED AUTO: reduced rate, substitutions</text>
<rect x="120" y="158" width="340" height="44" rx="6" fill="#fff7e0" stroke="#e0a800" stroke-width="2" />
<text x="290" y="185" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">RESTRICTED: reduced scope, extra supervision</text>
<rect x="160" y="212" width="340" height="44" rx="6" fill="#fdf0e0" stroke="#e07b00" stroke-width="2" />
<text x="330" y="239" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">MANUAL: hold-to-run, low speed</text>
<rect x="200" y="266" width="340" height="44" rx="6" fill="#fdecea" stroke="#d62728" stroke-width="2" />
<text x="370" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">SAFE STOP: safe state latched, reset required</text>
<line x1="640" y1="60" x2="640" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#arrowGD)" />
<text x="650" y="80" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Fault severity</text>
<text x="650" y="96" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">increases</text>
<text x="600" y="326" text-anchor="end" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Recovery climbs one level at a time, after dwell and checks.</text>
<text x="390" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Illustrative. Mode names and levels are design choices.</text>
</svg>

### Platform Notes

The facilities below exist on common platforms, but names and behavior vary by firmware version, module, and configuration. Verify them against vendor documentation.

| Platform | Facilities relevant to degradation |
| --- | --- |
| Rockwell Logix | Fault routines, program-mode and fault-mode output states, redundancy systems, ALMD/ALMA instructions with severity levels, and PlantPAx-style equipment modules with states and modes. Add-On Instructions suit packaged mode logic. |
| Siemens S7-1200/1500 | Organization blocks for diagnostics and faults (for example OB82, OB86), output reaction on CPU STOP, S7-1500R/H redundancy, Program_Alarm, and ProDiag. |
| CODESYS-based | Application-level exception handling is limited, so state machines in function blocks and device-level fallback settings are the main tools. Redundancy support depends on the runtime. |
| Beckhoff TwinCAT 3 | EtherCAT slave fallback states and watchdogs, EventLogger, and exception handling through the PLC runtime. |
| Equipment-state frameworks | Concepts from PackML (ISA-TR88) and ISA-88 describe states and modes (for example Stopped, Held, Suspended, Aborted) that map naturally to degradation and hold behavior. |

PackML-style models define states like Held and Suspended that are used when a machine pauses on an external or internal condition. They are useful to align mode terminology with plant standards, although a degraded mode is usually an additional layer on top of the base state model.

### Testing and Validation

Graceful degradation has more states and transitions than simple fail-safe logic, and therefore needs structured testing of every path.

| Test | Method | Expected result |
| --- | --- | --- |
| Single degraded fault | Inject one degraded-class fault | Mode DEGRADED, limits applied, cause displayed |
| Escalation | Inject a second fault or severe condition | Transition to RESTRICT, limits tightened |
| Critical during degradation | Inject a critical fault while degraded | Immediate safe stop from any mode |
| Fault clears, dwell not met | Clear the fault, re-inject before the dwell elapses | No recovery, timer restarts |
| Fault clears, dwell met | Clear and hold healthy for the dwell | Recovery one level up, limits relaxed |
| Chatter at threshold | Oscillate a signal around the threshold | Hysteresis and dwell prevent mode oscillation |
| Primary sensor failure | Disconnect the primary sensor | Redundant sensor used, quality DEGRADED |
| Both sensors fail | Disconnect both | Estimate, then LKG expires, then safe constant, then critical if protective |
| Sensor disagreement | Offset one sensor | Disagree flag after the delay, safe-side selection |
| LKG expiry | Hold LKG beyond its maximum age | Falls through to the next source |
| Bumpless transfer | Switch control strategy under load | No step in the output |
| Communication loss | Disconnect the network link | Documented reaction per consumer, within the timeout |
| Stale data | Stop updates from a peer | Stale flag, fallback value applied |
| Redundancy loss duration | Leave a redundant unit failed | Repair counter escalates at the limit |
| Manual mode protections | Release the enable device, trigger interlocks | Motion stops, interlocks still effective |
| Illegal mode value | Force an out-of-range mode value in a test | Falls to the safe stop |
| Power cycle in degraded mode | Cycle power during degradation | Restart in INIT, no retained running command |
| Mode transition logging | Review the log after the tests | Every transition and cause recorded in order |

#### Coverage Approach

- Build a **transition table** of every allowed and disallowed mode change and test each entry.
- Test **combinations** of faults, since failures rarely arrive alone. A second fault during recovery is a common source of unexpected behavior.
- Use a **simulation or a test harness** to inject faults. Document and control any forcing, and remove all forces after the test.
- Re-run the tests after any change to scan time, limits, thresholds, or task configuration.

### Common Pitfalls

- **Degrading when the hazard requires a stop.** A degraded mode that depends on a failed protective function is unsafe. Classify faults by hazard first.
- **Silent substitution.** If operators and the log do not show that a value is substituted, the degraded state becomes invisible and the repair is delayed.
- **Unbounded last-known-good.** A held value without a maximum age presents stale data as a real measurement.
- **Substitute values on the unsafe side.** A substitute for a high-limit trip should be high, and one for a low-limit trip should be low.
- **No hysteresis or dwell.** The machine oscillates between modes and may stress equipment or confuse operators.
- **Automatic recovery without verification.** A machine that returns to full speed when a flickering fault momentarily clears can cause sudden changes and repeated trips.
- **Skipping the safe stop path.** Every degraded mode needs a route to the safe stop for fault escalation.
- **Permanent degraded operation.** Without time limits and visible indicators, the plant gradually accepts running on reduced capability.
- **Ignoring lost redundancy.** Operating on one channel increases risk and needs a repair deadline.
- **Mode logic scattered across the program.** Limits and decisions spread across many routines are hard to audit. Keep them in one mode manager and one clamp point.
- **Bypassing interlocks in manual or fallback modes.** Reduced capability should not imply reduced protection.
- **Not testing combinations.** Multiple simultaneous faults and faults during recovery often expose logic gaps.
- **Hidden retained state.** Retaining a degraded or running mode across a power cycle can produce unexpected starts. Initialize to a safe, stopped state.
- **Mixing safety-rated and standard logic.** Reduced-speed monitoring, enabling devices, and other protective functions with a required integrity level belong in certified safety hardware and software.
- **Relying on the HMI.** A degraded mode that works only if the operator interface responds is fragile. Keep the essential logic in the controller.
- **Mode flicker on analog thresholds.** Raw comparators on noisy signals without confirmation produce nuisance transitions.

**Conclusion**

Graceful degradation and fallback modes extend fail-safe design by recognizing that many faults do not require a full stop. The approach begins with a hazard-driven classification of faults into information, warning, degraded, and critical classes. A central mode manager then owns a ladder of capability levels, applies per-mode limits at a single clamp point, and always keeps a route to the safe stop. Signal validation and a substitution hierarchy keep control running on trustworthy data, with quality flags that make every substitution visible. Hysteresis, entry confirmation, and exit dwell prevent mode chatter, while bumpless transfer protects the process during strategy changes. Manual and fallback operation preserve all protective interlocks, and recovery climbs one level at a time under explicit conditions and time limits. The behavior is demonstrated by fault injection of single and combined faults, and functions that require a certified integrity level remain in safety-rated hardware and software, with the degradation layer providing availability and defense in depth.

**Related Topics**

- Fail safe state design
- Fault logging and first out detection
- Redundant architectures and voting logic (1oo2, 2oo3)
- Signal validation, sensor fusion, and soft sensors
- PackML state models and ISA-88 equipment states
- Bumpless transfer and controller initialization
- Alarm management, shelving, and state-based alarming
- Safety-rated reduced speed and enabling device functions
- Controller redundancy and switchover behavior
- Predictive maintenance and repair-time management