## Position, Velocity, and Torque Modes


### Overview

A servo drive can be operated in different **control modes**. The mode determines which physical quantity the PLC or motion controller commands (position, velocity, or torque) and therefore which control loops run inside the drive and which run in the controller. The three fundamental modes correspond to the three nested loops of a servo axis.

A refresher on the baseline: a **servo axis** is a cascade of three feedback loops. The innermost **current (torque) loop** regulates motor current, and because motor torque is proportional to the torque-producing current, it regulates torque. The middle **velocity loop** compares commanded and measured speed and outputs a torque (current) command. The outer **position loop** compares commanded and measured position and outputs a velocity command. Selecting a mode means choosing at which level the external command enters this cascade.

Each mode has a characteristic use:

- **Torque (current) mode**: the controller commands force or torque directly. The drive does not regulate speed or position. Used for tension control, pressing, winding, load emulation, and for controller-closed outer loops.
- **Velocity mode**: the controller commands speed. The drive closes the velocity and current loops. Used for conveyors, spindles, line drives, and for systems where the controller closes the position loop.
- **Position mode**: the controller commands a position. The drive closes the position, velocity, and current loops. Used for positioning, camming, gearing, and interpolated multi-axis motion.

**Key Points**

- Position mode contains velocity mode, which contains torque mode. Each outer mode adds one loop around the inner one.
- In **torque mode** the speed of the motor is determined by the load. If the load is removed, the motor accelerates until a speed limit or a mechanical limit is reached. A **velocity limit** is therefore essential in torque mode.
- In **velocity mode** the drive holds speed against load changes, within its torque limit. If the torque limit is reached, speed falls below the command.
- In **position mode** the drive holds position against load changes, within its torque limit. A persistent error under torque saturation produces a following error fault.
- The **torque limit** is active in all modes and is the primary protection of the mechanics.
- Modes are selected through the drive profile, for example **CiA 402** modes of operation (Profile Position, Profile Velocity, Profile Torque, Cyclic Synchronous Position, Cyclic Synchronous Velocity, Cyclic Synchronous Torque, Homing). Supported modes, object names, and switching behavior **vary by drive and firmware**.
- Mode changes during motion can cause torque or velocity steps unless the transition is handled bumplessly.
- Safety functions such as Safe Torque Off are independent of the selected mode and must be provided by certified drive or safety-controller functions.

---

### The Cascaded Loop Model

#### Loop Structure

| Mode | Loops Closed in the Drive | Command Entering the Cascade | Feedback Needed |
| --- | --- | --- | --- |
| Torque | Current | Torque or current reference | Motor current (and commutation angle) |
| Velocity | Current, velocity | Speed reference | Current, speed |
| Position | Current, velocity, position | Position reference | Current, speed, position |

Speed and position are derived from the same feedback device (encoder, resolver, or serial encoder). Commutation also requires rotor angle information.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="100%" role="img" aria-label="Nested loops and mode entry points">
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Control Modes as Entry Points to the Loop Cascade (svg_diagram)</text>
<rect x="150" y="80" width="130" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="107" text-anchor="middle" font-size="13" fill="currentColor">Position</text>
<text x="215" y="125" text-anchor="middle" font-size="13" fill="currentColor">controller</text>
<rect x="330" y="80" width="130" height="60" rx="6" fill="none" stroke="#2f7fd1" stroke-width="2" />
<text x="395" y="107" text-anchor="middle" font-size="13" fill="#2f7fd1">Velocity</text>
<text x="395" y="125" text-anchor="middle" font-size="13" fill="#2f7fd1">controller</text>
<rect x="510" y="80" width="130" height="60" rx="6" fill="none" stroke="#e08a00" stroke-width="2" />
<text x="575" y="107" text-anchor="middle" font-size="13" fill="#e08a00">Current</text>
<text x="575" y="125" text-anchor="middle" font-size="13" fill="#e08a00">controller</text>
<rect x="680" y="80" width="120" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="740" y="107" text-anchor="middle" font-size="13" fill="currentColor">Motor and</text>
<text x="740" y="125" text-anchor="middle" font-size="13" fill="currentColor">load</text>
<line x1="280" y1="110" x2="328" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#p1)" />
<text x="304" y="102" text-anchor="middle" font-size="11" fill="currentColor">ω ref</text>
<line x1="460" y1="110" x2="508" y2="110" stroke="#2f7fd1" stroke-width="2" marker-end="url(#p1)" />
<text x="484" y="102" text-anchor="middle" font-size="11" fill="#2f7fd1">i ref</text>
<line x1="640" y1="110" x2="678" y2="110" stroke="#e08a00" stroke-width="2" marker-end="url(#p1)" />
<line x1="150" y1="250" x2="150" y2="112" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="112" x2="148" y2="112" stroke="currentColor" stroke-width="2" marker-end="url(#p1)" />
<line x1="20" y1="250" x2="150" y2="250" stroke="currentColor" stroke-width="2" />
<text x="20" y="242" font-size="12" fill="currentColor">Position mode: θ ref</text>
<line x1="330" y1="300" x2="330" y2="112" stroke="#2f7fd1" stroke-width="2" />
<line x1="20" y1="300" x2="330" y2="300" stroke="#2f7fd1" stroke-width="2" />
<text x="20" y="292" font-size="12" fill="#2f7fd1">Velocity mode: ω ref</text>
<line x1="510" y1="350" x2="510" y2="112" stroke="#e08a00" stroke-width="2" />
<line x1="20" y1="350" x2="510" y2="350" stroke="#e08a00" stroke-width="2" />
<text x="20" y="342" font-size="12" fill="#e08a00">Torque mode: i ref (torque ref)</text>
<text x="700" y="200" font-size="12" fill="currentColor">Feedback: θ, ω, i</text>
</svg>

#### Bandwidth Hierarchy

Each outer loop is designed with lower bandwidth than the loop it wraps. Typical drive values are in the following ranges, which depend on hardware, inertia, and mechanics.

| Loop | Typical Sample Time | Typical Bandwidth |
| --- | --- | --- |
| Current | 31 to 125 µs | Several kHz |
| Velocity | 62.5 to 250 µs | Roughly 100 to 1000 Hz |
| Position | 125 µs to 1 ms | Roughly 10 to 100 Hz |

[Inference] A ratio of roughly three to ten between adjacent loop bandwidths is a common design guideline that allows an inner loop to be treated as a near-unity gain when tuning the next loop out.

---

### Motor and Load Fundamentals

#### Torque Production

For a permanent magnet synchronous motor with the $d$-axis current regulated to zero:

$$T_e = K_t\, i_q$$

where $K_t$ is the torque constant and $i_q$ is the torque-producing current. Torque mode therefore commands $i_q$ (scaled to torque), and the current loop makes the motor produce that torque.

#### Mechanical Equation

$$J\,\dot{\omega} + B\,\omega = T_e - T_L$$

with total inertia $J$, viscous friction $B$, and load torque $T_L$. This equation explains the behavior of each mode:

| Mode | What Is Held Constant | What Responds to the Load |
| --- | --- | --- |
| Torque | $T_e$ | Speed $\omega$ (acceleration is $\dot{\omega} = (T_e - T_L - B\omega)/J$) |
| Velocity | $\omega$ (to within the loop's disturbance rejection) | Torque (the drive supplies whatever torque is needed, up to its limit) |
| Position | $\theta$ | Velocity and torque |

#### Unloaded Torque Mode

With a constant torque command $T_c$ and $T_L = 0$, the speed approaches a steady state determined by friction:

$$\omega_{ss} = \frac{T_c}{B}$$

If $B$ is very small, the speed becomes very large before friction balances torque, which is why a **speed limit** is required in torque mode.

**Worked example**: $J = 0.001\ \text{kg·m}^2$, $T_c = 2\ \text{N·m}$, $B = 0$, $T_L = 0$. The angular acceleration is $\alpha = 2/0.001 = 2000\ \text{rad/s}^2$. In 1 s the speed reaches $2000\ \text{rad/s}$, which is about $19{,}100\ \text{rpm}$. Without a speed limit, such a loss of load would drive the motor far above its rated speed.

---

### Torque (Current) Mode

#### Principle

The controller sends a torque reference. The drive's current loop produces the corresponding $i_q$. The velocity and position loops are not active, so the motor accelerates or decelerates according to the net torque on the shaft.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Command | Torque (percent of rated, N·m, or current) |
| Drive loops | Current only |
| Speed behavior | Determined by load; unbounded without a limit |
| Response | Fastest of the three modes (current loop bandwidth) |
| Typical protection | Velocity limit, torque limit, position window (where applicable) |
| Feedback | Required for commutation and speed monitoring; position optional |

#### Typical Applications

| Application | Reason for Torque Mode |
| --- | --- |
| Web tension control (winder) | The motor torque, together with roll radius, sets web tension |
| Press or clamping | A defined force is applied after contact |
| Screw driving and tightening | Controlled torque with angle monitoring |
| Load emulation on test benches | The drive reproduces a defined load torque |
| Controller-closed position and velocity loops (CST) | The controller computes torque from its own loops |
| Dancer-roll or tension feedback systems | An outer control loop adjusts torque |

#### Winder Tension Relationship

For a winder with web tension $F$ and roll radius $r$, the torque needed to hold the tension (neglecting friction and inertia) is:

$$T = F\, r$$

During acceleration, an inertia compensation torque is added:

$$T_{cmd} = F\, r + J_{tot}(r)\,\alpha$$

where $J_{tot}(r)$ is the total inertia, including the roll, which changes as radius changes.

**Worked example**: web tension $F = 200\ \text{N}$, roll radius $r = 0.25\ \text{m}$. The tension torque is $T = 200 \times 0.25 = 50\ \text{N·m}$. When the radius falls to $0.10\ \text{m}$ the torque needed is $20\ \text{N·m}$. Torque mode with diameter-dependent scaling keeps the tension constant as the roll changes.

#### Torque Limiting in Torque Mode

The commanded torque is clamped by the drive's configured limits and by thermal and current limits:

$$T_{applied} = \text{clamp}\big(T_{cmd},\ -T_{lim,neg},\ +T_{lim,pos}\big)$$

#### Speed Limiting in Torque Mode

Many drives provide a **velocity limit** that overrides the torque command when speed approaches a maximum. Common implementations reduce torque as speed approaches the limit, through an internal velocity loop with a saturation. This limit is a **performance and equipment protection function**, not a certified safety function. Behavior varies by drive.

---

### Velocity Mode

#### Principle

The controller sends a speed reference. The drive's velocity loop compares it with the measured speed and generates a torque (current) command. The current loop executes that command.

#### Velocity Controller

A typical PI velocity controller:

$$T_{cmd} = K_{pv}\left(e_\omega + \frac{1}{T_{iv}}\int e_\omega\,dt\right), \qquad e_\omega = \omega_{ref} - \omega$$

For a plant approximated as pure inertia with an ideal current loop, the proportional gain for a desired velocity bandwidth $\omega_{bw}$ (in rad/s) is:

$$K_{pv} = J\,\omega_{bw}$$

in units of N·m per (rad/s), where torque command is in N·m.

**Worked example**: $J = 0.002\ \text{kg·m}^2$ and a desired bandwidth of $150\ \text{Hz}$, so $\omega_{bw} = 2\pi \times 150 = 942\ \text{rad/s}$.

$$K_{pv} = 0.002 \times 942 = 1.88\ \text{N·m per rad/s}$$

If the torque constant is $K_t = 0.6\ \text{N·m/A}$, the equivalent current gain is $1.88/0.6 = 3.14\ \text{A per rad/s}$. The integral time is commonly set so the integral corner is well below $\omega_{bw}$, for example $T_{iv} \approx 4/\omega_{bw}$ to $10/\omega_{bw}$ as a starting heuristic.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Command | Speed (rpm, rad/s, or user units per second) |
| Drive loops | Current, velocity |
| Load disturbance | Rejected by the velocity loop within its bandwidth and torque limit |
| Acceleration | Determined by the controller-side ramp or the drive's internal ramp |
| Position | Not controlled by the drive; may be integrated or closed by the controller |
| Typical protection | Torque limit, acceleration ramp, overspeed monitoring |

#### Ramp Generation

A step in the velocity reference demands infinite acceleration. A **ramp (or S-curve) generator** limits acceleration:

$$\omega_{ramp}(t) = \omega_{ramp}(t - T_s) + \text{clamp}\big(\omega_{ref} - \omega_{ramp}(t - T_s),\ -a_{dec}T_s,\ a_{acc}T_s\big)$$

Where the ramp sits (controller or drive) determines who owns acceleration limits. Applying ramps in both places can cause unintended double-limiting.

#### Applications

| Application | Notes |
| --- | --- |
| Conveyors and line drives | Speed set by process or master; load varies |
| Spindles and fans | Torque limit protects the tool or mechanism |
| Master axes for synchronization | Velocity-controlled master with slaves following |
| Controller-closed position loop (CSV) | Controller outputs a velocity reference each cycle |
| Jogging and manual positioning | Constant speed while a button is held |
| Speed-synchronized axes (without strict position lock) | Ratio control of speed |

#### Velocity Loop Disturbance Response

For a step load torque disturbance $\Delta T_L$, the peak speed dip depends on the loop bandwidth and inertia. As a rough estimate for a pure-inertia plant and proportional control:

$$\Delta\omega_{peak} \approx \frac{\Delta T_L}{J\,\omega_{bw}}$$

**Worked example**: $\Delta T_L = 3\ \text{N·m}$, $J = 0.002\ \text{kg·m}^2$, $\omega_{bw} = 942\ \text{rad/s}$.

$$\Delta\omega_{peak} \approx \frac{3}{0.002 \times 942} = 1.59\ \text{rad/s} \approx 15\ \text{rpm}$$

Integral action then removes the remaining steady-state error. This is an approximation, and actual response depends on the filters, delays, and the nonlinear effects of the drive.

---

### Position Mode

#### Principle

The reference is a position. The drive's position controller computes a velocity command from the position error. That command passes to the velocity loop, which commands the current loop.

#### Position Controller

A proportional position controller with velocity feedforward is common:

$$\omega_{ref} = K_{pp}\,e_\theta + K_{vff}\,\dot{\theta}_{ref}, \qquad e_\theta = \theta_{ref} - \theta$$

With a proportional controller, the position loop behaves approximately as a first-order lag with time constant:

$$\tau_p = \frac{1}{K_{pp}}$$

and approximate bandwidth $\omega_{bp} \approx K_{pp}$ (rad/s) when the velocity loop is much faster.

**Worked example**: a position gain $K_{pp} = 100\ \text{s}^{-1}$ gives a time constant of $10\ \text{ms}$ and a bandwidth of about $100\ \text{rad/s}$ ($\approx 16\ \text{Hz}$). The velocity-loop bandwidth should be well above this, for example $942\ \text{rad/s}$, a ratio of about 9.

#### Following Error

For a constant-velocity reference $v$, a proportional-only position loop without feedforward has a steady-state following error:

$$e_{ss} = \frac{v}{K_{pp}}$$

With ideal velocity feedforward ($K_{vff} = 1$), the steady-state error at constant velocity goes to zero in the ideal case. **Acceleration feedforward** reduces error during acceleration phases.

**Worked example**: $v = 500\ \text{mm/s}$ and $K_{pp} = 100\ \text{s}^{-1}$ gives $e_{ss} = 5\ \text{mm}$ without feedforward. With velocity feedforward the error drops toward a small residual determined by delays and model mismatch.

#### Characteristics

| Aspect | Description |
| --- | --- |
| Command | Absolute or relative target position (or cyclic position setpoints) |
| Drive loops | Current, velocity, position |
| Holding | The axis holds position at standstill, against disturbances up to the torque limit |
| Typical monitoring | Following error, in-position window, standstill window |
| Dependence on feedback | Requires position feedback; incremental feedback requires homing |

#### Two Forms of Position Mode

| Form | Where the Profile Is Generated | Command Content | Typical Use |
| --- | --- | --- | --- |
| Profile position (point-to-point) | In the drive | Target position, profile velocity, acceleration, deceleration | Simple axes, low axis counts |
| Cyclic synchronous position (CSP) | In the controller | New position each cycle | Coordinated multi-axis motion, camming, gearing |

In CSP the drive interpolates between the received setpoints. The setpoint update must be deterministic and synchronized, because jitter appears directly as velocity ripple.

#### Applications

| Application | Notes |
| --- | --- |
| Point-to-point positioning | Move, settle, hold |
| Electronic gearing and camming | Slave position computed from the master position |
| Interpolated paths (XY, XYZ) | Coordinated setpoints per cycle |
| Indexing | Discrete station positions |
| Registration correction | Position offsets applied to follow marks |

---

### Cyclic Synchronous Modes (CiA 402 Style)

The three cyclic synchronous modes place the control loops differently between controller and drive.

| Mode | Controller Sends | Controller Closes | Drive Closes |
| --- | --- | --- | --- |
| CSP | Target position | Trajectory generation | Position, velocity, current |
| CSV | Target velocity | Trajectory and position | Velocity, current |
| CST | Target torque | Trajectory, position, and velocity | Current |

Each mode usually allows **offset objects** (position, velocity, and torque offsets) so the controller can add feedforward on top of the cascade:

| Offset | Use |
| --- | --- |
| Velocity offset | Velocity feedforward in CSP |
| Torque offset | Torque (acceleration or friction) feedforward in CSP or CSV |

The mode of operation is selected with a mode object, and the drive reports the active mode back. Drives usually require the axis to be in a safe state, or at least at a defined condition, before changing mode.

#### Mode Comparison

| Criterion | CSP | CSV | CST |
| --- | --- | --- | --- |
| Controller computational load | Lowest | Medium | Highest |
| Dependence on network jitter | Lowest, since fast loops are in the drive | Medium | Highest |
| Tuning location | Drive (position and velocity) | Controller (position), drive (velocity) | Controller (position and velocity) |
| Flexibility for custom control laws | Lowest | Medium | Highest |
| Typical use | General coordinated motion | Controller-side position strategies | Advanced control, force and model-based methods |

```mermaid
flowchart LR
    subgraph CTRL["PLC / Motion Controller"]
        TRAJ["Trajectory generator"]
        PC["Position controller"]
        VC["Velocity controller"]
    end
    subgraph DRV["Servo Drive"]
        DPC["Position controller"]
        DVC["Velocity controller"]
        DCC["Current controller"]
    end
    TRAJ -->|"CSP: target position"| DPC
    DPC --> DVC --> DCC
    TRAJ --> PC
    PC -->|"CSV: target velocity"| DVC
    TRAJ --> PC
    PC --> VC
    VC -->|"CST: target torque"| DCC
    DCC --> MOTOR["Motor"]
    MOTOR -->|"feedback: θ, ω, i"| CTRL
    MOTOR -->|"feedback: θ, ω, i"| DRV
```

---

### Torque Limiting and Protection in All Modes

A drive applies limits regardless of mode. These are the main protections available to the mechanics:

| Limit | Function |
| --- | --- |
| Positive and negative torque limit | Caps the torque produced in each direction |
| Current limit | Protects the motor and the power stage |
| Velocity limit | Caps speed; critical in torque mode |
| I²t and thermal monitoring | Prevents overheating |
| Following error limit | Faults when position deviates too far from the reference |
| Velocity error monitoring | Detects a stalled or jammed shaft in velocity mode |
| Torque monitoring (window) | Detects missing load or excessive load (for example a broken belt) |

#### Mode-Dependent Failure Signatures

| Fault Condition | Torque Mode | Velocity Mode | Position Mode |
| --- | --- | --- | --- |
| Load lost (for example broken coupling) | Speed rises toward the limit | Torque falls to a low value | Torque falls, position may remain controlled |
| Mechanical jam | Speed drops to zero, torque stays at the command | Speed error grows, torque rises to the limit | Following error grows, torque rises to the limit |
| Encoder fault | Commutation or speed monitoring faults | Speed and commutation fault | Position, speed, and commutation fault |

[Inference] In velocity and position modes, a jam typically produces a rapid rise in torque to the configured limit, followed by a following error or velocity error fault, but the exact reaction and timing depend on the drive's monitoring settings.

---

### Feedforward and Compensation Across Modes

| Feedforward | Mode Where Applied | Purpose |
| --- | --- | --- |
| Velocity feedforward | Position | Cancels the speed-proportional component of following error |
| Acceleration (inertia) feedforward | Position, velocity | Supplies the torque for accelerating inertia: $T_{ff} = J\,\ddot{\theta}_{ref}$ |
| Friction feedforward | Any with torque offset | Compensates Coulomb friction: $T_{fric} = T_c\,\text{sign}(\dot{\theta}_{ref})$ |
| Gravity compensation | Any, especially vertical axes | Constant torque offset to hold a weight |
| Tension feedforward | Torque (winders) | $F\,r$ term for web tension |

Total torque command in a position-controlled axis can be described as:

$$T_{cmd} = T_{vel\ loop} + J\,\ddot{\theta}_{ref} + T_{c}\,\text{sign}(\dot{\theta}_{ref}) + T_{grav}$$

where $T_{vel\ loop}$ is the output of the velocity controller.

**Worked example (acceleration feedforward)**: $J = 0.003\ \text{kg·m}^2$ and a reference acceleration of $400\ \text{rad/s}^2$ gives $T_{ff} = 0.003 \times 400 = 1.2\ \text{N·m}$. Applied as feedforward, this torque is supplied immediately instead of waiting for the loops to build an error, reducing following error during acceleration.

---

### Mode Switching

#### Common Switching Scenarios

| Scenario | Typical Transition |
| --- | --- |
| Press: position approach then force | Position to torque (or to a force-limited position mode) |
| Winder: threading then tension control | Velocity to torque |
| Homing | Position or velocity to homing mode and back |
| Jogging | Position to velocity and back |
| Tool contact detection | Position mode with torque monitoring, then switch |
| Maintenance and tuning | Mode changes through commissioning tools |

#### Bumpless Transfer Requirements

| Transition | Requirement |
| --- | --- |
| Position to velocity | Initialize the velocity reference to the actual speed |
| Velocity to torque | Initialize the torque reference to the current torque output |
| Torque to velocity | Initialize the velocity reference to the actual speed |
| Velocity or torque to position | Set the position reference to the actual position, reset following error, and re-enable the position loop |
| Any to torque | Apply a velocity limit before switching |

Without initialization, the new mode can start with a stale reference, producing a jump in torque or speed. Some drives and libraries perform this initialization automatically, while others do not.

#### Mode Switch Sequence

```mermaid
stateDiagram-v2
    [*] --> PositionMode
    PositionMode --> Transition1: Switch request and contact detected
    Transition1 --> TorqueMode: Torque ref set to actual, speed limit active
    TorqueMode --> Transition2: Force reached or release request
    Transition2 --> PositionMode: Position ref set to actual, following error reset
    PositionMode --> VelocityMode: Jog command
    VelocityMode --> PositionMode: Jog released and position reference captured
    TorqueMode --> Fault: Speed limit or torque monitor violated
    PositionMode --> Fault: Following error limit exceeded
    VelocityMode --> Fault: Velocity error limit exceeded
    Fault --> PositionMode: Reset and fault cleared
```

#### Typical Press Cycle

A press with position-to-force transition commonly runs the following sequence:

1. **Rapid approach** in position mode to a point above the workpiece.
2. **Slow approach** in position mode (or velocity mode with a torque limit) toward contact.
3. **Contact detection** by torque rise, following-error rise, or an external sensor.
4. **Force application** by switching to torque mode, or by staying in position mode with a controlled torque limit and a target beyond the contact point.
5. **Hold** for a set time while monitoring force and position.
6. **Release and retract** by switching back to position mode, with the position reference set to the actual position first.

An alternative that avoids a mode change is to remain in position mode, command a target beyond contact, and **limit the torque** to the desired force. The torque limit then determines the applied force, and the following error grows while pressing. This depends on the drive's behavior when torque-limited, which varies by product, and the following-error limit must be set to accommodate it or be temporarily widened.

---

### Controller-Side Mode Selection and Programming

#### Structured Text: Torque-Mode Command with Limits

The following illustrates the controller-side preparation of a torque command with clamping and a controlled ramp. It does not depend on any specific vendor library. The values would be written to the drive's cyclic data.

```iecst
FUNCTION_BLOCK FB_TorqueRef
VAR_INPUT
    bEnable      : BOOL;     // TRUE = torque reference active
    rTorqueSP    : REAL;     // Requested torque, percent of rated
    rTorqueMax   : REAL;     // Positive limit, percent
    rTorqueMin   : REAL;     // Negative limit, percent
    rRampRate    : REAL;     // Max change per second, percent/s
    rActualTorq  : REAL;     // Actual torque from the drive, percent
    rActualSpeed : REAL;     // Actual speed, rpm
    rSpeedMax    : REAL;     // Controller-side speed supervision limit, rpm
    rTs          : REAL;     // Execution period, s
END_VAR
VAR_OUTPUT
    rTorqueCmd   : REAL;     // Command to the drive, percent
    bSpeedFault  : BOOL;     // Speed supervision violated
    bLimited     : BOOL;     // Output limited by clamp or ramp
END_VAR
VAR
    rClamped : REAL;
    rStep    : REAL;
    rDelta   : REAL;
END_VAR

IF NOT bEnable THEN
    // Track the actual torque so enabling is bumpless
    rTorqueCmd  := rActualTorq;
    bSpeedFault := FALSE;
    bLimited    := FALSE;
    RETURN;
END_IF;

// Controller-side speed supervision (supplements the drive's own velocity limit)
IF ABS(rActualSpeed) > rSpeedMax THEN
    bSpeedFault := TRUE;
END_IF;

IF bSpeedFault THEN
    rTorqueCmd := 0.0;
    bLimited   := TRUE;
    RETURN;
END_IF;

// Clamp requested torque
rClamped := LIMIT(rTorqueMin, rTorqueSP, rTorqueMax);

// Rate limit
rStep  := rRampRate * rTs;
rDelta := rClamped - rTorqueCmd;
rDelta := LIMIT(-rStep, rDelta, rStep);

bLimited   := (rClamped <> rTorqueSP) OR (ABS(rDelta) >= rStep);
rTorqueCmd := rTorqueCmd + rDelta;
END_FUNCTION_BLOCK
```

Notes:

- The block tracks actual torque while disabled so that the first enabled cycle has no step.
- Speed supervision in the controller is **not a replacement** for the drive's own velocity limit or for certified safe speed monitoring.
- `bSpeedFault` is latched in this sketch. A reset input would be needed in a real implementation.
- `RETURN` and function block retention behavior vary by platform.

#### Structured Text: Controller-Closed Velocity Command from a Position Error (CSV Concept)

```iecst
FUNCTION_BLOCK FB_PosToVel
VAR_INPUT
    bEnable   : BOOL;
    rPosRef   : LREAL;    // Reference position, user units
    rVelFF    : LREAL;    // Velocity feedforward from the trajectory, units/s
    rPosAct   : LREAL;    // Actual position, user units
    rKpp      : LREAL;    // Position gain, 1/s
    rVelMax   : LREAL;    // Velocity clamp, units/s
    rFollowMax: LREAL;    // Following error limit, user units
END_VAR
VAR_OUTPUT
    rVelCmd   : LREAL;    // Velocity command to the drive
    rFollowErr: LREAL;
    bFollowFault : BOOL;
END_VAR

IF NOT bEnable THEN
    rVelCmd      := 0.0;
    rFollowErr   := 0.0;
    bFollowFault := FALSE;
    RETURN;
END_IF;

rFollowErr := rPosRef - rPosAct;

IF ABS(rFollowErr) > rFollowMax THEN
    bFollowFault := TRUE;
END_IF;

IF bFollowFault THEN
    rVelCmd := 0.0;
ELSE
    rVelCmd := LIMIT(-rVelMax, rKpp * rFollowErr + rVelFF, rVelMax);
END_IF;
END_FUNCTION_BLOCK
```

Notes:

- The block must execute every cycle at the network period, with `rPosRef` and `rPosAct` sampled at consistent instants.
- Variable timing between reference generation and feedback sampling adds jitter, which becomes velocity ripple.
- Sending zero velocity on a following-error fault commands a stop through the drive's velocity loop and torque limit. It does not replace the drive's own error reaction.

#### PLCopen Function Block Mapping

| Mode | Typical PLCopen Blocks | Notes |
| --- | --- | --- |
| Position | `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveAdditive` | Axis in discrete motion |
| Velocity | `MC_MoveVelocity`, `MC_Halt`, `MC_Stop` | Axis in continuous motion |
| Torque | `MC_TorqueControl` (where provided) or vendor-specific torque blocks | Not in every library; availability and parameters vary |
| Mode and power | `MC_Power`, `MC_Reset`, `MC_ReadStatus` | Administrative functions |
| Synchronization | `MC_GearIn`, `MC_CamIn` | Position-mode slave motion |

Torque-related function blocks are defined in an extension of the PLCopen Motion Control specification, and support depends on the vendor library.

```iecst
PROGRAM PRG_JogAndPosition
VAR
    Axis1     : AXIS_REF;
    fbPower   : MC_Power;
    fbJog     : MC_MoveVelocity;
    fbHalt    : MC_Halt;
    fbMove    : MC_MoveAbsolute;
    bJogFwd   : BOOL;
    bGoTarget : BOOL;
    rTarget   : LREAL := 250.0;
END_VAR

fbPower(Axis := Axis1, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

// Velocity (jog) while the button is held
fbJog(Axis := Axis1,
      Execute := bJogFwd AND fbPower.Status,
      Velocity := 50.0, Acceleration := 500.0,
      Deceleration := 500.0, Jerk := 5000.0);

// Stop jogging on release
fbHalt(Axis := Axis1,
       Execute := NOT bJogFwd AND fbJog.Active,
       Deceleration := 500.0, Jerk := 5000.0);

// Position move on request
fbMove(Axis := Axis1,
       Execute := bGoTarget AND fbPower.Status AND NOT bJogFwd,
       Position := rTarget,
       Velocity := 200.0, Acceleration := 1000.0,
       Deceleration := 1000.0, Jerk := 10000.0);
END_PROGRAM
```

Notes:

- The PLCopen library switches the axis between velocity-type and position-type motion internally. In many drive-based systems this corresponds to a change of the cyclic mode in the controller, while the drive remains in CSP.
- Whether the drive's own mode of operation changes or only the controller's setpoint generation changes depends on the platform.
- `Execute` inputs are edge-sensitive on most blocks. Behavior of `MC_MoveVelocity` with a held `Execute` and the conditions under which `Active` or `InVelocity` outputs are set vary by vendor.

---

### Mode Selection Guidance

| Requirement | Recommended Mode | Reason |
| --- | --- | --- |
| Accurate positioning, holding position | Position (CSP or profile position) | Position loop in drive, holds against disturbance |
| Multi-axis synchronization, camming, gearing | CSP over a synchronized network | Fast loops stay in the drive; setpoints are time-aligned |
| Speed regulation with no position requirement | Velocity | Simple, robust |
| Controller-side position algorithms (for example dual-loop, custom compensation) | CSV | Controller closes the position loop, drive handles speed |
| Force, tension, or torque regulation | Torque (with a speed limit) | Direct torque command |
| Model-based or advanced controllers needing direct torque access | CST | Controller closes all outer loops |
| Pressing with a defined force and position endpoint | Position with torque limit, or switchable position and torque | Depends on required force accuracy |
| Test benches emulating loads | Torque | Drive reproduces the load torque |

```mermaid
flowchart TD
    A["What must be controlled precisely?"] --> B{"Position?"}
    B -- Yes --> C{"Coordinated with other axes?"}
    C -- Yes --> D["Cyclic synchronous position (CSP)"]
    C -- No --> E{"Profile in drive acceptable?"}
    E -- Yes --> F["Profile position mode"]
    E -- No --> D
    B -- No --> G{"Speed?"}
    G -- Yes --> H{"Controller closes position loop?"}
    H -- Yes --> I["Cyclic synchronous velocity (CSV)"]
    H -- No --> J["Velocity mode"]
    G -- No --> K{"Torque or force?"}
    K -- Yes --> L["Torque mode with speed limit (CST or profile torque)"]
    K -- No --> M["Reconsider the control objective"]
```

---

### Tuning by Mode

| Mode | Tuning Sequence |
| --- | --- |
| Torque | Verify torque scaling (torque constant, rated torque), current limits, direction, and the velocity limit. Little loop tuning is needed because the current loop is usually auto-configured from motor data. |
| Velocity | Tune the velocity loop: raise $K_{pv}$ until fast and non-oscillatory, set $T_{iv}$, add filters or notches at mechanical resonances. Test with step speed commands and load disturbances. |
| Position | After the velocity loop is stable, raise $K_{pp}$ gradually, observe overshoot and following error, then add velocity and acceleration feedforward. Test with the real motion profile. |

#### Position Gain Limit

A simplified stability guideline for the position gain, with an approximate delay $T_d$ in the velocity loop path, is that $K_{pp}$ should remain well below $1/T_d$ and below a fraction of the velocity-loop bandwidth:

$$K_{pp} \lesssim \frac{\omega_{bv}}{3} \quad\text{to}\quad \frac{\omega_{bv}}{10}$$

[Inference] This is a conservative engineering rule rather than a formal bound. Mechanical resonance, backlash, and filter delays can require lower values.

**Worked example**: a velocity bandwidth of $\omega_{bv} = 800\ \text{rad/s}$ suggests starting with $K_{pp}$ between about 80 and 270 $\text{s}^{-1}$, then increasing only while the response stays well damped.

---

### Behavior at Limits and Saturation

| Condition | Torque Mode | Velocity Mode | Position Mode |
| --- | --- | --- | --- |
| Torque limit reached | Command is clipped; no loop to wind up | Velocity integrator may wind up unless anti-windup is active | Velocity and position integrators may wind up |
| Speed limit reached | Torque reduced or clipped by the velocity limit | Reference is clamped | Velocity reference is clamped, following error grows |
| Position limit reached | Not enforced by the drive unless software limits are active | Not enforced unless software limits are active | Reference is clamped by software limits |

**Anti-windup** is important in the velocity and position loops. When the output is limited, the integrator should stop accumulating (clamping) or be back-calculated, otherwise the response overshoots when the limit releases. Drives usually implement this, but the details vary by product.

---

### Typical Applications by Mode

| Domain | Typical Mode Usage |
| --- | --- |
| Packaging and cartoning | CSP for coordinated axes; velocity for infeed conveyors |
| Printing and converting | Velocity for line drive; torque for tension zones; position for registration |
| Winding and unwinding | Torque with diameter compensation, or velocity with a dancer loop |
| Pressing and joining | Position approach, force-controlled or torque-limited hold |
| Machine tools and CNC | CSP with interpolated setpoints; velocity for spindles |
| Robotics | CSP or CST depending on the control architecture |
| Test benches | Torque for load emulation; velocity for speed control |
| Pumps and fans | Velocity (speed control) |
| Material handling | Velocity for conveyors; position for indexing and shuttles |

---

### Commissioning Sequence

1. **Verify scaling** of position, velocity, and torque in user units (see axis configuration), including direction.
2. **Configure limits** first: torque, current, velocity, following error, and position limits.
3. **Check the safety functions** (for example STO) according to the validated safety plan before running motion.
4. **Test torque mode** (if used) with a small command, a speed limit, and a mechanically safe setup (for example uncoupled or lightly loaded).
5. **Test velocity mode** at low speed, then increase. Verify ramps, torque limit behavior, and direction.
6. **Test position mode** with small moves. Verify scaling by measurement, then tune.
7. **Verify mode transitions** (position to velocity, velocity to torque, and others) for bumpless behavior, including from fault and re-enable states.
8. **Test fault behavior**: jam, load loss, encoder fault, network interruption, and power loss, checking the reaction in each mode.
9. **Record parameters** and back up drive and controller configurations.

---

### Common Pitfalls

- **Torque mode without a speed limit**: a lost load leads to overspeed.
- **Applying ramps in both the controller and the drive**: acceleration is limited twice and the actual response is slower than expected.
- **Changing modes without initializing references**: torque or speed jumps at the transition.
- **Torque limit set too low in position mode**: the axis cannot follow the profile and faults on following error.
- **Torque limit set too high**: a jam produces damaging force before a fault is detected.
- **Mismatched torque scaling**: percent of rated torque versus N·m confusion leads to wrong forces.
- **Closing the position loop in the controller over a jittery network**: velocity ripple and instability. Prefer CSP when network determinism is limited.
- **Integrator windup during saturation**: large overshoot when the limit releases.
- **Treating a torque limit as a force limit without accounting for transmission efficiency, gravity, and friction**: the applied force differs from the calculated value.
- **Relying on standard speed or torque limits as safety functions**: certified Safe Limited Speed, Safe Torque Off, and related functions must be used where a safety function is required.
- **Ignoring commutation requirements**: torque mode still needs correct rotor angle, otherwise torque production is incorrect or unstable.
- **Assuming all drives support all modes or mode changes at runtime**: verify the drive's supported modes and switching rules.

---

### Performance Metrics by Mode

| Mode | Key Metrics |
| --- | --- |
| Torque | Torque accuracy and linearity, torque ripple, response time, current loop bandwidth |
| Velocity | Speed accuracy, speed ripple, disturbance rejection (peak dip and recovery time), bandwidth, step response |
| Position | Following error (max and RMS), settling time, overshoot, positioning accuracy, repeatability |
| Mode switching | Transient torque or speed at the transition, time to settle after the change |

---

**Conclusion**

Position, velocity, and torque modes are the three entry points into the servo cascade of position, velocity, and current loops. In torque mode the controller commands force directly and the load determines speed, so speed limits and torque scaling are critical. In velocity mode the drive regulates speed and absorbs load disturbances up to its torque limit. In position mode the drive regulates position and holds it, supported by velocity and acceleration feedforward. The cyclic synchronous variants (CSP, CSV, CST) shift loop closure between drive and controller, trading drive-local performance against controller flexibility and network sensitivity. Reliable systems depend on correct scaling, protective limits, anti-windup, bumpless mode transitions, and certified safety functions that remain independent of the selected mode. Supported modes, object definitions, switching rules, and limit behavior vary by drive, library, and firmware, so each design must be confirmed against the documentation of the selected platform.

**Related Topics**

- CiA 402 drive profile modes of operation
- Cyclic synchronous position, velocity, and torque modes
- Servo loop tuning: current, velocity, and position loops
- Feedforward: velocity, acceleration, and friction compensation
- Anti-windup and torque limiting in drives
- Tension control and winder applications
- Press and force control with position and torque modes
- PLCopen Motion Control function blocks and torque control extensions
- Following error monitoring and error reactions
- Bumpless transfer between control modes
- Field-oriented control and torque production in PMSM
- Dual-loop and load-side feedback control
- Functional safety for motion (STO, SLS, SS1)
- Resonance suppression and notch filtering