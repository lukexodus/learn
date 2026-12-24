## Positioning and Motion Modules


### Overview

A **positioning module** is a PLC technology module that generates motion commands (pulse trains, analog setpoints, or digital network commands) for a drive or motor and, in many designs, closes a position loop using feedback. A **motion module** extends this to coordinated, multi-axis, or synchronized motion, such as electronic gearing, camming, and interpolation. Both offload time-critical profile generation and position control from the PLC scan, so motion is smooth and deterministic regardless of program scan time.

Positioning modules sit between three worlds: the PLC program (which issues high-level commands such as "move to 250.0 mm"), the drive or amplifier (which controls current, torque, and often speed), and the mechanics (motor, gearbox, lead screw, encoder).

**Key Points**

- A positioning module executes a **motion profile** (acceleration, constant velocity, deceleration) in hardware or firmware, independent of PLC scan time.
- Command interfaces include **pulse/direction**, **CW/CCW pulses**, **quadrature pulses**, **analog $\pm 10$ V**, and **fieldbus/real-time Ethernet** (for example PROFINET IRT, EtherCAT, SERCOS, CANopen, EtherNet/IP with CIP Motion).
- Position feedback comes from incremental, absolute, or resolver/sin-cos encoders, either wired to the module or to the drive.
- Homing establishes the machine zero for incremental feedback, and must be repeatable.
- Tuning, limits (software and hardware), and fault behavior determine both accuracy and safety.
- Behavior, limits, register or tag layouts, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual.

### Where Positioning Fits in the Control Hierarchy

| Level | Function | Typical update rate |
| --- | --- | --- |
| PLC program | Sequencing, recipes, commands such as "start move" | Scan time (1 to 50 ms) |
| Positioning/motion module or controller | Profile generation, interpolation, position loop | 0.25 to 4 ms [typical, product-dependent] |
| Drive / amplifier | Velocity loop and current (torque) loop | 62.5 µs to 1 ms current loop [typical] |
| Motor and mechanics | Torque production, load motion | Continuous |

(svg_diagram) Cascaded control structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Cascaded Position, Velocity, and Current Loops (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Cascaded Position, Velocity, and Current Loops (svg_diagram)</text>
<rect x="20" y="110" width="110" height="60" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="75" y="136" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Profile</text>
<text x="75" y="154" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">generator</text>
<line x1="130" y1="140" x2="200" y2="140" stroke="#111111" stroke-width="2" />
<circle cx="215" cy="140" r="15" fill="#ffffff" stroke="#111111" stroke-width="2" />
<text x="215" y="145" font-family="Arial, sans-serif" font-size="16" text-anchor="middle" fill="#111111">+</text>
<line x1="230" y1="140" x2="280" y2="140" stroke="#111111" stroke-width="2" />
<rect x="280" y="110" width="110" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="335" y="136" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Position</text>
<text x="335" y="154" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">controller</text>
<line x1="390" y1="140" x2="430" y2="140" stroke="#111111" stroke-width="2" />
<circle cx="445" cy="140" r="15" fill="#ffffff" stroke="#111111" stroke-width="2" />
<text x="445" y="145" font-family="Arial, sans-serif" font-size="16" text-anchor="middle" fill="#111111">+</text>
<line x1="460" y1="140" x2="500" y2="140" stroke="#111111" stroke-width="2" />
<rect x="500" y="110" width="110" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="555" y="136" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Velocity</text>
<text x="555" y="154" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">controller</text>
<line x1="610" y1="140" x2="650" y2="140" stroke="#111111" stroke-width="2" />
<rect x="650" y="110" width="100" height="60" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="700" y="136" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Current /</text>
<text x="700" y="154" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">torque loop</text>
<line x1="750" y1="140" x2="790" y2="140" stroke="#111111" stroke-width="2" />
<rect x="790" y="110" width="95" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="837" y="136" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Motor and</text>
<text x="837" y="154" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">load</text>
<line x1="837" y1="170" x2="837" y2="230" stroke="#111111" stroke-width="2" />
<line x1="837" y1="230" x2="215" y2="230" stroke="#111111" stroke-width="2" />
<line x1="215" y1="230" x2="215" y2="155" stroke="#111111" stroke-width="2" />
<text x="525" y="250" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Position feedback (encoder / resolver)</text>
<line x1="600" y1="230" x2="600" y2="200" stroke="#111111" stroke-width="2" />
<line x1="600" y1="200" x2="445" y2="200" stroke="#111111" stroke-width="2" />
<line x1="445" y1="200" x2="445" y2="155" stroke="#111111" stroke-width="2" />
<text x="520" y="194" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Velocity feedback</text>
</svg>

The position loop is the outermost and slowest loop, the velocity loop is faster, and the current loop is the innermost and fastest. Each inner loop must be considerably faster than the loop around it for the cascade to be stable.

### Module Types and Architectures

| Type | Description | Typical use |
| --- | --- | --- |
| Pulse-train output (PTO) module | Outputs pulse/direction or CW/CCW signals to a stepper or servo drive in pulse-input mode | Low-cost point-to-point positioning |
| Analog-command positioning module | Outputs $\pm 10$ V velocity or torque reference and reads encoder feedback | Servo drives with analog interface, legacy systems |
| Fieldbus/network motion interface | Sends position or velocity setpoints cyclically over a real-time network | Multi-axis machines |
| Integrated motion controller module | Dedicated processor with multi-axis interpolation, gearing, and cams | Packaging, printing, assembly |
| Stepper module | Integrated driver stage and pulse generator for small steppers | Small actuators, format changes |
| Servo/motor-drive-integrated module | Combined controller and amplifier | Compact axes |
| Hydraulic positioning module | Valve command output with position feedback and a control loop | Presses, injection molding |
| Positioning input/measuring module | Reads encoders and position sensors only (see counter and encoder modules) | Monitoring, gauging |

#### Command Interface Comparison

| Interface | Information carried | Strength | Limitation |
| --- | --- | --- | --- |
| Pulse/direction | One pulse equals one increment, direction on a second line | Simple, widely supported | Open loop with respect to the module unless feedback is wired back; limited to the maximum pulse frequency |
| CW/CCW | Pulses on one line for forward, another for reverse | Simple | Same as above |
| Quadrature (A/B) | Two pulse trains 90 degrees apart | Noise-resistant in some drives | Less common |
| Analog $\pm 10$ V | Velocity or torque setpoint | Simple analog drive interface | Offset drift, noise, limited resolution |
| Real-time Ethernet / fieldbus | Position, velocity, or torque setpoints, status, and parameters | High precision, diagnostics, synchronization | Requires compatible drives and network configuration |

**Example: Pulse Frequency Limit**

A stepper with 200 full steps per revolution is driven at 1/16 microstepping, so 3200 pulses per revolution. The module's maximum output is 200 kHz.

$$n_{max} = \frac{f_{max}}{PPR} \cdot 60 = \frac{200{,}000}{3200} \cdot 60 = 3750\ \text{rpm}$$

The motor itself usually cannot deliver useful torque at that speed, so the motor's torque-speed curve normally sets the practical limit before the pulse frequency does [typical for steppers].

### Motion Profiles

A **motion profile** defines position, velocity, and acceleration as functions of time during a move.

#### Trapezoidal Profile

Constant acceleration $a$, constant velocity $v$, constant deceleration $a$.

- Acceleration time: $t_a = \frac{v}{a}$
- Distance during acceleration: $s_a = \frac{v^2}{2a}$
- If the total move distance is $s$, the profile is trapezoidal when $s \geq 2 s_a = \frac{v^2}{a}$.
- Constant-velocity time: $t_c = \frac{s - v^2/a}{v}$
- Total time: $t_{tot} = \frac{s}{v} + \frac{v}{a}$

If $s < \frac{v^2}{a}$, the axis never reaches the programmed velocity and the profile becomes **triangular**, with:

$$v_{peak} = \sqrt{a \cdot s}, \qquad t_{tot} = 2\sqrt{\frac{s}{a}}$$

**Example**

Move 400 mm with $v = 500\ \text{mm/s}$ and $a = 2000\ \text{mm/s}^2$.

- $t_a = \frac{500}{2000} = 0.25\ \text{s}$
- $s_a = \frac{500^2}{2 \cdot 2000} = 62.5\ \text{mm}$
- Check: $2 s_a = 125\ \text{mm} < 400\ \text{mm}$, so the profile is trapezoidal.
- $t_c = \frac{400 - 125}{500} = 0.55\ \text{s}$
- $t_{tot} = 0.25 + 0.55 + 0.25 = 1.05\ \text{s}$ (also $\frac{400}{500} + \frac{500}{2000} = 0.8 + 0.25 = 1.05\ \text{s}$)

For a 50 mm move with the same parameters: $s < \frac{v^2}{a} = 125\ \text{mm}$, so the profile is triangular, with $v_{peak} = \sqrt{2000 \cdot 50} = 316.2\ \text{mm/s}$ and $t_{tot} = 2\sqrt{\frac{50}{2000}} = 0.316\ \text{s}$.

#### S-Curve (Jerk-Limited) Profile

A trapezoidal profile has instantaneous changes in acceleration, which means infinite jerk. This excites mechanical resonances and causes vibration and wear. An **S-curve profile** limits jerk $j$ (rate of change of acceleration), so acceleration ramps smoothly.

- Time to reach the peak acceleration: $t_j = \frac{a}{j}$
- A jerk-limited move has up to seven phases: jerk up, constant acceleration, jerk down, constant velocity, then the mirror image for deceleration.

The trade-off is a slightly longer move time in exchange for smoother motion, lower mechanical stress, and less settling time. The exact curve shape (for example sine-squared or polynomial) differs between vendors.

```mermaid
flowchart LR
    A["Idle"] --> B["Jerk phase: acceleration ramps up"]
    B --> C["Constant acceleration"]
    C --> D["Jerk phase: acceleration ramps to zero"]
    D --> E["Constant velocity"]
    E --> F["Jerk phase: deceleration ramps up"]
    F --> G["Constant deceleration"]
    G --> H["Jerk phase: deceleration ramps to zero"]
    H --> I["In position"]
```

#### Move Types

| Move | Description |
| --- | --- |
| Absolute | Move to a position referenced to the machine zero |
| Relative (incremental) | Move a distance from the current position |
| Velocity (jog) | Run at a set speed until stopped |
| Homing | Search for a reference and set the zero |
| Linear interpolation | Coordinate several axes along a straight path |
| Circular interpolation | Coordinate two axes along an arc |
| Gearing | Slave follows a master axis at a ratio |
| Camming | Slave follows a position-versus-master-position table |
| Superimposed / blended | A new move is added to or merges with a move in progress |
| Stop / halt | Controlled deceleration to rest |

### Mechanical Scaling

The module works internally in counts or pulses. Engineering units (mm, degrees, inches) are obtained from the mechanical ratio.

$$\text{counts per mm} = \frac{CPR \cdot i_{gear}}{p_{lead}}$$

where $CPR$ is counts per motor revolution (after decoding), $i_{gear}$ is the gearbox ratio (motor turns per output turn), and $p_{lead}$ is the lead screw pitch in mm per output revolution.

**Example**

A servo with a 20-bit encoder equivalent of 1,048,576 counts per revolution drives a 5:1 gearbox and a 10 mm pitch ball screw.

- $\text{counts per mm} = \frac{1{,}048{,}576 \cdot 5}{10} = 524{,}288$
- Resolution: $\frac{1}{524{,}288} \approx 0.0019\ \mu\text{m}$ per count (theoretical)

The theoretical resolution is far finer than the achievable accuracy. Mechanical backlash, screw lead error, thermal growth, and compliance determine the real accuracy.

**Example: Pulse Scaling**

An axis uses pulse/direction at 10,000 pulses per motor revolution and a 20 mm per revolution belt drive with no gearbox.

- $\text{pulses per mm} = \frac{10{,}000}{20} = 500$
- To move 150 mm: $150 \cdot 500 = 75{,}000$ pulses
- At 300 mm/s the pulse frequency is $300 \cdot 500 = 150{,}000\ \text{Hz} = 150\ \text{kHz}$

This must stay below the module's maximum output frequency.

**Electronic Gearing**

Pulse-input drives often have an electronic gear ratio parameter $\frac{N}{D}$:

$$\text{motor counts} = \text{input pulses} \cdot \frac{N}{D}$$

Setting this ratio lets the PLC command in convenient units (for example 1 pulse equals 0.01 mm) regardless of the encoder resolution.

### Position Feedback and Control Loops

#### Open-Loop and Closed-Loop

- **Open loop (stepper without feedback):** the module sends pulses and assumes the motor followed them. A missed step produces a permanent position error that is never detected.
- **Closed loop (servo):** feedback is compared with the command, and the controller acts on the **following error**.
- **Hybrid (closed-loop stepper):** a stepper with an encoder detects lost steps and corrects them or raises a fault.

#### Following Error

$$e_f = x_{cmd} - x_{act}$$

A position controller with proportional gain $K_p$ and no feedforward has a steady-state following error during constant-velocity motion:

$$e_f \approx \frac{v}{K_v}$$

where $K_v$ is the velocity gain (units of 1/s) of the position loop. A larger $K_v$ gives smaller error but reduces stability margin.

**Example**

A position loop with $K_v = 50\ \text{s}^{-1}$ runs at $v = 500\ \text{mm/s}$:

$$e_f = \frac{500}{50} = 10\ \text{mm}$$

With velocity feedforward at 100% (and accurate scaling), the following error during constant velocity drops close to zero. In practice, feedforward is set slightly below 100% to preserve stability.

#### Following Error Monitoring

The module compares $|e_f|$ with a configurable limit. When exceeded, it raises a fault and stops the axis, usually by disabling the drive or ramping to a stop. This is the primary protection against a jammed axis, a broken coupling, or a lost-feedback condition. Set the limit above the expected dynamic error and below the value that would cause damage.

#### Position Window and In-Position

An axis is **in position** when:

$$|x_{cmd} - x_{act}| \leq w_{pos}$$

for a settling time $t_{settle}$. Both parameters determine when the next machine action may start. A narrow window or long settling time improves accuracy but lengthens cycle time.

#### Tuning Considerations

| Parameter | Effect when increased | Risk if too high |
| --- | --- | --- |
| Position gain $K_p$ (or $K_v$) | Smaller following error, stiffer response | Overshoot, oscillation, instability |
| Velocity gain (in the drive) | Faster disturbance rejection | Noise, resonance, audible whine |
| Integral term | Removes steady-state error | Overshoot, windup |
| Velocity feedforward | Reduces following error in motion | Overshoot if above 100% or mis-scaled |
| Acceleration feedforward | Reduces error during acceleration | Mis-scaling errors |
| Filters (notch, low-pass) | Suppress resonances | Added phase lag |

Tuning is normally done from the inside out: current loop, then velocity loop, then position loop. The inertia ratio between load and motor is a primary driver of achievable bandwidth, and a high ratio makes tuning harder [common engineering guidance; acceptable ratios depend on the drive and mechanics].

### Homing

An incremental feedback system loses its absolute reference when power is removed, so the machine must find a **home** reference each start-up. Absolute encoders (single-turn with multi-turn range, battery or mechanical backup) keep position and need only an offset calibration.

| Homing method | Description | Notes |
| --- | --- | --- |
| Reference switch plus index (Z) pulse | Move to the switch, then use the next Z pulse as the precise zero | Most repeatable |
| Reference switch only | Latch position on the switch edge | Repeatability limited by switch accuracy and approach speed |
| Limit switch | Use the end-of-travel switch as a reference | Needs a reverse-off-limit step |
| Hard stop (torque or following-error detection) | Drive into a mechanical stop and set position | Not suitable for fragile or high-speed axes |
| Set current position | Software command declares the present position as zero | Used after manual positioning |
| Absolute encoder offset | Store a zero offset in parameters | No motion needed |

```mermaid
flowchart TD
    A["Start homing"] --> B{"Reference switch active at start?"}
    B -- "Yes" --> C["Move off the switch in the opposite direction"]
    B -- "No" --> D["Search toward the switch at search speed"]
    C --> D
    D --> E["Switch edge detected"]
    E --> F["Reverse and approach at slow creep speed"]
    F --> G["Latch next Z pulse"]
    G --> H["Apply home offset"]
    H --> I["Set position to home value"]
    I --> J["Homing complete"]
    D --> K{"Limit reached or timeout?"}
    K -- "Yes" --> L["Fault: homing failed"]
    K -- "No" --> E
```

Homing speed is split into a faster **search speed** and a slower **creep speed**, so the final edge is detected with small, repeatable timing error.

**Example: Homing Repeatability**

The latch resolution is limited by the creep speed and the input delay:

$$\Delta x \approx v_{creep} \cdot t_{delay}$$

With $v_{creep} = 5\ \text{mm/s}$ and a combined delay of 100 µs, $\Delta x = 5 \cdot 100 \times 10^{-6} = 0.0005\ \text{mm}$. Using the Z pulse removes the switch edge variation from the result, but only if the switch is positioned away from the Z pulse edge, so a valid index pulse is always found after the switch.

### Limits and Protection

| Protection | Type | Behavior |
| --- | --- | --- |
| Hardware end-of-travel limits | Physical switches wired to the module or drive | Stops the axis directly, independent of software |
| Software end limits | Position limits in the module configuration | Reject or stop moves beyond the limits; valid only after homing |
| Following error limit | Configurable | Faults and stops the axis on excessive error |
| Maximum velocity, acceleration, and jerk | Configurable | Limits commanded dynamics to mechanical capability |
| Torque or current limit | Drive parameter | Protects mechanics and the motor |
| Drive enable and ready | Hardwired and network signals | Gates power to the motor |
| Emergency stop / safe torque off (STO) | Safety-rated wiring or protocol | Removes motor torque by a safety function, not by the positioning module |

Hardware limits and safety functions are separate from the positioning module's software. The positioning module itself is normally not a safety device, and safety functions require certified safety components and a safety-rated design [requirements depend on the risk assessment and applicable standards].

### Interpolation and Multi-Axis Coordination

**Linear interpolation** moves multiple axes so they start and finish together along a straight line in the coordinate space. The path velocity is:

$$v_{path} = \sqrt{v_x^2 + v_y^2}$$

and each axis velocity is the path velocity multiplied by its direction cosine.

**Example**

Move from (0, 0) to (300, 400) mm at a path speed of 500 mm/s.

- Path length: $\sqrt{300^2 + 400^2} = 500\ \text{mm}$
- Direction cosines: $\frac{300}{500} = 0.6$ for X, $\frac{400}{500} = 0.8$ for Y
- Axis velocities: $v_x = 500 \cdot 0.6 = 300\ \text{mm/s}$, $v_y = 500 \cdot 0.8 = 400\ \text{mm/s}$
- Move time (ignoring acceleration): $\frac{500}{500} = 1.0\ \text{s}$

**Circular interpolation** moves two axes along an arc defined by a center, radius, start and end points, and direction. For a constant tangential speed $v$ on a circle of radius $r$, the centripetal acceleration is:

$$a_c = \frac{v^2}{r}$$

which must stay within the axis acceleration limits.

**Pulse-train limitations:** pulse-output modules with one output channel per axis often cannot do true coordinated interpolation across axes unless the module provides it. A network-based motion controller typically handles this by distributing synchronized setpoints.

#### Synchronization Over Networks

Multi-axis systems on real-time Ethernet use **distributed clocks** or equivalent time synchronization, so that all drives apply setpoints at the same instant. Jitter in the synchronization directly appears as position error between axes at high speed:

$$\Delta x = v \cdot t_{jitter}$$

**Example:** At 1 m/s ($1000\ \text{mm/s}$) with 1 µs sync jitter, $\Delta x = 1000 \cdot 1 \times 10^{-6} = 0.001\ \text{mm}$.

### Electronic Gearing and Camming

#### Gearing

A slave axis follows a master axis at a fixed or adjustable ratio:

$$x_{slave} = R \cdot x_{master} + x_{offset}, \qquad R = \frac{N}{D}$$

Uses include synchronizing conveyors, printing cylinders, and flying shears. A **gear-in** command usually includes a ramp so the slave smoothly reaches the ratio, with a position-synchronous or time-based engagement option [vendor-specific].

#### Camming

An **electronic cam** defines the slave position as a function of the master position, using a table of points interpolated by the module:

$$x_{slave} = f(x_{master})$$

Typical uses are intermittent motion, registration correction, and fill-and-cap operations. Electronic cams replace mechanical cams, so profiles can be changed in software. A cam table is usually defined over one master period, and the master and slave positions are normalized.

**Example: Flying Shear**

A blade travels with the material, cuts, then returns.

- Material speed: $v_m = 1000\ \text{mm/s}$
- During the cut zone of length $L_c = 100\ \text{mm}$ on the master side, the slave must match $v_m$.
- Cut-zone duration: $t_c = \frac{L_c}{v_m} = 0.1\ \text{s}$

The cam profile holds the slave speed at $v_m$ in this window, then returns the blade to its start position within the remaining part of the master cycle.

### Interfacing with the PLC

#### Command and Status Structure

Positioning modules are typically driven through a block of process data or a vendor function block library.

| Direction | Typical content |
| --- | --- |
| Outputs from PLC | Enable, execute/start bit, move type, target position, velocity, acceleration, deceleration, jerk, stop, reset fault, jog forward/reverse, home start |
| Inputs to PLC | Actual position, actual velocity, following error, busy, done, in position, homed, error and error code, limit states, drive ready |

Many platforms adopt the **PLCopen Motion Control** function block model (for example `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Halt`, `MC_Stop`, `MC_Reset`, `MC_GearIn`, `MC_CamIn`). These blocks follow a common pattern: a rising edge on `Execute` starts the command, and `Busy`, `Done`, `Error`, `CommandAborted` report its progress. The exact names, parameters, and behavior differ across implementations.

#### Axis State Machine

PLCopen defines axis states, and transitions occur through function-block commands and faults.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill : "MC_Power enable"
    Standstill --> Homing : "MC_Home"
    Homing --> Standstill : "home done"
    Standstill --> DiscreteMotion : "MC_MoveAbsolute / Relative"
    DiscreteMotion --> Standstill : "move done"
    Standstill --> ContinuousMotion : "MC_MoveVelocity"
    ContinuousMotion --> Standstill : "MC_Halt"
    Standstill --> SynchronizedMotion : "MC_GearIn / CamIn"
    SynchronizedMotion --> Standstill : "MC_GearOut / Halt"
    DiscreteMotion --> Stopping : "MC_Stop"
    ContinuousMotion --> Stopping : "MC_Stop"
    SynchronizedMotion --> Stopping : "MC_Stop"
    Stopping --> Standstill : "stop done, Execute low"
    Standstill --> ErrorStop : "fault"
    DiscreteMotion --> ErrorStop : "fault"
    ContinuousMotion --> ErrorStop : "fault"
    SynchronizedMotion --> ErrorStop : "fault"
    ErrorStop --> Standstill : "MC_Reset, fault cleared"
    Standstill --> Disabled : "MC_Power disable"
```

**Example: Move Sequencer in Structured Text**

The program below runs a simple pick-and-place sequence using PLCopen-style function blocks. The block interfaces follow the PLCopen pattern, but parameter and data type names (such as `AXIS_REF`) vary by platform.

```pascal
PROGRAM PickPlace
VAR
    Axis1        : AXIS_REF;
    fbPower      : MC_Power;
    fbHome       : MC_Home;
    fbMoveAbs    : MC_MoveAbsolute;
    fbReset      : MC_Reset;

    Step         : INT := 0;
    StartCmd     : BOOL;
    Homed        : BOOL;
    PosPick      : LREAL := 50.0;    // mm
    PosPlace     : LREAL := 350.0;   // mm
    Vel          : LREAL := 400.0;   // mm/s
    Acc          : LREAL := 2000.0;  // mm/s^2
    Dec          : LREAL := 2000.0;  // mm/s^2
    Jerk         : LREAL := 20000.0; // mm/s^3
    AxisFault    : BOOL;
    ResetCmd     : BOOL;
END_VAR

fbPower(Axis := Axis1, Enable := TRUE, EnablePositive := TRUE, EnableNegative := TRUE);

fbReset(Axis := Axis1, Execute := ResetCmd);
AxisFault := fbPower.Error OR fbHome.Error OR fbMoveAbs.Error;

CASE Step OF
    0:  // wait for power and start command
        IF fbPower.Status AND StartCmd AND NOT AxisFault THEN
            Step := 10;
        END_IF;

    10: // home if not yet homed
        IF Homed THEN
            Step := 20;
        ELSE
            fbHome(Axis := Axis1, Execute := TRUE, Position := 0.0);
            IF fbHome.Done THEN
                fbHome(Axis := Axis1, Execute := FALSE);
                Homed := TRUE;
                Step  := 20;
            END_IF;
        END_IF;

    20: // move to pick position
        fbMoveAbs(Axis := Axis1, Execute := TRUE, Position := PosPick,
                  Velocity := Vel, Acceleration := Acc, Deceleration := Dec, Jerk := Jerk);
        IF fbMoveAbs.Done THEN
            fbMoveAbs(Axis := Axis1, Execute := FALSE);
            Step := 30;
        END_IF;

    30: // move to place position
        fbMoveAbs(Axis := Axis1, Execute := TRUE, Position := PosPlace,
                  Velocity := Vel, Acceleration := Acc, Deceleration := Dec, Jerk := Jerk);
        IF fbMoveAbs.Done THEN
            fbMoveAbs(Axis := Axis1, Execute := FALSE);
            Step := 0;
        END_IF;
END_CASE;

// A command that errors or is aborted must be released (Execute := FALSE) before a retry
IF AxisFault THEN
    fbHome(Axis := Axis1, Execute := FALSE);
    fbMoveAbs(Axis := Axis1, Execute := FALSE);
    Step := 0;
END_IF;
END_PROGRAM
```

This example omits gripper control, interlocks, and handling of `CommandAborted`, which a production program must include. `Homed` is a program flag here, whereas many platforms provide an axis-level "homed" status that is more reliable after a power cycle. Function-block calls must occur each scan (shown here inline for brevity), and the exact call pattern for multi-instance function blocks inside a state machine should follow the platform's guidance.

### Stepper Versus Servo Positioning

| Aspect | Stepper (open loop) | Servo (closed loop) |
| --- | --- | --- |
| Feedback | None (or optional encoder) | Required |
| Cost | Lower | Higher |
| High-speed torque | Falls with speed | Maintained across the speed range |
| Missed-step risk | Yes | Detected by following error |
| Tuning effort | Low | Higher |
| Resonance | Mid-speed resonance can occur | Controlled by loop tuning and filters |
| Typical use | Light loads, moderate speed | Dynamic, precise, heavy-load motion |

**Stepper sizing note:** a stepper loses synchronism when the required torque exceeds the available torque at that speed. Accelerations should be chosen from the torque-speed curve and a safety margin, not from the pulse module's capabilities alone.

### Drive Interface Considerations

- **Enable and ready signals:** the module's drive-enable output and the drive-ready input form a handshake. Sequence enable and brake release as the drive and motor manual specify.
- **Holding brakes:** release the brake after the drive enables torque, and apply it after the axis has stopped, or the drive is disabled in a controlled way. Releasing a brake on a vertical axis before torque is established causes a drop.
- **Analog interfaces:** offset trimming and deadband settings affect drift at standstill, and noise on the analog line becomes velocity noise.
- **Network drives:** the drive profile (for example CiA 402 over CANopen or EtherCAT, PROFIdrive over PROFINET, or CIP Motion over EtherNet/IP) defines the control word, status word, and operating modes [profile names and availability depend on the drive and the network].
- **Regenerative energy:** fast deceleration of high-inertia loads returns energy to the drive's DC bus, which requires a braking resistor or regeneration capability.

### Timing and Performance

**Command latency** from the PLC program to motion start includes the PLC scan, the bus update, the module's cycle time, and the drive's response. For a typical case:

$$t_{latency} \approx T_{scan} + T_{bus} + T_{module} + T_{drive}$$

For a moving product where the start event is a sensor input, a scan-based start command produces a position error of $v \cdot t_{latency}$.

**Example:** at 500 mm/s and an end-to-end latency of 15 ms, the uncompensated error is $500 \cdot 0.015 = 7.5\ \text{mm}$. High-precision applications use hardware capture or a **registration/touch-probe** input, which latches the position in hardware and lets the motion controller compute the target position relative to the captured value. Positioning modules that support **time-based or position-based triggers** can start moves from hardware events with microsecond-level repeatability [capability varies by module].

**Cycle-time budgeting** requires that the module's task period, the network cycle, and the drive's update rates are consistent. An overloaded network cycle can cause lost frames, and the drive then faults or runs on stale setpoints.

### Diagnostics and Fault Handling

Typical conditions reported by positioning modules and drives:

- Following error exceeded
- Hardware or software limit reached
- Feedback fault (lost encoder, quadrature error, wire break)
- Drive fault (overcurrent, overvoltage, overtemperature, undervoltage)
- Homing failure or timeout
- Communication loss or synchronization error
- Parameter or configuration mismatch
- Brake fault
- Emergency stop active or safe torque off engaged

Reporting paths are status words and error codes in the process image, PLC diagnostic alarms, drive displays, the engineering tool's trace function, and network diagnostics. A **scope or trace** function (command position, actual position, following error, velocity, current) is the main tool for tuning and fault analysis, so enable and archive traces during commissioning.

**Fail-safe behavior:** the response to communication loss, CPU stop, or a drive fault must be configured deliberately. Options include a controlled ramp stop, immediate torque removal with brake engagement, or hold position. The correct choice depends on the load (for example, a vertical axis and a high-inertia axis behave very differently) and on the risk assessment.

### Commissioning Workflow

```mermaid
flowchart TD
    A["Define mechanics: gear ratio, lead, travel, inertia"] --> B["Select module, drive, motor, feedback"]
    B --> C["Wire power, feedback, enable, limits, safety"]
    C --> D["Configure scaling and feedback type"]
    D --> E["Verify limit switches, E-stop, and safe torque off"]
    E --> F["Enable at low gain, check direction and feedback sign"]
    F --> G["Tune current, velocity, then position loop"]
    G --> H["Set following error, software limits, and dynamics"]
    H --> I["Configure and test homing"]
    I --> J["Run test moves, record traces"]
    J --> K{"Accuracy and settling acceptable?"}
    K -- "No" --> L["Adjust tuning, filters, profile, or mechanics"]
    L --> J
    K -- "Yes" --> M["Test fault and power-loss behavior"]
    M --> N["Document parameters and back up configuration"]
```

**Example: Direction and Scaling Check**

1. With the drive disabled, move the axis by hand a known distance (for example 100 mm) and confirm the displayed position changes by 100.0 mm in the expected direction.
2. Enable at low speed and jog in the positive direction, and confirm the motion matches the sign of the commanded velocity.
3. If the direction is wrong in only one of the two checks, the error is in the feedback-sign or motor-direction parameter. If both are wrong, check the command-direction parameter.
4. Check that hardware limit switches stop motion in the correct direction before running longer moves.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Axis does not move after Execute | Drive not enabled, no ready signal, or the module is in a fault state | Check the enable chain, drive status, and error codes |
| Axis moves the wrong distance | Wrong scaling, gear ratio, or encoder resolution setting | Recalculate counts per unit and verify against a measured move |
| Axis runs away at enable | Feedback polarity reversed, or analog command offset | Check the feedback sign and command direction, and verify with the drive disabled |
| Following error fault during acceleration | Acceleration too high, gain too low, load or friction too high | Reduce acceleration, add feedforward, check mechanics |
| Oscillation or buzzing at standstill | Gain too high, resonance, loose coupling | Reduce gains, add a notch filter, tighten the mechanical coupling |
| Position drifts over cycles (stepper) | Missed steps from too much acceleration or load | Reduce acceleration, add feedback, increase the motor size |
| Homing position varies | Switch bounce, wrong approach direction, or missing Z pulse | Use the Z pulse, slow the creep speed, check the switch placement |
| Overshoot at end of move | Gain too high, profile too aggressive, mechanical compliance | Use the S-curve profile, reduce gain, add damping |
| Motion is jerky at low speed | Low encoder resolution, quantization, or cogging | Use a finer feedback, increase velocity-filter time, or tune the velocity loop |
| Sync error between axes | Network synchronization jitter, different tuning, unequal mechanics | Check the distributed-clock status, tune the axes equally |
| Intermittent faults on network drives | Cable or connector problems, EMC, or cycle time too short | Check the cabling, shielding, and network statistics, and relax the cycle time |
| Brake drop on a vertical axis | Brake released before torque is available | Fix the enable and brake release sequence |

### Selection Checklist

- Required axis count, and whether interpolation, gearing, or camming are needed.
- Command interface that the drive supports (pulse, analog, or network).
- Maximum pulse frequency or network update rate versus the maximum speed and resolution required.
- Feedback types supported (incremental, SSI, EnDat, BiSS, resolver, sin/cos) and where the feedback is wired (module or drive).
- Motion profile options (trapezoidal, S-curve) and available motion functions (homing methods, touch-probe capture, superimposed moves).
- Programming model: PLCopen function blocks, vendor-specific function blocks, or a configuration-only interface.
- Hardware inputs and outputs on the module: limit switches, home sensors, probe inputs, enable, ready, and brake.
- Synchronization performance on networks, and compatibility with the PLC and drive vendors.
- Safety integration, such as safe torque off and safe limited speed, and whether the drive and network provide certified safety functions.
- Diagnostic and trace capabilities.
- Environmental ratings, support, and long-term availability.

### Best Practices

- Calculate scaling, maximum frequency, resolution, and required torque before selecting components, and document the numbers.
- Use closed-loop control where position integrity matters, and use following-error monitoring on every axis.
- Wire hardware limits and safety functions independently of the positioning module's software.
- Use S-curve profiles to reduce vibration and mechanical wear when cycle time permits.
- Home with a reference switch and the Z pulse, and validate repeatability by repeated homing cycles.
- Set software limits, speed limits, and torque limits to protect the mechanics, and test them at low speed first.
- Tune from the inner loop outward, and record scope traces before and after changes.
- Handle command completion, abort, and error outputs in the PLC program, and release `Execute` inputs so commands can be re-triggered.
- Use hardware capture or touch-probe inputs for position-critical events instead of scan-based reading.
- Define the fail-safe response for communication loss, CPU stop, and power loss for each axis, based on the risk assessment.
- Maintain backups of module, drive, and project parameters, together with firmware versions.
- Keep the motion task period deterministic, and avoid heavy non-motion processing in the same task.

**Conclusion**

Positioning and motion modules give a PLC deterministic control of axes by generating motion profiles, closing the position loop, and coordinating multiple axes through interpolation, gearing, and camming. Reliable systems depend on correct mechanical scaling, a command interface and feedback type matched to the drive, a well-tuned cascaded control loop, repeatable homing, protective limits and following-error monitoring, deliberate fail-safe behavior, and PLC programs that use the module's command and status handshakes correctly.

**Related Topics**

- PLCopen Motion Control function blocks and axis state machine
- Servo drive tuning: current, velocity, and position loops
- Notch filters, resonance suppression, and inertia matching
- CiA 402, PROFIdrive, and CIP Motion drive profiles
- EtherCAT, PROFINET IRT, and SERCOS synchronization
- Electronic cam design and flying shear or rotary knife applications
- Touch-probe and registration control
- Stepper motor sizing and microstepping
- Safe torque off, safe limited speed, and safety-rated motion monitoring
- Kinematics, robotics, and CNC interpolation functions