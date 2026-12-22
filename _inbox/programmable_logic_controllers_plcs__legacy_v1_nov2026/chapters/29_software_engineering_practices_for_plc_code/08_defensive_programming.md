## Defensive Programming


### Overview

**Defensive programming** is the practice of writing control logic so that it continues to behave safely and predictably when something unexpected happens: a sensor fails, a communication link drops, an operator does the wrong thing, a value goes out of range, the controller restarts mid-sequence, or another programmer later modifies the code incorrectly. Instead of assuming that inputs are valid, hardware is healthy, and the process follows the expected path, defensive code **verifies assumptions, limits the consequences of failure, and drives outputs to a defined safe state** when verification fails.

In PLC engineering, defensive programming carries more weight than in most software domains:

- The program drives **physical equipment**. An unhandled fault can cause injury, equipment damage, product loss, or environmental release.
- Controllers run **continuously** for years, so rare events (power dips, network glitches, sensor drift) are certain to occur eventually.
- Field devices **fail in ways software cannot prevent**: broken wires, stuck contactors, failed limit switches, drifting transmitters.
- Programs are modified on site, often **online and under time pressure**, so code must tolerate imperfect future edits.
- Operators and maintenance staff interact with the system in ways the designer did not anticipate.
- Defensive logic in the PLC is **not a substitute for hardwired protection or a certified safety system** where a risk assessment requires one.

**Key Points**

- Assume every input can be wrong, every device can fail, and every state can be entered unexpectedly. Design the response in advance.
- Define a **safe state** for every output and make the program reach it on fault, loss of power, loss of communication, and controller stop.
- Validate data at the boundaries: field inputs, communication data, HMI entries, recipe values, and block parameters.
- Detect failures actively (feedback timeouts, plausibility checks, watchdogs) instead of waiting for the process to reveal them.
- Make faults visible (alarms and diagnostics) and make recovery deliberate (latched faults with controlled reset).
- Defensive programming reduces risk but does not replace functional safety design, hardwired protection, review, or testing.
- Instruction behavior, fault handling, retentive memory behavior, and diagnostic features vary by vendor, platform, and firmware version. Verify against your platform's documentation and test on a non-production controller.

### Principles of Defensive Programming

| Principle | Description | PLC example |
| --- | --- | --- |
| Fail safe | On any doubt, drive outputs to the safe state | De-energize the motor contactor when feedback is lost |
| Never trust input | Validate range, quality, and plausibility | Reject a 4–20 mA signal below 3.6 mA as a wire break |
| Verify, don't assume | Confirm that commanded actions actually happened | Compare a valve open command against the limit switch within a timeout |
| Single point of control | Write each output from exactly one place | One routine owns `Pump01_Run_Cmd` |
| Explicit initialization | Define state at power-up and first scan | Clear one-shots and sequence step on restart |
| Bounded behavior | No unbounded loops, indexes, or values | Clamp setpoints to a configured range |
| Least surprise | Equipment must not restart or move unexpectedly | Require a fresh start command after a fault reset |
| Latch and annunciate | Faults persist until deliberately reset, and are visible | Latched fault bit plus alarm |
| Fail loudly | A problem should be reported, not silently ignored | Diagnostic code and alarm on invalid recipe value |
| Defense in depth | Layer protections so one failure is not catastrophic | Software interlock, plus hardwired limit, plus relief device |
| Keep it simple | Simple logic has fewer hidden states | Small blocks with clear contracts |

### Defining the Safe State

A **safe state** is the condition of an output or machine that minimizes risk when normal control cannot be assured. It is a design decision per output, not a universal rule: de-energized is not always safe.

| Output type | Typical safe state | Reason |
| --- | --- | --- |
| Motor contactor | De-energized (stopped) | Stops motion |
| Fuel or gas valve | Closed | Stops fuel flow |
| Cooling water valve | Open (fail-open) | Maintains cooling |
| Pressure relief or vent valve | Open (fail-open) | Prevents overpressure |
| Brake | Applied | Holds load |
| Heater | Off | Prevents overheating |
| Pump on a circulation loop that must not stall | Depends on process | Confirm with process safety review |

Document the safe state of each output in the I/O list and the functional specification. Where the actuator is **spring-return**, the field device fails to a mechanical state when power is removed, so the logic must be consistent with it.

**Conditions that should produce the safe state**

```mermaid
flowchart TD
    A["Normal control"] --> B{"Any trigger?"}
    B -->|"Sensor fault or implausible value"| S["Safe state"]
    B -->|"Feedback timeout"| S
    B -->|"Communication loss"| S
    B -->|"Interlock or permissive lost"| S
    B -->|"Invalid command or parameter"| S
    B -->|"Controller fault or stop"| S
    B -->|"Power loss"| S
    B -->|"None"| A
    S --> R["Fault latched and annunciated"]
    R --> C{"Cause cleared and deliberate reset?"}
    C -->|"No"| R
    C -->|"Yes"| D["Return to idle, require fresh start command"]
    D --> A
```

Controller-stop and power-loss behavior is determined mainly by the **output module configuration** (for example, hold last state, go to a configured value, or de-energize) and by the field hardware, not only by the logic. Configure and document these module fault-action settings, and test them. Available options vary by hardware family.

### Input Validation

Field inputs fail more often than outputs, and a wrong input leads directly to a wrong decision.

#### Analog Input Checks

| Check | Detects | Typical response |
| --- | --- | --- |
| Range / out-of-range | Over-range, under-range, wire break (a 4–20 mA loop reading near 0 mA) | Flag bad quality; use a fallback or trip |
| Plausibility | Value that is physically impossible (tank level rising faster than inflow allows) | Alarm and hold last good value or trip |
| Rate of change | Sudden jumps from noise or a loose connection | Reject sample, alarm after repeated violation |
| Stuck value (frozen) | Transmitter or card has stopped updating | Flag if value is unchanged for an unrealistically long time |
| Redundant comparison | Two sensors disagree | Alarm on deviation; vote or select safe side |
| Module diagnostics | Card or channel fault reported by hardware | Treat as bad quality |

A **bad-quality flag** is a Boolean that travels with the value so downstream logic knows not to trust it.

**Example**

```iecst
FUNCTION_BLOCK FB_AnalogInput
VAR_INPUT
    i_Raw_mA        : REAL;   // Raw loop current in mA from the input channel
    i_Eng_Lo        : REAL;   // Engineering value at 4 mA
    i_Eng_Hi        : REAL;   // Engineering value at 20 mA
    i_ChannelFault  : BOOL;   // Hardware channel diagnostic (TRUE = fault)
END_VAR
VAR_OUTPUT
    o_Value         : REAL;   // Scaled engineering value (last good value on fault)
    o_Quality_Good  : BOOL;   // TRUE when value can be trusted
    o_WireBreak     : BOOL;   // Below lower limit
    o_OverRange     : BOOL;   // Above upper limit
END_VAR
VAR
    s_LastGood      : REAL;
END_VAR
VAR CONSTANT
    c_WireBreak_mA  : REAL := 3.6;   // NAMUR-style lower failure threshold
    c_OverRange_mA  : REAL := 21.0;  // Upper failure threshold
END_VAR

o_WireBreak := i_Raw_mA < c_WireBreak_mA;
o_OverRange := i_Raw_mA > c_OverRange_mA;
o_Quality_Good := NOT (i_ChannelFault OR o_WireBreak OR o_OverRange);

IF o_Quality_Good AND (i_Eng_Hi <> i_Eng_Lo) THEN
    s_LastGood := i_Eng_Lo + (i_Raw_mA - 4.0) * (i_Eng_Hi - i_Eng_Lo) / 16.0;
END_IF;

o_Value := s_LastGood;
END_FUNCTION_BLOCK
```

Threshold values depend on the instrument and its datasheet. The 3.6 mA and 21 mA figures follow a common convention for 4–20 mA loops, and the instrument's documented failure levels should govern. Holding the last good value is appropriate only if the process specification allows it. For safety-relevant measurements, the specified response is typically a trip or a transition to the safe state, not a held value.

#### Digital Input Checks

| Check | Purpose |
| --- | --- |
| Debounce | Prevent contact bounce or noise from causing false transitions |
| Discrepancy check | Compare two redundant contacts (for example a dual-channel guard switch) and fault if they disagree beyond a time limit |
| Normally closed wiring | Use NC contacts for stop and trip signals so a broken wire reads as an active stop (fail-safe wiring) |
| Stuck-on detection | Fault if a one-shot sensor never changes over an expected interval |
| Impossible combination | Fault if both "open" and "closed" limit switches are TRUE |

**Example**

```iecst
// Both limit switches true at once is physically impossible: wiring or switch fault
Vlv01_LimitConflict := Vlv01_Open_Fb AND Vlv01_Closed_Fb;

// Neither limit true beyond travel time means the valve is stuck or switches have failed
Vlv01_TravelTmr(IN := NOT Vlv01_Open_Fb AND NOT Vlv01_Closed_Fb,
                PT := c_Vlv01_TravelTime);
Vlv01_TravelFault := Vlv01_TravelTmr.Q;

Vlv01_Fault := Vlv01_LimitConflict OR Vlv01_TravelFault;
```

#### Communication and HMI Data

Data from the network, an HMI, a recipe system, or another controller can be stale, out of range, or malformed.

| Check | Purpose |
| --- | --- |
| Heartbeat / watchdog counter | Detect a stalled partner |
| Quality or status word | Reject data flagged invalid by the source |
| Range clamping and rejection | Prevent an operator typo from reaching a setpoint |
| Enumeration validation | Reject mode values outside the defined set |
| Handshake and echo | Confirm a command was received correctly |
| Timeout on stale data | Revert to safe or last-known-valid values after loss |

**Example: heartbeat watchdog**

```iecst
// The partner increments Heartbeat_In every second. If it stops changing, comms is lost.
Hb_Changed := Heartbeat_In <> s_Heartbeat_Prev;
s_Heartbeat_Prev := Heartbeat_In;

Hb_Tmr(IN := NOT Hb_Changed, PT := c_Hb_Timeout);   // c_Hb_Timeout e.g. T#5S
Partner_CommsLost := Hb_Tmr.Q;

IF Partner_CommsLost THEN
    Remote_Setpoint_Used := Local_Safe_Setpoint;     // defined fallback
    Alm_PartnerComms := TRUE;
END_IF;
```

**Example: setpoint clamping with rejection**

```iecst
IF HMI_Speed_SP_Request >= c_Speed_Min AND HMI_Speed_SP_Request <= c_Speed_Max THEN
    Speed_SP := HMI_Speed_SP_Request;
    Speed_SP_Rejected := FALSE;
ELSE
    Speed_SP_Rejected := TRUE;      // keep previous valid setpoint, notify operator
END_IF;
```

### Command Verification: Command, Feedback, and Status

A defensive design separates what the program **asks for** from what the field device **reports**, and monitors the difference.

| Signal | Meaning | Example name |
| --- | --- | --- |
| Command | Output the program requests | `Pump01_Run_Cmd` |
| Feedback | Physical confirmation from the field | `Pump01_Contactor_Fb` |
| Status | Program's interpretation | `Pump01_Running_Sts` |

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: Run command and permissives OK
    Starting --> Running: Feedback true within timeout
    Starting --> Faulted: Feedback timeout
    Running --> Stopping: Run command removed
    Running --> Faulted: Feedback lost while commanded
    Stopping --> Stopped: Feedback false
    Stopping --> Faulted: Feedback stays true (stuck contactor)
    Faulted --> Stopped: Cause cleared and reset
```

**Example**

```iecst
FUNCTION_BLOCK FB_MotorDefensive
VAR_INPUT
    i_Cmd_Run       : BOOL;   // Request to run
    i_Ok_Permissive : BOOL;   // All permissives satisfied
    i_Fb_Running    : BOOL;   // Contactor auxiliary feedback
    i_Cmd_Reset     : BOOL;   // Fault reset request (rising edge expected)
END_VAR
VAR_OUTPUT
    o_Do_Run        : BOOL;   // Output to contactor
    o_Sts_Running   : BOOL;
    o_Fault_NoStart : BOOL;   // No feedback after start command
    o_Fault_Stuck   : BOOL;   // Feedback present with no command
    o_Fault_Lost    : BOOL;   // Feedback dropped while running
END_VAR
VAR
    s_StartTmr      : TON;
    s_StopTmr       : TON;
    s_ResetTrig     : R_TRIG;
    s_Latched       : BOOL;
    s_WasRunning    : BOOL;
END_VAR
VAR CONSTANT
    c_StartTimeout  : TIME := T#3S;   // Time allowed to prove running
    c_StopTimeout   : TIME := T#3S;   // Time allowed to prove stopped
END_VAR

s_ResetTrig(CLK := i_Cmd_Reset);

// Output allowed only if requested, permissive, and no latched fault
o_Do_Run := i_Cmd_Run AND i_Ok_Permissive AND NOT s_Latched;

// Did not start
s_StartTmr(IN := o_Do_Run AND NOT i_Fb_Running, PT := c_StartTimeout);
// Will not stop
s_StopTmr(IN := NOT o_Do_Run AND i_Fb_Running, PT := c_StopTimeout);

IF s_StartTmr.Q THEN o_Fault_NoStart := TRUE; s_Latched := TRUE; END_IF;
IF s_StopTmr.Q  THEN o_Fault_Stuck   := TRUE; s_Latched := TRUE; END_IF;

// Lost feedback while previously running and still commanded
IF s_WasRunning AND o_Do_Run AND NOT i_Fb_Running AND NOT s_StartTmr.Q THEN
    o_Fault_Lost := TRUE; s_Latched := TRUE;
END_IF;
s_WasRunning := o_Do_Run AND i_Fb_Running;

// Reset: only on a rising edge, only when the run request is absent
IF s_ResetTrig.Q AND NOT i_Cmd_Run THEN
    s_Latched := FALSE;
    o_Fault_NoStart := FALSE;
    o_Fault_Stuck := FALSE;
    o_Fault_Lost := FALSE;
END_IF;

o_Sts_Running := o_Do_Run AND i_Fb_Running;
END_FUNCTION_BLOCK
```

Requiring `NOT i_Cmd_Run` at reset time prevents a reset from causing an immediate restart. The operator must remove and re-issue the run request, which implements the "no unexpected restart" principle.

### Interlocks and Permissives

A **permissive** is a condition that must be true before an action may begin. An **interlock** is a condition that stops or prevents an action when it becomes true or false. Both should be explicit and named.

| Practice | Rationale |
| --- | --- |
| Build the permissive from named intermediate conditions | Readable and monitorable online |
| Use **proven** states (feedback), not commanded states | A commanded valve may not have moved |
| Drop the output immediately when an interlock is lost | Do not wait for the next sequence step |
| Treat loss of a permissive as a stop, not a pause | Prevent restart on regain |
| Keep interlock logic in one place per piece of equipment | One place to audit |
| Make bypasses explicit, time-limited, annunciated, and access-controlled | Prevent hidden permanent defeats |

**Example**

```iecst
Pump01_Suction_Open_Proven := Suction_Vlv_Open_Fb AND NOT Suction_Vlv_Fault;
Pump01_NotDryRun           := Tank01_Level_Quality_Good AND NOT Tank01_Level_LoLo;
Pump01_Motor_Ready         := Pump01_Breaker_Closed_Fb AND NOT Pump01_Overload_Fb;

Pump01_Permissive := Pump01_Suction_Open_Proven
                     AND Pump01_NotDryRun
                     AND Pump01_Motor_Ready
                     AND EStop_Healthy;
```

Notice that `Tank01_Level_Quality_Good` is part of the dry-run protection: a failed level transmitter must not be treated as "level is fine."

#### Bypass Handling

A bypass of an interlock is sometimes needed for maintenance or commissioning. Defensive design makes it hard to leave in place by accident.

| Control | Purpose |
| --- | --- |
| Bypass requires a deliberate, access-controlled action | Prevent accidental use |
| Bypass is time-limited and auto-expires | Prevent permanent defeats |
| Active bypass raises a persistent alarm and appears on the operator display | Visibility |
| Bypass events are logged | Audit trail |
| Safety-rated interlocks are not bypassable in software | Per the safety design |

### Initialization, First Scan, and Power-Up Behavior

The state of the controller after power restoration, a mode change from Program to Run, or a download is a frequent source of unexpected behavior.

| Concern | Defensive practice |
| --- | --- |
| Retentive variables | Retain only what must persist (totals, recipes, configuration). Do not retain run commands or sequence-active bits unless the process requires it |
| Non-retentive variables | Initialized to defined values at power-up |
| Sequence state | Start in a defined idle state after restart, or use a documented recovery strategy |
| One-shot and edge bits | Initialize so a TRUE input at power-up does not produce a false edge |
| Timers | Be aware that their accumulated values may or may not survive power loss, depending on platform and retention settings |
| Outputs | Remain in the safe state until initialization completes |
| First-scan flag | Used to run a one-time initialization routine |
| Download or online edit | Behavior of outputs during a download or edit mode transition depends on the platform and module settings |

**Example**

```iecst
// First-scan initialization (the first-scan flag name and mechanism are platform-specific)
IF FirstScan THEN
    Seq_Step          := E_Step.Idle;
    Pump01_Run_Req    := FALSE;
    Conv01_Run_Req    := FALSE;
    Alarm_Latches_Init := TRUE;
    Cfg_Valid         := FALSE;     // force configuration revalidation
END_IF;

// Block outputs until initialization and configuration validation complete
Outputs_Enabled := NOT FirstScan AND Cfg_Valid AND Init_Complete;
Pump01_Run_Cmd  := Pump01_Run_Req AND Outputs_Enabled;
```

The mechanism for detecting the first scan (a system bit, a system function, or a one-time constructed flag) differs between platforms.

### Safe Handling of Numeric Operations

| Hazard | Defensive technique |
| --- | --- |
| Division by zero | Guard divisor, or restructure to avoid division |
| Overflow and underflow | Use wider types, or clamp intermediate results |
| Integer truncation | Use explicit conversion, and know the target range |
| Exact `REAL` equality | Use a tolerance: $|a-b| < \epsilon$ |
| `REAL` special values (NaN, infinity) | Check validity before use, where the platform exposes it |
| Signed and unsigned mixing | Convert explicitly |
| Unit mixing | Carry units in names and convert at boundaries |
| Accumulator rollover (counters, timers) | Use a type wide enough for the service life, or handle rollover |

**Example**

```iecst
// Avoid divide by zero by restructuring a comparison
AtSpeed := Speed_PV > c_AtSpeedFraction * Speed_SP;       // no division

// Guarded division where division is unavoidable
IF ABS(Flow_Total) > c_MinFlowForRatio THEN
    Ratio := Flow_A / Flow_Total;
    Ratio_Valid := TRUE;
ELSE
    Ratio_Valid := FALSE;
END_IF;

// Tolerance comparison for REAL
AtTarget := ABS(Position_PV - Position_SP) < c_PositionTolerance;

// Clamp to protect an intermediate result
Scaled := LIMIT(c_Out_Min, Raw_Calc, c_Out_Max);
```

A tolerance comparison for a control deadband should also consider hysteresis to avoid chattering between states. The tolerance in the formula above is $\epsilon$ = `c_PositionTolerance`, a named constant chosen from the instrument resolution and process requirement.

### Array, Index, and Loop Safety

| Hazard | Defensive technique |
| --- | --- |
| Index out of range | Validate or clamp the index before use |
| Unbounded loop | Bound iterations; avoid loops that wait on a condition |
| Long loop in a fast task | Spread work over several scans; bound execution time |
| Off-by-one in arrays | Use declared bounds constants, not literals |
| Pointer-style or indirect access | Avoid where possible; validate where necessary |

**Example**

```iecst
VAR CONSTANT
    c_NumPumps : INT := 6;
END_VAR
VAR
    Pump_Run_Cmd : ARRAY[1..6] OF BOOL;
END_VAR

// Validate the index before use
IF Selected_Pump >= 1 AND Selected_Pump <= c_NumPumps THEN
    Pump_Run_Cmd[Selected_Pump] := Run_Request;
    Index_Error := FALSE;
ELSE
    Index_Error := TRUE;            // do not write; raise a diagnostic
END_IF;

// Bounded loop
FOR i := 1 TO c_NumPumps DO
    IF Pump_Fault[i] THEN
        Any_Pump_Fault := TRUE;
    END_IF;
END_FOR;
```

An array index outside its bounds can raise a major controller fault or corrupt unrelated memory, depending on the platform and settings.

### State Machine and Sequence Robustness

| Practice | Description |
| --- | --- |
| Handle every state value | Include an `ELSE` branch in a `CASE` to catch invalid states |
| Use enumerations, not raw integers | Prevent invalid states and improve readability |
| Define abort, hold, and reset paths from every state | Provide a route out of any state |
| Add step timeouts | Detect stuck steps |
| Verify outcomes before advancing | Advance on proven feedback, not on commands |
| One writer of the state variable | Avoid conflicting state changes |
| Defined recovery after restart | Resume safely or return to idle |
| Log the last state and reason for a fault | Aid troubleshooting |

**Example**

```iecst
CASE Seq_Step OF
    E_Step.Idle:
        IF Start_Req AND Seq_Permissive THEN
            Seq_Step := E_Step.Filling;
        END_IF;

    E_Step.Filling:
        Fill_Vlv_Cmd := TRUE;
        IF Tank_Level_Quality_Good AND Tank_Level_PV >= c_Level_Full THEN
            Fill_Vlv_Cmd := FALSE;
            Seq_Step := E_Step.Mixing;
        ELSIF StepTmr.Q THEN                      // timeout
            Seq_Fault_Code := E_Fault.FillTimeout;
            Seq_Step := E_Step.Faulted;
        ELSIF Abort_Req OR NOT Seq_Permissive THEN
            Seq_Step := E_Step.Aborting;
        END_IF;

    E_Step.Mixing:
        // ...
        ;

    E_Step.Aborting:
        Fill_Vlv_Cmd := FALSE;
        Mixer_Cmd := FALSE;
        Seq_Step := E_Step.Idle;

    E_Step.Faulted:
        Fill_Vlv_Cmd := FALSE;
        Mixer_Cmd := FALSE;
        IF Reset_Req AND Fault_Cleared THEN
            Seq_Step := E_Step.Idle;
        END_IF;

    ELSE
        // Invalid step value: treat as a fault
        Seq_Fault_Code := E_Fault.InvalidState;
        Seq_Step := E_Step.Faulted;
END_CASE;
```

### Fault Handling Architecture

A consistent fault model keeps defensive code manageable across a large program.

```mermaid
flowchart LR
    D["Detection (timeouts, range, plausibility, diagnostics)"] --> C["Classification (severity, category)"]
    C --> R["Response (trip, hold, degrade, warn)"]
    R --> L["Latching and annunciation (alarm, status, event log)"]
    L --> RS["Reset (deliberate, conditions verified)"]
    RS --> RC["Recovery (idle, fresh start command)"]
```

| Fault class | Typical response | Example |
| --- | --- | --- |
| Critical | Trip to safe state, latch, require investigation | Overpressure, loss of flame |
| Major | Stop affected equipment, latch, alarm | Motor feedback timeout |
| Degraded | Continue with a fallback, alarm | One of two redundant sensors failed |
| Warning | Continue, alarm | Maintenance counter due |
| Information | Log only | Mode change |

**Fault design rules**

1. **Latch** significant faults so a momentary condition cannot self-clear and hide a problem.
2. Require a **deliberate reset** by an authorized operator, and verify the cause has cleared before allowing it.
3. **Do not restart automatically** after a latched fault unless the specification explicitly allows it.
4. Give every fault a **unique code and a descriptive text** so troubleshooting does not depend on memory.
5. Keep a **first-out indication** for cascading faults so the root cause is visible, not just the last alarm.
6. Record fault events with a timestamp in the controller, the HMI, or a historian.

**Example: fault code aggregation**

```iecst
TYPE E_Fault :
(
    None          := 0,
    FillTimeout   := 10,
    DrainTimeout  := 11,
    LevelBadQual  := 20,
    PumpFbLost    := 30,
    InvalidState  := 99
);
END_TYPE

// First-out: record the first fault only, until reset
IF Fault_Active AND Fault_FirstOut = E_Fault.None THEN
    Fault_FirstOut := Fault_Current;
    Fault_FirstOut_Time := Current_Time;
END_IF;

IF Reset_Rising AND NOT Fault_Active THEN
    Fault_FirstOut := E_Fault.None;
END_IF;
```

### Defensive Handling of Overrides, Forces, and Manual Modes

| Concern | Defensive practice |
| --- | --- |
| Forced I/O | Forces override program logic and can defeat protections. Detect and annunciate active forces where the platform allows it, and have a procedure for authorizing and removing them |
| Manual mode | Keep safety interlocks active in manual mode, and limit manual outputs to safe ranges |
| Mode changes | Define the transition behavior, and do not carry commands across a mode change |
| Simulation mode | Make simulated values obvious to the operator, and prevent simulation mode from being active on a live process unnoticed |
| Operator overrides | Require authorization, time limits, and logging |
| Maintenance bypass | See Bypass Handling |

### Watchdogs and Controller Health

| Mechanism | Purpose |
| --- | --- |
| Scan-time watchdog | Detects a program that exceeds its allowed execution time (controller-configured; behavior on expiry varies by platform) |
| Task overrun detection | Identifies tasks that cannot complete within their period |
| Heartbeat to a supervisor | Lets a partner system or a safety relay detect a hung controller |
| Redundancy health | Monitors the state of a redundant partner controller |
| Diagnostic data | Reads module, rack, and network status into the program for use in logic and alarms |
| Battery, memory, and power status | Alarms on degraded controller health |

**Example: outbound heartbeat**

```iecst
// Toggle once per second, so a supervisor can detect a stalled controller
Hb_Tmr(IN := NOT Hb_Tmr.Q, PT := T#1S);
IF Hb_Tmr.Q THEN
    Heartbeat_Out := NOT Heartbeat_Out;
END_IF;
```

A heartbeat generated inside the same routine that has hung will also stop, which is the desired effect. A heartbeat in a separate, always-running task may continue even if the main process logic has stalled, so place it where it reflects the health of the logic it represents.

### Defensive Design of Reusable Blocks

Blocks reused across many machines should protect themselves from bad callers.

| Practice | Description |
| --- | --- |
| Validate parameters at the start | Reject out-of-range or inconsistent configuration |
| Provide a configuration-valid output | Tell the caller when parameters are rejected |
| Default to the safe behavior | Unconnected inputs should leave the block in a safe state |
| Document the contract | State preconditions, postconditions, and assumptions in the header |
| Avoid hidden dependencies on global data | Pass dependencies through the interface |
| Make error outputs explicit | A status code, not silence |
| Call once per scan | Document and enforce a single call per scan where state is kept internally |

**Example**

```iecst
// Parameter validation inside a block
Cfg_Valid := (i_TravelTime > T#0S)
             AND (i_TravelTime <= c_MaxTravelTime)
             AND (i_Hi_Limit > i_Lo_Limit);

IF NOT Cfg_Valid THEN
    o_Do_Open := FALSE;          // safe output
    o_Sts_ConfigError := TRUE;   // visible error
    RETURN;                      // skip normal logic (where the language supports RETURN)
END_IF;
```

Where a platform provides **default values for unconnected inputs**, choose block defaults so that an unconnected input results in the safe behavior.

### Hardwired and Independent Protection

Defensive software logic is one layer. It must not be the only protection for hazards that a risk assessment says need independent protection.

| Layer | Examples |
| --- | --- |
| Inherent design | Spring-return fail-safe actuators, mechanical stops |
| Basic process control (PLC logic) | Defensive checks, interlocks, alarms |
| Independent protection | Hardwired trips, relief valves, mechanical guards, independent level switches |
| Safety instrumented systems | Certified safety controllers and devices designed to a functional safety standard |
| Operator response | Alarms and procedures |

```mermaid
flowchart TB
    H["Hazard"] --> L1["Layer 1: Inherent design (fail-safe actuators, mechanical limits)"]
    L1 --> L2["Layer 2: Basic control (defensive PLC logic and alarms)"]
    L2 --> L3["Layer 3: Independent protection (hardwired trips, relief devices)"]
    L3 --> L4["Layer 4: Safety instrumented system (certified, SIL-rated where required)"]
    L4 --> L5["Layer 5: Operator and emergency response"]
```

Safety functions that require a specified integrity level must be implemented and validated under the applicable standards (for example IEC 61508, IEC 61511, IEC 62061, ISO 13849) using suitable certified hardware and software. Standard PLC code, however defensive, is not a substitute.

### Defensive Programming and the Development Process

| Practice | Contribution |
| --- | --- |
| Written coding standard with defensive rules | Makes defensive patterns consistent |
| Library of tested defensive blocks (motor, valve, analog input) | Reuse proven behavior |
| Code review with a fault-focused checklist | Catches missing safe states and handlers |
| Static analysis | Detects multiple writers, unbounded loops, unguarded divisions |
| Fault-injection testing in simulation | Verifies behavior under sensor, comms, and feedback failures |
| FAT and SAT failure tests | Verifies safe states on the real equipment |
| Failure Modes and Effects Analysis (FMEA) or similar | Systematically identifies failures to defend against |
| Hazard and operability study (HAZOP) outputs | Source of required interlocks and responses |
| Version control and change management | Prevents unreviewed edits from weakening protections |

#### Fault-Injection Test Matrix

**Example**

| # | Fault injected | Expected response | Pass |
| --- | --- | --- | --- |
| 1 | Disconnect level transmitter (current below 3.6 mA) | Quality bad, alarm, inlet valve closes, pump stops | ☐ |
| 2 | Force contactor feedback FALSE while running | Feedback-lost fault, motor output off, latched | ☐ |
| 3 | Hold contactor feedback TRUE after stop command | Stuck-contactor fault, alarm | ☐ |
| 4 | Stop partner heartbeat | Comms-lost alarm, fallback setpoint | ☐ |
| 5 | HMI writes setpoint above maximum | Value rejected, previous setpoint retained, operator message | ☐ |
| 6 | Cycle controller power during Filling step | Outputs off, sequence returns to Idle, no automatic restart | ☐ |
| 7 | Reset fault while run command still present | Reset refused until run request removed | ☐ |
| 8 | Write invalid step value to sequence state | Invalid-state fault, outputs off | ☐ |
| 9 | Open both limit switches simultaneously | Limit-conflict fault | ☐ |
| 10 | Set array index out of range | Write rejected, diagnostic raised | ☐ |

Run such tests in simulation first, and on the real machine only under an approved procedure, because fault injection on live equipment can itself be hazardous.

### Balancing Defensiveness and Complexity

Over-defensive code can become a hazard of its own.

| Risk | Description | Mitigation |
| --- | --- | --- |
| Excess complexity | Many checks make logic hard to review | Standard blocks that encapsulate the checks |
| Nuisance trips | Overly tight limits stop the process unnecessarily | Calibrate thresholds, add debounce and hysteresis |
| Alarm floods | Every check raises an alarm | Rationalize alarms (priorities, suppression of consequential alarms) |
| Hidden dead code | Defensive branches never tested | Fault-injection testing |
| Masked root cause | Silent fallbacks hide a failing sensor | Always annunciate when a fallback is active |
| False confidence | Belief that software defenses replace safety systems | Respect layers of protection |
| Scan-time cost | Many checks add execution time | Measure scan time; optimize where needed |

[Inference] The best balance is generally achieved by concentrating defensive checks in a small number of well-tested library blocks (input conditioning, device control, communication monitoring) so that each application program inherits them without repeating the logic.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Trusting a raw analog value | Wire break reads as a valid low level | Range check and quality flag |
| Using commanded state as proof | Device may not have moved | Use feedback and a timeout |
| Fault bits that self-clear | Problems vanish before anyone sees them | Latch and require reset |
| Reset that restarts equipment | Unexpected motion | Require removal and re-issue of the run command |
| Retained run commands | Equipment restarts after power return | Non-retentive run bits; fresh start required |
| `CASE` with no `ELSE` | Invalid state undetected | Handle invalid values as faults |
| Multiple writers to an output | Unpredictable last-write wins | Single owner per output |
| Unbounded or long loops | Watchdog fault, scan overrun | Bound iterations |
| Unvalidated HMI entries | Typo reaches the process | Range checks and rejection |
| Silent fallback to last value | Hidden failed instrument | Annunciate and limit duration |
| Bypass with no expiry or alarm | Permanent defeat of protection | Time-limited, annunciated bypass |
| Forces left in place | Logic defeated unnoticed | Detect and annunciate forces; procedure to remove |
| NO wiring on stop circuits | Broken wire is not detected | Use NC fail-safe wiring |
| Relying on software alone for high-consequence hazards | Single layer of protection | Independent hardwired or certified safety layers |
| Defensive logic never tested | Unknown actual behavior | Fault-injection testing |
| Copy-paste of checks into every program | Inconsistent, hard to maintain | Library blocks |

### Review Checklist

- [ ] Is the safe state of every output defined, documented, and implemented, including controller stop and module fault actions?
- [ ] Are analog inputs range-checked, with quality flags and defined responses to wire break and over-range?
- [ ] Are redundant signals compared, and are impossible digital combinations detected?
- [ ] Are HMI, recipe, and communication values validated before use?
- [ ] Is every commanded action verified against feedback within a timeout?
- [ ] Are stop and trip signals wired and logic-handled in a fail-safe way?
- [ ] Are permissives built from proven states, and does loss of a permissive stop the equipment?
- [ ] Are faults latched, annunciated, and reset only by a deliberate action that does not cause a restart?
- [ ] Is power-up and first-scan behavior defined, with retention used intentionally?
- [ ] Are divisions, array indexes, loops, and `REAL` comparisons protected?
- [ ] Do state machines handle invalid states, timeouts, abort paths, and restart recovery?
- [ ] Is each output written from only one place?
- [ ] Are bypasses, forces, and simulation modes controlled and visible?
- [ ] Do reusable blocks validate their parameters and default to safe behavior?
- [ ] Is the software protection complemented by hardwired or certified safety layers where the risk assessment requires them?
- [ ] Has fault-injection testing been performed, with results recorded?
- [ ] Are thresholds tuned to avoid nuisance trips and alarm floods?

**Conclusion**

Defensive programming for PLCs is the discipline of designing control logic around the assumption that things will go wrong. Its core techniques are consistent: define a safe state for every output, validate every input and parameter at the boundary, verify commands against feedback with timeouts, build interlocks from proven conditions, latch and annunciate faults with deliberate and non-restarting reset, define power-up and first-scan behavior, protect numeric operations and array access, and make state machines handle invalid states and stalls. These practices are most effective and most maintainable when concentrated in tested library blocks and enforced through coding standards, code review, static analysis, and fault-injection testing. Defensive software is one layer in a layered protection design and does not replace hardwired protection or certified safety systems where a risk assessment calls for them. Because instruction behavior, retention, module fault actions, and diagnostic features vary by vendor, platform, and firmware, confirm each behavior in your platform documentation and prove it by testing before relying on it in a live system.

**Related Topics**

- Fault and Alarm Handling Design
- Interlocks, Permissives, and Bypass Management
- Analog Signal Conditioning and Validation
- State Machine and Sequence Design
- Power-Up, Restart, and Recovery Strategies
- Redundancy and High-Availability Controller Architectures
- Functional Safety Fundamentals (IEC 61508, IEC 61511, ISO 13849)
- Fault-Injection Testing and Simulation
- Failure Modes and Effects Analysis (FMEA) and HAZOP for Control Systems
- Static Analysis and Linting for PLC Code
- Code Review Practices
- Reusable Function Block and Add-On Instruction Library Design