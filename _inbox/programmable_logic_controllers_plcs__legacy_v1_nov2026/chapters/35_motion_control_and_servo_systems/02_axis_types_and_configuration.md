## Axis Types and Configuration


### Overview

An **axis** in a PLC-based motion system is the software and hardware representation of one controlled degree of freedom. It bundles together a motor, a drive, a feedback device, a mechanical transmission, a set of scaling and limit parameters, and a data structure inside the PLC (often called an **axis object** or **axis reference**) that the motion function blocks command. Choosing the correct **axis type** and **configuring** it correctly determines how position is represented, how commands are interpreted, which motion functions are legal, and how the axis behaves at its limits.

A refresher on the baseline: a **servo axis** is a closed-loop positioning system in which a drive regulates motor current, velocity, and position using feedback from an encoder or resolver. A **PLCopen Motion Control** library provides vendor-neutral function blocks (for example `MC_Power`, `MC_MoveAbsolute`, `MC_GearIn`) that operate on an axis reference. The axis configuration tells the motion kernel what that axis physically is and how to convert between counts, motor revolutions, and engineering units.

Axis classification can be made along several independent dimensions:

- **Motion geometry**: rotary or linear.
- **Position range behavior**: finite or modulo (endless).
- **Command interface**: real, virtual, or encoder-only (following).
- **Control mode**: position, velocity, or torque.
- **Where loops are closed**: in the drive or in the controller.
- **Actuator technology**: servo, stepper, variable frequency drive, hydraulic, or pneumatic.

**Key Points**

- The **axis type** determines position representation, legal commands, and limit handling. Configuration parameters determine **scaling, dynamics limits, monitoring, and homing**.
- Common types are **real (physical) axes**, **virtual (simulated) axes**, **encoder (follower or master-only) axes**, **linear axes**, **rotary (modulo) axes**, **gantry (coupled) axes**, and **axis groups** for coordinated motion.
- A **virtual axis** has no hardware and is typically used as a **master** for gearing and camming, or for trajectory generation tests.
- **Modulo** axes wrap position at a defined range (for example 0 to 360 degrees) and avoid numeric growth on endless rotation.
- Scaling errors (units, gear ratios, feed constants) are among the most frequent commissioning faults. Verify scaling at low speed before enabling full dynamics.
- Parameter names, axis data structures, supported types, and default behaviors **vary by vendor, library, and firmware version**. The structures shown here follow common practice.
- Axis configuration is a **performance and protection function**. Safety limits and safe motion functions (STO, SLS, and similar) must be implemented with certified safety functions, independent of axis configuration.

---

### Axis Classification Overview

| Classification | Categories | Meaning |
| --- | --- | --- |
| Physical presence | Real, virtual, encoder-only | Whether hardware is driven, simulated, or only measured |
| Motion geometry | Linear, rotary | Straight-line or angular motion |
| Position range | Finite, modulo | Bounded travel versus wrapping position |
| Control mode | Position, velocity, torque | What the controller commands |
| Loop closure | Drive-based, controller-based | Which device runs the position and velocity loops |
| Coupling | Independent, master, slave, gantry member | Relationship to other axes |
| Actuator | Servo, closed-loop stepper, open-loop stepper, VFD, hydraulic, pneumatic | Technology that produces motion |

```mermaid
flowchart TD
    A["Axis"] --> B["By presence"]
    A --> C["By geometry"]
    A --> D["By range"]
    A --> E["By control mode"]
    A --> F["By coupling"]
    B --> B1["Real axis"]
    B --> B2["Virtual axis"]
    B --> B3["Encoder axis"]
    C --> C1["Linear"]
    C --> C2["Rotary"]
    D --> D1["Finite"]
    D --> D2["Modulo"]
    E --> E1["Position"]
    E --> E2["Velocity"]
    E --> E3["Torque"]
    F --> F1["Independent"]
    F --> F2["Master / slave"]
    F --> F3["Gantry member"]
    F --> F4["Group member"]
```

---

### Real (Physical) Axes

A **real axis** is connected to a drive that moves an actual motor. The motion kernel exchanges setpoints and feedback with the drive through a real-time network or an analog or pulse interface.

#### Real Axis Variants by Drive Interface

| Interface | Command Sent | Feedback | Typical Use |
| --- | --- | --- | --- |
| Fieldbus drive, cyclic synchronous position (CSP) | Position every cycle | Position, status, torque | Coordinated multi-axis machines |
| Fieldbus drive, cyclic synchronous velocity (CSV) | Velocity every cycle | Position, status | Controller closes the position loop |
| Fieldbus drive, cyclic synchronous torque (CST) | Torque every cycle | Position, status | Controller closes position and velocity loops |
| Fieldbus drive, profile position or velocity mode | Target values, profile in drive | Position, status | Simple point-to-point or speed axes |
| Analog ±10 V | Voltage proportional to speed or torque | Encoder to controller | Legacy and retrofit systems |
| Pulse train (step and direction or A/B) | Pulses and direction | Optional encoder | Small positioning axes, steppers |
| Integrated drive module | Internal backplane | Internal | Compact controllers |

Supported modes (for example the CiA 402 modes) vary by drive and firmware.

#### Position Control Placement

| Variant | Position Loop Location | Notes |
| --- | --- | --- |
| Drive-closed (CSP or profile) | Drive | Network jitter has limited impact on the loop; tuning in the drive |
| Controller-closed (CSV or CST) | PLC motion kernel | Tuning in the controller; tighter dependence on cycle timing |

---

### Virtual Axes

A **virtual axis** exists only in software. It has a position, velocity, and acceleration generated by the motion planner, but no drive or motor.

#### Typical Uses

| Use | Description |
| --- | --- |
| Master for gearing and camming | A virtual master advances at a chosen speed while real slaves follow, giving a smooth "electronic line shaft" that is independent of any single real machine axis |
| Trajectory generation and testing | Test motion profiles and cam tables without moving hardware |
| Product or web position tracking | Represents a conveyed product's position derived from a measurement |
| Decoupling | Isolates a slave from master disturbances by following a filtered virtual master |
| Machine cycle reference | A modulo virtual axis representing the machine angle (0 to 360 degrees) that drives all cams |

#### Virtual Master Example Concept

A virtual rotary master runs at the machine speed $\omega_m$ in revolutions per minute. A slave's cam function $\theta_s = f(\theta_m)$ is evaluated on the master position. With the master modulo range 360 degrees, the machine angle wraps every cycle and cam tables repeat without numeric growth.

$$\theta_m(t) = \left(\theta_m(0) + 6\,\omega_m\,t\right) \bmod 360$$

(position in degrees, $\omega_m$ in rpm, since one rpm equals 6 degrees per second).

**Worked example**: at 120 rpm, the master advances $6 \times 120 = 720$ degrees per second, so one machine cycle (360 degrees) takes 0.5 s.

---

### Encoder (Following or Master-Only) Axes

An **encoder axis** measures position from an external feedback device but does not command a drive. It is used as a **master** whose motion is produced by something else, such as a conveyor, an external line, or a hand wheel.

| Aspect | Description |
| --- | --- |
| Position source | Encoder input on the controller, a drive feedback port, or a network encoder module |
| Commanded motion | None. Position is read only |
| Typical use | Conveyor tracking, line-speed masters, registration, hand wheels |
| Considerations | Filtering of velocity, handling of noise and quantization, scaling, modulo configuration |

#### Velocity Estimation Considerations

Velocity from an encoder is estimated by differencing positions over time:

$$\hat{\omega}(k) = \frac{\theta(k) - \theta(k-1)}{T_s}$$

At low speed this is quantized by the encoder resolution. A slave geared to a noisy master velocity can inherit that noise, so a **filter or a velocity-smoothing parameter** is often applied to the master signal. The filter adds delay, so for tight synchronization the delay can be compensated by **master position extrapolation** or by an adjustable lead time (feature availability varies by platform).

---

### Linear and Rotary Axes

#### Linear Axes

A **linear axis** moves along a straight path. Position is measured in length units (for example mm).

| Mechanism | Feed Constant (Travel per Motor Revolution) | Notes |
| --- | --- | --- |
| Ballscrew or leadscrew | Screw lead | Possible backlash and windup |
| Belt and pulley | $\pi \times$ pulley pitch diameter | Belt stretch and compliance |
| Rack and pinion | $\pi \times$ pinion pitch diameter | Backlash, high travel length |
| Linear motor | Not applicable (direct) | Position from linear scale |
| Linear actuator (electric cylinder) | Internal screw lead | Packaged mechanism |
| Chain or cable drive | Sprocket or drum circumference | Elasticity and wear |

#### Rotary Axes

A **rotary axis** produces angular motion. Position is expressed in degrees, radians, or revolutions.

| Variant | Description |
| --- | --- |
| Limited rotary | Bounded range (for example a pivot between −90 and +90 degrees) |
| Endless (modulo) rotary | Rotates continuously, position wraps within a modulo range |
| Indexing table | Discrete stations; position expressed as station index or angle |
| Rotary table (direct drive) | High torque at low speed, load-side feedback possible |
| Winder or unwinder spindle | Speed or torque mode with diameter-dependent scaling |

#### Linear versus Rotary Comparison

| Feature | Linear | Rotary |
| --- | --- | --- |
| Unit | mm, inch | degree, radian, revolution |
| Position range | Typically finite | Finite or modulo |
| Software limits | Common | Common for limited rotary, not applicable for endless |
| Inertia reflection | Mass reflected through feed constant | Inertia reflected through gear ratio |
| Gravity | Often relevant for vertical axes | Relevant for off-center loads |

---

### Finite versus Modulo Axes

#### Finite Axes

A **finite axis** has a bounded travel with position limits. Absolute positioning uses the full range, and software limit switches protect the ends of travel.

#### Modulo Axes

A **modulo axis** wraps its position within a defined range $[0, M)$. When position exceeds $M$, it is reduced by $M$, and when it falls below 0, it is increased by $M$. This allows **endless rotation** without the position variable growing without bound.

$$\theta_{mod} = \theta - M \left\lfloor \frac{\theta}{M} \right\rfloor$$

| Aspect | Description |
| --- | --- |
| Typical range | 360 degrees, 1 revolution, or a technological period (for example one product pitch) |
| Target position | An absolute target within the modulo range; direction logic selects the path |
| Direction options | Shortest path, positive, negative, or current direction |
| Software limits | Not applicable to endless motion |
| Numeric benefit | Avoids precision loss from very large floating-point positions |

#### Direction Selection on a Modulo Axis

For a move from current position $\theta_c$ to target $\theta_t$ on a range $M$, the signed distances are:

$$d_{pos} = (\theta_t - \theta_c) \bmod M, \qquad d_{neg} = d_{pos} - M \quad (d_{pos} > 0)$$

The **shortest path** selects the smaller magnitude of the two.

**Worked example**: modulo range 360 degrees, current position 350, target 10. Then $d_{pos} = (10 - 350) \bmod 360 = 20$, and $d_{neg} = 20 - 360 = -340$. The shortest path is positive, 20 degrees.

#### Numeric Precision Note

A single-precision (32-bit) floating-point position loses resolution as magnitude grows. A 32-bit float has a 24-bit significand, so integers are exact only up to $2^{24} = 16{,}777{,}216$. Beyond that, adjacent representable values differ by more than 1. An endless axis using unbounded counting can therefore lose resolution, and a modulo configuration or a 64-bit (LREAL) position representation avoids the issue. The actual representation used depends on the platform.

---

### Control Mode Axes

| Mode | Commanded Quantity | Typical Application | Considerations |
| --- | --- | --- | --- |
| Position | Absolute or relative target | Positioning, camming, gearing, interpolation | Requires homing for incremental feedback |
| Velocity | Speed | Conveyors, spindles, line drives | No position reference unless integrated |
| Torque or force | Torque reference | Tension control, pressing, winding | Needs speed limits to avoid runaway when load is lost |
| Switchable | Mode selected at runtime | Winders (velocity to torque), press (position to force) | Requires bumpless mode change |

#### Mode Switching

Switching from position to torque mode (for example, a press that positions then applies force) needs:

- A smooth handover of the reference to avoid torque or position jumps.
- A **velocity or position limit** during torque mode, so that loss of load does not cause runaway.
- A defined return path to position mode, typically with re-homing or a position synchronization step.

Support for runtime mode changes depends on the drive and library.

---

### Coupled Axes: Master, Slave, and Gantry

#### Master and Slave Relationships

| Relationship | Description | Typical Function Blocks |
| --- | --- | --- |
| Gear | Slave follows master with a fixed ratio | `MC_GearIn`, `MC_GearOut` |
| Cam | Slave follows a function of the master position | `MC_CamIn`, `MC_CamOut` |
| Phase shift | Slave offset relative to master is changed dynamically | `MC_Phasing` |
| Superimposed motion | An additional move is added onto an ongoing synchronized motion | Vendor-specific blocks or `MC_MoveSuperimposed` where provided |

#### Gantry Configuration

A **gantry** uses two (or more) motors to drive one mechanical axis, such as a wide beam with a motor at each end.

| Parameter | Purpose |
| --- | --- |
| Master axis | Receives the commanded trajectory |
| Slave axis | Follows the master through the coupling |
| Skew limit (warning) | Position difference that triggers a warning |
| Skew limit (error) | Position difference that triggers a stop |
| Skew compensation gain | Correction applied to reduce the difference |
| Homing strategy | Both axes homed individually or together, with a squaring routine that aligns the beam |
| Coupling type | Rigid software coupling, or master and slave with skew control |

Gantry skew is the position difference:

$$e_{skew}(t) = \theta_{master}(t) - \theta_{slave}(t)$$

after offsets and unit conversion. A skew limit protects the structure from binding. Appropriate limits depend on mechanical stiffness and tolerance, and they are set by mechanical design.

**Worked example**: a gantry beam of width 2.0 m with a permissible racking of 0.5 mm. A skew error limit of 0.4 mm gives a margin below the mechanical limit, with a warning at 0.2 mm. These values are illustrative.

---

### Axis Groups and Coordinated Motion

An **axis group** (sometimes called a **kinematic group** or **coordinated motion group**) combines several axes into a single motion entity whose path is planned in a common coordinate space.

| Group Type | Axes | Description |
| --- | --- | --- |
| Cartesian (XY, XYZ) | Linear axes | Linear and circular interpolation in Cartesian space |
| SCARA | Two rotary arms plus linear Z and rotary tool | Kinematic transformation between Cartesian and joint space |
| Delta | Three parallel arms | Non-linear kinematic transformation |
| Articulated robot | Six rotary axes | Complex forward and inverse kinematics |
| Gantry group | Coupled axes plus an orthogonal axis | Combines gantry coupling with Cartesian motion |
| Custom kinematics | Vendor-defined | Support varies by vendor |

#### Group Configuration Elements

| Element | Description |
| --- | --- |
| Member axes and order | Which axes belong to the group and the mapping to coordinates |
| Kinematic model | Transformation parameters (link lengths, offsets) |
| Group dynamics | Maximum path velocity, acceleration, and jerk |
| Blending (transition) | How consecutive path segments are joined |
| Coordinate systems | Machine, work, and tool coordinate frames |
| Singularity handling | Behavior near kinematic singularities |

For a two-axis Cartesian move from $(x_0, y_0)$ to $(x_1, y_1)$ along a straight path of length $L$, the path velocity limit $V_{path}$ is distributed according to the direction cosines:

$$v_x = V_{path}\,\frac{x_1 - x_0}{L}, \qquad v_y = V_{path}\,\frac{y_1 - y_0}{L}$$

The path velocity must also respect each individual axis maximum:

$$V_{path} \le \min\left(\frac{v_{x,max}}{|\cos\alpha|},\ \frac{v_{y,max}}{|\sin\alpha|}\right)$$

where $\alpha$ is the path angle from the X axis.

**Worked example**: $v_{x,max} = 1000$ mm/s and $v_{y,max} = 500$ mm/s, with a 30 degree path. Then $|\cos\alpha| = 0.866$ and $|\sin\alpha| = 0.5$, giving $1000/0.866 = 1155$ mm/s and $500/0.5 = 1000$ mm/s. The path velocity is limited to 1000 mm/s by the Y axis.

---

### Actuator Technologies and Their Axis Configuration

| Actuator | Feedback | Typical Configuration Notes |
| --- | --- | --- |
| Permanent-magnet servo motor | Encoder or resolver | Full position, velocity, and torque loops; motor data and commutation setup |
| Induction motor with vector control | Encoder or sensorless | Velocity mode common; position mode with encoder |
| Closed-loop stepper | Encoder | Step-loss detection; stepper-style or servo-style control |
| Open-loop stepper | None | Position by pulse count; no verification of actual position; limited torque margin |
| VFD (scalar or vector) | Optional | Speed axis; limited positioning without feedback |
| Linear motor | Linear scale | Direct drive; force constants in newtons per ampere; commutation by feedback |
| Hydraulic servo | Position transducer | Valve characteristic and pressure dynamics; nonlinear gain |
| Pneumatic servo | Position transducer | Compressibility and friction; limited stiffness |

#### Open-Loop Stepper Pulse Scaling

For a stepper with $N_{step}$ full steps per revolution and a microstepping factor $\mu$:

$$\text{pulses per rev} = N_{step}\,\mu$$

For a 200-step motor at 16 microsteps, one revolution needs 3200 pulses. With a 5 mm lead screw, resolution is $5/3200 = 0.0016$ mm per pulse. The pulse rate required for a velocity $v$ in mm/s is:

$$f_{pulse} = \frac{v}{\text{lead}} \cdot \text{pulses per rev}$$

At 100 mm/s this is $100/5 \times 3200 = 64{,}000$ pulses per second.

---

### Axis Configuration Parameters

Axis configuration is normally organized into several parameter groups. Parameter names differ by vendor, but the following groups appear in most platforms.

#### Parameter Groups

| Group | Typical Parameters |
| --- | --- |
| Identification | Axis name, type, drive and network address, task assignment |
| Drive interface | Control mode, process data mapping, drive profile (for example CiA 402 mode) |
| Feedback | Encoder type, resolution, absolute or incremental, direction, multi-turn range |
| Scaling | Counts per motor revolution, gear ratio, feed constant, user units, modulo range |
| Dynamics limits | Maximum velocity, acceleration, deceleration, jerk, emergency deceleration |
| Position limits | Software limit switches (positive and negative), hardware limit inputs, limit polarity |
| Monitoring | Following error limit and delay, in-position window and time, standstill window, velocity limit monitoring |
| Homing | Method, speed to search, speed to home, offset, home switch and limit assignments |
| Control loop (if controller-closed) | Proportional and integral gains, feedforward, filters |
| Brake and enable | Holding brake control, enable sequences, power-on timing |
| Error reactions | Stop type for each error class, ramp times, and whether to disable power |
| Modulo | Modulo enable, range, default direction behavior |
| Coupling | Gear and cam defaults, gantry skew parameters |

#### Scaling Chain

The scaling converts feedback counts into user units through the mechanical chain:

$$\text{user position} = \frac{\text{counts}}{N_{cnt}} \cdot \frac{1}{i_{gear}} \cdot L_{feed}$$

where $N_{cnt}$ is counts per motor revolution, $i_{gear}$ is the gearbox ratio (motor revolutions per output revolution), and $L_{feed}$ is the travel per output revolution.

**Worked example**: motor encoder 131,072 counts per revolution ($2^{17}$), gearbox 10:1, belt pulley pitch diameter 63.66 mm.

Feed per output revolution: $L_{feed} = \pi \times 63.66 \approx 200.0$ mm.

Travel per motor revolution: $200.0 / 10 = 20.0$ mm.

Resolution: $\dfrac{20.0\ \text{mm}}{131{,}072} \approx 1.526 \times 10^{-4}$ mm per count.

To reach a user velocity of 1500 mm/s, the motor speed is:

$$n_{motor} = \frac{1500}{20.0} = 75\ \text{rev/s} = 4500\ \text{rpm}$$

This must be below the motor and drive rated speed.

#### Dynamics Limit Derivation

Maximum acceleration is bounded by available torque. For a load with total reflected inertia $J_{tot}$ at the motor shaft and feed constant per motor revolution $L_m$:

$$a_{max} \approx \frac{(T_{peak} - T_{load})}{J_{tot}} \cdot \frac{L_m}{2\pi}$$

**Worked example**: $T_{peak} = 6.0$ N·m, $T_{load} = 0.5$ N·m (friction), $J_{tot} = 0.0008$ kg·m², $L_m = 20$ mm per motor revolution.

Angular acceleration: $\alpha = (6.0 - 0.5)/0.0008 = 6875$ rad/s².

Linear acceleration: $a_{max} \approx 6875 \times \dfrac{20}{2\pi} = 6875 \times 3.183 = 21{,}884$ mm/s², about 21.9 m/s².

A configured maximum acceleration should leave margin (for example 60 to 80 percent of this value) so that torque is available for disturbances and the thermal duty cycle (RMS torque) stays within limits. These percentages are heuristics.

#### Software Limits and Stopping Distance

Software limit positions should account for the stopping distance at maximum velocity with the configured deceleration:

$$d_{stop} = \frac{v^{2}}{2\,a_{dec}}$$

For $v = 1500$ mm/s and $a_{dec} = 15{,}000$ mm/s², $d_{stop} = 75$ mm. Software limits placed inside the hardware limits by more than $d_{stop}$ and by more than a safety margin allow the axis to decelerate before reaching the physical end.

---

### Feedback and Position Reference Configuration

#### Incremental versus Absolute Feedback

| Type | Behavior at Power-Up | Homing Need |
| --- | --- | --- |
| Incremental encoder | Position is zero or lost | Required every power-up |
| Absolute single-turn | Position known within one revolution | Calibration needed for multi-revolution mechanisms |
| Absolute multi-turn | Position retained over a defined number of turns | One-time calibration (reference setting) |
| Resolver | Absolute within one electrical revolution | Typically needs calibration and homing logic |

#### Absolute Encoder Reference Setting

For absolute encoders, the machine position is set with an **offset**:

$$\theta_{machine} = \theta_{encoder} - \theta_{offset}$$

The offset is determined once by moving the axis to a known reference and storing the encoder value. The offset must be **stored in retentive or drive memory** and protected by change control. If the encoder or motor is replaced, the reference must be re-established.

A multi-turn range must be considered for an axis with a gearbox. For example, a 12-bit multi-turn encoder has 4096 revolutions. If the mechanism spans more motor turns than the multi-turn capacity, position wraps and becomes ambiguous.

#### Homing Methods

| Method | Description | Remarks |
| --- | --- | --- |
| Home switch and index | Search the switch, then the encoder index | Common for repeatable reference |
| Limit switch | Use an end-of-travel switch as the reference | Simple, reuses existing hardware |
| Hard stop | Drive into a mechanical stop with a torque limit and detect it | No sensor needed; needs mechanical robustness |
| Index only | Use the encoder index pulse | For rotary axes with a single index per revolution |
| Absolute set | Set position directly or from an offset | For absolute encoders or no reference needed |
| Direct set (manual) | Write the current position as a defined value | Used for indexing or manual calibration |

Homing details (sequence, speeds, direction) are defined in the drive profile or the motion library and vary by platform.

#### Homing Sequence Diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> SearchSwitch: Home command
    SearchSwitch --> BackOff: Switch detected
    SearchSwitch --> Error: Limit or timeout
    BackOff --> SearchIndex: Switch released
    SearchIndex --> SetReference: Index detected
    SearchIndex --> Error: Index not found
    SetReference --> MoveToOffset: Reference set
    MoveToOffset --> Done: Offset reached
    Error --> Idle: Reset
    Done --> Idle: Command released
```

---

### Axis State Machine and Configuration Dependencies

An axis follows a **state machine** (as defined in PLCopen Motion Control). The configuration determines which states are reachable and what the error reactions are.

| State | Configuration Dependency |
| --- | --- |
| Disabled | Enable sequence, brake logic |
| Standstill | Holding strategy, standstill window |
| Homing | Homing method, limit assignments |
| Discrete or Continuous Motion | Dynamics limits, position limits |
| Synchronized Motion | Coupling parameters, master assignment |
| Stopping | Stop deceleration, jerk |
| Error Stop | Error reaction ramps, power-off behavior |

#### Error Reactions

| Error Class | Typical Reaction |
| --- | --- |
| Warning | Annunciate, continue |
| Minor axis error (for example following error warning) | Controlled stop with ramp, remain enabled |
| Major axis error (for example following error limit, software limit) | Controlled stop and disable |
| Critical drive or feedback error | Immediate power removal or drive-based stop |
| Communication failure | Drive-defined reaction (for example stop with ramp then disable) |

Error reactions should be defined for each class and tested during commissioning. Note that a **controlled stop** requires the power stage and feedback to be healthy. For a feedback or drive failure, a controlled stop may be impossible, which is why safe stopping functions exist at the drive level and must be provided with certified hardware and logic.

---

### Example: Axis Parameter Table Documentation

The following illustrates a documented configuration for a linear belt-driven axis.

| Parameter | Value | Unit | Notes |
| --- | --- | --- | --- |
| Axis name | `Ax_Feed` |  | Linear, finite, real, CSP |
| Drive profile | CiA 402 CSP |  | Position loop in drive |
| Network cycle | 1.0 | ms | Matches motion task |
| Motor encoder | 131072 | counts per rev | 17-bit absolute single-turn plus multi-turn |
| Gear ratio | 10 | : 1 | Planetary gearbox |
| Feed constant | 200.0 | mm per output rev | Pulley diameter 63.66 mm |
| Max velocity | 1500 | mm/s | Limited by motor speed |
| Max acceleration | 15000 | mm/s² | About 70 percent of torque-derived limit |
| Max deceleration | 15000 | mm/s² |  |
| Jerk limit | 150000 | mm/s³ |  |
| Emergency deceleration | 30000 | mm/s² | Used on error stop |
| Positive software limit | 780 | mm | Hardware limit at 800 mm |
| Negative software limit | 20 | mm | Hardware limit at 0 mm |
| Following error limit | 2.0 | mm | With 50 ms delay filter |
| In-position window | 0.05 | mm | Held for 20 ms |
| Standstill window | 0.1 | mm |  |
| Homing method | Home switch and index |  | Search speed 100 mm/s, creep 10 mm/s |
| Homing offset | 5.0 | mm |  |

All values are illustrative. Real values come from the mechanical design, motor and drive data, and tuning results.

---

### Structured Text: Configuration Verification and Axis Initialization

The following block checks a small set of configuration and runtime conditions before allowing motion. It uses plain logic and a typical axis status structure. Names are representative, and actual structures depend on the library.

```iecst
FUNCTION_BLOCK FB_AxisConfigCheck
VAR_INPUT
    bEnableCheck   : BOOL;
    rPosActual     : LREAL;    // Actual position, user units
    rVelMax        : LREAL;    // Configured maximum velocity
    rAccMax        : LREAL;    // Configured maximum acceleration
    rDecMax        : LREAL;    // Configured maximum deceleration
    rSwLimPos      : LREAL;    // Positive software limit
    rSwLimNeg      : LREAL;    // Negative software limit
    rHwLimPos      : LREAL;    // Positive hardware limit position (physical)
    rHwLimNeg      : LREAL;    // Negative hardware limit position (physical)
    rMotorSpeedMax : LREAL;    // Motor maximum speed, rev/s
    rTravelPerRev  : LREAL;    // Travel per motor revolution, user units
    rStopMargin    : LREAL;    // Extra safety margin, user units
END_VAR
VAR_OUTPUT
    bConfigOK      : BOOL;
    nErrorCode     : INT;      // 0 = OK
END_VAR
VAR
    rStopDist      : LREAL;
    rMotorSpeedReq : LREAL;
END_VAR

nErrorCode := 0;

IF NOT bEnableCheck THEN
    bConfigOK := FALSE;
    RETURN;
END_IF;

// 1: Software limits must be ordered
IF rSwLimPos <= rSwLimNeg THEN
    nErrorCode := 1;
END_IF;

// 2: Dynamics must be positive
IF (rVelMax <= 0.0) OR (rAccMax <= 0.0) OR (rDecMax <= 0.0) THEN
    nErrorCode := 2;
END_IF;

// 3: Required motor speed must not exceed the rated speed
IF (nErrorCode = 0) AND (rTravelPerRev > 0.0) THEN
    rMotorSpeedReq := rVelMax / rTravelPerRev;
    IF rMotorSpeedReq > rMotorSpeedMax THEN
        nErrorCode := 3;
    END_IF;
END_IF;

// 4: Stopping distance must fit between software and hardware limits
IF nErrorCode = 0 THEN
    rStopDist := (rVelMax * rVelMax) / (2.0 * rDecMax);
    IF ((rHwLimPos - rSwLimPos) < (rStopDist * 0.0)) THEN
        nErrorCode := 4;
    END_IF;
    IF ((rHwLimPos - rSwLimPos) < (rStopDist + rStopMargin)) OR
       ((rSwLimNeg - rHwLimNeg) < (rStopDist + rStopMargin)) THEN
        nErrorCode := 4;
    END_IF;
END_IF;

// 5: Actual position should lie inside the software limits
IF (nErrorCode = 0) AND ((rPosActual < rSwLimNeg) OR (rPosActual > rSwLimPos)) THEN
    nErrorCode := 5;
END_IF;

bConfigOK := (nErrorCode = 0);
END_FUNCTION_BLOCK
```

Notes:

- This block performs **plausibility checks**, not a substitute for commissioning tests or a safety validation.
- For the example values (v = 1500 mm/s, a_dec = 15000 mm/s², margin 20 mm), the stopping distance is 75 mm, so the software limits need at least 95 mm of clearance to the hardware limits. In the example table above, the positive side has 20 mm between the software limit (780 mm) and the hardware limit (800 mm), which would fail this check. This shows why the verification is useful: either the software limits are moved inward, the deceleration is increased, or the maximum velocity is reduced.
- Behavior of `RETURN` and function block data retention varies by platform.

---

### Structured Text: Modulo Axis Move with Direction Selection

```iecst
PROGRAM PRG_ModuloIndex
VAR
    AxisTable   : AXIS_REF;
    fbPower     : MC_Power;
    fbMove      : MC_MoveAbsolute;
    bGo         : BOOL;
    rTarget     : LREAL := 90.0;   // Degrees, within modulo range 0 to 360
    nDirection  : INT := 1;        // Library-specific enumeration, see notes
    bBusy       : BOOL;
END_VAR

fbPower(Axis := AxisTable, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

fbMove(Axis := AxisTable,
       Execute := bGo AND fbPower.Status,
       Position := rTarget,
       Velocity := 360.0,          // degrees per second
       Acceleration := 720.0,
       Deceleration := 720.0,
       Jerk := 7200.0,
       Direction := nDirection);   // shortest path, positive, negative, current

bBusy := fbMove.Busy;

IF fbMove.Done OR fbMove.Error OR fbMove.CommandAborted THEN
    bGo := FALSE;
END_IF;
END_PROGRAM
```

Notes:

- The `Direction` input is defined in the PLCopen specification for modulo axes, but the values and their enumeration type vary by vendor.
- The target position must be within the modulo range. Out-of-range values are handled differently depending on the library, so validate the input.
- The `Execute` input is edge-sensitive. It must return to FALSE after completion so that a new command can be triggered.

---

### Structured Text: Virtual Master with Slave Gearing

```iecst
PROGRAM PRG_VirtualMaster
VAR
    VMaster     : AXIS_REF;     // Virtual axis, modulo 0..360 degrees
    Slave1      : AXIS_REF;
    fbPowerV    : MC_Power;
    fbPowerS    : MC_Power;
    fbRunMaster : MC_MoveVelocity;
    fbGear      : MC_GearIn;
    bRun        : BOOL;
    rMachineRpm : LREAL := 120.0;
END_VAR

fbPowerV(Axis := VMaster, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);
fbPowerS(Axis := Slave1,  Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

// 120 rpm = 720 degrees per second
fbRunMaster(Axis := VMaster,
            Execute := bRun AND fbPowerV.Status,
            Velocity := rMachineRpm * 6.0,
            Acceleration := 360.0,
            Deceleration := 360.0,
            Jerk := 3600.0);

fbGear(Master := VMaster, Slave := Slave1,
       Execute := fbRunMaster.InVelocity AND fbPowerS.Status,
       RatioNumerator := 1, RatioDenominator := 1,
       Acceleration := 5000.0, Deceleration := 5000.0, Jerk := 50000.0);
END_PROGRAM
```

Notes:

- A virtual axis does not need a drive, but it still requires configuration (type, modulo range, dynamics limits) and a power-state call in most libraries.
- Start the virtual master only after slaves are enabled, or have the slaves engage with a ramp, to avoid a step in slave velocity.
- Some libraries expose `InVelocity` and others use different output names. Verify against the library documentation.

---

### Axis Configuration Data Flow

```mermaid
flowchart LR
    subgraph CFG["Configuration"]
        T["Axis type and mode"]
        S["Scaling and modulo"]
        L["Limits and dynamics"]
        H["Homing and monitoring"]
    end
    subgraph KERNEL["PLC Motion Kernel"]
        AX["Axis object / AXIS_REF"]
        FB["PLCopen function blocks"]
        PL["Planner and interpolator"]
    end
    subgraph NET["Real-time network"]
        PD["Process data mapping"]
    end
    subgraph DRV["Drive"]
        LOOP["Position, velocity, current loops"]
        FBK["Feedback interface"]
    end
    T --> AX
    S --> AX
    L --> AX
    H --> AX
    FB --> AX
    AX --> PL
    PL --> PD
    PD --> LOOP
    FBK --> PD
    PD --> AX
```

---

### Process Data Mapping

For drive-based axes, the configuration specifies which objects are exchanged cyclically. In CiA 402-style drives, common mappings are:

| Direction | Object (Typical) | Purpose |
| --- | --- | --- |
| Controller to drive | Controlword | Drive state machine commands |
| Controller to drive | Modes of operation | Selected mode (CSP, CSV, CST, homing, and others) |
| Controller to drive | Target position, velocity, or torque | Cyclic setpoint |
| Controller to drive | Torque limits, velocity offset, torque offset | Optional feedforward and limits |
| Drive to controller | Statusword | Drive state and fault flags |
| Drive to controller | Position actual value | Feedback |
| Drive to controller | Velocity and torque actual values | Monitoring and diagnostics |
| Drive to controller | Following error actual value | Monitoring |
| Drive to controller | Digital inputs, touch probe status and positions | Registration and homing |

Object indices, names, and optional features vary by drive. The mapping should be kept as small as needed because every mapped byte consumes cycle bandwidth, and it must match the drive configuration exactly, or the axis will fault.

---

### Touch Probe and Registration Inputs

Many axes use **latching inputs** to capture position at the instant of an external event, such as a registration mark.

| Aspect | Description |
| --- | --- |
| Function | The drive or input module latches the encoder position on an edge of a digital input |
| Accuracy | Timing resolution can reach microseconds or better, far better than a PLC scan |
| Typical blocks | `MC_TouchProbe`, `MC_AbortTrigger`, or vendor equivalents |
| Typical use | Registration correction, product measurement, homing, length measurement |

The position error from a latch input delay $t_d$ at velocity $v$ is:

$$\Delta x = v\,t_d$$

At $v = 1\ \text{m/s}$ and $t_d = 5\ \mu s$, $\Delta x = 5\ \mu m$. A PLC scan reading with a 5 ms cycle would introduce up to 5 mm at the same speed, which is why hardware latching is used.

---

### Special Axis Configurations

| Configuration | Description | Key Configuration Points |
| --- | --- | --- |
| Vertical axis | Gravity-loaded axis with holding brake | Brake release and engage sequence, torque preload or feedforward to avoid sag on release, safe brake control |
| Dual-loop (load-side feedback) | Motor encoder for velocity, load encoder for position | Scaling of both encoders, assignment of the position source, validation of stiffness and stability |
| Direct-drive linear | Linear motor with linear scale | Force constant, commutation setup, thermal limits |
| Rotary indexing | Discrete station positions | Station table, modulo range, shortest direction logic |
| Tension-controlled winder | Torque or velocity mode with diameter calculation | Diameter estimate, inertia compensation, taper tension |
| Press with force control | Position then force mode | Mode switching, force limit, velocity limit in force mode |
| Hand wheel or jog wheel | Encoder-only master driving a slave | Gear ratio, filtering, direction handling |
| Multi-axis shared DC bus | Several drives connected to a common bus | Regenerative energy sharing, power supply sizing |

#### Vertical Axis Brake Handling

A typical enable sequence for an axis with a holding brake:

1. Enable the power stage so the motor holds the load.
2. Verify the drive reports torque holding the load (position stable).
3. Release the brake after a configured delay.
4. Allow motion commands only after the brake-release feedback or delay is satisfied.
5. On stop, hold position, then engage the brake after standstill is confirmed, then disable the power stage after the brake delay.

If the power stage is disabled before the brake engages, the load can fall. For safety-related brake control, certified **Safe Brake Control (SBC)** functions in the drive are used. A holding brake is a **holding** device and is not normally rated for repeated dynamic braking.

---

### Configuration Workflow

1. **Collect data**: motor, drive, feedback, gearbox, and mechanical parameters, along with the application's velocity, acceleration, and travel requirements.
2. **Define the axis type**: real, virtual, or encoder; linear or rotary; finite or modulo; control mode.
3. **Configure the network and drive**: assign the node, process data mapping, drive mode, and cycle time.
4. **Configure feedback**: encoder type, direction, resolution, absolute data handling.
5. **Set scaling**: counts, gear ratio, feed constant, user units, modulo range. Check by manual jogging and a measurement of actual movement.
6. **Configure limits and dynamics**: velocity, acceleration, jerk, torque, software limits, stop ramps.
7. **Configure monitoring**: following error, in-position and standstill windows, feedback and communication monitoring.
8. **Configure homing**: method, speeds, offsets, and limit and home switch assignments.
9. **Set error reactions** per error class.
10. **Test without load or mechanical risk**: jog at low speed, verify direction, scaling, and limit switches.
11. **Tune loops** (drive or controller depending on the axis type).
12. **Validate** with the real motion profile, fault injection, and limit tests.
13. **Document and back up** the full configuration, including drive parameters.

---

### Verification Tests

| Test | Method | Expected Result |
| --- | --- | --- |
| Direction check | Jog positive | Position increases and the mechanism moves in the defined positive direction |
| Scaling check | Move a measured distance, for example 100 mm, and compare with a dial gauge or ruler | Actual travel matches the commanded travel within the tolerance |
| Velocity check | Command a known speed and time the travel | Matches the commanded velocity |
| Limit check | Approach software and hardware limits at low speed | Software limit stops the axis before the hardware limit |
| Following error test | Block the axis or force a large error (safely) | Following error fault at the configured limit |
| Homing repeatability | Home repeatedly and measure the reference position | Repeatable within the specification |
| Stop test | Trigger each error class and stop commands | Axis reacts as configured |
| Power cycle test | Cycle power and check position reference | Absolute axes retain position, incremental axes require homing |
| Communication loss test | Interrupt the network | Axis responds according to the configured reaction |
| Modulo wrap test | Run through the wrap point | No position jump, no unexpected reversal |

---

### Common Pitfalls

- **Wrong units or scaling**: movement distance or speed differs from expectation. Check with a physical measurement.
- **Direction inversion not configured**: the positive command moves the axis toward the negative limit, causing a collision during homing.
- **Software limits too close to hardware limits**: the stopping distance exceeds the margin, and the axis reaches the physical limit.
- **Using finite configuration for an endless axis**: position grows without bound, causing numeric precision loss or overflow.
- **Modulo range set incorrectly relative to the mechanism**: for example a 360 degree modulo on a table with a 4:1 gearbox, where the output moves 90 degrees per motor revolution. The scaling must reference the output side.
- **Insufficient multi-turn encoder range**: wrapping of the multi-turn counter causes a position jump after power cycles.
- **Dynamics limits exceeding mechanical capability**: vibration, belt skipping, or coupling damage.
- **Ignoring thermal limits**: configured accelerations satisfy peak torque but exceed continuous (RMS) torque.
- **Virtual master started before slaves are ready**: slaves step into synchronization at a high speed.
- **Absolute encoder reference lost**: motor or encoder replacement without reference procedure.
- **Process data mapping mismatch**: the axis faults at network start or reads wrong values.
- **No following error limit**: jammed axes or feedback faults lead to uncontrolled behavior.
- **Gantry axes homed without squaring**: the beam is skewed from the start.
- **Using standard configuration as safety**: limits and monitoring in the axis configuration are not a certified safety function.
- **Parameters not backed up**: drive replacement requires full reconfiguration without a reference.

---

### Documentation and Change Control

Axis configuration is a critical part of the machine's control strategy and should be documented and version-controlled.

| Item | Content |
| --- | --- |
| Axis data sheet | One page per axis with all parameters and their rationale |
| Scaling calculation | Derivation of counts to units |
| Limit calculation | Stopping distances and margins |
| Drive parameter backup | Exported parameter files for each drive with version and date |
| Test records | Direction, scaling, limit, and error reaction tests |
| Change history | Who changed which parameter, when, and why |
| Reference records | Absolute encoder offsets and homing results |

Parameter changes during commissioning should be recorded as they occur, and the final as-built values should be saved with the approved software baseline.

---

### Typical Applications

| Application | Typical Axis Types and Configuration |
| --- | --- |
| Packaging machine | Real servo axes in CSP, virtual modulo master for the machine cycle, cams for each tool |
| Labeler and registration | Encoder axis for the product line, touch probe for the mark, slave in position mode with phasing |
| Pick-and-place gantry | Gantry-coupled X axes plus Y and Z in an XYZ axis group |
| Rotary indexing table | Modulo rotary axis with station table |
| Flying cutoff | Encoder master with a slave in camming and a linear return stroke |
| Winder | Spindle in torque or velocity mode with diameter-dependent scaling |
| Press | Axis switching between position and force modes |
| Conveyor system | Velocity-mode axes with tracking via encoder axes |
| CNC and robotics | Axis group with kinematic transformation and interpolated paths |
| Test rig | Torque-mode axis and position axis with load emulation |

---

**Conclusion**

Axis types and configuration define how a PLC motion system represents and controls each mechanical degree of freedom. The axis type (real, virtual, or encoder; linear or rotary; finite or modulo; position, velocity, or torque) determines which motion functions apply and how position is interpreted. The configuration (drive interface, feedback, scaling, dynamics limits, software limits, monitoring, homing, and error reactions) determines whether the axis moves correctly and protects itself and the machine. The most important practices are to derive scaling and limits from the mechanical data, verify them by measurement at low speed, set software limits inside the hardware limits by more than the stopping distance, use modulo axes for endless motion, use virtual axes for decoupled masters, define error reactions for each class, and document and back up all parameters. Parameter names, structures, and defaults vary by vendor and firmware, so each project must confirm its configuration against the selected platform's documentation, and safety functions must remain independent of axis configuration.

**Related Topics**

- PLCopen Motion Control axis state machine and function blocks
- CiA 402 drive profile modes and object mapping
- Scaling and unit conversion in motion systems
- Software limits, hardware limits, and stopping distance
- Homing methods and absolute encoder management
- Virtual axes, electronic line shafts, and master selection
- Electronic gearing and camming configuration
- Gantry synchronization and squaring
- Axis groups, kinematics, and coordinated motion
- Touch probe and registration functions
- Servo tuning for position, velocity, and current loops
- Brake control and vertical axis handling
- Functional safety for motion (IEC 61800-5-2)
- Parameter backup and change management for drives