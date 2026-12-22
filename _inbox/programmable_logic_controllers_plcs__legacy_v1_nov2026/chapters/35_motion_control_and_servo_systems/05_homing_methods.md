## Homing Methods

### Overview

**Homing** (also called referencing, zeroing, or return-to-reference) is the procedure that establishes the relationship between the axis position known to the controller and the physical machine position. It is required whenever the feedback device cannot report a trustworthy absolute position at power-up.

- **Incremental encoders** (quadrature A/B, with an optional index/marker/Z pulse) report only position *changes*. Their count is lost or undefined at power-up.
- **Absolute encoders** report position directly but still need a one-time calibration (the "encoder adjustment") that ties their internal zero to the machine zero.
- **Stepper systems without feedback** have no position knowledge at all, so a physical reference event is required.

Until an axis is homed, the controller typically cannot guarantee that absolute moves, software travel limits, or cam and gearing positions are meaningful. Many platforms fault or reject absolute moves on an unhomed axis, though this behavior is vendor-specific.

The homing procedure typically does the following:

1. Moves the axis, or waits for external movement, until a **reference event** occurs. The event can be a switch edge, an index pulse, a mechanical hard stop, or a limit switch.
2. **Captures** the position at that event, ideally with hardware latching.
3. **Assigns** a known position value to that captured point, optionally applying a home offset.
4. Marks the axis as **homed**, and optionally enables software limits.

### Terminology

| Term | Meaning |
| --- | --- |
| Home / reference position | The position value assigned to the reference event |
| Home switch (reference cam, dog, proximity sensor) | A discrete sensor active over a defined region of travel; its edge is often used as the reference |
| Limit switches (positive/negative end-of-travel) | Sensors at the ends of travel, normally used for protection, sometimes also used as homing references |
| Index / marker / Z pulse | One pulse per encoder revolution (rotary) or at fixed reference marks (linear scale) |
| Home offset | Distance from the reference event to the machine zero, added after capture |
| Search speed | Higher speed used to find the switch region |
| Creep (zero-search) speed | Lower speed used for the final, accurate approach |
| Touch probe / hardware latch | Hardware capture of the position at the instant of an input edge, with microsecond-class timing |
| Active homing | The controller moves the axis during homing |
| Passive homing | The axis is moved externally (or by jogging), and the controller only captures the reference event |
| Homed flag | Status bit indicating that the axis position reference is valid |

### Where Homing Is Executed

Homing can be executed by the controller or by the drive.

| Architecture | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| Controller-based | The PLC/motion controller generates the moves, monitors inputs, captures position, and sets the position | Full flexibility, custom sequences, consistent across drive brands | Capture accuracy depends on hardware latching or the scan/bus cycle |
| Drive-based (for example a CiA 402 homing mode) | The drive runs the homing method internally; the controller starts it and monitors status | Fast local capture, standardized methods | Method set depends on drive; the controller must resynchronize its position after homing |

```mermaid
flowchart LR
    A["PLC homing command"] --> B{"Where is homing executed?"}
    B -- "Controller-based" --> C["Motion task generates search and creep moves"]
    C --> D["Hardware latch or touch probe captures edge"]
    D --> E["Controller sets axis position and homed flag"]
    B -- "Drive-based" --> F["Drive enters homing mode and runs method"]
    F --> G["Drive captures edge locally"]
    G --> H["Drive reports homing attained"]
    H --> I["Controller resynchronizes position and sets homed flag"]
```

### Reference Signals and Capture Accuracy

#### Position Capture Uncertainty

The accuracy of a switch-based reference depends on how the edge is detected.

For **software polling** (the PLC samples the switch in its scan or motion cycle), the worst-case capture error while moving at creep speed $v_c$ is:

$$\Delta x_{sw}\approx v_c\,(t_{filter}+t_{cycle})$$

where $t_{filter}$ is the input filter time and $t_{cycle}$ is the sampling period. For **hardware latching**, the error is dominated by the latch jitter $t_{jitter}$:

$$\Delta x_{hw}\approx v_c\,t_{jitter}$$

**Example**

Creep speed $v_c=5$ mm/s, input filter 1 ms, motion cycle 4 ms, and hardware latch jitter 10 µs:

- Software polling: $\Delta x_{sw}\approx 5\times(0.001+0.004)=0.025$ mm
- Hardware latch: $\Delta x_{hw}\approx 5\times 0.00001=0.00005$ mm

The sensor itself also contributes switching-point scatter and hysteresis, typically larger than the latch jitter. Hardware latching removes the controller timing error but not the sensor error.

#### Sensor Considerations

- **Approach the switch edge from the same direction every time** (unidirectional final approach) so that switching hysteresis cancels out of the repeatability.
- **Use the same edge** (rising or falling) every time.
- **Prefer normally closed (NC) wiring for limit switches** so that a broken wire is detected as an active limit, not a silent loss of protection. Home switches may be NO or NC depending on the application; follow the documented polarity configuration.
- **Do not use a safety-rated limit as the sole homing reference** without considering that the safety function takes priority.
- **Keep the creep speed low enough** that the stopping distance after capture does not run the axis into a hard limit.

### Homing Method Catalog

The following families cover the methods found on most PLC and motion platforms.

#### 1. Direct (Immediate) Homing

The controller assigns a position value to the current physical position without any motion.

- **Absolute direct:** current position := specified value.
- **Relative direct:** current position := current position + specified offset (shifts the coordinate system).

Typical use: absolute encoders after calibration, test or simulation, manual positioning to a mark followed by a "set home" command, and axes where no sensor is available.

#### 2. Home Switch Only

The axis searches for the home switch and uses one of its edges as the reference. The final approach is slow and unidirectional.

- Accuracy is limited by switch repeatability and capture timing.
- A typical sequence is fast search, stop, back off, then slow approach with latch.

#### 3. Home Switch with Index Pulse (Switch-Marker)

The home switch only identifies the *region*. The first index pulse after the switch edge (in the defined direction) is the precise reference. Accuracy equals the encoder's index repeatability, which is typically better than a mechanical switch.

**Placement of the switch edge relative to the index pulse is critical.** If the switch edge scatter spans an index pulse, the axis sometimes homes to one index and sometimes to the next, which causes a shift of exactly one index pitch.

For a rotary encoder driving a linear axis through a ball screw of lead $L$ (mm per screw revolution) and a gear ratio $i$ (motor revolutions per screw revolution), the index pitch at the load is:

$$p_{idx}=\frac{L}{i}$$

If the switch edge uncertainty is $\pm\delta$ and the edge is placed midway between two index pulses, the usable margin is:

$$m=\frac{p_{idx}}{2}-\delta$$

**Example**

Ball screw lead $L=10$ mm, direct drive ($i=1$), so $p_{idx}=10$ mm. If switch edge scatter is $\delta=0.3$ mm and the edge is placed 5 mm before an index pulse, the margin is $m=5-0.3=4.7$ mm. Placing the edge only 0.2 mm before the index pulse would make the result unreliable ($m<0$).

Practical consequence: after mounting or moving the home switch, **check the edge-to-index distance** (many drives display it) and adjust the switch by half an index pitch if needed.

#### 4. Limit Switch Homing

The axis travels to an end-of-travel limit switch and uses it as the reference. This saves a sensor but has drawbacks:

- The limit must be handled specially during homing (otherwise it faults).
- The limit may be positioned for protection, not accuracy.
- Repeated limit hits increase wear.

#### 5. Limit Switch with Index Pulse

As with the home switch with index, but the limit switch edge selects the region, and the first index pulse after leaving the switch is the reference.

#### 6. Index Pulse Only

The axis moves in a defined direction and the first index pulse is the reference. This is meaningful only when the **travel is shorter than one index pitch** or the starting region is otherwise unambiguous. It is used mainly for rotary axes with a single revolution of travel, or for referencing relative to a known zone.

#### 7. Hard-Stop (Block) Homing

The axis moves at low speed and reduced torque or current limit against a mechanical stop. The reference event is detected by one of the following:

- Following error exceeding a threshold.
- Torque or current reaching the limit.
- Velocity falling below a threshold for a minimum dwell time.

After detection, the axis backs off by a defined offset and the position is set.

The torque limit must exceed friction and acceleration torque but stay below what the mechanics tolerate:

$$T_{limit}>T_{friction}+J_{total}\,\alpha_{homing}+T_{gravity}$$

**Example** (vertical-load influence is zero here, so $T_{gravity}=0$)

A ball-screw axis has $T_{friction}=0.15$ N·m and $J_{total}\alpha_{homing}=0.2$ N·m. The minimum limit is $0.35$ N·m. Setting $T_{limit}=0.5$ N·m gives a margin of about 1.4× [Inference: a rule-of-thumb margin].

The force applied to the stop for a screw of lead $L$ and efficiency $\eta$ is:

$$F=\frac{2\pi\,T\,\eta}{L}$$

With $T=0.5$ N·m, $\eta=0.9$, $L=0.01$ m:

$$F=\frac{2\pi(0.5)(0.9)}{0.01}\approx 283\ \text{N}$$

This must be checked against the stop's and the mechanics' allowable load. Hard-stop homing can stress mechanics and is generally less repeatable than index-based methods (stop compliance and torque-detection thresholds vary). Dwell time and backoff distance settings also influence the result.

#### 8. Absolute Encoder Adjustment

For single-turn or multi-turn absolute encoders, the position is read directly from the encoder. The commissioning step stores an offset so that the encoder reading maps to machine coordinates:

$$x_{axis}=x_{enc}-x_{enc,ref}+x_{ref}$$

where $x_{enc,ref}$ is the encoder reading at a known mechanical reference position and $x_{ref}$ is the machine coordinate assigned there.

Key considerations:

- **Single-turn** absolute encoders report position within one revolution only. Axes with more than one revolution of travel lose the revolution count at power-down unless a multi-turn device or an external reference is used.
- **Multi-turn** encoders count revolutions using a gear train, battery buffer, or energy-harvesting mechanism. The usable range is finite (a power of two revolutions, such as 4096). The travel must fit inside the range and the range wrap point should lie *outside* the travel.
- The adjustment offset must be **stored** in the controller (retentive) or drive, and **restored** after a controller replacement. After a motor or encoder replacement, the offset must be re-established.
- Wrap-around handling for modulo axes must be configured consistently with the gear ratio, otherwise a position jump occurs at the wrap point.
- Absolute encoder adjustment is typically a one-time commissioning action. It is not repeated at each power-up.

#### 9. Distance-Coded Reference Marks

Some linear scales provide reference marks at unequal spacings. After traversing two adjacent marks, the scale electronics or controller computes the absolute position from the spacing pattern. This shortens the required travel to establish position compared with homing to a single index. The traverse length depends on the scale's mark layout (see the scale datasheet).

#### 10. Passive Homing

The axis is moved by an external agent (manual jog, another drive, or a process) while the controller monitors the reference signal and sets the position on the event. Passive homing applies to axes the controller cannot move autonomously, or when active homing is unsafe.

#### 11. Home on Current Position

Defines the current position as the home position. This is the CiA 402 equivalent of direct homing.

### Standardized Homing Methods (CiA 402 / IEC 61800-7)

The CiA 402 drive profile (mapped in IEC 61800-7) defines numbered homing methods, selected through the homing method object. Drives that implement the profile support a subset.

| Method number(s) | Reference used |
| --- | --- |
| 1 | Negative limit switch and index pulse |
| 2 | Positive limit switch and index pulse |
| 3, 4 | Home switch (initial search toward the positive side) and index pulse |
| 5, 6 | Home switch (initial search toward the negative side) and index pulse |
| 7 to 10 | Home switch with positive limit switch (used to reverse direction) and index pulse |
| 11 to 14 | Home switch with negative limit switch (used to reverse direction) and index pulse |
| 15, 16 | Reserved |
| 17 to 30 | Same as 1 to 14 respectively, but **without** the index pulse (the switch edge is the reference) |
| 31, 32 | Reserved |
| 33, 34 | Index pulse only (negative / positive direction) |
| 35 | Current position as home (37 in older revisions of the profile) |
| Negative numbers | Manufacturer-specific (often used for hard-stop or vendor-specific methods) |

The exact starting direction, the edge used (rising or falling), and the side of the switch region on which the index pulse is taken differ per method and are defined by the timing diagrams in the profile and drive manual. **Always verify the selected method against the drive documentation diagrams.** Implemented method sets vary between drives.

#### Key Object Dictionary Entries

| Index | Object | Purpose |
| --- | --- | --- |
| 0x6060 | Modes of operation | Select homing mode (value 6) |
| 0x6098 | Homing method | Select method number |
| 0x6099 | Homing speeds | Sub 1: speed during search for switch; Sub 2: speed during search for zero (creep) |
| 0x609A | Homing acceleration | Acceleration used in homing |
| 0x607C | Home offset | Offset from the zero/reference position to the home position |
| 0x6040 | Controlword | Bit 4 starts homing; bit 8 halts |
| 0x6041 | Statusword | Bit 10 target reached, bit 12 homing attained, bit 13 homing error |

### Generic Switch-and-Index Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" role="img" aria-label="Home switch and index pulse homing layout (svg_diagram)">
<title>Home Switch and Index Pulse Homing Layout (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Home Switch and Index Pulse Homing Layout (svg_diagram)</text>
<line x1="40" y1="130" x2="600" y2="130" stroke="currentColor" stroke-width="2" />
<rect x="260" y="95" width="135" height="30" fill="#1f77b4" opacity="0.35" stroke="#1f77b4" stroke-width="2" />
<text x="327" y="88" text-anchor="middle" font-size="12" fill="currentColor">Home switch active region</text>
<line x1="60" y1="110" x2="60" y2="150" stroke="#d62728" stroke-width="4" />
<text x="60" y="168" text-anchor="middle" font-size="12" fill="currentColor">-Limit</text>
<line x1="580" y1="110" x2="580" y2="150" stroke="#d62728" stroke-width="4" />
<text x="580" y="168" text-anchor="middle" font-size="12" fill="currentColor">+Limit</text>
<g stroke="currentColor" stroke-width="2">
<line x1="80" y1="120" x2="80" y2="140" />
<line x1="150" y1="120" x2="150" y2="140" />
<line x1="220" y1="120" x2="220" y2="140" />
<line x1="290" y1="120" x2="290" y2="140" />
<line x1="360" y1="120" x2="360" y2="140" />
<line x1="500" y1="120" x2="500" y2="140" />
</g>
<line x1="430" y1="115" x2="430" y2="145" stroke="#2ca02c" stroke-width="4" />
<text x="430" y="186" text-anchor="middle" font-size="12" fill="#2ca02c">Home = first index after switch edge</text>
<text x="215" y="156" text-anchor="middle" font-size="11" fill="currentColor">Index pulses</text>
<line x1="395" y1="105" x2="395" y2="155" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="395" y="204" text-anchor="middle" font-size="11" fill="currentColor">Switch edge midway between index pulses</text>
<line x1="540" y1="228" x2="410" y2="228" stroke="#d62728" stroke-width="2" />
<polygon points="410,228 420,223 420,233" fill="#d62728" />
<text x="475" y="246" text-anchor="middle" font-size="11" fill="currentColor">1 Search (fast)</text>
<line x1="380" y1="262" x2="450" y2="262" stroke="#1f77b4" stroke-width="2" />
<polygon points="450,262 440,257 440,267" fill="#1f77b4" />
<text x="415" y="276" text-anchor="middle" font-size="11" fill="currentColor">2 Reverse and creep (slow)</text>
</svg>

The generic sequence for a switch-plus-index method is:

```mermaid
flowchart TD
    A["Start homing"] --> B{"Home switch active at start?"}
    B -- "Yes" --> C["Move out of switch region"]
    B -- "No" --> D["Fast search toward switch"]
    C --> D
    D --> E["Switch detected: decelerate and stop"]
    E --> F["Reverse at creep speed until switch edge leaves"]
    F --> G["Continue at creep speed to first index pulse"]
    G --> H["Hardware latch captures index position"]
    H --> I["Stop and apply home offset"]
    I --> J["Set axis position and homed flag"]
    D -. "Travel limit hit before switch" .-> K["Reverse search direction or raise error"]
```

**Key Points**

- Use a fast phase to find the switch, then a slow phase for the accurate capture.
- Make the final approach in the same direction every time.
- Use hardware latching wherever the platform supports it.
- Handle the case where the axis starts *on* the switch and the case where the axis hits a travel limit before finding the switch.

### Home Offset and Position Assignment

After capturing a reference event at a raw position $c$, the controller must define the coordinate system so that the captured point corresponds to the home position value $P_{home}$. If the axis has traveled on to a current raw position $p$ by the time the assignment is made, then the new position to assign at the current location is:

$$x_{new}=P_{home}+(p-c)$$

This makes the position at the captured point equal $P_{home}$ even though the axis moved on while stopping. A **home offset** (distance between the reference event and machine zero) is incorporated by choosing $P_{home}$ appropriately. For example, if the reference event lies 12.5 mm *positive* of the machine zero, then $P_{home}=+12.5$ mm.

### Platform Implementation

#### PLCopen Homing Blocks

PLCopen Motion Control Part 1 defines `MC_Home`, with inputs such as `Axis`, `Execute`, `Position`, and `BufferMode`. The `Position` input is the absolute position assigned when the reference signal is detected. The homing method itself is typically configured in the axis or technology object, not on the block. PLCopen also defines `MC_SetPosition` (assigns a new position to the axis without motion, in absolute or relative mode) and `MC_TouchProbe` (records the axis position when a trigger input event occurs).

PLCopen Part 5 (Homing Procedures) defines further blocks that express homing modes, such as `MC_StepAbsoluteSwitch`, `MC_StepLimitSwitch`, `MC_StepReferencePulse`, `MC_StepDistanceCoded`, and `MC_StepBlock`. Platform support for Part 5 varies, so verify availability in the current library documentation.

#### Vendor Examples

The following table lists representative terminology. Verify exact parameters, values, and behavior against the current vendor documentation and firmware.

| Platform | Homing instruction / block | Representative options |
| --- | --- | --- |
| Rockwell Logix | `MAH` (Motion Axis Home) | Active or Passive home mode; home sequence types Immediate, Switch, Marker, Switch-Marker; unidirectional or bidirectional, forward or reverse direction; home position, offset, speeds |
| Siemens S7-1500 | `MC_Home` | `Mode` values include absolute direct homing, relative direct homing, passive homing, active homing, and absolute encoder adjustment modes; reference cam (home switch) and approach direction configured in the technology object |
| Beckhoff TwinCAT NC | `MC_Home` (and NC calibration) | Calibration based on reference cam plus sync pulse, hardware latch, software sync, or absolute encoder; configured in the axis reference settings |
| Omron Sysmac | `MC_Home`, `MC_HomeWithParameter` | Methods such as home proximity input with reversal, limit inputs only, home preset, and push-against-stopper; homing parameters in axis settings or block inputs |
| Mitsubishi motion / simple-motion modules | Home position return function | Proximity dog method, count methods, data set method, scale origin signal detection, driver home position return |
| CiA 402 drives (generic) | Homing mode objects | Method numbers 1 to 35 and manufacturer-specific negatives |

Rockwell's **Passive** mode and Siemens' **passive homing** correspond to the passive homing concept above. Rockwell's Immediate and Siemens' direct modes correspond to direct homing.

#### Structured Text: Controller-Based Switch Homing Sequence

The state machine below implements the "home switch only" method with a unidirectional creep approach and hardware capture. It calls PLCopen-style blocks. Library names, enumerations, and the trigger reference configuration vary between platforms. This is an illustrative pattern, not production-ready code: it does not manage travel-limit hits, the case of a missing switch, or reversal at the end of travel.

```iecst
FUNCTION_BLOCK FB_HomeSwitchCreep
VAR_IN_OUT
    Axis    : AXIS_REF;
    Trigger : TRIGGER_REF;   // hardware capture: source = home switch input, rising edge (platform-specific configuration)
END_VAR
VAR_INPUT
    Execute     : BOOL;
    HomeSwitch  : BOOL;      // TRUE = home switch active (correct polarity applied)
    ActPos      : LREAL;     // actual position, refreshed every scan (e.g. from MC_ReadActualPosition)
    SearchVel   : LREAL;     // units/s
    CreepVel    : LREAL;     // units/s
    Acc         : LREAL;     // units/s^2
    Dec         : LREAL;     // units/s^2
    Jerk        : LREAL;     // units/s^3
    HomePos     : LREAL;     // position value assigned at the captured edge
    StepTimeout : TIME := T#60S;
END_VAR
VAR_OUTPUT
    Done      : BOOL;
    Busy      : BOOL;
    Error     : BOOL;
    ErrorStep : INT;
END_VAR
VAR
    State, PrevState : INT;
    rExec   : R_TRIG;
    fbVel   : MC_MoveVelocity;
    fbHalt  : MC_Halt;
    fbProbe : MC_TouchProbe;
    fbSet   : MC_SetPosition;
    tStep   : TON;
    CapPos  : LREAL;
    VelCmd  : LREAL;
    DirCmd  : MC_Direction;
    bTimed  : BOOL;
END_VAR

rExec(CLK := Execute);

// ---- transitions, evaluated from the outputs of the previous scan ----
CASE State OF
    0:  // idle
        IF rExec.Q THEN
            Done := FALSE;  Error := FALSE;  ErrorStep := 0;  Busy := TRUE;
            IF HomeSwitch THEN State := 10; ELSE State := 20; END_IF;
        END_IF;

    10: // leave the switch region moving in the negative direction
        IF NOT HomeSwitch THEN State := 12; END_IF;
    12: // halt
        IF fbHalt.Done THEN State := 20; END_IF;

    20: // fast search in the positive direction
        IF HomeSwitch THEN State := 22; END_IF;
    22: // halt (axis stops inside the switch region)
        IF fbHalt.Done THEN State := 30; END_IF;

    30: // back off in the negative direction until the switch is inactive
        IF NOT HomeSwitch THEN State := 32; END_IF;
    32: // halt (axis stops on the inactive side)
        IF fbHalt.Done THEN State := 40; END_IF;

    40: // creep in the positive direction, hardware latch captures the rising edge
        IF fbProbe.Done THEN
            CapPos := fbProbe.RecordedPosition;
            State  := 42;
        END_IF;
    42: // halt
        IF fbHalt.Done THEN State := 50; END_IF;

    50: // assign the position so the captured point equals HomePos
        IF fbSet.Done THEN State := 60; END_IF;

    60: // finished; wait for Execute to be released
        Done := TRUE;  Busy := FALSE;
        IF NOT Execute THEN Done := FALSE; State := 0; END_IF;

    900: // error: axis is halted, wait for Execute to be released
        Busy := FALSE;  Error := TRUE;
        IF NOT Execute THEN Error := FALSE; State := 0; END_IF;
END_CASE;

// ---- per-step timeout and error supervision ----
bTimed := (State = 10) OR (State = 20) OR (State = 30) OR (State = 40);
tStep(IN := bTimed AND (State = PrevState), PT := StepTimeout);   // restarts on every state change
PrevState := State;

IF (State <> 0) AND (State <> 60) AND (State <> 900) THEN
    IF tStep.Q OR fbVel.Error OR fbHalt.Error OR fbProbe.Error OR fbSet.Error THEN
        ErrorStep := State;
        State := 900;
    END_IF;
END_IF;

// ---- commands for the (possibly new) state ----
CASE State OF
    10: VelCmd := SearchVel;  DirCmd := mcNegativeDirection;
    20: VelCmd := SearchVel;  DirCmd := mcPositiveDirection;
    30: VelCmd := SearchVel;  DirCmd := mcNegativeDirection;
    40: VelCmd := CreepVel;   DirCmd := mcPositiveDirection;
END_CASE;

fbVel(Axis := Axis,
      Execute := (State = 10) OR (State = 20) OR (State = 30) OR (State = 40),
      Velocity := VelCmd, Acceleration := Acc, Deceleration := Dec, Jerk := Jerk,
      Direction := DirCmd, BufferMode := mcAborting);

fbHalt(Axis := Axis,
       Execute := (State = 12) OR (State = 22) OR (State = 32) OR (State = 42) OR (State = 900),
       Deceleration := Dec, Jerk := Jerk);

fbProbe(Axis := Axis, TriggerInput := Trigger,
        Execute := (State = 40), WindowOnly := FALSE);

fbSet(Axis := Axis, Execute := (State = 50),
      Position := HomePos + (ActPos - CapPos),   // Mode FALSE = absolute
      Mode := FALSE);
```

Design checks for this sequence:

- After the back-off phase, the axis overshoots the falling edge by roughly $v_s^2/(2\,Dec)$. The subsequent creep move needs about $v_c^2/(2\,Acc)$ to reach constant speed. The creep speed should be fully established before the edge is reached, so confirm $v_s^2/(2\,Dec)\ge v_c^2/(2\,Acc)$.
- The `ActPos` value used in state 50 is valid because the axis is stationary after the halt.
- Software limits should be disabled or widened during homing (see the commissioning section), but hardware limits must remain active.

#### Structured Text: Drive-Based Homing (CiA 402 Pattern)

The pattern below shows the objects used to start and monitor drive-resident homing. `DriveWriteSDO` and `DriveReadStatus` are placeholders for the fieldbus parameter and process data services of your platform.

```iecst
CASE HomeStep OF
    0:  // configure
        DriveWriteSDO(16#6060, 0, 6);      // modes of operation = homing mode
        DriveWriteSDO(16#6098, 0, 17);     // homing method (example: 17 = negative limit switch, no index pulse)
        DriveWriteSDO(16#6099, 1, SearchSpeed);   // speed during search for switch (drive units)
        DriveWriteSDO(16#6099, 2, CreepSpeed);    // speed during search for zero (drive units)
        DriveWriteSDO(16#609A, 0, HomingAccel);   // homing acceleration
        DriveWriteSDO(16#607C, 0, HomeOffset);    // home offset (drive units)
        HomeStep := 10;

    10: // start: operation enabled, then set bit 4 of the controlword
        Controlword := 16#001F;
        HomeStep := 20;

    20: // monitor
        Status := DriveReadStatus();
        IF (Status AND 16#2000) <> 0 THEN         // bit 13: homing error
            HomeStep := 900;
        ELSIF (Status AND 16#1400) = 16#1400 THEN // bit 12 attained and bit 10 target reached
            Controlword := 16#000F;               // clear bit 4
            HomeStep := 30;
        END_IF;

    30: // resynchronize the controller position reference to the drive, then set the homed flag
        AxisHomed := TRUE;
        HomeStep := 0;

    900: // error handling
        Controlword := 16#0100 OR 16#000F;        // halt (bit 8)
END_CASE;
```

Units for speeds, acceleration, and offset are drive-specific, and many drives ignore or reinterpret objects not supported by their implementation. After drive-based homing, the controller must read back the drive position, and the controller's own axis position may need to be re-initialized before motion resumes.

### Absolute Encoder Commissioning Procedure

1. **Move the axis** to a known mechanical reference (a gauge block, dowel, or hard stop with a known offset), or to a position measured with an external instrument.
2. **Read the encoder value** at that position.
3. **Compute and store** the offset: $x_{enc,ref}$ (the raw reading) with the assigned machine coordinate $x_{ref}$.
4. **Verify** by moving to the reference from both directions and comparing the reported position.
5. **Back up** the stored offset (project, parameter backup) so it can be restored after a controller or drive replacement.
6. **Confirm the multi-turn range:** verify that the wrap point is outside the travel range and that a power cycle preserves the position.

### Selection Guide

| Requirement | Suitable methods | Notes |
| --- | --- | --- |
| Highest repeatability, incremental encoder | Home switch with index pulse (hardware latch) | Place the switch edge midway between index pulses |
| Moderate repeatability, simple hardware | Home switch only | Limited by switch and hysteresis |
| Minimal sensors | Limit switch homing or hard-stop homing | Check wear and mechanical stress |
| No power-up motion allowed | Absolute encoder (multi-turn) with adjustment | Requires retentive offset and range check |
| Axis cannot be moved by the controller | Passive homing | Controller captures only |
| Very short travel establishing position | Distance-coded reference marks | Scale-dependent |
| Rotary axis within one revolution | Index pulse only | Valid only if no ambiguity exists |
| Test, simulation, or manual set | Direct homing | No reference event, no verification |

```mermaid
flowchart TD
    A["Select homing method"] --> B{"Absolute encoder with valid multi-turn range?"}
    B -- "Yes" --> C["Absolute encoder adjustment (one-time) and direct homing"]
    B -- "No" --> D{"Can the controller move the axis safely?"}
    D -- "No" --> E["Passive homing"]
    D -- "Yes" --> F{"Home switch available?"}
    F -- "Yes" --> G{"Index pulse available and edge placement verified?"}
    G -- "Yes" --> H["Home switch with index pulse"]
    G -- "No" --> I["Home switch only, with hardware latch"]
    F -- "No" --> J{"Limit switch usable as reference?"}
    J -- "Yes" --> K["Limit switch homing (with index if available)"]
    J -- "No" --> L["Hard-stop homing with torque limit"]
```

### Safety and Commissioning

1. **Verify direction and polarity first.** Confirm that a positive command moves the axis in the direction the software believes is positive, and confirm that each switch input reads correctly (NO or NC) before running a full homing sequence.
2. **Test the limit switches** by actuating them manually (or at very low speed) to verify that the hardware or software protection stops the axis.
3. **Start with reduced speeds and torque limits**, and increase only after the sequence is verified.
4. **Keep an emergency stop and a travel limit available** during the first homing runs.
5. **Handle software limits deliberately.** Software travel limits are meaningful only after homing. They are commonly ignored or disabled until the axis is homed, then enabled by the controller. Confirm the platform's behavior.
6. **Check for collision risks** at power-up, since the axis may start anywhere, including inside the switch region or at a travel end.
7. **Gantry and dual-drive axes** (two motors on one axis) may need each side referenced separately to square the structure, followed by coupling. Referencing only one side can leave the gantry skewed.
8. **Vertical axes** with brakes and gravity loads require special care because releasing the brake and moving at low torque can drop the load. Hard-stop homing on a vertical axis needs the gravity term included in the torque limit.
9. **Retention.** Decide whether the homed flag survives power cycles and controller mode changes. For incremental feedback it typically does not; for absolute feedback it may, depending on configuration.

### Verifying Repeatability

Repeatability is verified by homing the axis several times and measuring the resulting position with an independent instrument (dial gauge or laser interferometer) or by recording the reported position at a fixed mechanical reference.

For $N$ trials with results $x_i$ and mean $\bar{x}$, the sample standard deviation is:

$$\sigma=\sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i-\bar{x})^2}$$

**Example**

Ten homing runs give deviations from a fixed mechanical reference, in µm: $+2,-1,0,+3,-2,+1,0,-1,+2,-3$.

- Mean: $\bar{x}=0.1$ µm
- Sum of squared deviations: $32.9$ µm²
- Standard deviation: $\sigma=\sqrt{32.9/9}\approx1.91$ µm
- Peak-to-peak: $6$ µm
- Approximate $\pm3\sigma$ band: $\pm5.7$ µm

**Output** (summary)

| Statistic | Value |
| --- | --- |
| Mean deviation | 0.1 µm |
| Standard deviation | 1.91 µm |
| Peak-to-peak | 6 µm |
| $\pm3\sigma$ | ±5.7 µm |

Repeat the test from different starting positions, both start directions, and at operating temperature, since thermal drift can shift results [Inference: the magnitude depends on the mechanical design].

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Home position shifts by exactly one index pitch | Switch edge too close to an index pulse | Move the switch so the edge sits near the midpoint between index pulses |
| Axis never finds the switch | Wrong search direction, wrong polarity, switch not wired, or switch outside travel | Verify direction, input state, and sensor placement |
| Axis drives into a hard limit and faults | Limit not treated as a reversing reference, or the search direction is wrong | Configure the homing method to use the limit, or reverse the search direction |
| Poor repeatability | Software polling at too high a speed, switch hysteresis, loose mechanics | Use hardware latching, lower the creep speed, approach unidirectionally, check the sensor and mounting |
| Position offset after a motor or encoder replacement | Absolute encoder offset not re-established | Repeat the encoder adjustment procedure |
| Position jump at a certain location | Multi-turn wrap point inside travel, or modulo configuration mismatch | Shift the zero or the wrap point, correct the modulo settings |
| Homing completes but absolute moves go to wrong positions | Position assignment uses the wrong capture value, wrong offset sign, or wrong units | Check $P_{home}$ and offset sign; verify the unit scaling |
| Hard-stop homing triggers early | Torque limit or detection threshold too close to friction or accel torque | Raise the limit within mechanical allowance; reduce homing acceleration |
| Hard-stop homing never triggers | Torque limit too low to reach the threshold, or the stop is not reached | Check torque limit versus friction, check the travel |
| Drive reports homing error | Method not supported, unavailable sensor signal, timeout | Check the method number, input mapping, and timeout settings |
| Homing result differs between runs at different speeds | Capture latency proportional to speed | Reduce the creep speed or use hardware capture |

### Summary

**Key Points**

- Homing establishes the relationship between the controller's position and the physical machine position. It is required for incremental feedback at every power-up and for absolute feedback after calibration.
- The main method families are direct, home switch, switch with index, limit switch, limit with index, index only, hard stop, absolute encoder adjustment, distance-coded marks, and passive homing.
- Switch-plus-index methods give the best repeatability, but the switch edge must be placed so that edge scatter never straddles an index pulse (roughly half an index pitch away).
- Accuracy depends on capture method: hardware latching removes controller timing error, and a slow, unidirectional final approach removes hysteresis effects.
- CiA 402 standardizes numbered homing methods (1 to 35) and the objects for starting and monitoring drive-based homing. Exact edge and direction details follow each method's diagram in the drive documentation.
- PLCopen provides `MC_Home`, `MC_SetPosition`, and `MC_TouchProbe`, and vendors expose their own homing modes. Terminology and behavior vary by platform.
- Safe commissioning requires verifying direction, polarity, and limit protection before running a full sequence.

**Conclusion**

Choosing a homing method is a trade-off among repeatability, hardware cost, mechanical stress, and commissioning effort. Incremental-encoder axes with a home switch and index pulse provide a robust, repeatable reference when the sensor is placed correctly. Absolute-encoder axes avoid power-up motion at the cost of one-time calibration and careful offset management. In every case, the reference must be validated by repeated homing, independent measurement, and verification of protective limits.

**Related Topics**

- Touch probe / registration input and position latching
- Absolute encoder interfaces (SSI, BiSS, EnDat, Hiperface) and multi-turn handling
- Software travel limits, hardware limits, and safe limited speed
- PLCopen motion function blocks: `MC_Home`, `MC_SetPosition`, `MC_TouchProbe`, and buffer modes
- CiA 402 drive profile modes of operation and state machine
- Gantry and dual-drive axis synchronization and squaring
- Modulo (rotary) axis configuration and position wrapping
- Servo tuning and following-error monitoring