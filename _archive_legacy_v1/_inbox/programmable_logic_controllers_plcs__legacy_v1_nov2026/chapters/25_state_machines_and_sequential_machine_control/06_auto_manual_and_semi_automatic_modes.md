## Auto, Manual, and Semi Automatic Modes


### Overview

An **operating mode** defines who or what commands the machine's actuators at a given moment and which rules govern that control. A PLC-controlled machine typically offers three primary modes:

- **Manual:** the operator commands individual actuators directly. No sequence runs.
- **Semi-automatic:** the sequence runs, but each cycle (or each step) must be initiated by an operator command.
- **Automatic:** the sequence runs continuously and repeats on its own, subject to start, stop and fault conditions.

Mode logic sits on top of the machine's sequence logic. A **state machine** (a program structure in which the controller occupies exactly one defined state at a time and moves between states only when defined transition conditions are true) governs the sequence. A second, separate state machine, the **mode manager**, decides which control authority is active.

Two terms are used throughout:

- **Interlock:** a condition that prevents or stops an action because it would be unsafe or damaging (for example, no extend while the clamp is open).
- **Permissive:** a condition that must be true before an action is allowed. A permissive is an interlock expressed positively.

### Why Modes Exist

| Need | Mode that serves it |
| --- | --- |
| Produce parts at rated throughput | Automatic |
| Commission, troubleshoot, clear jams, recover from faults | Manual |
| Load or unload by hand with machine-paced cycles; first-article runs; debugging a sequence | Semi-automatic |
| Teach positions, adjust tooling, run reduced-speed motion | Setup or Teach (extension of Manual) |
| Verify logic without product or motion | Dry-run or Simulation (extension of Auto) |

Without clear modes, operators and maintenance staff resort to forcing outputs, bypassing interlocks or editing code online. Well-designed modes give each of these tasks a supported, bounded path.

### Layered Control Architecture

A robust design separates responsibilities into layers so that each mode is a different arrangement of the same building blocks, not a copy of the logic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Mode Control Layering (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Mode Control Layering (svg_diagram)</text>
<rect x="20" y="45" width="560" height="50" rx="6" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="300" y="66" text-anchor="middle" font-weight="bold">Operator Interface</text>
<text x="300" y="84" text-anchor="middle">Mode selector, Start / Stop / Step pushbuttons, HMI</text>
<rect x="20" y="120" width="560" height="50" rx="6" fill="#fdf2d9" stroke="#b07a00" />
<text x="300" y="141" text-anchor="middle" font-weight="bold">Mode Manager</text>
<text x="300" y="159" text-anchor="middle">Validates requests, enforces transition rules, publishes active mode</text>
<rect x="20" y="195" width="270" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="155" y="218" text-anchor="middle" font-weight="bold">Sequencer (Auto / Semi)</text>
<text x="155" y="236" text-anchor="middle">Step logic, cycle control,</text>
<text x="155" y="252" text-anchor="middle">step watchdogs</text>
<rect x="310" y="195" width="270" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="445" y="218" text-anchor="middle" font-weight="bold">Manual Function Handler</text>
<text x="445" y="236" text-anchor="middle">Per-device commands, jog,</text>
<text x="445" y="252" text-anchor="middle">reduced-speed motion</text>
<rect x="20" y="290" width="560" height="50" rx="6" fill="#f3e8fb" stroke="#6a2c91" />
<text x="300" y="311" text-anchor="middle" font-weight="bold">Device Control (Hand / Off / Auto arbitration)</text>
<text x="300" y="329" text-anchor="middle">Command selection, interlocks, permissives, feedback checks</text>
<rect x="20" y="365" width="560" height="40" rx="6" fill="#eeeeee" stroke="#555" />
<text x="300" y="390" text-anchor="middle" font-weight="bold">Field Outputs: valves, motors, drives</text>
<line x1="300" y1="95" x2="300" y2="120" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="155" y1="170" x2="155" y2="195" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="445" y1="170" x2="445" y2="195" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="155" y1="265" x2="155" y2="290" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="445" y1="265" x2="445" y2="290" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="340" x2="300" y2="365" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<rect x="600" y="45" width="140" height="360" rx="6" fill="#fde8e8" stroke="#b71c1c" />
<text x="670" y="200" text-anchor="middle" font-weight="bold">Safety System</text>
<text x="670" y="222" text-anchor="middle">Independent of</text>
<text x="670" y="240" text-anchor="middle">mode logic;</text>
<text x="670" y="258" text-anchor="middle">removes energy</text>
<text x="670" y="276" text-anchor="middle">in every mode</text>
</svg>

**Key Points**

- The mode manager does not move actuators. It only publishes the active mode.
- The sequencer and the manual handler never command the same output directly. Both feed device control blocks, which arbitrate.
- Safety functions sit beside the layers, not inside them.

### Mode Definitions and Behavior

| Characteristic | Manual | Semi-automatic | Automatic |
| --- | --- | --- | --- |
| Sequence executing | No | Yes, one cycle or one step per command | Yes, repeating |
| Who initiates motion | Operator, per device | Operator, per cycle or step | Sequencer |
| Interlocks and permissives | Fully active | Fully active | Fully active |
| Step watchdogs and timeouts | Usually per-motion feedback check only | Active | Active |
| Speed or force limits | Often reduced | Normal | Normal |
| Typical user | Maintenance, commissioning | Operator, setup technician | Operator |
| Production counting | Normally disabled | Enabled | Enabled |
| Typical fault response | Stop the individual motion, annunciate | Abort cycle, return to idle | Abort cycle, hold in idle until recovered |
| Start condition | Per-device command | Home state and Start | Home state and Start |

**Key Points**

- Interlocks are the same in every mode. A mode changes *who commands*, not *what is permitted*.
- Entering a mode must never start motion by itself.

#### Manual Mode

In Manual, the operator commands individual devices from pushbuttons or the HMI. Design rules:

1. **Interlocks remain active.** A manual extend command is still blocked when the clamp has not closed.
2. **Command style is explicit.** Choose momentary (jog, active only while held) or toggle (latched) per device. Motion axes are usually momentary. Clamps and valves are often toggled.
3. **Reduced severity.** Where hazards demand it, limit speed or force, and require a three-position enabling device for motion near personnel.
4. **No sequence runs.** If the sequencer was mid-cycle on entry, it is aborted and marked interrupted so Auto cannot resume blindly.
5. **Blocked commands clear.** A command that is blocked by an interlock is discarded, not latched. Otherwise the device moves unexpectedly when the interlock clears.

#### Semi-Automatic Mode

"Semi-automatic" is used inconsistently across industries. This reference defines the common variants:

| Variant | Behavior |
| --- | --- |
| **Single cycle (one-shot)** | One Start command runs one complete cycle, then the machine returns to idle. |
| **Step-by-step** | Each step requires a separate Step command to advance. Used to debug sequences and verify sensors. |
| **Operator-assisted** | The operator performs part of the process (loading, for example), then initiates the machine-paced portion, often with a two-hand control. |
| **Cycle with stop at end** | The machine runs automatically but stops at a defined point (end of cycle) after a stop request. |

Throughput comparison for single-cycle operation, with $T_{cycle}$ the machine cycle time and $T_{op}$ the operator response time between cycles:

$$T_{semi} = T_{cycle} + T_{op}, \qquad R = \frac{3600}{T}\ \text{parts/hour}$$

For $T_{cycle} = 3.4\ \text{s}$ and $T_{op} = 6\ \text{s}$, $T_{semi} = 9.4\ \text{s}$, giving $R \approx 383$ parts/hour. Automatic mode with a fully automated feed gives $R \approx 1059$ parts/hour. This is an idealized estimate that ignores faults and feed delays.

#### Automatic Mode

Automatic mode runs the sequence continuously. Typical conditions and behaviors:

- **Ready-to-run conditions (auto-ready):** at home, no active faults, guards closed (from the safety system's status output), air and power OK, material available.
- **Start:** a Start command begins the first cycle. Automatic does not start on mode selection alone.
- **Cycle repeat:** at end of cycle, the sequencer re-enters the first step if the repeat conditions hold (no stop request, part present, no fault).
- **Stop types:** immediate stop (hold in place), cycle stop (finish the current cycle), and end-of-batch stop.
- **Fault handling:** faults abort or hold the sequence, and a defined recovery path (usually through Manual) returns the machine to home.

#### Additional Modes

- **Setup/Teach:** a Manual variant with reduced speed and, where risk assessment allows, guard-open operation using an enabling device.
- **Maintenance:** a mode that exposes diagnostic functions and device-level overrides, restricted by user privilege.
- **Dry-run/Simulation:** the sequence runs with outputs disabled or motion suppressed, and feedback is simulated. This is useful for logic verification.
- **Local/Remote:** a separate selection that decides whether commands come from the local panel or a supervisory system. It is independent of Auto/Manual.

### Mode Selection Hardware and Logic

#### Selector Design

A three-position key-operated selector (Manual / Semi / Auto) is common. Wiring and logic recommendations:

- Use **one input per position** and check that **exactly one** is true. Zero or multiple true inputs indicates a wiring fault or a broken contact block.
- On an invalid selector state, **default to Manual** and raise a diagnostic alarm.
- Do not use a keyed selector as the only protection for personnel safety. Where mode selection alters safeguarding (for example, enabling guard-open motion), the selection must be implemented as a safety-related function (see Safety Considerations).

#### Mode Selection Does Not Start Motion

Operating-mode standards for machinery electrical equipment, such as IEC 60204-1, state that selecting an operating mode alone must not initiate operation. A separate operator action is required. Verify this against the edition applicable to your machine.

#### Mode Manager State Machine

```mermaid
stateDiagram-v2
    [*] --> MANUAL : power-up or invalid selector
    MANUAL --> SEMI_AUTO : selector to Semi and machine ready
    MANUAL --> AUTO : selector to Auto and machine ready
    SEMI_AUTO --> MANUAL : selector to Manual
    AUTO --> MANUAL : selector to Manual
    SEMI_AUTO --> AUTO : selector to Auto and no cycle active
    AUTO --> SEMI_AUTO : selector to Semi and no cycle active
```

#### Transition Rules

| From | To | Conditions | Action on transition |
| --- | --- | --- | --- |
| Power-up | Manual | Always | Initialize sequencer to idle; clear latched start requests |
| Any | Manual | Always permitted | Abort active sequence; set cycle-interrupted flag; apply per-device hold or drop policy |
| Manual | Semi or Auto | At home, no active fault, safety OK, selector valid | Sequencer enters idle; wait for Start |
| Semi | Auto or Auto | Semi | No cycle active (between cycles) |
| Any | Any, invalid selector | Selector input count is not 1 | Force Manual; raise diagnostic alarm |
| Auto with fault | Remains Auto selected | Fault active | Sequence aborted to idle; Start inhibited until fault cleared and machine at home |

**Key Points**

- Going *to* Manual is always allowed. Going *from* Manual to an automatic mode is conditional.
- Switching between Semi and Auto mid-cycle is usually disallowed. An alternative design lets the current cycle complete first and applies the change at the next idle point.

### Implementation Example (Structured Text)

The following IEC 61131-3 Structured Text sketch shows the four building blocks: a mode type, a mode manager, a sequencer and a device control block. Syntax details (enumeration qualification, function names) vary by vendor and runtime.

**Example**

#### Mode Type

```iecst
TYPE E_Mode :
(
    MODE_MANUAL    := 1,
    MODE_SEMI_AUTO := 2,
    MODE_AUTO      := 3
);
END_TYPE
```

#### Mode Manager

```iecst
FUNCTION_BLOCK FB_ModeManager
VAR_INPUT
    xSelManual   : BOOL;   // Selector position contacts
    xSelSemi     : BOOL;
    xSelAuto     : BOOL;
    xSafetyOK    : BOOL;   // Status from safety system (information only)
    xCycleActive : BOOL;   // Sequencer is mid-cycle
    xAtHome      : BOOL;
    xFaultActive : BOOL;
END_VAR
VAR_OUTPUT
    eActiveMode        : E_Mode := E_Mode.MODE_MANUAL;
    xModeChangePending : BOOL;
    xSelectorFault     : BOOL;
END_VAR
VAR
    eRequested : E_Mode := E_Mode.MODE_MANUAL;
    iCount     : INT;
END_VAR

// 1. Validate selector: exactly one position must be active
iCount := BOOL_TO_INT(xSelManual) + BOOL_TO_INT(xSelSemi) + BOOL_TO_INT(xSelAuto);
xSelectorFault := (iCount <> 1);

// 2. Decode request, failing safe to Manual
IF xSelectorFault THEN
    eRequested := E_Mode.MODE_MANUAL;
ELSIF xSelManual THEN
    eRequested := E_Mode.MODE_MANUAL;
ELSIF xSelSemi THEN
    eRequested := E_Mode.MODE_SEMI_AUTO;
ELSE
    eRequested := E_Mode.MODE_AUTO;
END_IF;

// 3. Apply transition rules
xModeChangePending := (eRequested <> eActiveMode);

IF xModeChangePending THEN
    CASE eRequested OF
        E_Mode.MODE_MANUAL:
            eActiveMode := E_Mode.MODE_MANUAL;   // Always allowed

        E_Mode.MODE_SEMI_AUTO, E_Mode.MODE_AUTO:
            IF (NOT xCycleActive) AND xAtHome AND (NOT xFaultActive) AND xSafetyOK THEN
                eActiveMode := eRequested;
            END_IF;
    END_CASE;
END_IF;
END_FUNCTION_BLOCK
```

#### Sequencer

This sequencer runs a clamp, extend, retract, unclamp cycle. The difference between Auto and Semi is a single decision in the final step.

```iecst
FUNCTION_BLOCK FB_StationSequencer
VAR_INPUT
    eMode        : E_Mode;
    xStartPB     : BOOL;
    xCycleStopPB : BOOL;   // Request stop at end of cycle
    xResetPB     : BOOL;
    xPartPresent : BOOL;
    xFault       : BOOL;
    xClampedFb   : BOOL;
    xExtendedFb  : BOOL;
    xRetractedFb : BOOL;
    xUnclampedFb : BOOL;
END_VAR
VAR_OUTPUT
    iStep        : INT := 0;
    xCycleActive : BOOL;
    xAtHome      : BOOL;
    xClampCmd    : BOOL;
    xExtendCmd   : BOOL;
    xStepTimeout : BOOL;
END_VAR
VAR
    rtStart    : R_TRIG;
    tStepWd    : TON;
    iPrevStep  : INT;
    xStopAtEnd : BOOL;
END_VAR

rtStart(CLK := xStartPB);
xAtHome := xRetractedFb AND xUnclampedFb;

// Latch a request to stop after the current cycle
IF xCycleStopPB THEN
    xStopAtEnd := TRUE;
END_IF;

// Step watchdog: times how long the sequencer stays in one step
tStepWd(IN := (iStep <> 0) AND (iStep = iPrevStep), PT := T#5S);
IF tStepWd.Q THEN
    xStepTimeout := TRUE;
END_IF;
IF xResetPB THEN
    xStepTimeout := FALSE;
END_IF;

// Abort the cycle on leaving an automatic mode, on a fault, or on timeout
IF (iStep <> 0) AND ((eMode = E_Mode.MODE_MANUAL) OR xFault OR xStepTimeout) THEN
    iStep := 0;
END_IF;

CASE iStep OF
    0:  // IDLE
        IF rtStart.Q
           AND ((eMode = E_Mode.MODE_AUTO) OR (eMode = E_Mode.MODE_SEMI_AUTO))
           AND xAtHome AND xPartPresent
           AND (NOT xFault) AND (NOT xStepTimeout) THEN
            xStopAtEnd := FALSE;
            iStep := 10;
        END_IF;

    10: // CLAMP
        IF xClampedFb THEN iStep := 20; END_IF;

    20: // EXTEND
        IF xExtendedFb THEN iStep := 30; END_IF;

    30: // RETRACT
        IF xRetractedFb THEN iStep := 40; END_IF;

    40: // UNCLAMP
        IF xUnclampedFb THEN iStep := 50; END_IF;

    50: // CYCLE COMPLETE: the only place Auto and Semi differ
        IF (eMode = E_Mode.MODE_AUTO) AND (NOT xStopAtEnd) AND xPartPresent THEN
            iStep := 10;   // Auto: begin the next cycle
        ELSE
            iStep := 0;    // Semi, or stop requested: wait for the next Start
        END_IF;
END_CASE;

xClampCmd    := (iStep = 10) OR (iStep = 20) OR (iStep = 30);
xExtendCmd   := (iStep = 20);
xCycleActive := (iStep <> 0);
iPrevStep    := iStep;
END_FUNCTION_BLOCK
```

#### Step-by-Step Variant

A step gate converts any sequence into step-by-step operation. The latch ensures a Step press is not lost while the machine waits for feedback.

```iecst
// Added variables: xStepMode (BOOL, valid only in MODE_SEMI_AUTO),
// xStepPB (BOOL), rtStepPB (R_TRIG), xStepGo (BOOL)
rtStepPB(CLK := xStepPB);
IF rtStepPB.Q THEN
    xStepGo := TRUE;
END_IF;

xAdvance := (NOT xStepMode) OR xStepGo;

// Every transition becomes:
//   IF <step feedback satisfied> AND xAdvance THEN
//       iStep  := <next step>;
//       xStepGo := FALSE;
//   END_IF;
```

#### Device Control Block (Hand/Auto Arbitration)

```iecst
FUNCTION_BLOCK FB_Valve2Pos
VAR_INPUT
    eMode           : E_Mode;
    xAutoCmd        : BOOL;   // From sequencer
    xManualReq      : BOOL;   // Pushbutton or HMI toggle request
    xPermissive     : BOOL;   // TRUE when the output is allowed ON
    xForceOff       : BOOL;   // Fault status (non-safety)
    xHoldOnTransfer : BOOL;   // Keep state when switching Auto to Manual
END_VAR
VAR_OUTPUT
    xOut     : BOOL;
    xBlocked : BOOL;
END_VAR
VAR
    xManualCmd : BOOL;
    xDemand    : BOOL;
    rtToggle   : R_TRIG;
END_VAR

rtToggle(CLK := xManualReq);

IF eMode = E_Mode.MODE_MANUAL THEN
    IF rtToggle.Q THEN
        xManualCmd := NOT xManualCmd;
    END_IF;
    xDemand := xManualCmd;
ELSE
    // Track the output so a transfer to Manual is bumpless if configured
    xManualCmd := xHoldOnTransfer AND xOut;
    xDemand    := xAutoCmd;
END_IF;

xBlocked := xDemand AND (NOT xPermissive);

// A blocked manual command is discarded, not remembered
IF xBlocked AND (eMode = E_Mode.MODE_MANUAL) THEN
    xManualCmd := FALSE;
END_IF;

xOut := xDemand AND xPermissive AND (NOT xForceOff);
END_FUNCTION_BLOCK
```

#### Program Scan Order

Execution order affects behavior. A recommended order per scan:

1. Read inputs and condition them (debounce, validity).
2. Run the mode manager.
3. Run the sequencer, passing the active mode.
4. Run device control blocks, passing the active mode and the sequencer's commands.
5. Write outputs.

If the order is reversed, mode changes take effect one scan late, which can allow one scan of stale command to reach an output.

### Handling Mode Changes

Transitions between modes are where most real-world defects occur.

#### Auto to Manual

- **Sequence abort:** the sequencer returns to idle and a cycle-interrupted state is retained. The machine is generally not at home, so Auto cannot restart until the machine has been recovered.
- **Output policy per device:** each device is configured to hold its state (clamps, for example, to avoid dropping a part) or drop to off (motion outputs). In the example above this is the `xHoldOnTransfer` parameter. [Inference] Defaulting motion outputs to drop and holding states only for devices where release is hazardous is a common and conservative convention, but the correct policy comes from the machine's risk assessment.

#### Manual to Auto

- **Home requirement:** require a known, repeatable machine state before accepting Semi or Auto. If the machine cannot reach home safely, provide a recovery routine (a "return to home" function or a resume-from-step function that is sensor-validated).
- **Resume versus restart:** resuming a sequence from the interrupted step is possible only when all position feedback unambiguously identifies the process state. Otherwise restart from home.
- **No auto-start:** the first Start must be a deliberate command.

#### Faults, E-Stop and Reset

- Safety-related stops (emergency stop, guard open) act through the safety system in every mode. The standard PLC program observes their status and sets the sequence to idle.
- After a safety reset, many designs require the operator to select Manual and recover before returning to an automatic mode. This is a design choice. Define it explicitly.
- Fault latching, acknowledgement and reset must be mode-independent, so a fault cannot be hidden by switching modes.

### Process Example

A single clamp-and-press station with a clamp cylinder and an extend cylinder.

**Output**

Trace of the sequence above, with Auto selected and the machine at home:

| Time (s) | Event | Mode | iStep | Clamp | Extend |
| --- | --- | --- | --- | --- | --- |
| 0.0 | Selector to Auto; at home, no fault | AUTO | 0 | 0 | 0 |
| 0.5 | Start pressed | AUTO | 10 | 1 | 0 |
| 1.2 | Clamped feedback | AUTO | 20 | 1 | 1 |
| 2.0 | Extended feedback | AUTO | 30 | 1 | 0 |
| 2.8 | Retracted feedback | AUTO | 40 | 0 | 0 |
| 3.4 | Unclamped feedback, cycle complete | AUTO | 50, then 10 | 0, then 1 | 0 |

The same sequence in Semi mode ends at step 50 and returns to step 0, waiting for the next Start.

If the selector moves to Manual at t = 1.6 s (during step 20), the following happens:

- The sequencer sets `iStep` to 0 and drops its commands.
- The clamp valve (`xHoldOnTransfer = TRUE`) keeps its state, so the part is not released.
- The extend valve (`xHoldOnTransfer = FALSE`) drops out and the cylinder returns.
- Auto cannot restart until the station reaches home. The operator uses Manual commands to unclamp and confirm.

### Operator Interface Design

- Show the **active mode** prominently on every screen, with a color or shape code that does not rely on color alone.
- Show a **requested versus active mode** indication when a mode change is pending and blocked, plus the reason (for example, "Not at home").
- Enable or disable controls according to mode: manual device buttons are active only in Manual, and the Start button only in Semi or Auto.
- Display interlock and permissive states next to each manual control so the operator can see why a command is blocked.
- Restrict Manual and Maintenance functions by user level, and log mode changes with time and user.
- Keep the **Manual versus Auto** state of every device visible on diagnostic pages (a Hand/Off/Auto indicator per device).

### Standards Context

- **PackML (ISA-TR88.00.02, OMAC):** defines unit control modes (Producing, Maintenance, Manual) and, per mode, a state model (Idle, Starting, Execute, Completing, Complete, Holding, Held, Suspending, Suspended, Stopping, Stopped, Aborting, Aborted, Clearing, Resetting and others). Producing corresponds roughly to Automatic. Verify mode numbering and state sets against the current edition before adopting.
- **ISA-88 (batch control):** defines equipment and procedural modes at several levels. Equipment modules commonly expose Auto/Semi-Auto/Manual style modes and a hand-off between procedural control and operator control.
- **IEC 61131-3:** provides the language framework (Structured Text, Ladder, Sequential Function Chart) for implementing the logic above.
- **IEC 60204-1 and ISO 12100:** machinery electrical equipment and general risk-reduction principles that influence mode behavior, such as requiring a separate action to start after mode selection.

### Safety Considerations

- **Mode logic is not a safety function by default.** A standard PLC mode manager informs the program. It must not be the only means of protecting people.
- **Safety-relevant mode selection:** where a mode changes safeguarding (guard bypass, reduced-speed motion, hold-to-run with enabling device), implement the selection, the enabling device and the speed monitoring as safety functions with an appropriate performance level or SIL from the risk assessment (for example, under ISO 13849-1 or IEC 62061). Use a safety PLC or safety relays, not the standard program.
- **Enabling devices:** three-position enabling devices are the usual means of permitting hazardous motion under operator control with guards open. [Unverified] Robot standards commonly cite a reduced-speed limit (often 250 mm/s) for manual reduced-speed operation, but the figure and conditions depend on the standard edition and the machine type.
- **Bypasses:** any interlock bypass must be time-limited, visible, logged and limited to the mode that needs it.
- **Behavior may vary:** the exact required behavior depends on the machine type, the applicable regional regulations and the risk assessment. Treat the patterns here as design starting points, not compliance guarantees.

### Testing and Commissioning

Build a test matrix covering at least the following:

1. **Selector faults:** no position active, two positions active, intermittent contact. Expect Manual and an alarm.
2. **Every transition in the rules table**, including blocked transitions, with the reason shown on the HMI.
3. **Mode change at every sequence step.** Confirm abort behavior and output policy for each device.
4. **Start behavior:** mode selection alone never starts motion. Start is accepted only in Semi and Auto when ready.
5. **Interlocks in every mode:** attempt each unsafe manual command and confirm it is blocked and not latched.
6. **Power cycle during each mode:** the machine comes up in Manual with the sequencer idle.
7. **Fault during Auto:** abort, annunciation, recovery path and restart.
8. **Step watchdog:** disconnect a feedback sensor and confirm the timeout, alarm and abort.
9. **Semi versus Auto differences:** confirm the end-of-cycle decision in both.
10. **Concurrent commands:** confirm the sequencer and manual handler cannot drive the same output at the same time.

### Common Pitfalls

- **Duplicated logic per mode.** Separate code for Auto and Manual drifts apart. Use one device block with arbitration.
- **Dual output coils.** Driving an output from both an Auto rung and a Manual rung leads to last-writer-wins behavior. Arbitrate in one place.
- **Mode selection acting as Start.** This violates the separate-action principle and surprises operators.
- **Latched manual commands.** A command blocked by an interlock that remains latched can move the device later.
- **Resuming without validating position.** Resuming from a stored step after manual intervention can drive into a part that moved.
- **Hidden state.** Step-mode flags, stop-at-end latches and interrupted-cycle flags left set after a mode change cause hard-to-reproduce behavior. Clear them explicitly on transitions.
- **Reliance on the selector as a safety device.** A standard input is not a safety input.
- **Mode-dependent interlocks.** Weakening interlocks in Manual for convenience is a frequent source of incidents. If an exception is required, make it explicit, bounded and safety-reviewed.

**Key Points**

- Keep one sequence, one mode manager and one device block type, and vary behavior by arbitration instead of by copying code.
- Default to Manual at power-up and on any invalid condition.
- Require a separate Start after every mode change.
- Make every mode change, and every refusal, visible to the operator.

**Conclusion**

Auto, Manual and Semi-automatic modes are a control-authority architecture, not three separate programs. A mode manager validates and publishes the active mode, a sequencer implements the Auto and Semi behavior as a state machine, and device control blocks arbitrate between sequence and operator commands while enforcing interlocks and permissives in every mode. The reliability of the design is decided at the transitions: entering and leaving modes, aborting cycles, recovering to home and restarting. Defining those rules explicitly, testing every transition and keeping safety functions independent of the mode logic produces machines that are both productive and maintainable.

**Related Topics**

- Hand/Off/Auto device templates and equipment module libraries
- PackML state models and mode implementation
- Sequential Function Chart (SFC) implementation of sequencers
- Fault handling, alarm management and recovery routines
- Home position detection and return-to-home routines
- Step watchdogs and sequence timeout design
- Safety-rated mode selection and enabling devices
- Two-hand control and operator-assisted cycles
- HMI design for mode indication and command enabling
- Local/Remote and Maintenance mode privilege management
- Testing strategies and simulation for sequence logic