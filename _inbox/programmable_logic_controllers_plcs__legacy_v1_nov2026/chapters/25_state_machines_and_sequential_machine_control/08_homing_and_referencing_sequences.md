## Homing and Referencing Sequences


### Overview

**Homing** (also called **referencing**, **reference point approach**, **zero return**, or **origin search**, depending on vendor) is the controlled sequence that establishes the relationship between a machine's mechanical coordinate system and the position values held in the PLC or motion controller. Until this relationship is established, the controller does not know where an axis physically is, so position-based commands, software travel limits, and collision-avoidance logic cannot be trusted.

Homing applies to:

- **Servo and stepper axes** with incremental feedback (quadrature encoders, resolvers without absolute capability, open-loop steppers).
- **Rotary and indexing axes** (turntables, rotary tools, cam-like positioning).
- **Absolute-encoder axes**, where homing becomes a one-time calibration (mastering) plus validation.
- **Discrete actuator machines** (pneumatic cylinders, clamps, pick-and-place units), where "homing" means driving all actuators to a defined initial state before a sequence may start.

In state-machine-based machine control, homing is a dedicated operating state or mode that gates entry to automatic operation. It is implemented as its own sub-state-machine with explicit entry conditions, timeouts, fault exits, and a persistent **"homed" validity flag**.

**Key Points**

- Incremental feedback loses its absolute reference at power-off and whenever feedback is interrupted. Homing re-establishes it.
- Homing is a state machine. Each phase (search, stop, reverse, latch, set position) has defined entry conditions, exit conditions, and fault transitions.
- The "homed" flag must be invalidated at the **start** of homing and on any event that can corrupt the reference. It is set only on successful completion.
- Software travel limits are invalid until the axis is homed. Hardware limit switches and safety functions are the only protection during homing.
- Use hardware position capture (touch probe / latch) for the reference edge. Software scan-based detection introduces position error proportional to scan time and speed.
- Behavior, parameter names, and available homing modes differ between vendors and firmware versions. Always verify against the specific drive and controller documentation.

### Why Homing Is Required

| Cause | Effect on position knowledge |
| --- | --- |
| Power cycle with incremental encoder | Position counter resets or is undefined |
| Drive or encoder fault / feedback cable disconnect | Counts may be lost during motion |
| Brake released or axis moved by hand while drive is off | Mechanical position changes with no counting |
| Step loss in open-loop stepper | Commanded and actual positions diverge silently |
| Mechanical slippage (coupling, belt, rack and pinion) | Encoder reads correctly but is offset from the mechanism |
| Parameter or scaling change | Position units no longer map to the previous mechanical position |
| Battery failure on multi-turn absolute encoder | Multi-turn count is lost; absolute reference is invalid |

### Terminology

| Term | Meaning |
| --- | --- |
| Reference point (home position) | A physically repeatable location on the mechanism used to define a known coordinate |
| Home / reference switch (cam, proximity) | Discrete sensor that changes state when the axis enters the reference zone |
| Index / zero mark / Z pulse | One pulse per encoder revolution, giving high-resolution repeatability |
| Limit switches (hardware end switches) | Travel-end sensors, normally wired normally closed (NC) so a broken wire is detected as a trip |
| Home offset | Distance between the detected reference event and the coordinate value assigned to it |
| Touch probe / latch / capture | Hardware function that stores the position counter at the instant of an input edge |
| Homed flag (referenced status) | Boolean indicating that a valid reference exists |
| Mastering / calibration | One-time procedure for absolute encoders that stores an offset |
| GEMMA | A mode-and-stop-state guide for automated systems. State A6 ("putting the machine in initial state") corresponds to the homing / return-to-initial-state mode |

### Reference Signal Sources

#### Home Proximity Switch (Reference Cam)

A sensor (inductive, optical, or mechanical) is mounted so a cam or flag activates it over a defined stretch of travel. The PLC detects either edge. Accuracy is limited by the sensor's hysteresis and switching repeatability, typically tenths of a millimeter. Direction of approach matters, so approach is normally always from the same side.

#### Encoder Index (Zero Mark)

Incremental encoders provide a once-per-revolution pulse. Using it alone gives high repeatability but an ambiguous location, because the index recurs every revolution. For a ballscrew with 10 mm pitch, this means a candidate reference every 10 mm. A coarse sensor (home switch or limit switch) selects *which* index is used.

#### Limit Switch as Reference

The travel-end switch can double as the reference. This saves a sensor but exposes the mechanics to repeated contact with the end of travel, and many systems keep the limit switch strictly as a safety device. Some drives use the limit switch for a fast approach, then reverse to find the index.

#### Hard Stop (Torque or Current Limit)

The axis moves slowly into a mechanical end stop. The drive detects the stop through a following-error threshold or a torque/current threshold held for a dwell time. This needs no sensor but stresses the mechanics, and its accuracy depends on mechanical compliance and the threshold tuning. It is unsuitable for fragile or high-inertia mechanisms.

#### Absolute Encoder

Single-turn absolute encoders retain position within one revolution, and multi-turn types retain the revolution count (mechanical gearing or battery-backed). No search motion is needed at each power-up, but a one-time mastering step is required, and a plausibility check is recommended.

### Homing Methods Comparison

| Method | Reference source | Typical repeatability | Pros | Cons |
| --- | --- | --- | --- | --- |
| Home switch edge only | Proximity sensor edge | Sensor-limited (about 0.05 to 0.5 mm) | Simple, inexpensive | Limited precision; temperature and speed dependent |
| Home switch + index | Switch selects index | About one encoder count | High repeatability | Switch edge must not sit near an index pulse |
| Limit switch + index | Travel-end switch | About one encoder count | Saves a sensor | Contact with travel end; also a safety device |
| Index only | Encoder Z pulse | About one encoder count | No external sensor | First index found is ambiguous across the travel range |
| Hard stop | Torque / current threshold | Mechanical compliance-limited | No sensor | Mechanical stress; wear |
| Absolute encoder mastering | Stored offset | Encoder resolution | No homing motion at start-up | Battery or gearing dependency; needs one-time calibration |
| Set current position | Operator or external gauge | Operator-dependent | Fast for commissioning | No protection from incorrect use |

CiA 402 drive profiles (used on CANopen and EtherCAT drives) define numbered homing methods, for example methods 1 and 2 (limit switch + index), 3 to 14 (home switch with or without limit switches + index), 17 to 30 (same without index), 33 and 34 (index only), and 35 / 37 (current position, numbering depends on the specification revision). Manufacturer-specific hard-stop methods are commonly negative-numbered. Verify the method numbers against the specific drive manual.

### Dual-Speed Home Switch Sequence

The most common general-purpose sequence is **fast approach, stop, slow reversal, latch**. A fast move finds the cam efficiently. A slow reversal over the cam edge provides a repeatable reference event, because slow speed minimizes switch lag error, stopping distance, and latch-latency error.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 330" width="100%" role="img" font-family="sans-serif" font-size="12">
<title>Dual-Speed Homing Velocity Profile (svg_diagram)</title>
<text x="300" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Dual-Speed Homing Velocity Profile (svg_diagram)</text>
<line x1="50" y1="140" x2="580" y2="140" stroke="currentColor" stroke-width="1" />
<line x1="50" y1="40" x2="50" y2="245" stroke="currentColor" stroke-width="1" />
<text x="42" y="108" text-anchor="end" fill="currentColor">+v</text>
<text x="42" y="144" text-anchor="end" fill="currentColor">0</text>
<text x="42" y="224" text-anchor="end" fill="currentColor">-v</text>
<text x="578" y="132" text-anchor="end" fill="currentColor">time</text>
<polyline points="50,140 110,220 230,220 270,140 300,140 320,105 440,105 462,140 540,140" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="230" y1="35" x2="230" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<line x1="440" y1="35" x2="440" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="224" y="52" text-anchor="end" fill="currentColor">Switch rising edge: decelerate</text>
<text x="446" y="52" text-anchor="start" fill="currentColor">Latch: falling edge or index</text>
<text x="140" y="240" text-anchor="middle" fill="currentColor">Fast search (-Vfast)</text>
<text x="290" y="178" text-anchor="middle" fill="currentColor">Stop and settle</text>
<text x="380" y="95" text-anchor="middle" fill="currentColor">Slow reverse (+Vslow)</text>
<text x="500" y="160" text-anchor="middle" fill="currentColor">Set position</text>
<text x="52" y="262" fill="currentColor">Home switch signal</text>
<polyline points="50,295 230,295 230,272 440,272 440,295 580,295" fill="none" stroke="currentColor" stroke-width="2" />
</svg>

#### State Machine View

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Check : Execute rising edge
    Check --> ClearSwitch : Already inside cam zone
    Check --> SearchFast : Switch inactive
    ClearSwitch --> ClearStop : Switch cleared
    ClearStop --> SearchFast : Standstill
    SearchFast --> DecelStop : Switch rising edge
    DecelStop --> BackoffSlow : Standstill and switch still active
    BackoffSlow --> StopFinal : Reference latched
    StopFinal --> SetPosition : Standstill
    SetPosition --> Done : Position set confirmed
    Done --> Idle : Execute released
    Check --> Fault : Safety or drive not ready
    ClearSwitch --> Fault : Timeout or limit tripped
    SearchFast --> Fault : Timeout or travel-end limit
    DecelStop --> Fault : Overshoot past cam
    BackoffSlow --> Fault : Timeout or limit tripped
    Fault --> Idle : Reset
```

#### Phase Descriptions

1. **Check**: Verify permissives (safety OK, drive enabled and ready, no active axis fault). Clear the homed flag **immediately**, because from this moment the reference is no longer trustworthy.
2. **Clear switch**: If the axis starts inside the cam zone, a rising edge can never be detected. Move out of the zone first, away from the approach direction.
3. **Fast search**: Move toward the cam at the search velocity. Supervise the time and the travel-end limit.
4. **Decelerate and stop**: On the switch edge, stop the axis. The stopping distance is $d_{stop} = \frac{v^2}{2a}$. The cam must be longer than this distance, otherwise the axis can pass through the entire cam.
5. **Slow reverse and latch**: Reverse at the slow velocity. Arm the hardware latch to capture the position at the cam's trailing edge, or at the first encoder index after it.
6. **Stop and apply**: Stop, compute the offset, and assign the new coordinate to the axis.
7. **Done**: Set the homed flag, then optionally move to a park position.

#### Switch-and-Index Placement

When combining a switch with an index pulse, the switch edge should fall roughly mid-way between two index pulses. If the edge is close to an index pulse, temperature drift or switch tolerance can make the controller select the neighbouring index, producing a one-revolution error (for example 10 mm on a 10 mm pitch ballscrew). A commonly recommended margin is to keep the edge between about 25% and 75% of the index-to-index distance [Inference: exact margins vary by vendor and should be confirmed in the drive documentation].

### Coordinate Calculation

When the hardware latch captures the raw position $P_{ref}$ at the reference event, the axis has since moved on to a stopped actual position $P_{act}$. The reference point must be assigned the coordinate $P_{home}$ (often 0, or a machine-defined value). The new actual position is:

$$P_{new} = P_{act} + (P_{home} - P_{ref})$$

This shifts the whole coordinate system, so any overshoot after the latch event has no effect on accuracy.

#### Scan-Time Error with Software Detection

If the reference edge is detected in the PLC program instead of with hardware capture, the worst-case position error is:

$$\Delta x_{scan} = v_{slow} \cdot (t_{scan} + t_{filter} + t_{io})$$

where $t_{scan}$ is the PLC cycle time, $t_{filter}$ is the input filter time, and $t_{io}$ is the fieldbus/IO update latency. This is why the reference approach is performed slowly, and why hardware capture is preferred.

#### Timeout Sizing

$$t_{timeout} = k \cdot \frac{L_{travel}}{v_{search}} + t_{ramp}$$

with $k$ typically between 1.2 and 1.5 as margin, and $t_{ramp}$ the acceleration time.

**Example**

Ballscrew axis: pitch 10 mm/rev, encoder 4096 lines/rev, quadrature (x4 decoding), travel 800 mm, search speed 50 mm/s, slow speed 5 mm/s, deceleration 500 mm/s².

- Resolution: $\frac{10}{4096 \cdot 4} = 0.00061\ \text{mm/count}$
- Stopping distance (fast): $\frac{50^2}{2 \cdot 500} = 2.5\ \text{mm}$, so the cam must be clearly longer than 2.5 mm (for example 15 to 20 mm).
- Fast timeout: $1.25 \cdot \frac{800}{50} = 20\ \text{s}$, plus a ramp of about 0.1 s, so configure about 21 s.
- Software-detection error at slow speed with a 10 ms scan and 2 ms input filter: $5 \cdot 0.012 = 0.06\ \text{mm}$, which is about 98 counts. Hardware capture reduces this to well below one count.

### Structured Text Implementation

#### State Enumeration

```pascal
TYPE E_HomeState :
(
    HS_IDLE         := 0,
    HS_CHECK        := 10,
    HS_CLEAR_SWITCH := 20,
    HS_CLEAR_STOP   := 25,
    HS_SEARCH_FAST  := 30,
    HS_DECEL_STOP   := 40,
    HS_BACKOFF_SLOW := 50,
    HS_STOP_FINAL   := 60,
    HS_SET_POSITION := 70,
    HS_DONE         := 90,
    HS_FAULT        := 99
) INT;
END_TYPE
```

#### Drive-Agnostic Homing Function Block

The block computes commands and expects a separate integration layer (shown afterwards) to map them to the vendor's motion function blocks.

```pascal
FUNCTION_BLOCK FB_HomingSequence
VAR_INPUT
    bExecute      : BOOL;    // level: hold TRUE while homing
    bReset        : BOOL;    // fault reset
    bAbort        : BOOL;
    bSafetyOK     : BOOL;    // safety circuit permissive
    bDriveReady   : BOOL;
    bStandstill   : BOOL;    // from axis status
    bHomeSwitch   : BOOL;    // TRUE = inside cam zone
    bLimitNegOK   : BOOL;    // NC wiring: TRUE = not tripped
    bLimitPosOK   : BOOL;
    bRefLatched   : BOOL;    // hardware capture completed
    bSetPosDone   : BOOL;    // position-set confirmation
    rActualPos    : LREAL;   // user units
    rRefPos       : LREAL;   // captured position
    rHomePos      : LREAL;   // coordinate assigned to reference
    rFastVel      : LREAL;   // > 0, user units/s
    rSlowVel      : LREAL;   // > 0
    tFastTimeout  : TIME;
    tSlowTimeout  : TIME;
END_VAR

VAR_OUTPUT
    bBusy         : BOOL;
    bDone         : BOOL;
    bError        : BOOL;
    iErrorId      : INT;
    bHomed        : BOOL;
    rVelCmd       : LREAL;   // signed velocity command
    bMoveVel      : BOOL;    // run at rVelCmd
    bStopReq      : BOOL;    // stop axis
    bArmLatch     : BOOL;    // arm hardware capture
    bSetPos       : BOOL;    // trigger set-position
    rNewPos       : LREAL;   // value for set-position
END_VAR

VAR
    eState        : E_HomeState := HS_IDLE;
    rtExec        : R_TRIG;
    rtReset       : R_TRIG;
    tonFast       : TON;
    tonSlow       : TON;
    rRefHeld      : LREAL;
END_VAR

// ---- Edge detection and timers ----
rtExec(CLK := bExecute);
rtReset(CLK := bReset);
tonFast(IN := (eState = HS_SEARCH_FAST), PT := tFastTimeout);
tonSlow(IN := (eState = HS_CLEAR_SWITCH) OR (eState = HS_BACKOFF_SLOW),
        PT := tSlowTimeout);

// ---- Output defaults each scan ----
bMoveVel  := FALSE;
bStopReq  := FALSE;
bArmLatch := FALSE;
bSetPos   := FALSE;
rVelCmd   := 0.0;
bBusy     := (eState <> HS_IDLE) AND (eState <> HS_DONE) AND (eState <> HS_FAULT);

// ---- Global supervision (any active state) ----
IF bBusy THEN
    IF NOT bSafetyOK THEN
        iErrorId := 1;  eState := HS_FAULT;
    ELSIF NOT bDriveReady THEN
        iErrorId := 2;  eState := HS_FAULT;
    ELSIF bAbort THEN
        iErrorId := 3;  eState := HS_FAULT;
    END_IF
END_IF

// ---- State logic ----
CASE eState OF

HS_IDLE:
    bDone := FALSE;
    IF rtExec.Q THEN
        iErrorId := 0;
        bHomed   := FALSE;          // invalidate reference at start
        eState   := HS_CHECK;
    END_IF

HS_CHECK:
    IF bHomeSwitch THEN
        eState := HS_CLEAR_SWITCH;
    ELSE
        eState := HS_SEARCH_FAST;
    END_IF

HS_CLEAR_SWITCH:                    // leave cam zone on the positive side
    rVelCmd  := rSlowVel;
    bMoveVel := TRUE;
    IF NOT bLimitPosOK THEN
        iErrorId := 10;  eState := HS_FAULT;
    ELSIF tonSlow.Q THEN
        iErrorId := 11;  eState := HS_FAULT;
    ELSIF NOT bHomeSwitch THEN
        eState := HS_CLEAR_STOP;
    END_IF

HS_CLEAR_STOP:
    bStopReq := TRUE;
    IF bStandstill THEN
        eState := HS_SEARCH_FAST;
    END_IF

HS_SEARCH_FAST:                     // approach cam in negative direction
    rVelCmd  := -rFastVel;
    bMoveVel := TRUE;
    IF NOT bLimitNegOK THEN
        iErrorId := 20;  eState := HS_FAULT;   // travel end before cam
    ELSIF tonFast.Q THEN
        iErrorId := 21;  eState := HS_FAULT;
    ELSIF bHomeSwitch THEN
        eState := HS_DECEL_STOP;
    END_IF

HS_DECEL_STOP:
    bStopReq := TRUE;
    IF bStandstill THEN
        IF bHomeSwitch THEN
            eState := HS_BACKOFF_SLOW;
        ELSE
            iErrorId := 30;  eState := HS_FAULT; // overshoot past cam
        END_IF
    END_IF

HS_BACKOFF_SLOW:                    // slow reversal over trailing edge
    rVelCmd   := rSlowVel;
    bMoveVel  := TRUE;
    bArmLatch := TRUE;
    IF NOT bLimitPosOK THEN
        iErrorId := 40;  eState := HS_FAULT;
    ELSIF tonSlow.Q THEN
        iErrorId := 41;  eState := HS_FAULT;
    ELSIF bRefLatched THEN
        rRefHeld := rRefPos;        // store captured position
        eState   := HS_STOP_FINAL;
    END_IF

HS_STOP_FINAL:
    bStopReq := TRUE;
    IF bStandstill THEN
        rNewPos := rActualPos + (rHomePos - rRefHeld);
        eState  := HS_SET_POSITION;
    END_IF

HS_SET_POSITION:
    bSetPos := TRUE;
    IF bSetPosDone THEN
        bHomed := TRUE;
        eState := HS_DONE;
    END_IF

HS_DONE:
    bDone := TRUE;
    IF NOT bExecute THEN
        eState := HS_IDLE;
    END_IF

HS_FAULT:
    bError   := TRUE;
    bStopReq := TRUE;
    bHomed   := FALSE;
    IF rtReset.Q THEN
        bError := FALSE;
        eState := HS_IDLE;
    END_IF

END_CASE
```

Implementation notes:

- Outputs are reset at the top of each scan and re-asserted by the active state. This guarantees no stale motion command survives a state change.
- On a fault transition, the move command is dropped by the next scan. For tighter response, evaluate next-state logic first and output logic second, in a two-stage pattern.
- The `bStandstill` input should come from the axis's own status, ideally debounced, because a stale TRUE value on the scan right after a stop command can cause premature transitions. This is vendor- and drive-dependent.

#### Integration Layer with PLCopen Motion Blocks

```pascal
// Drive-agnostic homing commands mapped to PLCopen Part 1 blocks
IF fbHome.rVelCmd >= 0.0 THEN
    eDir := mcPositiveDirection;
ELSE
    eDir := mcNegativeDirection;
END_IF

fbMoveVel(Axis := Axis1, Execute := fbHome.bMoveVel,
          Velocity := ABS(fbHome.rVelCmd),
          Acceleration := rHomeAcc, Deceleration := rHomeAcc,
          Direction := eDir);

fbStop(Axis := Axis1, Execute := fbHome.bStopReq, Deceleration := rHomeAcc);

fbSetPos(Axis := Axis1, Execute := fbHome.bSetPos,
         Position := fbHome.rNewPos, Mode := FALSE);   // absolute set

fbHome(bStandstill := bAxisStandstill,
       bSetPosDone := fbSetPos.Done,
       rActualPos := Axis1_ActPos, ...);
```

The names of the function blocks, direction enumerations, and the hardware-latch configuration (probe input, edge selection, enabling the capture) are vendor-specific. Many platforms also provide a built-in homing function block (for example `MC_Home`, `MC_Homing`, or a vendor equivalent). Use those when the available modes cover the application, and use a custom state machine when a non-standard sequence is required.

**Output**

Expected sequence trace for a nominal run:

| Step | State | Commanded motion | Exit event |
| --- | --- | --- | --- |
| 1 | HS_IDLE | None | Execute rising edge |
| 2 | HS_CHECK | None | Switch inactive, so go to search |
| 3 | HS_SEARCH_FAST | -50 mm/s | Switch active |
| 4 | HS_DECEL_STOP | Stop | Standstill, switch still active |
| 5 | HS_BACKOFF_SLOW | +5 mm/s, latch armed | Latch captured |
| 6 | HS_STOP_FINAL | Stop | Standstill |
| 7 | HS_SET_POSITION | None | Set-position confirmed |
| 8 | HS_DONE | None | Homed flag TRUE |

#### Error Code Reference

| Code | Meaning | Typical cause |
| --- | --- | --- |
| 1 | Safety not OK | E-stop pressed, guard opened |
| 2 | Drive not ready | Drive fault, not enabled |
| 3 | Aborted | Operator or higher-level abort |
| 10 / 40 | Positive limit tripped | Wrong direction wiring, cam missing |
| 11 / 41 | Slow-phase timeout | Switch stuck, axis blocked, velocity too low |
| 20 | Negative limit reached before cam | Cam missing, sensor failed, wrong polarity |
| 21 | Fast-search timeout | Axis blocked, speed parameter too low |
| 30 | Overshoot past cam | Cam shorter than stopping distance, deceleration too low |

### Machine-Level Homing Orchestration

On a multi-axis machine, a top-level state machine sequences the individual axis homing blocks. The order is determined by mechanical collision risk, not convenience.

| Order | Axes | Rationale |
| --- | --- | --- |
| 1 | Vertical (Z) axes, lifts, clamps | Retract to a safe height so no tool collides while others move |
| 2 | Linear X/Y axes (may run in parallel if paths are independent) | Gantry-style axes need coordinated or skew-checked homing |
| 3 | Rotary axes, tool changers | Typically free of collision risk once linear axes are clear |
| 4 | Auxiliary axes, feeders, conveyors | Depends on the process |

```pascal
CASE eMachineHome OF

MH_IDLE:
    IF bHomeAllCmd AND bSafetyOK THEN
        eMachineHome := MH_Z;
    END_IF

MH_Z:
    fbHomeZ.bExecute := TRUE;
    IF fbHomeZ.bDone THEN
        fbHomeZ.bExecute := FALSE;
        eMachineHome := MH_XY;
    ELSIF fbHomeZ.bError THEN
        eMachineHome := MH_FAULT;
    END_IF

MH_XY:                                   // X and Y in parallel
    fbHomeX.bExecute := TRUE;
    fbHomeY.bExecute := TRUE;
    IF fbHomeX.bDone AND fbHomeY.bDone THEN
        fbHomeX.bExecute := FALSE;
        fbHomeY.bExecute := FALSE;
        eMachineHome := MH_ROT;
    ELSIF fbHomeX.bError OR fbHomeY.bError THEN
        fbHomeX.bAbort := TRUE;          // stop the sibling axis
        fbHomeY.bAbort := TRUE;
        eMachineHome := MH_FAULT;
    END_IF

MH_ROT:
    fbHomeC.bExecute := TRUE;
    IF fbHomeC.bDone THEN
        fbHomeC.bExecute := FALSE;
        eMachineHome := MH_COMPLETE;
    ELSIF fbHomeC.bError THEN
        eMachineHome := MH_FAULT;
    END_IF

MH_COMPLETE:
    bMachineReferenced := fbHomeZ.bHomed AND fbHomeX.bHomed
                          AND fbHomeY.bHomed AND fbHomeC.bHomed;
    IF NOT bHomeAllCmd THEN
        eMachineHome := MH_IDLE;
    END_IF

MH_FAULT:
    bMachineReferenced := FALSE;
    IF bResetCmd THEN
        eMachineHome := MH_IDLE;
    END_IF

END_CASE
```

The block instances (`fbHomeZ`, `fbHomeX`, and so on) must be called every scan, after the orchestration logic, so they see the updated `bExecute` and `bAbort` values.

### Homed Flag Management

A homed flag is only valuable if it is conservatively invalidated. Typical invalidation events:

- Homing started (before motion begins)
- Drive fault or loss of feedback
- Power cycle (for incremental feedback)
- Multi-turn battery warning or encoder error from the absolute encoder
- Parameter change affecting scaling, direction, or offset
- Axis moved with the brake open and drive disabled (for example manual release)
- Position error or following-error fault
- Reference verification failure (see below)

Interlocks tied to the flag:

- Automatic mode start permissive requires all required axes homed.
- Software travel limits are enabled only after homing completes.
- Absolute positioning commands are blocked on unhomed axes. Jog and homing commands remain allowed.

**Retention**: For absolute-encoder axes the offset is stored in retentive memory or drive parameters. For incremental axes the homed flag must *not* be retained across power cycles, since the counter value is lost.

### Reference Verification

Even when an axis is considered homed, a periodic plausibility check detects slipped couplings, belt skip, or step loss. Each time the axis passes the reference sensor in normal operation, the captured position is compared to the expected value:

$$|P_{captured} - P_{expected}| \le \epsilon$$

If the deviation exceeds the tolerance $\epsilon$ (set to a few times the sensor repeatability), the controller raises a warning or invalidates the homed flag. Comparing the result of every re-homing against the previous result is also a useful diagnostic trend, because a slow drift often indicates mechanical wear.

### Absolute Encoder Mastering

Absolute-encoder axes replace the homing search with a one-time mastering procedure:

1. Move the axis (jog, with the drive in a safe condition) to a known mechanical reference, such as a gauge block, dowel pin, or scribe mark.
2. Execute the vendor's "set absolute position" or "calibrate" function with the known coordinate.
3. The system stores an offset: $P_{user} = P_{enc,abs} - P_{offset}$.
4. Save the offset in retentive memory or drive non-volatile parameters, and record it in the machine documentation.

On start-up, the controller:

1. Reads the absolute position and the encoder status or error flags.
2. Checks the multi-turn battery or gear status.
3. Optionally verifies plausibility against a reference sensor on the first pass.
4. Sets the homed flag only if all checks pass.

Replacing a motor, encoder, or coupling invalidates the stored offset, so remastering is a required service step.

### Special Cases

#### Rotary and Modulo Axes

Rotary axes typically use a cam plus the index pulse. The position range is a modulo range, for example $P \in [0, 360)$ degrees. Search direction is often unrestricted because there are no travel ends, but the cam approach direction must still be consistent for repeatability.

#### Gantry (Dual-Drive) Axes

Two parallel motors drive a single beam. Each side has its own reference sensor, and the sequence is:

1. Home each side to its own switch, either independently or one at a time.
2. Compute the skew, $\delta = P_{slave} - P_{master}$, at the latch events.
3. Compare $\delta$ against the allowed squareness tolerance and apply the correction offset.
4. Re-enable the gantry coupling and move to the park position.

Moving a skewed gantry as one unit without this step can bind the mechanics.

#### Open-Loop Steppers

With no feedback, the controller cannot detect lost steps. Home on every power-up, and consider re-homing periodically or after faults. Where available, use stall detection or a reference sensor check as a verification layer.

#### Discrete Actuators and Return-to-Initial-State

For pneumatic or discrete-sensor machines, "homing" is a **return-to-initial-state** routine:

- Each actuator is driven to its defined home position (for example cylinder retracted) in a safe order, with sensor feedback and a timeout.
- The sequence checks the machine's initial conditions (guards closed, clamps open, no part in transfer) before allowing automatic cycle start.
- In SFC or GRAFCET terms, the routine forces the sequence to its initial step only when all initial-condition transitions are satisfied. In GEMMA terms this is mode A6.
- Where parts may be present at the time of a stop, a separate recovery path (GEMMA A5) may be required before reset to the initial state.

### Safety Considerations

- Position is unknown during homing, so **software limits are not protective**. Hardware travel-end switches (wired NC), hard mechanical stops, and safety functions are the protection layer.
- Homing speeds should be reduced, and where risk assessment requires, motion should be enabled by hold-to-run or in a safe-limited-speed mode.
- Limit switches used for protection should be independent of the reference function unless risk assessment explicitly permits dual use.
- Hard-stop homing requires verified mechanical strength and carefully bounded torque or current.
- Fault handling must ensure a safe state, for example axis stopped and the homed flag cleared, and must not retry blindly.
- Applicable safety standards and risk assessments define the final requirements. This text is informational and does not replace them.

### Vendor Terminology Reference

| Concept | Common terms |
| --- | --- |
| Homing | Referencing, reference point approach, zero return, origin search, home search |
| Home cam / switch | Reference cam, home sensor, origin proximity, datum switch |
| Index pulse | Zero mark, marker pulse, Z pulse, C channel |
| Hardware latch | Touch probe, probe input, registration, capture |
| Absolute offset | Calibration, mastering, absolute adjustment |

Vendors typically expose homing through a built-in motion instruction or axis parameter set, for example a motion-axis-home instruction with active, passive, and absolute modes, or a drive homing-mode parameter. Mode names, parameters, and detailed behavior differ between platforms and firmware versions.

### Commissioning and Validation Checklist

1. Verify the direction convention: a positive command increases the position value and moves the axis in the intended direction.
2. Verify limit switch wiring (NC), polarity, and that the tripped state is seen by both the PLC and the drive.
3. Verify the home switch polarity and that the cam length exceeds the stopping distance at the search speed.
4. Run the homing sequence at a conservative speed first, with a hand on the emergency stop.
5. Verify the switch/index relationship, ensuring the edge is not near an index pulse.
6. Repeat homing at least 10 times from both sides of the cam and record the captured positions to assess repeatability.
7. Test the fault paths: blocked axis, disconnected switch, tripped travel-end limit, safety trip during homing, and power loss mid-homing.
8. Confirm that the homed flag clears on every defined invalidation event.
9. Confirm that software limits and absolute positioning remain blocked until homing completes.
10. Document final parameters (speeds, offsets, timeouts, home coordinate) and archive the PLC project.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Starting on the cam without clearing it | No edge is detected, the axis runs into the limit | Include a clear-switch state |
| Cam shorter than stopping distance | Axis overshoots the cam, the reverse logic mistakes the cam state | Size the cam properly and fault on overshoot |
| Software-scan edge detection | Position error proportional to speed and scan time | Use a hardware latch |
| Homed flag retained after power loss on incremental axes | Machine believes a stale reference is valid | Do not retain the flag |
| Homed flag not cleared at start | A failed attempt leaves the old flag set | Clear at the start |
| Switch edge near the index pulse | One-revolution jumps | Reposition the switch or use the edge only |
| No timeouts | Axis grinds against an obstacle indefinitely | Supervise every motion phase |
| Using the travel-end limit as the reference without a design review | Safety function degraded, mechanical wear | Separate protection and reference where possible |
| Ignoring the gantry skew | Mechanical binding | Check skew and apply the correction |

**Conclusion**

Homing is a state machine that converts an unknown mechanical position into a trusted coordinate system. A robust implementation combines a conservative sequence (clear the cam, fast search, stop, slow reversal, hardware latch, set position), supervised phases with timeouts and fault exits, a carefully managed homed flag, and verification that the reference remains valid during operation. At the machine level, homing is orchestrated in collision-safe order and acts as a gate to automatic operation. Because drive features and terminology differ, the principles above should be mapped to the specific controller and drive documentation in use.

**Related Topics**

- PLCopen Motion Control function blocks (MC_Home, MC_SetPosition, MC_MoveVelocity, MC_Stop)
- CiA 402 homing methods and drive profile configuration
- Touch probe / hardware position capture configuration
- GEMMA mode design and initial-state recovery
- SFC and GRAFCET initial steps and forced steps
- Fault handling, reset, and restart-after-stop state machines
- Gantry synchronization and squaring
- Absolute encoder types, battery-backed multi-turn systems, and encoder diagnostics
- Software travel limits and axis supervision (following-error monitoring)
- Safe limited speed and safe motion functions during commissioning