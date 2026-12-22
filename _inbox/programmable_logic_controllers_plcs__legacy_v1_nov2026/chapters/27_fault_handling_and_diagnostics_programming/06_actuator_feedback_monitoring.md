## Actuator Feedback Monitoring


### Overview

**Actuator feedback monitoring** is the practice of comparing what a PLC *commands* an actuator to do with what the actuator *reports* it is actually doing, and raising a diagnostic when the two disagree. Actuators include motor contactors, variable frequency drives (VFDs), solenoid valves, pneumatic cylinders, motorized valves, dampers, servo axes and heaters.

A PLC output only drives a coil, relay or analog signal. It has no inherent knowledge that the contactor closed, the valve moved, or the cylinder extended. Feedback monitoring closes this gap by evaluating:

- **Command**: the output state or setpoint written by the program.
- **Feedback**: an input that reflects the actuator's real state (auxiliary contact, limit switch, proximity sensor, position transmitter, speed signal, current measurement, drive status word).
- **Expected relationship**: the logical or time-based rule linking command and feedback, including allowed transition time.

**Key Points**

- Every commanded transition has a **travel/response time**; feedback must confirm it within a supervised time window.
- Monitor **both** directions: failure to act on command and **uncommanded** change.
- Detect **impossible feedback combinations** (for example both end positions active).
- Use **qualification delays** so normal transit does not cause nuisance faults.
- Latch faults, annunciate them with specific codes, and define a **fail action**.
- Feedback monitoring proves the actuator responded; it does not prove the *process* effect (flow, pressure, temperature). Combine with process-level plausibility checks where needed.
- Standard PLC monitoring logic does not replace a certified safety function. Safety-rated actuator monitoring requires safety-rated hardware and logic.

---

### Command-Feedback Principle

The core relationship is a **supervision timer** started by a command change:

$$\text{Fault if: } \left(\text{Feedback} \ne \text{Expected(Command)}\right) \text{ persists for } t > T_{supervision}$$

The supervision time must exceed the actuator's worst-case legitimate response, plus margin:

$$T_{supervision} \ge k \cdot T_{response,max} + T_{scan} + T_{io}$$

where $T_{response,max}$ is the longest legitimate response (for example valve stroke time at low temperature or low air pressure), $T_{scan}$ is the PLC cycle time, $T_{io}$ is I/O and fieldbus update latency, and $k$ is a margin factor (commonly 1.2 to 2, [Inference: engineering rule of thumb, not a standardized value]).

```mermaid
flowchart TD
    A["PLC command output"] --> B["Actuator: contactor, valve, cylinder, drive"]
    B --> C["Feedback device: aux contact, limit switch, sensor, status word"]
    C --> D["Feedback input to PLC"]
    A --> E["Expected-state logic"]
    D --> F["Comparator with supervision timer"]
    E --> F
    F --> G{"Match within allowed time?"}
    G -->|Yes| H["Healthy: status OK"]
    G -->|No| I["Qualified fault: latch, code, alarm"]
    I --> J["Fail action: stop, safe state, retry, alternate path"]
```

---

### Feedback Types and What They Prove

| Feedback type | Typical device | What it proves | What it does not prove |
| --- | --- | --- | --- |
| Contactor auxiliary contact | Mirror or aux contact block | Contactor armature moved | Motor is turning, load is connected, overload is fine |
| Overload / protective device status | Thermal overload, motor protection circuit breaker | Protection device is not tripped | Motor is running |
| Run / ready from drive | VFD digital output or fieldbus status word | Drive reports running or fault state | Shaft is turning at speed under load |
| Speed feedback | Encoder, tachometer, proximity pulse counting | Rotation, direction, speed | Torque transmitted to the process |
| Motor current | Current transformer, drive current signal | Electrical load present | Mechanical coupling intact (belt or coupling may be broken) |
| Limit switches | Mechanical or inductive end switches | Mechanism reached an end position | Intermediate position, sealing quality |
| Proximity/magnetic sensors | Reed switches on cylinders | Piston at a stroke end | Force applied, load moved |
| Position transmitter | Potentiometer, LVDT, 4-20 mA positioner feedback | Continuous position | Process flow through valve |
| Torque switch | Valve actuator torque switch | Torque limit reached | Valve fully seated |
| Process variable | Flow, pressure, level, temperature | Process effect occurred | Which element caused a deviation |

**Feedback hierarchy:** The closer the feedback is to the actual mechanical or process effect, the stronger the diagnostic. An auxiliary contact only proves the contactor; a speed sensor on the driven shaft proves the motor, coupling and load rotation.

---

### Feedback Fault Taxonomy

| Fault | Condition | Likely causes |
| --- | --- | --- |
| **Failure to start / move** | Commanded ON, feedback not ON after $T_{sup}$ | Open control circuit, blown fuse, tripped overload, failed coil, jammed mechanism, loss of air or hydraulic supply |
| **Failure to stop / return** | Commanded OFF, feedback still ON after $T_{sup}$ | Welded contactor, stuck valve spool, jammed mechanism, failed spring return |
| **Uncommanded start / movement** | Feedback ON while command OFF, no valid manual path | Manual override, welded contact, wiring short, external control source, leakage past valve |
| **Spurious drop-out** | Feedback lost while command still ON | Overload trip, supply loss, contact chatter, mechanical failure, power dip |
| **Impossible combination** | Mutually exclusive feedbacks both active | Sensor misadjusted, wiring short, switch failure |
| **No state (undefined position)** | Neither end position active outside the allowed travel window | Mechanism stalled mid-travel, sensor missing |
| **Slow response** | Feedback arrives but later than the nominal time | Wear, low supply pressure, contamination, cold fluid, degraded motor |
| **Fast response** | Feedback arrives much earlier than expected | Bypassed or mis-set sensor, wrong feedback wired |
| **Feedback stuck** | Feedback never changes in any state | Failed sensor, broken wire, wrong terminal |
| **Intermittent feedback** | Feedback chatters or flickers | Loose connection, vibration, marginal sensor |
| **Reversed feedback polarity** | Feedback inverted relative to expectation | Wiring or configuration error (NC wired instead of NO) |

---

### Monitoring Patterns for Common Actuators

#### Motor Starter (Contactor with Auxiliary Contact)

Rules:

1. **Start supervision:** command ON and aux contact not ON for $T_{start}$ → "failed to start".
2. **Stop supervision:** command OFF and aux contact still ON for $T_{stop}$ → "failed to stop" (suspect welded contactor).
3. **Run supervision:** aux contact drops while command ON (after the start window) → "unexpected stop".
4. **Uncommanded run:** aux contact ON while command OFF and no authorized local control → "uncommanded run".
5. **Overload status:** overload trip input active → distinct "protection tripped" fault, since it has a different cause and reaction than a starter fault.

A **mirror contact** (mechanically linked to the main contacts) gives much stronger detection of a welded main contact than an ordinary auxiliary contact. Use a mirror contact where welded-contact detection matters.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: command ON
    Starting --> Running: feedback ON within T_start
    Starting --> FaultNoStart: timeout, no feedback
    Running --> Stopping: command OFF
    Running --> FaultUnexpectedStop: feedback lost while commanded
    Stopping --> Stopped: feedback OFF within T_stop
    Stopping --> FaultNoStop: timeout, feedback still ON
    Stopped --> FaultUncommanded: feedback ON without command
    FaultNoStart --> Stopped: reset and healthy
    FaultUnexpectedStop --> Stopped: reset and healthy
    FaultNoStop --> Stopped: reset and healthy
    FaultUncommanded --> Stopped: reset and healthy
```

#### Variable Frequency Drive

Beyond contactor-style checks, drives offer rich feedback:

- **Status word bits:** ready, running, fault, at-speed (speed reached reference), direction, warning. Monitor the *drive's own fault* separately from the *PLC-detected command-feedback mismatch*.
- **Speed reference vs. actual speed:** deviation beyond tolerance for a delay indicates overload, stall, or drive limit.
- **Current and torque:** high current with low speed suggests a stall or mechanical jam; low current with commanded high speed suggests a broken belt or coupling or loss of load.
- **Fieldbus health:** a drive that stops updating its status word must be treated as bad-quality feedback, not as "healthy".

Speed deviation check:

$$\left|n_{ref} - n_{act}\right| > \Delta n_{max} \quad \text{for} \quad t > T_{dev}, \quad \text{outside the acceleration window}$$

A ramp-aware reference (the drive's internal ramped setpoint, if exposed) gives better results than comparing the raw setpoint with actual speed during acceleration.

**Mechanical power plausibility:** Current and speed can be compared against an expected envelope. For a pump or fan, shaft power rises with speed (approximately with the cube of speed under affinity laws), so a motor commanded to high speed that shows minimal current suggests lost load.

$$P_{shaft} \propto n^3 \quad \text{(centrifugal loads, [Inference: idealized affinity-law behavior])}$$

#### On/Off Valve (Single or Double Acting, with Limit Switches)

Valves commonly have an **open** limit switch (ZSO) and a **closed** limit switch (ZSC). Expected feedback by state:

| State | ZSO | ZSC | Interpretation |
| --- | --- | --- | --- |
| Fully open | 1 | 0 | Valid |
| Fully closed | 0 | 1 | Valid |
| In transit | 0 | 0 | Valid only during travel time |
| Both active | 1 | 1 | **Impossible**, sensor or wiring fault |
| Neither, travel time exceeded | 0 | 0 | Stuck mid-travel or sensors failed |

Rules:

1. Both limit switches active → immediate fault.
2. Command OPEN: ZSO must become active within $T_{travel,open}$.
3. Command CLOSE: ZSC must become active within $T_{travel,close}$.
4. When the valve rests in the commanded position, the opposite limit must be inactive.
5. Leaving a rested end position without a command is an uncommanded movement.
6. Check that the *departing* limit switch drops soon after the command is issued; if the original limit stays active long after the command, the mechanism may not have started moving, or the sensor is stuck.

Single-solenoid spring-return valves usually have a defined fail position. Monitoring should reflect that: when the solenoid de-energizes (by command or power loss), the valve should return to its spring position within the expected time.

#### Pneumatic Cylinder

- Monitor the extended and retracted sensors with the same travel-time logic as valves.
- Compare the measured travel time against a **baseline**; progressive lengthening often signals wear, leakage, contamination or reduced air pressure, and is a good condition-monitoring indicator.
- Check for **both end sensors active** and for **uncommanded drift** (cylinder creeping off its end position, often from internal leakage or vertical load).
- Where clamping or gripping is involved, a pressure switch or analog pressure can prove the clamping force, since an end sensor alone shows only piston position.

Travel-time trending:

$$\Delta T_{travel\%} = \frac{T_{measured} - T_{baseline}}{T_{baseline}} \times 100\%$$

A warning threshold (for example above a configured percentage deviation) can be raised as a maintenance alert before it becomes a hard fault. The threshold value is process-specific and should be tuned from recorded data [Inference].

#### Modulating (Analog) Valve or Damper

- Compare **commanded position** to **position feedback**: deviation beyond tolerance for a delay indicates a stuck actuator, a failed positioner, or air supply loss.
- Allow for the actuator's rate of travel by using a **rate-limited command** as the reference for deviation (or by widening the tolerance during movement).
- Account for hysteresis, backlash and deadband; tolerance must exceed these or nuisance alarms result.
- Check feedback range validity (live-zero signal, wire break) before using it, so a broken feedback loop is not mistaken for a valve fault.

$$\left|u_{cmd} - u_{fb}\right| > \Delta_{tol} \quad \text{for} \quad t > T_{dev}$$

Typical deviations to distinguish:

| Pattern | Likely cause |
| --- | --- |
| Feedback never moves | Actuator stuck, no air or power, broken linkage |
| Feedback moves but lags far behind | Slow actuator, low supply pressure, restriction |
| Feedback tracks but with constant offset | Calibration or zero shift, linkage slip |
| Feedback oscillates around command | Positioner instability, hunting, sticking (stick-slip) |
| Feedback saturates at one end | Travel limit, mechanical stop, wrong scaling |

#### Heater or Other Process-Effect Actuators

Direct mechanical feedback is not always available. Use indirect proof:

- Heater contactor aux contact (proves switching).
- Heater current (proves element conduction; compare to expected current from rated power and voltage).
- Temperature rise rate (proves heat reached the process).

Expected steady current for a resistive heater:

$$I = \frac{P}{\sqrt{3}\,V_{LL}} \quad \text{(balanced three-phase load)}$$

Per-phase current imbalance can reveal a burnt-out element. Use measured values with tolerance bands, because supply voltage varies.

#### Servo and Motion Axes

Drives and motion controllers supply built-in monitoring:

- **Following error** (commanded vs. actual position) exceeding a window.
- **Torque or current limit** reached.
- **Position window / in-position** flag with timeout.
- **Homing and encoder fault** status.
- **Drive enable and ready** handshakes.

Use the motion controller's built-in monitoring and read its diagnostic codes into the PLC instead of rebuilding these checks with scan-based logic, since the drive's internal loop executes much faster than the PLC scan.

#### Brakes and Holding Devices

- Brake release command must be confirmed by a brake-released sensor before motion is enabled.
- Brake apply must be confirmed on stop; failure to apply is a hazardous fault.
- Motion starting against a brake that did not release, or a brake that fails to engage when stopped, should lead to a defined safe reaction.

For brakes on lifting and hazardous equipment, safety-rated monitoring is normally required.

---

### Handshake and Sequence-Level Monitoring

Feedback monitoring also applies to **sequences**: each step issues commands and waits for confirmations before proceeding.

**Step supervision pattern:**

1. Step entered, commands issued.
2. Transition condition = all feedbacks confirm.
3. A **step timer** supervises the maximum step duration.
4. Timeout produces a fault that **names the step and the missing confirmation**.

Including the *missing feedback name* in the fault message dramatically shortens troubleshooting. A generic "Step 12 timeout" tells maintenance little; "Step 12 timeout: waiting for ZSC-204 closed" tells them where to look.

**Interlock-style permissives:** Many actuators are only permitted to start when others are confirmed (for example the lubrication pump running before a main motor starts). The feedback of the prerequisite actuator is used as a permissive, and its loss during operation should trigger a defined stop reaction.

---

### Fault Qualification, Latching and Reaction

#### Qualification

- **Mismatch time:** a command-feedback disagreement is first a *suspect* condition. It becomes a *fault* only after the supervision time.
- **Hard feedback faults** (impossible combinations, drive fault bit) can be qualified immediately or with a very short delay.
- **Transition masking:** Do not evaluate steady-state rules during transitions. Mask the "uncommanded change" check for a short period after a command, and mask the "not in position" check during the travel window.
- **Startup masking:** On power-up or mode change, give feedbacks time to settle and for the program to initialize the expected state, so first-scan mismatches do not cause false faults.

#### Latching and Reset

Latch qualified faults so intermittent problems are not hidden. Resetting should require:

1. An explicit, edge-triggered reset command.
2. Feedback currently consistent with the commanded state (or the actuator in a safe, known state).
3. For hazardous actuators, a controlled restart sequence with operator confirmation.

Avoid **auto-reset without limit**. If auto-retry is used (for example retrying a valve move), define a retry count and a lockout so repeated attempts do not damage equipment.

#### Reaction Options

| Reaction | Description | Typical use |
| --- | --- | --- |
| Alarm only | Annunciate, continue operation | Non-critical or redundant actuators, warnings such as slow travel |
| Stop the actuator | De-energize the failed actuator | Failed-to-stop or unexpected motion on the actuator itself |
| Stop the sequence / machine cell | Halt dependent steps | Failed confirmation inside a process sequence |
| Drive to safe state | Close or open valves, stop energy sources | Hazard-relevant failure |
| Switch to standby unit | Start the redundant pump, valve or fan | Duty/standby arrangements |
| Retry with limit | Repeat the command a set number of times | Sticky mechanisms, transient jams |
| Degraded mode | Continue with limited function and clear indication | Partial loss where safe operation is still possible |

Choose reactions from the hazard and risk analysis, not for programming convenience. Some fault types (for example *failed-to-stop*, where the energy path may still be live) call for upstream isolation, since commanding the failed device off again does not help.

**Timing consideration:**

$$T_{detect} + T_{react} \le T_{process\ safety}$$

If the supervision time is long (for instance a slow valve stroke), confirm that the hazard cannot develop within the detection window. For fast hazards, the supervision strategy may need faster feedback (dedicated sensors) or a hardware protective layer.

---

### Reference Implementation in IEC 61131-3 Structured Text

The following is a vendor-neutral sketch. Syntax, enumeration access, timer behavior and data types differ between platforms (CODESYS-based systems, TIA Portal SCL, Studio 5000), and behavior may vary with scan-time configuration and firmware. Adapt to the target dialect.

#### Fault Code Bit Assignments (Motor Starter)

| Bit mask | Meaning |
| --- | --- |
| 16#0001 | Failed to start (no run feedback after command) |
| 16#0002 | Failed to stop (feedback present after stop command) |
| 16#0004 | Unexpected stop (feedback lost while commanded) |
| 16#0008 | Uncommanded run (feedback without command) |
| 16#0010 | Protection device tripped (overload or motor protection) |
| 16#0020 | Feedback input quality bad (for example fieldbus loss) |

#### Motor Starter Feedback Monitor

```iecst
FUNCTION_BLOCK FB_MotorFeedbackMonitor
VAR_INPUT
    xCmdRun         : BOOL;                  // output command to contactor
    xFbRun          : BOOL;                  // auxiliary or mirror contact
    xProtectionOK   : BOOL := TRUE;          // TRUE = overload or MPCB healthy
    xFbQualityGood  : BOOL := TRUE;          // FALSE if feedback input data invalid
    xLocalAllowed   : BOOL;                  // TRUE if a local manual start is legitimate
    tStartTime      : TIME := T#3s;
    tStopTime       : TIME := T#3s;
    tMask           : TIME := T#500ms;       // masking after command edge
    xReset          : BOOL;
END_VAR
VAR_OUTPUT
    xFault          : BOOL;
    wFaultCode      : WORD;
    xRunConfirmed   : BOOL;                  // healthy run state for sequence logic
END_VAR
VAR
    tonStart        : TON;
    tonStop         : TON;
    tonMaskOn       : TON;
    tonMaskOff      : TON;
    rtCmdOn         : R_TRIG;
    ftCmdOn         : F_TRIG;
    rtReset         : R_TRIG;
    wInst           : WORD;
    xUnmaskedOn     : BOOL;
    xUnmaskedOff    : BOOL;
END_VAR

rtCmdOn(CLK := xCmdRun);
ftCmdOn(CLK := xCmdRun);
rtReset(CLK := xReset);
wInst := 16#0000;

// ---- Masking windows after command edges ----
tonMaskOn (IN := xCmdRun,       PT := tMask);   // time since start command
tonMaskOff(IN := NOT xCmdRun,   PT := tMask);   // time since stop command
xUnmaskedOn  := tonMaskOn.Q;
xUnmaskedOff := tonMaskOff.Q;

// ---- Feedback quality ----
IF NOT xFbQualityGood THEN
    wInst := wInst OR 16#0020;
END_IF

// ---- Protection tripped ----
IF NOT xProtectionOK THEN
    wInst := wInst OR 16#0010;
END_IF

IF xFbQualityGood THEN
    // ---- Failed to start ----
    tonStart(IN := xCmdRun AND (NOT xFbRun), PT := tStartTime);
    IF tonStart.Q THEN
        wInst := wInst OR 16#0001;
    END_IF

    // ---- Failed to stop ----
    tonStop(IN := (NOT xCmdRun) AND xFbRun AND xUnmaskedOff, PT := tStopTime);
    IF tonStop.Q THEN
        wInst := wInst OR 16#0002;
    END_IF

    // ---- Unexpected stop: feedback lost after start window while still commanded ----
    IF xCmdRun AND xUnmaskedOn AND (NOT xFbRun) THEN
        wInst := wInst OR 16#0004;
    END_IF

    // ---- Uncommanded run ----
    IF (NOT xCmdRun) AND xFbRun AND xUnmaskedOff AND (NOT xLocalAllowed) THEN
        wInst := wInst OR 16#0008;
    END_IF
ELSE
    tonStart(IN := FALSE, PT := tStartTime);   // hold timers reset while data invalid
    tonStop (IN := FALSE, PT := tStopTime);
END_IF

// ---- Latch and reset ----
IF wInst <> 16#0000 THEN
    xFault     := TRUE;
    wFaultCode := wFaultCode OR wInst;
END_IF
IF rtReset.Q AND (wInst = 16#0000) THEN
    xFault     := FALSE;
    wFaultCode := 16#0000;
END_IF

// ---- Healthy running confirmation for sequences and permissives ----
xRunConfirmed := xCmdRun AND xFbRun AND xProtectionOK AND xFbQualityGood AND (NOT xFault);
```

Notes on this sketch:

- "Unexpected stop" is evaluated only after the masking window so the normal start transient does not trigger it, but the failed-to-start timer (which runs from the command) covers the earlier period.
- If the unexpected-stop condition is momentary, the latch captures it. A dropped contactor that re-closes would otherwise leave no trace.
- Latched faults should force the command off in the calling logic (or enter the chosen reaction), since this block only diagnoses.

#### Valve Feedback Monitor (Open/Closed Limit Switches)

```iecst
FUNCTION_BLOCK FB_ValveFeedbackMonitor
VAR_INPUT
    xCmdOpen        : BOOL;                  // TRUE = open command, FALSE = close command
    xLsOpen         : BOOL;
    xLsClosed       : BOOL;
    tTravelOpen     : TIME := T#8s;
    tTravelClose    : TIME := T#8s;
    tMask           : TIME := T#1s;          // after a command change, ignore uncommanded-move check
    xReset          : BOOL;
END_VAR
VAR_OUTPUT
    xFault          : BOOL;
    wFaultCode      : WORD;
    xIsOpen         : BOOL;
    xIsClosed       : BOOL;
    xInTransit      : BOOL;
END_VAR
VAR
    tonOpen         : TON;
    tonClose        : TON;
    tonMask         : TON;
    rtCmdChange     : R_TRIG;
    ftCmdChange     : F_TRIG;
    xCmdChanged     : BOOL;
    rtReset         : R_TRIG;
    wInst           : WORD;
END_VAR

rtCmdChange(CLK := xCmdOpen);
ftCmdChange(CLK := xCmdOpen);
xCmdChanged := rtCmdChange.Q OR ftCmdChange.Q;
rtReset(CLK := xReset);
wInst := 16#0000;

// ---- Mask window restarts on every command change ----
tonMask(IN := (NOT xCmdChanged) AND (tonMask.Q OR NOT tonMask.Q), PT := tMask);
// Simplified masking: a retriggered TON is shown for clarity; platform timer semantics vary.

// ---- Impossible combination ----
IF xLsOpen AND xLsClosed THEN
    wInst := wInst OR 16#0001;
END_IF

// ---- Travel supervision ----
tonOpen (IN := xCmdOpen       AND (NOT xLsOpen),   PT := tTravelOpen);
tonClose(IN := (NOT xCmdOpen) AND (NOT xLsClosed), PT := tTravelClose);
IF tonOpen.Q  THEN wInst := wInst OR 16#0002; END_IF   // failed to open
IF tonClose.Q THEN wInst := wInst OR 16#0004; END_IF   // failed to close

// ---- Uncommanded movement: opposite end position active against command (after mask) ----
IF (NOT xCmdChanged) AND tonMask.Q THEN
    IF xCmdOpen AND xLsClosed AND (NOT xLsOpen) AND (tonOpen.ET > T#0s) THEN
        // still in the closed position while opening is being supervised: covered by travel check
        ;
    END_IF
END_IF

// ---- Latch and reset ----
IF wInst <> 16#0000 THEN
    xFault     := TRUE;
    wFaultCode := wFaultCode OR wInst;
END_IF
IF rtReset.Q AND (wInst = 16#0000) THEN
    xFault     := FALSE;
    wFaultCode := 16#0000;
END_IF

// ---- Position status ----
xIsOpen    := xLsOpen   AND (NOT xLsClosed);
xIsClosed  := xLsClosed AND (NOT xLsOpen);
xInTransit := (NOT xLsOpen) AND (NOT xLsClosed);
```

Notes on the sketch:

- The masking section is intentionally simplified. A robust implementation retriggers a masking timer on each command change using a state variable or a dedicated edge-detect pattern, and the exact retrigger behavior of `TON` varies between platforms. Verify on the target controller.
- Dedicated uncommanded-movement detection is usually easiest to implement as a small state machine (see the state-machine approach below) rather than as nested conditions.

#### Robust Pattern: Position State Machine for On/Off Valves

A state machine removes ambiguity about masking and expected states:

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Opening: command OPEN
    Opening --> Open: ZSO active within T_travel_open
    Opening --> Fault: timeout or both limits active
    Open --> Closing: command CLOSE
    Closing --> Closed: ZSC active within T_travel_close
    Closing --> Fault: timeout or both limits active
    Open --> Fault: ZSO lost without command
    Closed --> Fault: ZSC lost without command
    Fault --> Closed: reset and ZSC active, command CLOSE
    Fault --> Open: reset and ZSO active, command OPEN
```

Implementation outline in ST using an integer state:

```iecst
FUNCTION_BLOCK FB_ValveStateMonitor
VAR_INPUT
    xCmdOpen     : BOOL;
    xLsOpen      : BOOL;
    xLsClosed    : BOOL;
    tTravelOpen  : TIME := T#8s;
    tTravelClose : TIME := T#8s;
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    iState       : INT;      // 0=Closed 1=Opening 2=Open 3=Closing 9=Fault
    xFault       : BOOL;
    wFaultCode   : WORD;
END_VAR
VAR
    tonTravel    : TON;
    rtReset      : R_TRIG;
    xImpossible  : BOOL;
END_VAR

rtReset(CLK := xReset);
xImpossible := xLsOpen AND xLsClosed;

IF xImpossible AND (iState <> 9) THEN
    iState := 9;  wFaultCode := 16#0001;
END_IF

CASE iState OF
    0: // Closed
        tonTravel(IN := FALSE, PT := tTravelOpen);
        IF xCmdOpen THEN
            iState := 1;
        ELSIF NOT xLsClosed THEN
            iState := 9;  wFaultCode := 16#0008;       // left closed position uncommanded
        END_IF;

    1: // Opening
        tonTravel(IN := TRUE, PT := tTravelOpen);
        IF xLsOpen AND (NOT xLsClosed) THEN
            iState := 2;
        ELSIF tonTravel.Q THEN
            iState := 9;  wFaultCode := 16#0002;       // failed to open
        ELSIF NOT xCmdOpen THEN
            iState := 3;                               // command reversed mid-travel
        END_IF;

    2: // Open
        tonTravel(IN := FALSE, PT := tTravelClose);
        IF NOT xCmdOpen THEN
            iState := 3;
        ELSIF NOT xLsOpen THEN
            iState := 9;  wFaultCode := 16#0008;       // left open position uncommanded
        END_IF;

    3: // Closing
        tonTravel(IN := TRUE, PT := tTravelClose);
        IF xLsClosed AND (NOT xLsOpen) THEN
            iState := 0;
        ELSIF tonTravel.Q THEN
            iState := 9;  wFaultCode := 16#0004;       // failed to close
        ELSIF xCmdOpen THEN
            iState := 1;
        END_IF;

    9: // Fault (latched)
        xFault := TRUE;
        IF rtReset.Q AND (NOT xImpossible) THEN
            xFault := FALSE;
            wFaultCode := 16#0000;
            IF xLsClosed THEN
                iState := 0;
            ELSIF xLsOpen THEN
                iState := 2;
            END_IF;
        END_IF;
END_CASE

xFault := (iState = 9);
```

This pattern makes "which transition was expected" explicit, simplifies masking (transit states naturally tolerate both limits being inactive) and produces specific fault codes. When the controller's `TON` re-arms between state changes, resetting the timer at state exit (as done with `IN := FALSE` above) ensures a fresh timeout for every transition. Re-entry into a transit state with a reused timer instance should be tested on the target platform.

#### Analog Position Deviation Monitor

```iecst
FUNCTION_BLOCK FB_PositionDeviationMonitor
VAR_INPUT
    rCmd         : REAL;                 // commanded position, % (preferably rate-limited reference)
    rFb          : REAL;                 // position feedback, %
    xFbValid     : BOOL := TRUE;         // from the analog validator
    rTol         : REAL := 3.0;          // allowed deviation, %
    tDev         : TIME := T#10s;
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    rDeviation   : REAL;
    xFault       : BOOL;
    xWarning     : BOOL;
END_VAR
VAR
    tonDev       : TON;
    tonWarn      : TON;
    rtReset      : R_TRIG;
END_VAR

rtReset(CLK := xReset);
rDeviation := ABS(rCmd - rFb);

tonDev (IN := xFbValid AND (rDeviation > rTol),        PT := tDev);
tonWarn(IN := xFbValid AND (rDeviation > rTol * 0.5),  PT := tDev);

IF tonDev.Q THEN
    xFault := TRUE;
END_IF
IF rtReset.Q AND (rDeviation <= rTol) THEN
    xFault := FALSE;
END_IF
xWarning := tonWarn.Q AND (NOT xFault);
```

If the feedback input itself is invalid (wire break, out-of-range), `xFbValid` suppresses the deviation timer so the fault is reported as a *sensor* problem, not as an actuator problem.

#### Pneumatic Cylinder Travel-Time Trending

```iecst
FUNCTION_BLOCK FB_CylinderTravelTrend
VAR_INPUT
    xCmdExtend   : BOOL;
    xSensExt     : BOOL;
    xSensRet     : BOOL;
    rBaselineSec : REAL := 0.60;         // commissioned reference travel time
    rWarnPercent : REAL := 30.0;         // maintenance warning threshold
    tMaxTravel   : TIME := T#3s;         // hard fault timeout
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    rLastTravelSec : REAL;
    xWarnSlow      : BOOL;
    xFault         : BOOL;
END_VAR
VAR
    tonTravel    : TON;
    rtCmd        : R_TRIG;
    ftCmd        : F_TRIG;
    xTiming      : BOOL;
    xArrived     : BOOL;
    rtArrived    : R_TRIG;
    rtReset      : R_TRIG;
END_VAR

rtCmd(CLK := xCmdExtend);
ftCmd(CLK := xCmdExtend);
rtReset(CLK := xReset);

IF rtCmd.Q OR ftCmd.Q THEN
    xTiming := TRUE;
END_IF

xArrived := (xCmdExtend AND xSensExt) OR ((NOT xCmdExtend) AND xSensRet);
tonTravel(IN := xTiming AND (NOT xArrived), PT := tMaxTravel);

rtArrived(CLK := xArrived);
IF rtArrived.Q AND xTiming THEN
    rLastTravelSec := TIME_TO_REAL(tonTravel.ET) / 1000.0;
    xTiming := FALSE;
    xWarnSlow := rLastTravelSec > rBaselineSec * (1.0 + rWarnPercent / 100.0);
END_IF

IF tonTravel.Q THEN
    xFault  := TRUE;
    xTiming := FALSE;
END_IF
IF rtReset.Q AND (xSensExt XOR xSensRet) THEN
    xFault := FALSE;
END_IF
```

Notes:

- `TIME_TO_REAL` availability and units (milliseconds) are platform-dependent. Check the conversion functions of the target environment.
- Measured travel time is quantized by the PLC scan time, so the minimum resolvable change is about one scan period. Very fast cylinders may need a faster task or hardware timing.

**Example**

A motor-driven pump with a contactor, a mirror contact, an overload input and a flow switch downstream, integrated with a duty/standby pair:

```iecst
PROGRAM PRG_PumpAB
VAR
    fbMonA        : FB_MotorFeedbackMonitor;
    fbMonB        : FB_MotorFeedbackMonitor;
    xCmdA, xCmdB  : BOOL;
    xAutoDuty     : BOOL;         // duty A selected
    xRequest      : BOOL;         // process requests pumping
    xReset        : BOOL;
    xAlarmPumpA   : BOOL;
    xAlarmPumpB   : BOOL;
    xAlarmNoPump  : BOOL;
    // I/O (addresses are examples)
    xQA_Cmd       AT %QX0.0 : BOOL;
    xQB_Cmd       AT %QX0.1 : BOOL;
    xQA_Aux       AT %IX0.0 : BOOL;
    xQB_Aux       AT %IX0.1 : BOOL;
    xFA_OK        AT %IX0.2 : BOOL;
    xFB_OK        AT %IX0.3 : BOOL;
END_VAR

// Command selection: use duty unit, fall back to the healthy unit
xCmdA := xRequest AND (xAutoDuty     OR fbMonB.xFault) AND (NOT fbMonA.xFault);
xCmdB := xRequest AND ((NOT xAutoDuty) OR fbMonA.xFault) AND (NOT fbMonB.xFault);

xQA_Cmd := xCmdA;
xQB_Cmd := xCmdB;

fbMonA(xCmdRun := xQA_Cmd, xFbRun := xQA_Aux, xProtectionOK := xFA_OK, xReset := xReset);
fbMonB(xCmdRun := xQB_Cmd, xFbRun := xQB_Aux, xProtectionOK := xFB_OK, xReset := xReset);

xAlarmPumpA  := fbMonA.xFault;
xAlarmPumpB  := fbMonB.xFault;
xAlarmNoPump := xRequest AND fbMonA.xFault AND fbMonB.xFault;
```

**Output**

Illustrative event sequence (times are example figures, not measured data):

| Time | Event | Pump A command | Pump A aux | Monitor A | Pump B command | Result |
| --- | --- | --- | --- | --- | --- | --- |
| 0.0 s | Pumping requested | 1 | 0 | Starting (supervision timer running) | 0 | Normal start sequence |
| 0.4 s | Contactor A closes | 1 | 1 | Healthy, run confirmed | 0 | Pump A running |
| 120 s | Overload A trips | 1 | 0 | Fault 16#0010 latched, then 16#0004 | 0 | Pump A fault annunciated |
| 120.1 s | Fault latched | 0 | 0 | Fault | 1 | Standby pump B commanded |
| 120.6 s | Contactor B closes | 0 | 0 | Fault (latched) | 1 | Pump B running, A alarm active |
| 300 s | Reset pressed, overload still tripped | 0 | 0 | Fault remains | 1 | No reset while protection active |
| 420 s | Overload cooled, reset pressed | 0 | 0 | Healthy | 1 | Pump A available again |

Exact fault codes depend on the order in which the conditions appear within a scan and on the masking timers.

---

### Counters, Statistics and Condition Monitoring

Feedback monitoring is a convenient source of **condition-based maintenance** data:

| Metric | Source | Use |
| --- | --- | --- |
| Starts counter | Command rising edges | Compare against contactor or motor start-rate limits |
| Run hours | Run feedback timer | Schedule service intervals |
| Travel time (open, close) | Command-to-feedback timing | Trend wear, supply pressure issues |
| Cycle counts | Valve or cylinder end-to-end cycles | Predictive replacement against rated cycles |
| Fault counts by code | Latched faults | Identify chronic problems, intermittent faults |
| Retry counts | Retry logic | Detect marginal mechanisms |
| Time between commanded and confirmed state | Response time | Detect degrading contactors or relays |

**Starts-per-hour supervision** protects motors from thermal damage:

$$N_{starts,1h} > N_{max,start} \Rightarrow \text{start inhibit}$$

Use a sliding window or a counter with periodic decay, using the motor manufacturer's permitted start frequency.

Store counters in retentive memory where history must survive power cycles.

---

### HMI, Alarming and Diagnostic Exposure

- **Show command, feedback and status side by side** on the faceplate so operators see the discrepancy instead of only a generic fault flag.
- **Use specific alarm texts** that include the actuator tag, fault type and, where possible, the missing feedback (for example "XV-204 failed to close: ZSC not reached within 8 s").
- **Distinguish categories:** process alarm, actuator feedback fault, protection tripped, communication fault, maintenance warning.
- **Suppress consequential alarms.** When an actuator fault is the root cause, flag or suppress downstream process alarms (low flow, low pressure) to reduce alarm floods. First-out indication helps pinpoint the initiating fault.
- **Display manual/forced/bypass status** clearly.
- **Log events with timestamps:** commands, feedback transitions, faults, resets, and bypasses, to support root cause analysis. Event logging at the PLC (sequence-of-events resolution) is more precise than HMI-level timestamps.

---

### Bypass, Manual Override and Maintenance Modes

Maintenance often requires running actuators without feedback or in local manual mode.

Good practice:

1. **Local/remote or hand/auto selection must be monitored.** A local-manual selector status input prevents "uncommanded run" false alarms by making manual operation a legitimate condition (`xLocalAllowed` in the sample).
2. **Feedback bypass** requires authorization, visible indication, and a **time limit**.
3. **Keep monitoring running** in bypass where possible, only altering the *reaction*, so the underlying fault stays visible.
4. **Log** activation, user and duration.
5. **Never use I/O forcing** to simulate feedback in production; forced values defeat monitoring and are easily forgotten.
6. For safety-relevant feedback, bypass must follow the site's management-of-change and compensating-measure procedures.

---

### Interaction with Interlocks, Permissives and Safety

- **Permissives** use confirmed feedback (not merely commands) so a downstream actuator does not start on the assumption that an upstream one is running.
- **Interlock trips** typically act on loss of confirmation of critical actuators (for example loss of lubrication pump run feedback stops the main drive).
- **Safety functions:** Safety-related actuators (safety contactors, safety valves, brakes) use **feedback loops (external device monitoring, EDM)**, usually implemented by safety relays or safety PLC function blocks, to detect welded contacts and stuck valves. Standard (non-safety) PLC logic must not be relied upon to provide that safety integrity.
- **Diagnostic coverage** of safety outputs depends on feedback monitoring quality. Standards such as ISO 13849-1 and IEC 61508/61511 describe diagnostic measures and their effect on performance level or SIL; verify clause details against the edition in use.
- For **partial stroke testing (PST)** of emergency shutdown valves, the feedback (position transmitter and travel curves) is how the test is evaluated. PST is normally run by a certified logic solver or valve controller.

---

### Fieldbus, Smart Actuator and Network Considerations

- **Smart actuators and drives** return status words, fault codes and sometimes diagnostics via PROFINET, EtherNet/IP, Modbus, IO-Link or similar. Parse the status word defensively and treat loss of communication as **bad-quality feedback**, not as "feedback OFF".
- **Stale data:** Use heartbeat or toggle bits where devices provide them, and a communication watchdog, so a frozen telegram is not interpreted as a valid steady state.
- **Handshake protocols:** Some intelligent devices require command-acknowledge patterns (command bit, then acknowledge bit, then clear). Supervise each phase with timeouts.
- **Network latency** adds to $T_{io}$ in the supervision time equation, and changes with network load, so allow margin.
- **Diagnostics from IO-Link devices:** Port and device events can be read via acyclic data, giving more detail than a simple on/off feedback.
- **Startup behavior:** After a communication restart, remote I/O may report default or zero values for a moment. Mask evaluation until the data valid signal is stable.

---

### Commissioning and Testing

Feedback monitoring must be proven with deliberate fault injection and normal-operation timing measurement.

**Commissioning steps:**

1. Verify feedback polarity and wiring (NO/NC) against the I/O list.
2. Measure real response and travel times under worst-case conditions (cold, low supply pressure, full load) and set supervision times with margin.
3. Verify each fault path with injected conditions.
4. Check behavior on power-up, mode changes and after communication loss.
5. Confirm alarm text, HMI display and event logging.
6. Document settings with their rationale.

| Test | Method | Expected result |
| --- | --- | --- |
| Failed to start | Open the control circuit or remove the contactor coil supply | Failed-to-start fault after the supervision time, alarm, reaction |
| Failed to stop | Simulate welded contact (jumper feedback input ON while command OFF) | Failed-to-stop fault, reaction per design |
| Unexpected stop | Open the aux contact or trip overload while running | Fault latched, standby takeover if configured |
| Uncommanded run | Close the contactor manually with command OFF | Uncommanded-run fault unless local mode is legitimate |
| Valve both limits | Jumper both limit inputs ON | Impossible-combination fault immediately |
| Valve stuck | Block mechanism or disconnect air | Travel-time fault with correct direction code |
| Slow travel | Throttle supply air | Slow-travel warning, no hard fault until the limit |
| Analog deviation | Disconnect positioner or offset feedback | Deviation fault after delay |
| Feedback input fault | Disconnect feedback wire (analog) | Reported as sensor/input fault, not actuator fault |
| Reset behavior | Press reset with fault present, then cleared | No reset while faulty, reset when healthy |
| Power-up | Cycle PLC and field power | No false faults, correct initial states |
| Communication loss | Remove drive or remote I/O | Feedback quality bad, defined reaction |
| Bypass | Activate bypass and let timeout expire | Visible, logged, expires as configured |
| Retry limit | Repeatedly force failure | Retries stop at the limit, then lockout |

Re-test after program, firmware or hardware changes, and after actuator replacement (travel times often change).

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Using **commands as confirmation** in permissives instead of real feedback.
- Supervision times set from nominal values without worst-case margin, causing nuisance faults in cold weather or low pressure.
- Supervision times set far too long, so faults are detected after hazard development.
- Ignoring **uncommanded changes**, which only checking "failed to act" would miss.
- Forgetting **masking** during transitions, causing false alarms at every start and stop.
- Treating **communication loss** as "feedback OFF", leading to false "stopped" or "closed" conclusions.
- Auto-resetting latched faults, hiding intermittent problems.
- Assuming auxiliary contact feedback proves **mechanical or process effect**.
- Reusing one timer instance for several transitions without verifying reset behavior.
- Overlooking **hand/local** operation modes, causing false uncommanded alarms or, worse, no detection.
- Generic fault messages that omit tag names and the missing signal.
- Using standard logic for functions requiring certified safety monitoring.
- Wrong feedback polarity (NC/NO) from commissioning, leaving "healthy" and "faulted" inverted.

**Best practices**

- Build **reusable function blocks** for each actuator type with a uniform interface (command, feedback, status, fault code, reset).
- Define **fault codes** as bit patterns for compact, structured diagnostics.
- Keep supervision times, tolerances and reactions in **configuration structures** so they are visible, documented and tunable.
- Prefer **mirror contacts** and direct mechanical feedback where welded-contact detection matters.
- Choose reactions from the **hazard analysis**, including upstream isolation for failed-to-stop faults.
- Use **qualification, masking and latching** as standard components of every monitor.
- Include **missing-feedback identification** in sequence timeout messages.
- Exploit monitoring data for **predictive maintenance**.
- Test every detection path with injected faults.

---

### Vendor Implementation Notes

The following is general orientation. Verify names, bit positions and behavior in the documentation for the specific hardware and firmware.

- **Siemens (TIA Portal, S7-1200/1500):** Motor and valve control are often implemented with library function blocks that integrate feedback supervision. Drive telegrams (for example standard PROFIdrive telegrams) carry status words with ready, running and fault bits that can be evaluated directly. Technology objects for motion provide following-error monitoring.
- **Rockwell Automation (Studio 5000):** Add-On Instructions and Logix instruction sets (for example `Discrete 2-State Device` and motor-control instructions in the Logix instruction set) provide built-in feedback timeouts, fail-to-start/fail-to-stop faults and status flags. Verify instruction names and available fault bits in the current documentation.
- **CODESYS-based controllers:** Monitoring is typically built from IEC 61131-3 function blocks and libraries, and diagnostics availability depends on the fieldbus driver.
- **Beckhoff (TwinCAT):** Motion functions follow PLCopen motion blocks with axis state and error codes, and EtherCAT drive objects expose status and error words via process data.
- **Safety controllers:** Use certified function blocks such as external device monitoring (EDM) for feedback loops on safety outputs, and follow vendor safety manuals for diagnostic configuration.

---

### Conclusion

**Conclusion**

Actuator feedback monitoring converts an unverified output into a confirmed action. By comparing each command against feedback from auxiliary contacts, limit switches, position sensors, drive status words and process effects, the PLC program can detect failure to act, failure to stop, uncommanded movement, spurious drop-out, impossible feedback combinations and degraded response times. Robust implementations use supervision timers derived from measured worst-case response, masking during transitions, qualification before declaring faults, latching with controlled reset, specific fault codes and alarm texts, and reactions chosen from the hazard analysis. Condition data such as travel times, cycle counts and fault statistics add maintenance value. Where actuator failure could cause serious harm, monitoring must be implemented with certified safety components and analyzed against the applicable functional-safety standards.

**Related Topics**

- Input plausibility and sensor validation
- Motor protection and overload handling
- Interlocks, permissives and sequence supervision
- Watchdog timers and communication loss handling
- Alarm management and first-out annunciation
- Fail-safe design and safe-state definition
- External device monitoring (EDM) and safety relay feedback loops
- Partial stroke testing of shutdown valves
- Drive diagnostics and fieldbus status word handling
- Motion control following-error and axis fault handling
- Predictive maintenance using PLC-collected condition data
- Duty/standby and redundant actuator control