## Pick and Place with Servo Axes


### Purpose and Scope

A servo-driven pick and place machine moves a part from a pick location to a place location, using one or more PLC-controlled servo axes for positioning and a gripper (vacuum cup, pneumatic jaw, or electric gripper) for handling. This reference covers the full design chain:

- Requirements and motion sizing
- Hardware and network architecture
- PLCopen motion programming
- Sequence control
- Safety
- Tuning
- Commissioning and validation

The reference machine is a two-axis Cartesian gantry: a horizontal X axis and a vertical Z axis. The same method scales to three axes, SCARA, delta, or conveyor-tracking cells.

**Key Points**

- Servo axes give programmable, repeatable positions, speeds, and accelerations, so recipes change without mechanical changes.
- The PLC coordinates three things: motion (axes), tooling (gripper I/O), and process conditions (part presence, place clearance, safety).
- A robust design separates axis handling, sequencing, recipe data, and safety into distinct layers.
- Motion sizing (inertia, torque, RMS torque, speed) must be done before selecting motors and drives.
- Vertical axes need a holding brake and safe-state analysis.

### Machine Concept

The reference machine uses a single X beam carrying a carriage. A Z slide with a vacuum gripper is mounted to the carriage. Pick and place stations lie below the X beam.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-label="Two-axis servo pick and place gantry (svg_diagram)">
<title>Two-Axis Servo Pick and Place Gantry (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Two-Axis Servo Gantry Layout (svg_diagram)</text>
<rect x="44" y="80" width="656" height="16" fill="#cfd8dc" stroke="#455a64" />
<text x="200" y="74" font-family="Arial, sans-serif" font-size="12" fill="#111111">X beam (linear guide + ballscrew or belt)</text>
<rect x="14" y="72" width="30" height="32" fill="#90caf9" stroke="#1565c0" />
<text x="29" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">M1</text>
<text x="29" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">X servo</text>
<rect x="60" y="100" width="10" height="10" fill="#e53935" stroke="#b71c1c" />
<text x="76" y="109" font-family="Arial, sans-serif" font-size="11" fill="#111111">X home</text>
<rect x="700" y="100" width="10" height="10" fill="#e53935" stroke="#b71c1c" />
<text x="694" y="109" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">X end limit</text>
<rect x="330" y="70" width="80" height="36" fill="#ffe082" stroke="#f57f17" />
<text x="400" y="92" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">Carriage</text>
<rect x="358" y="44" width="24" height="26" fill="#90caf9" stroke="#1565c0" />
<text x="370" y="61" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">M2</text>
<text x="390" y="58" font-family="Arial, sans-serif" font-size="11" fill="#111111">Z servo + brake</text>
<rect x="360" y="106" width="20" height="100" fill="#cfd8dc" stroke="#455a64" />
<text x="352" y="160" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">Z slide</text>
<rect x="352" y="206" width="36" height="10" fill="#a5d6a7" stroke="#2e7d32" />
<polygon points="358,216 382,216 376,230 364,230" fill="#a5d6a7" stroke="#2e7d32" />
<text x="344" y="222" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vacuum gripper</text>
<line x1="20" y1="304" x2="740" y2="304" stroke="#455a64" stroke-width="2" />
<line x1="140" y1="96" x2="140" y2="272" stroke="#78909c" stroke-dasharray="5,4" />
<line x1="620" y1="96" x2="620" y2="282" stroke="#78909c" stroke-dasharray="5,4" />
<text x="146" y="130" font-family="Arial, sans-serif" font-size="11" fill="#111111">Pick X</text>
<text x="626" y="130" font-family="Arial, sans-serif" font-size="11" fill="#111111">Place X</text>
<rect x="90" y="296" width="100" height="8" fill="#b0bec5" stroke="#455a64" />
<rect x="125" y="272" width="30" height="24" fill="#ffab91" stroke="#d84315" />
<text x="140" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pick station (presence sensor)</text>
<rect x="570" y="296" width="100" height="8" fill="#b0bec5" stroke="#455a64" />
<rect x="605" y="282" width="30" height="14" fill="#fff59d" stroke="#f9a825" />
<text x="620" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Place station (nest / tray)</text>
<line x1="140" y1="350" x2="620" y2="350" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<text x="380" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">X travel: pick to place</text>
<line x1="424" y1="106" x2="424" y2="270" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<text x="432" y="186" font-family="Arial, sans-serif" font-size="11" fill="#111111">Z travel</text>
<text x="432" y="200" font-family="Arial, sans-serif" font-size="11" fill="#111111">0 mm = up (safe)</text>
<text x="380" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Blue = servo motor, yellow = carriage, red = sensor, green = end effector</text>
</svg>

**Axis Convention Used in This Reference**

- X: 0 mm at the home sensor, positive toward the place station.
- Z: 0 mm at the top (safe/up position), positive downward.
- All positions in mm, velocities in mm/s, accelerations in mm/s², jerk in mm/s³.

### Requirements Specification

Start from measurable requirements. The values below are an illustrative capstone specification.

| Requirement | Target |
| --- | --- |
| Throughput | ≥ 25 parts/min (cycle ≤ 2.4 s) |
| Pick-to-place distance | 600 mm (pick X = 100 mm, place X = 700 mm) |
| Z stroke | 85 mm at pick, 60 mm at place |
| Part mass | ≤ 0.5 kg |
| Positioning repeatability | ±0.05 mm at place |
| Gripper | Vacuum cup with pressure switch |
| Modes | Auto, manual jog, teach (recipe positions) |
| Safety | E-stop, guard door, safe torque off, vertical axis brake |
| Recipes | At least 10 stored recipes (positions, speeds, dwell times) |
| Diagnostics | Alarm list, axis status, cycle counter, last cycle time |

### Motion Sizing

#### Move Time Models

For a symmetric trapezoidal velocity profile with distance $d$, maximum velocity $v$, and acceleration/deceleration $a$:

$$t_{move} = \frac{d}{v} + \frac{v}{a} \quad \text{when } d \ge \frac{v^2}{a}$$

When the distance is too short to reach $v$, the profile is triangular:

$$t_{move} = 2\sqrt{\frac{d}{a}}, \qquad v_{peak} = \sqrt{a\,d} \quad \text{when } d < \frac{v^2}{a}$$

With jerk limiting (S-curve), and when the acceleration limit is reached, each acceleration or deceleration ramp lengthens by about $a/j$, so a rough estimate is:

$$t_{move} \approx \frac{d}{v} + \frac{v}{a} + \frac{a}{j}$$

[Inference] This is an approximation. Short moves may never reach $a$ or $v$, so use the vendor's profile calculator for final numbers.

#### Ballscrew Kinematics and Inertia

For a ballscrew of lead $p$ (m/rev), linear velocity $v$ (m/s) and linear acceleration $a$ (m/s²):

$$\omega_m = \frac{2\pi v}{p}, \qquad \alpha_m = \frac{2\pi a}{p}$$

The reflected load inertia at the motor shaft (direct drive, no gearbox) is:

$$J_L = m\left(\frac{p}{2\pi}\right)^2 + J_{screw} + J_{coupling}$$

With a gearbox or belt reduction ratio $N$ (motor revolutions per output revolution), the reflected load inertia is divided by $N^2$.

Motor torque during acceleration:

$$T_{motor} = (J_M + J_L)\,\alpha_m + T_{friction} + T_{gravity}$$

Gravity torque for a vertical ballscrew with efficiency $\eta$:

$$T_{g} = \frac{m\,g\,p}{2\pi\,\eta}$$

RMS torque over a duty cycle with segments $T_i$ lasting $t_i$ (used for thermal rating):

$$T_{rms} = \sqrt{\frac{\sum T_i^2\,t_i}{\sum t_i}}$$

The inertia that minimizes motor torque at maximum acceleration (gearbox or belt ratio selection) is:

$$N_{opt} = \sqrt{\frac{J_L}{J_M}}$$

Position resolution from an encoder with $n$ counts per revolution:

$$\Delta x = \frac{p}{n}$$

**Example**

X axis: carriage + Z axis + gripper + part = 15 kg, ballscrew lead $p = 0.02$ m/rev, 20 mm diameter × 0.8 m steel screw, $v = 1.5$ m/s, $a = 15$ m/s², motor rotor inertia $J_M = 1.0\times10^{-4}$ kg·m² (assumed).

1. Motor speed: $n = v/p = 75$ rev/s = 4500 rpm.
2. Angular acceleration: $\alpha_m = 2\pi \cdot 15 / 0.02 \approx 4712$ rad/s².
3. Payload inertia: $m(p/2\pi)^2 = 15 \times (0.003183)^2 \approx 1.52\times10^{-4}$ kg·m².
4. Screw inertia: mass $\approx 1.97$ kg, $J = \tfrac{1}{2} m r^2 \approx 0.99\times10^{-4}$ kg·m².
5. Total load inertia: $J_L \approx 2.5\times10^{-4}$ kg·m², so the inertia ratio is $J_L/J_M \approx 2.5$.
6. Acceleration torque: $(1.0\times10^{-4} + 2.52\times10^{-4}) \times 4712 \approx 1.66$ N·m.
7. Friction torque (μ = 0.01, η = 0.9): $\approx 0.005$ N·m, which is negligible.
8. Duty cycle: four 0.1 s acceleration/deceleration segments in a 1.78 s cycle gives $T_{rms} = \sqrt{4 \times 1.66^2 \times 0.1 / 1.78} \approx 0.79$ N·m.
9. Peak mechanical power at the end of acceleration: $1.66 \times 471 \approx 780$ W.

**Output**

| Quantity | Value | Selection rule |
| --- | --- | --- |
| Peak torque required | ≈ 1.66 N·m | Motor peak torque ≥ 1.25 × required ≈ 2.1 N·m |
| RMS torque | ≈ 0.79 N·m | Continuous torque ≥ about 1.2 × RMS ≈ 0.95 N·m |
| Max speed | 4500 rpm | Within the torque-speed curve at actual bus voltage, with margin |
| Inertia ratio | ≈ 2.5:1 | Many vendors recommend ≤ 3:1 to 5:1 for dynamic axes; check the datasheet |

[Inference] A motor in the roughly 0.75 kW servo class would be a starting candidate. Always confirm with the drive manufacturer's sizing tool.

**Vertical Z Axis**

For $m = 3$ kg and $p = 0.01$ m/rev: $T_g = 3 \times 9.81 \times 0.01 / (2\pi \times 0.9) \approx 0.052$ N·m. The load is small, but a ballscrew can backdrive, so a holding brake on the Z motor is required. Check the regenerative energy of the descending axis against the drive's braking resistor or DC-bus capacity.

#### Mechanical Options

| Option | Strengths | Limitations |
| --- | --- | --- |
| Ballscrew | Stiff, precise, good for vertical axes | Critical speed limits on long screws, lead error, wear |
| Toothed belt | Long strokes, high speed, low cost | Lower stiffness, stretch, needs brake on vertical axes |
| Linear motor | Very high dynamics, no backlash | Cost, heat, magnet attraction, vertical axes need counterbalance |
| Rack and pinion | Very long strokes | Backlash, lower precision |
| Pneumatic Z (hybrid) | Cheap vertical stroke | Only end positions, slower, less flexible |

### Hardware Architecture

#### Component List

- PLC or motion controller with real-time fieldbus master (EtherCAT, PROFINET IRT, or CIP Motion)
- Two servo drives and motors with encoders; Z motor with holding brake
- Safety controller or safety-capable PLC with Safe Torque Off (STO) wiring to the drives
- Digital I/O: presence sensor, place-clear sensor, vacuum switch, vacuum and blow-off valves
- HMI panel
- Braking resistor sizing for the Z axis, line filter, and shielded motor and encoder cables

#### I/O List (Symbolic)

| Tag | Type | Function |
| --- | --- | --- |
| `bSafetyOk` | DI (from safety controller) | TRUE when the safety circuit is healthy and the drives are released |
| `bPartAtPick` | DI | Photoelectric sensor at pick nest |
| `bPlaceClear` | DI | Place nest empty / ready to accept |
| `bVacuumOk` | DI | Vacuum pressure switch |
| `bAutoRunPB` | DI | Start/stop pushbutton or HMI bit |
| `bResetPB` | DI | Fault reset |
| `bVacuumOn` | DO | Vacuum solenoid valve |
| `bBlowOff` | DO | Blow-off solenoid valve |
| `bBeacon*` | DO | Status beacon (run, fault) |
| X/Z drive I/O | Fieldbus | Control word, status word, target position, touch probe, brake status |

#### Wiring and EMC Notes

- Use manufacturer-specified shielded motor and encoder cables and terminate shields correctly.
- Keep power and signal cables separated.
- Route brake control through the drive when supported. Observe brake coil voltage tolerance and use surge suppression.

### Drive Communication and Control Modes

The PLC and drive exchange setpoints and feedback over a deterministic fieldbus. Typical options are EtherCAT with the CiA 402 drive profile, PROFINET IRT with PROFIdrive, and EtherNet/IP with CIP Motion.

| Mode | Who generates the trajectory | Typical use |
| --- | --- | --- |
| Cyclic synchronous position (CSP) | PLC (setpoint each bus cycle) | Coordinated and synchronized multi-axis motion, camming, tracking |
| Cyclic synchronous velocity (CSV) | PLC position loop, drive velocity loop | Control loops closed in the PLC |
| Profile position (PP) / drive-based positioning | Drive (point-to-point) | Simple point-to-point axes |
| Homing mode (HM) | Drive | Homing with drive-side routines |

**CiA 402 Objects (EtherCAT/CANopen Drives)**

- 0x6040 Controlword, 0x6041 Statusword
- 0x6060 Modes of operation (1 = profile position, 6 = homing, 8 = CSP, 9 = CSV, 10 = CST)
- 0x607A Target position, 0x6064 Position actual value
- 0x60B8 / 0x60B9 / 0x60BA Touch probe function, status, and position

**PROFIdrive Telegrams**

Telegram selection determines whether the position loop is closed in the controller (for example standard telegram 3 or Siemens telegram 105) or whether the drive's basic positioner executes the move (telegram 111). Verify the supported telegrams in the specific drive manual.

For a straightforward two-axis pick and place machine, controller-based motion with PLCopen blocks is the typical choice, because it keeps all positions, interlocks, and motion logic in a single environment.

### PLCopen Motion Control Fundamentals

PLCopen Motion Control defines standardized function blocks (FBs) for axis control. Each FB acts on an axis reference (`AXIS_REF`) and is started on the rising edge of `Execute` (or by `Enable` for level-sensitive blocks). The status outputs `Done`, `Busy`, `Active`, `CommandAborted`, and `Error` report progress.

| Function Block | Purpose | Use in This Machine |
| --- | --- | --- |
| `MC_Power` | Enable or disable the drive (brake release/engage) | Power both axes |
| `MC_Reset` | Acknowledge axis errors | Fault recovery |
| `MC_Home` | Execute the homing routine | Referencing X and Z |
| `MC_MoveAbsolute` | Move to an absolute position | Pick, place, and clearance moves |
| `MC_MoveRelative` | Move by a distance | Offsets, teach nudges |
| `MC_MoveVelocity` | Move at constant velocity | Jogging |
| `MC_Halt` | Controlled stop, can be superseded by new moves | Fault stop, pause |
| `MC_Stop` | Stop that locks out other commands while `Execute` is TRUE | Emergency software stop |
| `MC_ReadActualPosition` | Read position | Interlocks, HMI |
| `MC_ReadStatus` | Read axis state | Diagnostics |
| `MC_ReadAxisError` | Read axis error code | Alarms |
| `MC_SetPosition` | Redefine the position value | Offset-based referencing |
| `MC_TouchProbe` | Capture position on a trigger | Registration, measurement |
| `MC_GearIn` / `MC_CamIn` | Synchronize to a master axis | Conveyor tracking |

Parameter names and data types for these blocks differ between platforms. Siemens, Rockwell, Beckhoff, CODESYS, and Omron each use their own variants, so treat the code in this reference as a vendor-neutral template and adapt it to the platform manual.

#### Axis State Machine

The PLCopen axis state machine defines which commands are legal in which states. Issuing a move command to an axis in `ErrorStop` or `Disabled` yields an error.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill : MC_Power Enable TRUE
    Standstill --> Disabled : MC_Power Enable FALSE
    Standstill --> Homing : MC_Home
    Homing --> Standstill : Done
    Standstill --> DiscreteMotion : MC_MoveAbsolute or MC_MoveRelative
    DiscreteMotion --> Standstill : Done
    Standstill --> ContinuousMotion : MC_MoveVelocity
    Standstill --> SynchronizedMotion : MC_GearIn or MC_CamIn
    DiscreteMotion --> Stopping : MC_Stop
    ContinuousMotion --> Stopping : MC_Stop
    SynchronizedMotion --> Stopping : MC_Stop
    Stopping --> Standstill : Stop done and Execute FALSE
    Standstill --> ErrorStop : Axis error
    DiscreteMotion --> ErrorStop : Axis error
    ErrorStop --> Standstill : MC_Reset while powered
    ErrorStop --> Disabled : MC_Reset while power off
```

#### Command Buffering (BufferMode)

Motion blocks accept a `BufferMode` input that determines how a new command interacts with the one in progress:

- `mcAborting`: the new command replaces the active one immediately (default).
- `mcBuffered`: the new command starts after the active command finishes.
- `mcBlendingLow`, `mcBlendingPrevious`, `mcBlendingNext`, `mcBlendingHigh`: the new command starts while the active one is finishing, blending at the lower, previous, next, or higher velocity.

Buffered and blended moves remove the dwell between segments and are a primary cycle-time tool. Support varies by platform.

### Software Architecture

```mermaid
flowchart TD
    HMI["HMI and Recipe Manager"] --> MODE["Machine Mode Manager"]
    MODE --> SEQ["Pick and Place Sequencer"]
    SEQ --> AXW["Axis Wrapper FBs for X and Z"]
    SEQ --> TOOL["Gripper Handler: vacuum and blow-off"]
    AXW --> MC["PLCopen MC Function Blocks"]
    MC --> BUS["Real-time Fieldbus: EtherCAT or PROFINET IRT"]
    BUS --> DRV["Servo Drives"]
    DRV --> MOT["Servo Motors and Encoders"]
    SAFE["Safety Controller"] --> DRV
    SAFE --> MODE
    SENS["Sensors and I/O"] --> SEQ
    TOOL --> VALVE["Vacuum and Blow-off Valves"]
```

**Layer Responsibilities**

| Layer | Responsibility | Rule |
| --- | --- | --- |
| Mode manager | Auto/Manual/Teach/Fault, start/stop, reset | One owner of the machine mode |
| Sequencer | Step-by-step cycle with interlocks, timeouts, and fault requests | Contains no direct MC calls |
| Axis wrapper | Encapsulates MC blocks, edge handling, status | One instance per axis, identical for X and Z |
| Recipe manager | Position, speed, and timing data | Validated before use (limits, ordering) |
| Safety | Independent safety functions (STO, SS1, door, E-stop) | Never defeated by standard logic |
| Alarm manager | Latches, classifies, and displays faults | Maps fault codes to operator text |

### Data Structures and Recipe

The recipe holds all product-dependent data. Keep it in retentive memory and validate every field before use (positions inside soft limits, velocities inside drive limits, `UpZ < PickZ`).

```iecst
TYPE ST_PnpRecipe :
STRUCT
    lrPickX        : LREAL := 100.0;      // mm
    lrPlaceX       : LREAL := 700.0;      // mm
    lrUpZ          : LREAL := 0.0;        // mm, Z up/safe position
    lrPickZ        : LREAL := 85.0;       // mm, positive = down
    lrPlaceZ       : LREAL := 60.0;       // mm
    lrZClearance   : LREAL := 5.0;        // mm, Z must be <= this value before X moves
    lrVelX         : LREAL := 1500.0;     // mm/s
    lrAccX         : LREAL := 15000.0;    // mm/s^2
    lrDecX         : LREAL := 15000.0;    // mm/s^2
    lrJerkX        : LREAL := 200000.0;   // mm/s^3
    lrVelZ         : LREAL := 500.0;      // mm/s
    lrAccZ         : LREAL := 10000.0;    // mm/s^2
    lrDecZ         : LREAL := 10000.0;    // mm/s^2
    lrJerkZ        : LREAL := 150000.0;   // mm/s^3
    tGripBuild     : TIME  := T#120MS;    // vacuum must stay OK this long
    tGripTimeout   : TIME  := T#500MS;    // max time to reach vacuum
    tReleaseDwell  : TIME  := T#80MS;     // blow-off time at place
    tStepTimeout   : TIME  := T#5S;       // watchdog per motion step
END_STRUCT
END_TYPE
```

The code examples use `//` comments and symbolic constants as `CASE` selectors. Both are widely supported (CODESYS, TwinCAT, Siemens SCL), but the standard IEC comment syntax is `(* ... *)`. Verify syntax and data types against the target platform.

### Axis Wrapper Function Block

The wrapper hides MC block details behind a simple level-driven interface with one-shot behavior on rising edges. It is reused for every axis.

```iecst
FUNCTION_BLOCK FB_AxisCtrl
VAR_INPUT
    bEnable          : BOOL;     // MC_Power.Enable
    bReset           : BOOL;     // rising edge: reset axis error
    bHome            : BOOL;     // rising edge: start homing
    bMove            : BOOL;     // rising edge: start absolute move
    bHalt            : BOOL;     // rising edge: controlled stop
    bAbsoluteEncoder : BOOL;     // TRUE: keep "homed" when power is removed
    lrPosition       : LREAL;
    lrVelocity       : LREAL;
    lrAcceleration   : LREAL;
    lrDeceleration   : LREAL;
    lrJerk           : LREAL;
    lrHomePosition   : LREAL;    // value assigned at the reference point
END_VAR
VAR_IN_OUT
    Axis             : AXIS_REF;
END_VAR
VAR_OUTPUT
    bPowered         : BOOL;
    bHomed           : BOOL;
    bMoveDone        : BOOL;
    bBusy            : BOOL;
    bStandstill      : BOOL;
    bError           : BOOL;
    wErrorId         : WORD;
    lrActPos         : LREAL;
END_VAR
VAR
    fbPower  : MC_Power;
    fbReset  : MC_Reset;
    fbHome   : MC_Home;
    fbMove   : MC_MoveAbsolute;
    fbHalt   : MC_Halt;
    fbPos    : MC_ReadActualPosition;
    fbStatus : MC_ReadStatus;
    fbAxErr  : MC_ReadAxisError;
END_VAR

// Some platforms also require Enable_Positive / Enable_Negative inputs on MC_Power.
fbPower(Axis := Axis, Enable := bEnable);
fbReset(Axis := Axis, Execute := bReset);
fbHome(Axis := Axis, Execute := bHome, Position := lrHomePosition);
fbMove(Axis := Axis, Execute := bMove, Position := lrPosition,
       Velocity := lrVelocity, Acceleration := lrAcceleration,
       Deceleration := lrDeceleration, Jerk := lrJerk);
fbHalt(Axis := Axis, Execute := bHalt, Deceleration := lrDeceleration, Jerk := lrJerk);
fbPos(Axis := Axis, Enable := TRUE);
fbStatus(Axis := Axis, Enable := TRUE);
fbAxErr(Axis := Axis, Enable := TRUE);

bPowered    := fbPower.Status;
bMoveDone   := fbMove.Done;
bBusy       := fbMove.Busy OR fbHome.Busy OR fbHalt.Busy;
bStandstill := fbStatus.Standstill;
lrActPos    := fbPos.Position;
bError      := fbPower.Error OR fbReset.Error OR fbHome.Error OR fbMove.Error
               OR fbHalt.Error OR fbStatus.ErrorStop OR fbAxErr.AxisError;

IF fbAxErr.AxisError THEN
    wErrorId := fbAxErr.AxisErrorID;
ELSIF fbMove.Error THEN
    wErrorId := fbMove.ErrorID;
ELSIF fbHome.Error THEN
    wErrorId := fbHome.ErrorID;
ELSIF fbPower.Error THEN
    wErrorId := fbPower.ErrorID;
ELSE
    wErrorId := 0;
END_IF

IF fbHome.Done THEN
    bHomed := TRUE;
END_IF
IF (NOT fbPower.Status) AND (NOT bAbsoluteEncoder) THEN
    bHomed := FALSE;
END_IF
```

**Why Wrap**

- Both axes share identical command and status handling, so the sequencer treats them uniformly.
- Platform-specific details (parameter names, error types, `AXIS_REF` handling) stay in one place.
- Error text mapping and status flags are centralized.

### Sequence Control

#### Sequence Flow

```mermaid
flowchart TD
    A["IDLE"] -->|"AutoRun and safety OK"| B["POWER_ON"]
    B -->|"Powered, not homed"| C["HOME_Z"]
    B -->|"Powered and homed"| E["READY"]
    C --> D["HOME_X"]
    D --> E
    E -->|"AutoRun"| F["MOVE_X_PICK"]
    F --> G["WAIT_PART"]
    G -->|"Part present and place clear"| H["Z_DOWN_PICK"]
    G -->|"AutoRun off"| E
    H --> I["GRIP"]
    I -->|"Vacuum OK for tGripBuild"| J["Z_UP_PICK"]
    J --> K["MOVE_X_PLACE"]
    K --> L["Z_DOWN_PLACE"]
    L --> M["RELEASE"]
    M --> N["Z_UP_PLACE"]
    N --> O["CYCLE_DONE"]
    O -->|"AutoRun"| F
    O -->|"AutoRun off"| E
    ANY["Any active state"] -->|"Fault request"| X["FAULT"]
    X -->|"Reset and safety OK"| A
```

#### Step Table

| Step | Action | Exit Condition | Interlock / Check |
| --- | --- | --- | --- |
| IDLE | Axes disabled, valves off | AutoRun and safety OK | None |
| POWER_ON | `MC_Power` both axes | Both powered | Brake released by drive |
| HOME_Z | Home Z first (lifts to safe level) | Z homed | Z moves up and cannot hit parts |
| HOME_X | Home X | X homed | Z clear |
| READY | Wait for run request | AutoRun | None |
| MOVE_X_PICK | X to pick position | `Done` | Z clear |
| WAIT_PART | Wait for part and free place | Part present and place clear | No watchdog (waiting is normal) |
| Z_DOWN_PICK | Z to pick depth | `Done` | X at pick |
| GRIP | Vacuum on | Vacuum OK for build time | Grip timeout |
| Z_UP_PICK | Z up | `Done` | Vacuum OK (grip critical) |
| MOVE_X_PLACE | X to place | `Done` | Z clear, vacuum OK |
| Z_DOWN_PLACE | Z to place depth | `Done` | Vacuum OK |
| RELEASE | Vacuum off, blow-off pulse | Release dwell elapsed | None |
| Z_UP_PLACE | Z up | `Done` | None |
| CYCLE_DONE | Count, capture cycle time | Always | None |

#### Structured Text Implementation

The sequencer uses the pattern "issue the command on the first scan of the step (`bCmdSent`), wait for `Done`, drop `Execute`, then advance." This guarantees a falling `Execute` edge between consecutive moves so each new move is re-triggered with its new target.

```iecst
FUNCTION_BLOCK FB_PickPlace
VAR_INPUT
    bAutoRun    : BOOL;           // run request (level)
    bReset      : BOOL;           // fault acknowledge (rising edge)
    bSafetyOk   : BOOL;           // from safety controller
    bPartAtPick : BOOL;
    bPlaceClear : BOOL;
    bVacuumOk   : BOOL;
    Recipe      : ST_PnpRecipe;
END_VAR
VAR_IN_OUT
    AxisX       : AXIS_REF;
    AxisZ       : AXIS_REF;
END_VAR
VAR_OUTPUT
    bVacuumOn    : BOOL;
    bBlowOff     : BOOL;
    iStep        : INT := 0;
    bFault       : BOOL;
    wFaultCode   : WORD;
    diCycleCount : DINT;
    tLastCycle   : TIME;
END_VAR
VAR
    fbX, fbZ                : FB_AxisCtrl;
    tonGrip, tonGripFail    : TON;
    tonRelease, tonWatch    : TON;
    tonCycle                : TON;
    rtReset                 : R_TRIG;
    iStepPrev               : INT;
    bStateChanged, bCmdSent : BOOL;
    bZClear, bActiveStep    : BOOL;
    bGripCritical           : BOOL;
    bResetting, bCycleValid : BOOL;
    wFaultReq               : WORD;
END_VAR
VAR CONSTANT
    STEP_IDLE : INT := 0;       STEP_POWER_ON : INT := 10;   STEP_HOME_Z : INT := 20;
    STEP_HOME_X : INT := 30;    STEP_READY : INT := 40;      STEP_MOVE_X_PICK : INT := 50;
    STEP_WAIT_PART : INT := 60; STEP_Z_DOWN_PICK : INT := 70; STEP_GRIP : INT := 80;
    STEP_Z_UP_PICK : INT := 90; STEP_MOVE_X_PLACE : INT := 100; STEP_Z_DOWN_PLACE : INT := 110;
    STEP_RELEASE : INT := 120;  STEP_Z_UP_PLACE : INT := 130; STEP_CYCLE_DONE : INT := 140;
    STEP_FAULT : INT := 900;
    FLT_SAFETY : WORD := 1;     FLT_AXIS_X : WORD := 2;      FLT_AXIS_Z : WORD := 3;
    FLT_GRIP_LOST : WORD := 4;  FLT_GRIP_FAIL : WORD := 5;   FLT_TIMEOUT : WORD := 6;
END_VAR

// ---------- 1. Housekeeping ----------
rtReset(CLK := bReset);
bStateChanged := (iStep <> iStepPrev);
iStepPrev     := iStep;
bZClear       := fbZ.lrActPos <= Recipe.lrZClearance;
bActiveStep   := (iStep >= STEP_MOVE_X_PICK) AND (iStep <= STEP_Z_UP_PLACE)
                 AND (iStep <> STEP_WAIT_PART);
bGripCritical := (iStep >= STEP_Z_UP_PICK) AND (iStep <= STEP_Z_DOWN_PLACE);

tonWatch(IN := bActiveStep AND NOT bStateChanged, PT := Recipe.tStepTimeout);
tonGrip(IN := (iStep = STEP_GRIP) AND bVacuumOk, PT := Recipe.tGripBuild);
tonGripFail(IN := (iStep = STEP_GRIP), PT := Recipe.tGripTimeout);
tonRelease(IN := (iStep = STEP_RELEASE), PT := Recipe.tReleaseDwell);
tonCycle(IN := (iStep = STEP_MOVE_X_PICK)
               OR ((iStep >= STEP_Z_DOWN_PICK) AND (iStep <= STEP_CYCLE_DONE)),
         PT := T#1H);

// Motion parameters are constant per axis (recipe driven)
fbX.lrVelocity := Recipe.lrVelX;  fbX.lrAcceleration := Recipe.lrAccX;
fbX.lrDeceleration := Recipe.lrDecX;  fbX.lrJerk := Recipe.lrJerkX;
fbZ.lrVelocity := Recipe.lrVelZ;  fbZ.lrAcceleration := Recipe.lrAccZ;
fbZ.lrDeceleration := Recipe.lrDecZ;  fbZ.lrJerk := Recipe.lrJerkZ;

// ---------- 2. Fault monitors (priority ordered) ----------
wFaultReq := 0;
IF (NOT bSafetyOk) AND (iStep <> STEP_IDLE) THEN
    wFaultReq := FLT_SAFETY;
ELSIF fbX.bError THEN
    wFaultReq := FLT_AXIS_X;
ELSIF fbZ.bError THEN
    wFaultReq := FLT_AXIS_Z;
ELSIF bGripCritical AND (NOT bVacuumOk) THEN
    wFaultReq := FLT_GRIP_LOST;
ELSIF tonGripFail.Q THEN
    wFaultReq := FLT_GRIP_FAIL;
ELSIF tonWatch.Q THEN
    wFaultReq := FLT_TIMEOUT;
END_IF

IF (wFaultReq <> 0) AND (iStep <> STEP_FAULT) THEN
    wFaultCode := wFaultReq;
    bFault     := TRUE;
    fbX.bMove := FALSE;  fbZ.bMove := FALSE;
    fbX.bHome := FALSE;  fbZ.bHome := FALSE;
    fbX.bHalt := NOT fbX.bError;     // halt is not accepted in ErrorStop
    fbZ.bHalt := NOT fbZ.bError;
    bCmdSent  := FALSE;
    iStep     := STEP_FAULT;
END_IF

// ---------- 3. Sequence ----------
CASE iStep OF

STEP_IDLE:
    fbX.bEnable := FALSE;  fbZ.bEnable := FALSE;
    bVacuumOn := FALSE;    bBlowOff := FALSE;
    IF bAutoRun AND bSafetyOk AND NOT bFault THEN
        iStep := STEP_POWER_ON;
    END_IF

STEP_POWER_ON:
    fbX.bEnable := TRUE;  fbZ.bEnable := TRUE;
    IF fbX.bPowered AND fbZ.bPowered THEN
        IF fbX.bHomed AND fbZ.bHomed THEN
            iStep := STEP_READY;
        ELSE
            iStep := STEP_HOME_Z;
        END_IF
    END_IF

STEP_HOME_Z:
    IF NOT bCmdSent THEN
        fbZ.lrHomePosition := Recipe.lrUpZ;
        fbZ.bHome := TRUE;  bCmdSent := TRUE;
    ELSIF fbZ.bHomed THEN
        fbZ.bHome := FALSE; bCmdSent := FALSE;
        iStep := STEP_HOME_X;
    END_IF

STEP_HOME_X:
    IF NOT bCmdSent THEN
        IF bZClear THEN
            fbX.lrHomePosition := 0.0;
            fbX.bHome := TRUE;  bCmdSent := TRUE;
        END_IF
    ELSIF fbX.bHomed THEN
        fbX.bHome := FALSE; bCmdSent := FALSE;
        iStep := STEP_READY;
    END_IF

STEP_READY:
    IF bAutoRun THEN
        iStep := STEP_MOVE_X_PICK;
    END_IF

STEP_MOVE_X_PICK:
    IF NOT bCmdSent THEN
        IF bZClear THEN                      // interlock: watchdog faults if never satisfied
            fbX.lrPosition := Recipe.lrPickX;
            fbX.bMove := TRUE;  bCmdSent := TRUE;
        END_IF
    ELSIF fbX.bMoveDone THEN
        fbX.bMove := FALSE; bCmdSent := FALSE;
        IF bCycleValid THEN
            tLastCycle := tonCycle.ET;      // full loop time
            bCycleValid := FALSE;
        END_IF
        iStep := STEP_WAIT_PART;
    END_IF

STEP_WAIT_PART:
    IF NOT bAutoRun THEN
        iStep := STEP_READY;
    ELSIF bPartAtPick AND bPlaceClear THEN
        iStep := STEP_Z_DOWN_PICK;
    END_IF

STEP_Z_DOWN_PICK:
    IF NOT bCmdSent THEN
        fbZ.lrPosition := Recipe.lrPickZ;
        fbZ.bMove := TRUE;  bCmdSent := TRUE;
    ELSIF fbZ.bMoveDone THEN
        fbZ.bMove := FALSE; bCmdSent := FALSE;
        iStep := STEP_GRIP;
    END_IF

STEP_GRIP:
    bVacuumOn := TRUE;  bBlowOff := FALSE;
    IF tonGrip.Q THEN
        iStep := STEP_Z_UP_PICK;
    END_IF

STEP_Z_UP_PICK:
    IF NOT bCmdSent THEN
        fbZ.lrPosition := Recipe.lrUpZ;
        fbZ.bMove := TRUE;  bCmdSent := TRUE;
    ELSIF fbZ.bMoveDone THEN
        fbZ.bMove := FALSE; bCmdSent := FALSE;
        iStep := STEP_MOVE_X_PLACE;
    END_IF

STEP_MOVE_X_PLACE:
    IF NOT bCmdSent THEN
        IF bZClear THEN
            fbX.lrPosition := Recipe.lrPlaceX;
            fbX.bMove := TRUE;  bCmdSent := TRUE;
        END_IF
    ELSIF fbX.bMoveDone THEN
        fbX.bMove := FALSE; bCmdSent := FALSE;
        iStep := STEP_Z_DOWN_PLACE;
    END_IF

STEP_Z_DOWN_PLACE:
    IF NOT bCmdSent THEN
        fbZ.lrPosition := Recipe.lrPlaceZ;
        fbZ.bMove := TRUE;  bCmdSent := TRUE;
    ELSIF fbZ.bMoveDone THEN
        fbZ.bMove := FALSE; bCmdSent := FALSE;
        iStep := STEP_RELEASE;
    END_IF

STEP_RELEASE:
    bVacuumOn := FALSE;  bBlowOff := TRUE;
    IF tonRelease.Q THEN
        bBlowOff := FALSE;
        iStep := STEP_Z_UP_PLACE;
    END_IF

STEP_Z_UP_PLACE:
    IF NOT bCmdSent THEN
        fbZ.lrPosition := Recipe.lrUpZ;
        fbZ.bMove := TRUE;  bCmdSent := TRUE;
    ELSIF fbZ.bMoveDone THEN
        fbZ.bMove := FALSE; bCmdSent := FALSE;
        iStep := STEP_CYCLE_DONE;
    END_IF

STEP_CYCLE_DONE:
    diCycleCount := diCycleCount + 1;
    bCycleValid  := TRUE;
    IF bAutoRun THEN
        iStep := STEP_MOVE_X_PICK;
    ELSE
        iStep := STEP_READY;
    END_IF

STEP_FAULT:
    // Vacuum state is deliberately retained so a held part is not dropped.
    // Define the safe state per application risk assessment.
    IF rtReset.Q AND bSafetyOk THEN
        fbX.bHalt := FALSE;  fbZ.bHalt := FALSE;
        fbX.bReset := TRUE;  fbZ.bReset := TRUE;
        bResetting := TRUE;
    END_IF
    IF bResetting AND (NOT fbX.bError) AND (NOT fbZ.bError) THEN
        fbX.bReset := FALSE;  fbZ.bReset := FALSE;
        bResetting := FALSE;  bFault := FALSE;  wFaultCode := 0;
        iStep := STEP_IDLE;
    END_IF

ELSE
    iStep := STEP_IDLE;
END_CASE

// ---------- 4. Axis function blocks ----------
fbX(Axis := AxisX);
fbZ(Axis := AxisZ);
```

**Implementation Notes**

- Timers are called outside the `CASE`, so they always run every scan and reset reliably when their input drops.
- Each fault source sets `wFaultReq`, and a single block performs the transition to `STEP_FAULT`. This keeps fault handling in one place.
- Behavior of writing FB instance inputs from outside the call (as the example does) and of `MC_Halt` in an error state varies by platform. Verify on the target controller.
- The watchdog excludes `STEP_WAIT_PART` (waiting for parts is normal) and homing (drive-side routines have their own supervision).

### Gripper Handling

#### Vacuum Gripper Sequence

1. Lower Z until the cup touches the part (position-based, or optionally with a compliant spring-loaded cup).
2. Open the vacuum valve.
3. Wait for the vacuum switch to stay OK for the build time (`tGripBuild`). A flicker is not a valid grip.
4. Lift and transport only after the grip is verified.
5. At the place station, close the vacuum valve and fire a short blow-off pulse so the part releases cleanly.
6. Lift after the blow-off dwell.

#### Design Considerations

- Vacuum loss during transport triggers an immediate fault and axis halt. Decide per risk assessment whether the machine holds vacuum or releases it on fault.
- Fast release needs a blow-off valve, and short tubing minimizes pressure build-up and release delays.
- Tune the vacuum threshold for the lightest and heaviest parts and for porous materials.
- A mechanical or inductive sensor at the cup can confirm part presence in addition to the pressure switch.
- For a pneumatic gripper, use position sensors on the jaws (open and closed) and treat "closed without part" as a missed pick.
- For an electric gripper, use its internal force and position feedback for part verification.

### Homing and Referencing

Homing establishes the relationship between the encoder's counts and the machine's physical coordinates.

| Method | Principle | Notes |
| --- | --- | --- |
| Home sensor + index pulse | Approach a proximity sensor, then find the encoder zero pulse | Most common, repeatable |
| Limit-switch homing | Use a limit switch as the reference | Simple, but limits double as safety devices |
| Hard-stop homing | Detect torque rise against a mechanical stop | Needs mechanical design for it; not recommended for ballscrews without protection |
| Absolute encoder | Position retained at power-off | No homing needed after power-up if set once (battery-backed or battery-free multi-turn) |
| Set position | Redefine the current position (e.g. `MC_SetPosition`) | Used after teaching a reference manually |

**Homing Order**

For a gantry with a vertical axis, home Z first so the gripper rises above any obstacle, then home X. Never home X while Z is down.

**Soft Limits and Hardware Limits**

Configure software limits slightly inside the hardware limit switches. Wire hardware end-of-travel switches as safety-related inputs where the risk assessment requires, and place mechanical hard stops with energy absorption beyond the switches.

### Safety

#### Standards and Safe Drive Functions

Safety design follows ISO 12100 (risk assessment), ISO 13849-1 (performance level) or IEC 62061 (SIL), IEC 60204-1 (electrical equipment of machines), and IEC 61800-5-2 (safe drive functions).

| Function | Meaning | Use on this machine |
| --- | --- | --- |
| STO (Safe Torque Off) | Removes torque-generating energy from the motor | Basic stop for E-stop and guard door |
| SS1 (Safe Stop 1) | Controlled deceleration, then STO | Preferred when a coasting axis could be hazardous |
| SS2 | Controlled stop, then safe operating stop | Stop while holding position |
| SOS (Safe Operating Stop) | Holds position under monitoring | Maintenance with enabled axes |
| SLS (Safely Limited Speed) | Monitors speed below a limit | Setup or teach with reduced speed |
| SBC (Safe Brake Control) | Safe control of the holding brake | Vertical axes |

**Key Safety Points**

- A vertical axis may fall when torque is removed. STO alone may not hold the load, so a holding brake with safe control (and optionally periodic brake testing) is the standard solution. Mechanical clamping or counterweights can supplement it.
- Guards, light curtains, and interlocked doors define the hazard zone. Teach mode with the guard open should use SLS or an enabling switch with reduced speed.
- Safety logic runs in a safety-rated controller or safety function block. Standard logic can monitor the safety state (`bSafetyOk`) but must never override it.
- Validate safety functions after every modification, including stopping distances and times.

### Servo Tuning

#### Control Loop Structure

A servo drive typically runs three nested loops: current (torque), velocity, and position. The inner loops must be faster than the outer ones.

| Loop | Typical Location | Typical Behavior |
| --- | --- | --- |
| Current | Drive | Fastest; usually factory-set |
| Velocity | Drive | Set with load inertia known |
| Position | Drive or controller | Slowest of the three |

#### Tuning Procedure

1. Enter correct mechanical data: lead or ratio, load mass, and motor data.
2. Run the drive's auto-tuning or inertia identification at low speed with free travel.
3. Raise velocity loop gain until the motor starts to hum or oscillate, then back off 20 to 30 percent.
4. Add integral action as needed for stiffness against load disturbance.
5. Increase position loop gain while observing overshoot on a trace (scope).
6. Enable velocity and acceleration feedforward to cut following error during motion.
7. Add notch or low-pass filters for mechanical resonances (belts, couplings, long screws).
8. Verify with a trace at full speed and payload: following error, torque, settling time, and overshoot.

#### Following Error

For a position loop gain $K_v$ (1/s) and no feedforward, the steady-state following error at constant velocity is:

$$e_{ss} = \frac{v}{K_v}$$

**Example**

At $v = 1500$ mm/s and $K_v = 50$ s⁻¹, $e_{ss} = 30$ mm. This is an illustrative figure, but it shows why velocity feedforward is used: with proper feedforward the following error shrinks to a small fraction of this value. Set a following-error window so the drive faults before the error grows dangerous.

#### Settling and In-Position

Use an in-position window (for example ±0.05 mm) and a minimum in-position time. Placing the part before the axis has settled causes poor placement accuracy and vibration, while an overly tight window wastes cycle time.

### Cycle Time Analysis and Optimization

**Example**

Estimated trapezoidal move times with $v_X = 1500$ mm/s, $a_X = 15000$ mm/s², $v_Z = 500$ mm/s, $a_Z = 10000$ mm/s²:

| Step | Distance | Time (trapezoidal) |
| --- | --- | --- |
| Z down at pick | 85 mm | 0.22 s |
| Grip dwell | n/a | 0.12 s |
| Z up at pick | 85 mm | 0.22 s |
| X pick to place | 600 mm | 0.50 s |
| Z down at place | 60 mm | 0.17 s |
| Release dwell | n/a | 0.08 s |
| Z up at place | 60 mm | 0.17 s |
| X place to pick | 600 mm | 0.50 s |
| **Total** |  | **≈ 1.98 s** |

[Inference] Jerk limiting (S-curve) adds roughly $a/j$ per move, about 0.075 s per X move and about 0.07 s per Z move with the example jerk values. That brings the cycle to about 2.4 s, or about 25 parts/min. Throughput is:

$$\text{PPM} = \frac{60}{t_{cycle}}$$

**Optimization Techniques**

- **Overlap X and Z**: Start the X move as soon as Z rises above the clearance height instead of waiting for Z to finish. [Inference] This typically saves 0.1 to 0.3 s per cycle.
- **Blend moves** with `BufferMode` where supported.
- **Reduce dwell times**: tune vacuum build and blow-off times to the minimum reliable values.
- **Minimize Z stroke** and use faster pick approach only where the part allows.
- **Raise the jerk limit** as far as the mechanics and part tolerate.
- **Use a short pick/place approach**: compliant cups absorb touchdown error and permit faster approach.

**Overlap Sketch**

```iecst
STEP_Z_UP_PICK:
    IF NOT bCmdSent THEN
        fbZ.lrPosition := Recipe.lrUpZ;
        fbZ.bMove := TRUE;  bCmdSent := TRUE;
    END_IF
    // Z has cleared the obstacle height: launch X while Z finishes its deceleration
    IF bCmdSent AND bZClear AND (NOT bXStarted) THEN
        fbX.lrPosition := Recipe.lrPlaceX;
        fbX.bMove := TRUE;  bXStarted := TRUE;
    END_IF
    IF fbZ.bMoveDone AND bXStarted THEN
        fbZ.bMove := FALSE;  bCmdSent := FALSE;
        iStep := STEP_MOVE_X_PLACE;   // this step skips its own start when bXStarted is TRUE
    END_IF
```

The trigger point is evaluated once per PLC scan, so its position jitters by $v \times t_{scan}$. At 500 mm/s and a 2 ms scan the jitter is 1 mm. When tighter triggering is needed, use a drive-side position trigger or a camming function.

### HMI and Alarm Design

**Screens**

| Screen | Content |
| --- | --- |
| Overview | Mode, step name, cycle count, last cycle time, beacon state |
| Manual/Jog | Jog +/- per axis, speed selection, gripper on/off, enabled only in manual mode |
| Teach/Recipe | Teach pick/place positions, edit velocities and timers, store and load recipes |
| Axis Diagnostics | Actual position, following error, torque %, drive state, error codes |
| Alarms | Active alarm list, history, acknowledgment |

**Alarm Table**

| Code | Alarm | Typical Causes | Action |
| --- | --- | --- | --- |
| 1 | Safety circuit open | E-stop, door opened, light curtain | Close guards, reset safety, then acknowledge |
| 2 | X axis error | Following error, overtemperature, overcurrent, encoder fault | Read the drive error code, clear the cause, reset |
| 3 | Z axis error | Same as X; brake fault; collision | Same as X; check mechanical binding |
| 4 | Grip lost | Leaking cup, part dropped, supply failure | Inspect cup and supply, remove the part |
| 5 | Grip failure | No part, wrong part height, blocked vacuum line | Check the part and pick position |
| 6 | Step timeout | Interlock never satisfied, axis stuck | Check axis state, sensors, and clearance |

### Commissioning and Validation

#### Commissioning Order

1. Verify wiring, grounding, and shields. Check the Z brake circuit.
2. Configure the drives (motor data, encoder type, brake) and the fieldbus.
3. Test the safety functions (E-stop, guard door, STO, SBC) with axes uncoupled or with the load secured.
4. Jog each axis at low speed, confirming direction, sign, and limits.
5. Validate scaling (distance per revolution): command 100 mm and measure with a gauge or dial indicator.
6. Set homing and soft limits, then check the home repeatability.
7. Auto-tune, then refine and verify with traces.
8. Teach positions and verify clearances.
9. Run the sequence dry (no part) at 10 to 20 percent speed, then increase in steps to 100 percent.
10. Run with real parts and payload, then record cycle time, placement accuracy, and temperature rise.
11. Perform fault-injection tests and a long endurance run.

#### Test Plan

| ID | Test | Expected Result |
| --- | --- | --- |
| T1 | Home from random start positions (10 runs) | Same reference position within tolerance |
| T2 | Pick/place repeatability (100 cycles) | Placement within ±0.05 mm |
| T3 | Vacuum loss during transport | Fault 4, axes halted, no uncontrolled motion |
| T4 | No part at pick (grip fail) | Fault 5 after grip timeout |
| T5 | E-stop during X move | STO or SS1 per design, no motion after stop |
| T6 | Power loss with Z down | Brake holds Z, no fall |
| T7 | Fieldbus cable disconnect | Drives stop per configuration, controller reports fault |
| T8 | Recipe with out-of-range value | Recipe rejected, machine does not move |
| T9 | Blocked place station | Cycle waits, no collision |
| T10 | 8-hour endurance run | No unplanned fault, stable cycle time, temperature within limits |

[Inference] Simulation tools (virtual axes, PLC simulators, 3D simulation) in many vendor environments allow sequence and interlock testing before hardware is available. Check which are supported on the target platform.

### Platform Mapping

| Platform | Axis Object / Interface | Motion Instructions | Network |
| --- | --- | --- | --- |
| Siemens S7-1500 | Technology objects (for example positioning axis) | `MC_Power`, `MC_Reset`, `MC_Home`, `MC_Halt`, `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_MoveJog` | PROFINET IRT, PROFIdrive telegrams |
| Rockwell Logix | `AXIS_CIP_DRIVE` | `MSO`, `MSF`, `MAFR`, `MAH`, `MAM`, `MAJ`, `MAS`, `MAG`, `MAPC`, `MATC`, `MAR`, `MCLM` | EtherNet/IP with CIP Motion |
| Beckhoff TwinCAT | NC axes, `AXIS_REF` | `Tc2_MC2` library: `MC_Power`, `MC_MoveAbsolute`, `MC_Home`, and others | EtherCAT (CoE, CiA 402) |
| CODESYS | SoftMotion axes | PLCopen MC blocks from the SoftMotion libraries | EtherCAT, CANopen |
| Omron Sysmac | Axes in the Motion Control function | PLCopen-style `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, and others | EtherCAT |

Block names, parameter names, and states differ across vendors and versions. Rockwell uses its own instruction set instead of PLCopen blocks. Verify against current vendor manuals.

### Extensions

- **Conveyor tracking**: Use an encoder on the conveyor as the master axis and `MC_GearIn` or `MC_CamIn` to synchronize the gantry to moving parts. Registration (`MC_TouchProbe` or an `MAR`-type function) captures the part position.
- **Vision guidance**: A camera supplies pick X/Y/angle offsets. Transform camera coordinates into machine coordinates through calibration, then apply them as dynamic pick positions with `MC_MoveAbsolute` using `ContinuousUpdate` or per-cycle targets.
- **Third axis (Y) or rotation (C)**: Add axes with the same wrapper. Use coordinated motion (axis groups, linear interpolation such as `MCLM`-type or `MC_MoveLinearAbsolute`) for straight-line paths.
- **Multiple pick and place positions**: Index into an array of positions (trays, pallets) with row and column counters, and mark the tray full or empty.
- **Predictive monitoring**: Trend peak and RMS torque per cycle and following error. A rise often signals wear, contamination, or lubrication issues. [Inference] Rising torque for the same move is a common early indicator.

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| `Execute` held TRUE across moves | New target ignored | Drop `Execute` between commands (as in the `bCmdSent` pattern) |
| Wrong scaling or units | Moves too long or too short | Validate with a physical measurement and use consistent mm units |
| No Z interlock before X moves | Collision with parts or fixtures | Position-based interlock plus watchdog |
| Vertical axis without brake | Load falls on power loss | Brake motor with safe brake control |
| Ignoring `CommandAborted` | Sequence stalls or misbehaves | Handle abort and error outputs explicitly |
| Overly high jerk or gains | Vibration, noise, premature wear | Tune with traces, add filters |
| Placement before settling | Position error, part bounce | In-position window and time |
| Timers inside `CASE` branches | Timers do not reset reliably | Call timers once per scan outside the `CASE` |
| Using standard logic for safety | Unsafe machine, non-compliance | Safety controller and validated functions |
| Missing following-error window | Axis keeps driving into an obstacle | Configure the drive's following-error limit |
| Recipe not validated | Crash from a typo | Range and consistency checks before use |

### Capstone Deliverables and Acceptance Criteria

**Deliverables**

1. Requirements specification and risk assessment summary.
2. Motion sizing calculations (inertia, torque, RMS, speed, braking energy) and motor and drive selection.
3. Electrical and I/O documentation, including safety wiring.
4. Network configuration (bus cycle time, device addressing).
5. PLC program: axis wrapper, sequencer, recipe manager, alarm handling, and safety integration.
6. HMI with manual, teach, recipe, diagnostics, and alarm screens.
7. Commissioning log and tuning traces.
8. Test report covering the test plan, including fault injection.
9. Operation and maintenance notes.

**Acceptance Criteria**

| Criterion | Pass Condition |
| --- | --- |
| Throughput | ≥ 25 parts/min sustained over 1 hour |
| Repeatability | ±0.05 mm over 100 cycles |
| Safety | All safety functions validated, brake holds the Z load with power removed |
| Fault handling | All alarms triggered and recovered without a controller restart |
| Recipe handling | At least 10 recipes stored, loaded, and validated |
| Documentation | Complete and consistent with the as-built machine |

**Key Points**

- Size the axes from the full duty cycle, using peak torque, RMS torque, speed, inertia ratio, and braking energy.
- Wrap PLCopen blocks in a reusable axis function block and keep sequencing separate.
- Use the "command, wait for `Done`, drop `Execute`, advance" pattern to retrigger moves reliably.
- Combine interlocks (Z clear before X), watchdog timers, and explicit fault codes for robust operation.
- Home the vertical axis first, and protect it with a brake and safe brake control.
- Improve cycle time by overlapping or blending moves and tuning jerk, with a trace as the final check.
- Validate with a structured test plan that includes fault injection and endurance.

**Conclusion**

A servo pick and place machine combines mechanics, drives, networked motion control, sequencing, tooling, and safety. The two-axis gantry in this reference shows a complete workflow: derive requirements, size the axes, select hardware, implement PLCopen-based motion with a clean software architecture, add safety and fault handling, tune, and validate against measurable acceptance criteria. The same structure scales to additional axes, coordinated paths, vision, and conveyor tracking.

**Related Topics**

- PLCopen Motion Control function blocks and axis state machine in depth
- Electronic gearing and camming for conveyor tracking
- Multi-axis coordinated motion and interpolation (linear, circular)
- Delta, SCARA, and robot-integrated pick and place
- CiA 402 and PROFIdrive drive profiles
- Servo tuning, resonance suppression, and vibration analysis
- Functional safety for motion: STO, SS1, SLS, SBC, ISO 13849-1
- Vision guidance and registration
- Recipe management and traceability
- PackML state model for machine mode management
- Virtual commissioning and simulation of motion systems
- Predictive maintenance for servo axes