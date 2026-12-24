## Motion Control in Machines


### Overview

**Motion control** is the discipline of commanding and regulating the position, velocity, acceleration, and torque of mechanical axes so that a machine follows a desired trajectory with required accuracy, speed, and repeatability. It sits at the boundary of the cyber domain (controllers, networks, software) and the physical domain (motors, transmissions, loads), which makes it a core building block of **Cyber-Physical Systems (CPS)** in **Industry 4.0** factories: packaging lines, CNC machines, robots, pick-and-place systems, printing presses, semiconductor equipment, and AGV drive trains.

A motion axis is a chain of six elements:

1. **Motion controller or PLC**: generates trajectories and coordinates axes.
2. **Drive (amplifier)**: converts low-power commands into high-power electrical energy.
3. **Actuator (motor)**: converts electrical energy into mechanical torque or force.
4. **Transmission**: gearbox, belt, ball screw, or rack and pinion that adapts motor output to the load.
5. **Load**: the payload, tool, or product being moved.
6. **Feedback sensors**: encoders, resolvers, and current sensors that close the control loops.

**Key Points**

- Motion control is a closed-loop discipline: the controller continuously compares commanded and measured quantities.
- Servo systems are usually organized as **cascaded loops** (current → velocity → position), with the innermost loop fastest.
- Mechanical properties (inertia, compliance, backlash, friction) limit achievable performance as much as the electronics do.
- Modern machines integrate motion with deterministic industrial Ethernet, safety functions, and data analytics.

---

### System Architecture

```mermaid
flowchart LR
    HMI[HMI / SCADA / MES] --> PLC[Machine Controller<br/>PLC / Motion Controller / CNC]
    PLC -- "Fieldbus: EtherCAT / PROFINET IRT / SERCOS III" --> DRV[Servo Drive]
    DRV -- "3-phase PWM" --> MOT[Motor]
    MOT --> MECH[Transmission and Load]
    ENC[Encoder / Resolver] --> DRV
    MOT --- ENC
    MECH -. "load-side feedback" .-> DRV
    SAFE[Safety Relay / Safety PLC] -- "STO" --> DRV
    PLC -- "OPC UA / MQTT" --> EDGE[Edge / Cloud Analytics]
```

**Functional layers**

| Layer | Typical Cycle Time | Responsibility |
| --- | --- | --- |
| Supervisory (HMI, MES) | 100 ms – seconds | Recipes, orders, visualization |
| Machine controller (PLC, CNC) | 0.25 – 10 ms | Sequencing, interpolation, multi-axis coordination, trajectory generation |
| Drive: position loop | 0.25 – 1 ms | Position error regulation |
| Drive: velocity loop | 62.5 – 500 µs | Speed regulation |
| Drive: current/torque loop | 31 – 125 µs | Torque regulation, commutation |
| Power stage (PWM) | 50 – 100 µs period or faster | Voltage synthesis |

These values are typical ranges and vary by vendor and product class.

---

### Actuators

| Motor Type | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- |
| Brushed DC | Simple drive, low cost | Brush wear, sparking, limited life | Small mechatronics, toys, legacy |
| BLDC (trapezoidal, Hall-commutated) | Efficient, long life, simple commutation | Torque ripple, coarse commutation | Fans, pumps, e-mobility, low-cost positioning |
| PMSM servo (sinusoidal, FOC) | High torque density, smooth torque, high dynamics | Needs precise feedback, costlier drive | CNC, robotics, packaging |
| Stepper (open loop) | Low cost, no tuning, holds position | Can lose steps, resonance, torque falls with speed | 3D printers, light-duty indexing |
| Closed-loop stepper | Step-loss protection, higher efficiency | Lower dynamics than servo | Mid-range automation |
| AC induction + VFD | Rugged, low cost, high power | Lower dynamic performance unless vector control | Conveyors, pumps, spindles |
| Linear motor | No mechanical transmission, high acceleration, no backlash | Cooling, strong magnet attraction, cost | Semiconductor, high-speed gantries |
| Voice coil / piezo | Very high bandwidth, nanometer-scale | Short stroke | Optics, fine positioning |

#### DC and PMSM Motor Models

For a brushed DC motor, the electrical and mechanical equations are:

$$V = Ri + L\frac{di}{dt} + K_e\omega$$



$$T_e = K_t i, \qquad J\frac{d\omega}{dt} = T_e - B\omega - T_L$$

where $R$ is winding resistance, $L$ inductance, $K_e$ the back-EMF constant, $K_t$ the torque constant (equal to $K_e$ in SI units), $J$ total inertia, $B$ viscous friction, and $T_L$ load torque.

For a PMSM in the rotor-fixed $dq$ frame with $p$ pole pairs and permanent-magnet flux linkage $\lambda_m$:

$$T_e = \frac{3}{2}p\left[\lambda_m i_q + (L_d - L_q)i_d i_q\right]$$

For a surface-mounted PMSM ($L_d \approx L_q$) with $i_d = 0$, this reduces to $T_e = \frac{3}{2}p\lambda_m i_q$, so torque is directly proportional to the quadrature current. That proportionality is why the innermost loop is called the **torque loop**.

---

### Drives and Power Electronics

A **servo drive** contains a rectifier and DC bus, a three-phase IGBT or MOSFET inverter, current sensors, feedback interfaces, and the control firmware for the loops.

#### Commutation Methods

| Method | Description | Torque Quality |
| --- | --- | --- |
| Six-step (trapezoidal) | Two phases energized at a time, switching on Hall-sensor edges | Torque ripple present |
| Sinusoidal | Phase currents follow sine waves referenced to rotor angle | Smoother |
| **Field-Oriented Control (FOC)** | Currents transformed to the rotating $dq$ frame and regulated by PI controllers | Smooth, high dynamic performance |

#### Field-Oriented Control

Measured phase currents are transformed to a rotor-aligned frame.

Clarke transform (amplitude-invariant form):

$$i_\alpha = i_a, \qquad i_\beta = \frac{1}{\sqrt{3}}\left(i_a + 2i_b\right)$$

Park transform:

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e, \qquad i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

where $\theta_e = p\,\theta_m$ is the electrical angle. Two PI controllers regulate $i_d$ (typically commanded to 0 for surface PM motors) and $i_q$ (the torque command). Their voltage outputs are inverse-transformed and synthesized by space-vector PWM. Above base speed, a negative $i_d$ is commanded for **field weakening**.

#### Drive Considerations

- **Regeneration:** On deceleration, kinetic energy returns to the DC bus. It is dissipated in a braking resistor, shared across a common DC bus, or returned to the mains by a regenerative front end.
- **Bus voltage:** It limits the maximum speed because back-EMF must stay below the available voltage.
- **Current limits:** Peak current is thermally limited by drive and motor, and the controller must clamp the torque command.
- **Dead time and PWM harmonics:** They distort the output voltage and can add torque ripple at low speeds.
- **EMC:** Shielded motor cables, proper grounding, and filters prevent encoder noise and false following-error faults.

---

### Feedback Devices

| Device | Output | Notes |
| --- | --- | --- |
| Incremental optical encoder | A/B quadrature plus index | Needs homing after power-up |
| Absolute encoder (single/multi-turn) | Serial position word | Retains position through power loss (multi-turn uses a battery or gear/Wiegand mechanism) |
| Sin/Cos encoder | Analog 1 Vpp sinusoids | High interpolation resolution |
| Resolver | Analog, amplitude-modulated | Very rugged, tolerates heat and vibration |
| Magnetic encoder | Digital or analog | Compact, tolerant of contamination, lower accuracy than optical |
| Hall sensors | 3 digital signals | Coarse commutation, 60° electrical resolution |
| Linear scale | Optical or magnetic | Direct load-side measurement |
| Tachogenerator | Analog voltage | Legacy velocity feedback |

Common serial protocols include EnDat, BiSS-C, HIPERFACE, SSI, and manufacturer-specific interfaces.

#### Resolution and Velocity Estimation

An incremental encoder with $N_L$ lines per revolution provides $4N_L$ counts per revolution after quadrature decoding. The resulting rotary resolution is:

$$\Delta\theta = \frac{2\pi}{4N_L}$$

For a linear axis with lead $p$ (mm/rev) and an absolute encoder of $n$ bits, the theoretical linear resolution is $p/2^n$. For $p = 10$ mm and $n = 20$, this is about 9.5 nm per count. Accuracy is always worse than resolution because of mechanical error, interpolation error, and thermal drift.

When velocity is computed by differencing positions over a sample period $T_s$, the velocity quantization is:

$$\Delta\omega = \frac{\Delta\theta}{T_s}$$

For 10,000 counts per revolution and $T_s = 1$ ms, $\Delta\omega \approx 0.63$ rad/s (about 6 rpm). That coarse resolution at low speed is why drives use higher-resolution encoders, observers or Kalman filters, and **M/T methods** (counting pulses between timed events) for smoother velocity signals.

#### Dual-Loop Feedback

Using a motor-side encoder for the velocity loop and a **load-side scale** for the position loop compensates for backlash, belt stretch, and screw thermal growth. Stability is harder to achieve, because compliance between motor and load enters the position loop.

---

### Mechanical Transmission and Load

| Transmission | Backlash | Stiffness | Efficiency | Notes |
| --- | --- | --- | --- | --- |
| Direct drive | None | Highest | Highest | Costly, needs high-torque motors |
| Planetary gearbox | Low–moderate | Good | High | Common, supports inertia matching |
| Harmonic (strain-wave) gear | Near zero | Moderate, nonlinear | Moderate | Robot joints |
| Belt and pulley | Low | Lower (stretch) | High | Long strokes |
| Ball screw | Very low (preloaded) | High | High | Precision linear axes |
| Lead screw | Moderate | Moderate | Low | Cheap, can be self-locking |
| Rack and pinion | Moderate | Moderate | High | Very long strokes |

#### Inertia Relationships

- Solid cylinder: $J = \tfrac{1}{2}mr^2$
- Mass on a pulley or belt: $J = mr^2$
- Mass on a screw of lead $p$: $J_{refl} = m\left(\dfrac{p}{2\pi}\right)^2$
- Load inertia reflected through a gear ratio $N$ (motor turns per load turn): $J_{refl} = \dfrac{J_L}{N^2}$

Motor torque for an accelerating axis with a gearbox of efficiency $\eta$ is approximately:

$$T_m = \left(J_m + \frac{J_L}{N^2}\right)\dot{\omega}_m + B\omega_m + \frac{T_L}{N\eta}$$

The gear ratio that maximizes load acceleration for a fixed motor is:

$$N_{opt} = \sqrt{\frac{J_L}{J_m}}$$

At this ratio, reflected load inertia equals motor inertia. Many vendors recommend a load-to-motor inertia ratio of roughly 1:1 to 10:1 depending on the application and rigidity [Unverified: guidance is vendor- and application-specific].

#### Compliance and Resonance

Real couplings, shafts, and belts are elastic, so the axis behaves as a **two-mass system** (motor inertia $J_m$, load inertia $J_L$, connecting stiffness $k$):

$$f_{res} = \frac{1}{2\pi}\sqrt{k\left(\frac{1}{J_m} + \frac{1}{J_L}\right)}, \qquad f_{antires} = \frac{1}{2\pi}\sqrt{\frac{k}{J_L}}$$

Velocity-loop bandwidth must stay well below $f_{res}$, or **notch filters** (and optionally low-pass filters or active vibration suppression) must remove the resonance from the control loop. A high-pitched whine at a fixed frequency is the classic sign of an excited resonance.

#### Friction and Backlash

- **Coulomb and static friction** cause stick-slip and limit-cycle hunting at low speeds. The integral term and friction feedforward help.
- **Backlash** introduces a dead zone. Dual-loop feedback, anti-backlash gearing, or electronic preload with two motors (master/slave torque bias) mitigate it.

---

### Control Loops

#### PID Control

$$u(t) = K_p e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\frac{de(t)}{dt}$$

A discrete implementation at sample period $T_s$:

$$u[k] = K_p e[k] + K_i T_s\sum_{j=0}^{k} e[j] + \frac{K_d}{T_s}\left(e[k] - e[k-1]\right)$$

Practical implementations add **derivative filtering**, **output saturation**, and **anti-windup** (stop integrating when the output is saturated, or back-calculate the integrator).

#### Cascaded Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 310" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="490" y="20" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Cascaded Motion Control Architecture (svg_diagram)</text>
<g transform="translate(0,35)" stroke="#333" stroke-width="1.5" fill="none">
<rect x="10" y="80" width="120" height="60" fill="#eef3fb" />
<rect x="240" y="80" width="110" height="60" fill="#eef3fb" />
<rect x="460" y="80" width="110" height="60" fill="#eef3fb" />
<rect x="680" y="80" width="120" height="60" fill="#eef3fb" />
<rect x="830" y="80" width="130" height="60" fill="#fdf1e3" />
<circle cx="190" cy="110" r="14" fill="#fff" />
<circle cx="410" cy="110" r="14" fill="#fff" />
<circle cx="630" cy="110" r="14" fill="#fff" />
<line x1="130" y1="110" x2="174" y2="110" marker-end="url(#arr)" />
<line x1="204" y1="110" x2="238" y2="110" marker-end="url(#arr)" />
<line x1="350" y1="110" x2="394" y2="110" marker-end="url(#arr)" />
<line x1="424" y1="110" x2="458" y2="110" marker-end="url(#arr)" />
<line x1="570" y1="110" x2="614" y2="110" marker-end="url(#arr)" />
<line x1="644" y1="110" x2="678" y2="110" marker-end="url(#arr)" />
<line x1="800" y1="110" x2="828" y2="110" marker-end="url(#arr)" />
<polyline points="100,80 100,45 410,45 410,94" marker-end="url(#arr)" />
<polyline points="50,80 50,15 630,15 630,94" marker-end="url(#arr)" />
<polyline points="960,110 975,110 975,200 190,200 190,126" marker-end="url(#arr)" />
<polyline points="410,200 410,126" marker-end="url(#arr)" />
<polyline points="740,140 740,160 630,160 630,126" marker-end="url(#arr)" />
<circle cx="410" cy="200" r="3" fill="#333" />
</g>
<g transform="translate(0,35)" fill="#111" text-anchor="middle">
<text x="70" y="106">Trajectory</text><text x="70" y="124">Generator</text>
<text x="295" y="106">Position Loop</text><text x="295" y="124">P (Kpp)</text>
<text x="515" y="106">Velocity Loop</text><text x="515" y="124">PI (Kpv, Kiv)</text>
<text x="740" y="102">Current Loop</text><text x="740" y="120">PI + Inverter</text>
<text x="895" y="106">Motor and</text><text x="895" y="124">Mechanics</text>
<text x="152" y="102">p_ref</text>
<text x="175" y="106" text-anchor="end"> </text>
<text x="205" y="84" text-anchor="middle">v_cmd</text>
<text x="260" y="40" text-anchor="middle">v_ref feedforward</text>
<text x="340" y="10" text-anchor="middle">a_ref feedforward (via J/Kt to current command)</text>
<text x="590" y="188" text-anchor="middle">i (phase-current sensing)</text>
<text x="600" y="218" text-anchor="middle">theta (encoder feedback)</text>
<text x="440" y="190" text-anchor="start">omega (derived)</text>
<text x="190" y="140">+ / -</text>
<text x="410" y="140">+ / -</text>
<text x="630" y="140">+ / -</text>
</g>
</svg>

**Loop roles**

| Loop | Controller | Measured Variable | Bandwidth Order |
| --- | --- | --- | --- |
| Current/torque | PI | Phase current | Highest (hundreds of Hz to kHz) |
| Velocity | PI (sometimes with filters) | Velocity (derived from encoder) | Tens to a few hundred Hz |
| Position | P (sometimes PI or with feedforward) | Position | Lowest |

#### Simplified Loop Models and Tuning Relations

With the current loop treated as a fast first-order lag, the mechanical velocity plant is:

$$\frac{\omega(s)}{T_e(s)} = \frac{1}{Js + B}$$

A PI velocity controller on a stiff, rigid load produces an approximate closed-loop velocity bandwidth of:

$$\omega_v \approx \frac{K_{pv}K_t}{J}$$

so the proportional gain for a target bandwidth is $K_{pv} \approx \omega_v J / K_t$ (units: A per rad/s). The integral zero is commonly placed a factor of several below $\omega_v$ (for example, $K_{iv} \approx K_{pv}\,\omega_v/5$). A proportional position loop around a velocity loop forms an integrator in the forward path, giving:

$$\omega_p \approx K_{pp}$$

A common heuristic is to set position bandwidth to roughly 1/4 to 1/5 of velocity bandwidth, and velocity bandwidth to roughly 1/4 to 1/10 of current-loop bandwidth [Inference: heuristics, validated per axis by measurement].

#### Feedforward

With velocity feedforward $v_{ref}$ added after the position loop and acceleration feedforward $(J/K_t)\,a_{ref}$ added to the current command, the controller supplies most of the torque needed to follow the trajectory, and the feedback loops correct only residual error.

For a P-only position loop tracking a ramp of speed $v$, the steady-state following error is:

$$e_{ss} = \frac{v}{K_{pp}}$$

Velocity feedforward drives this error toward zero for an accurate model. Feedforward does not affect loop stability, since it acts outside the feedback path. It is sensitive to model error in $J$ and $K_t$.

#### Tuning Procedure

1. **Verify mechanics and feedback**: confirm motor direction, encoder counts per revolution, and limit/home switches.
2. **Current loop**: normally tuned automatically from motor $R$ and $L$ parameters.
3. **Velocity loop**: with the position loop open, increase $K_{pv}$ until oscillation or noise appears, then back off (commonly to about half). Add integral action, then add notch or low-pass filters if resonance limits gain.
4. **Position loop**: raise $K_{pp}$ until overshoot appears on a step, then reduce it.
5. **Feedforward**: set velocity and acceleration feedforward to near 100% and trim by observing following error.
6. **Verify under load and temperature**: repeat tests with the real payload, since inertia varies.

**Ziegler–Nichols closed-loop rules** use the ultimate gain $K_u$ and oscillation period $T_u$: for PID, $K_p = 0.6K_u$, $T_i = T_u/2$, $T_d = T_u/8$. They are tuned for disturbance rejection and tend to be too aggressive for servo axes. Frequency-response (Bode) measurements and drive autotuning are generally preferred.

---

### Motion Profiles and Trajectory Generation

The trajectory generator turns a target (distance $D$, limits $v_{max}$, $a_{max}$, $j_{max}$) into time-sampled position, velocity, and acceleration references.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="320" y="20" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Trapezoidal Velocity Profile (svg_diagram)</text>
<g stroke="#333" stroke-width="1.5" fill="none">
<line x1="60" y1="220" x2="600" y2="220" marker-end="url(#arr2)" />
<line x1="60" y1="220" x2="60" y2="40" marker-end="url(#arr2)" />
<polyline points="60,220 200,80 400,80 540,220" stroke="#c0392b" stroke-width="2.5" />
<line x1="200" y1="80" x2="200" y2="220" stroke-dasharray="5,4" stroke="#777" />
<line x1="400" y1="80" x2="400" y2="220" stroke-dasharray="5,4" stroke="#777" />
<line x1="60" y1="80" x2="200" y2="80" stroke-dasharray="5,4" stroke="#777" />
</g>
<g fill="#111">
<text x="600" y="240" text-anchor="end">time t</text>
<text x="45" y="48" text-anchor="end">v</text>
<text x="52" y="84" text-anchor="end">v_max</text>
<text x="115" y="165" text-anchor="middle">Accel (t_a)</text>
<text x="300" y="70" text-anchor="middle">Cruise (t_c)</text>
<text x="490" y="165" text-anchor="middle">Decel (t_a)</text>
<text x="200" y="238" text-anchor="middle">t_a</text>
<text x="400" y="238" text-anchor="middle">t_a + t_c</text>
<text x="540" y="238" text-anchor="middle">T</text>
</g>
</svg>

#### Trapezoidal Profile

Constant acceleration, constant cruise velocity, constant deceleration:

$$t_a = \frac{v_{max}}{a_{max}}, \qquad d_a = \tfrac{1}{2}a_{max}t_a^2$$

If $2d_a \le D$, the profile has a cruise phase:

$$t_c = \frac{D - 2d_a}{v_{max}}, \qquad T = 2t_a + t_c$$

Otherwise the profile is **triangular** (never reaches $v_{max}$):

$$t_a = \sqrt{\frac{D}{a_{max}}}, \qquad v_{peak} = a_{max}t_a, \qquad T = 2t_a$$

Acceleration is discontinuous, so jerk is theoretically infinite at the corners. That excites mechanical resonances and causes vibration and settling time.

#### S-Curve (Jerk-Limited) Profile

Adding a jerk limit $j_{max}$ produces up to seven phases (jerk $+j, 0, -j, 0, -j, 0, +j$), with a jerk ramp time $t_j = a_{max}/j_{max}$. Acceleration is continuous, vibration excitation is lower, and settling is faster at the cost of a longer move time.

#### Polynomial and Cam Profiles

A quintic (fifth-order) point-to-point move with normalized time $\tau = t/T$:

$$s(\tau) = D\left(10\tau^3 - 15\tau^4 + 6\tau^5\right)$$

This gives zero velocity and acceleration at both endpoints, with peak velocity $1.875\,D/T$ and peak acceleration about $5.77\,D/T^2$. Modified-sine and modified-trapezoid laws are widely used for electronic cams because they limit peak acceleration and jerk.

---

### Multi-Axis Coordination

| Technique | Description | Example |
| --- | --- | --- |
| Point-to-point | Independent axes moved to targets | Pick-and-place |
| Linear interpolation | Axes move so the tool follows a straight line at set feed rate | CNC milling |
| Circular/helical interpolation | Coordinated axes trace arcs | Contouring |
| Blending / look-ahead | Smoothly joins segments without full stops | High-speed machining |
| Electronic gearing | Slave position $\theta_s = r\,\theta_m$ | Roll-to-roll web handling |
| Electronic camming | Slave follows a nonlinear function of master position | Flying shear, packaging |
| Gantry (master/slave) | Two motors drive one beam, with skew control | Large XY tables |
| Robot kinematics | Coordinate transformation between joint and Cartesian space | SCARA, delta, 6-axis arms |

**Example**

```gcode
G21 G90 G17                    ; millimeters, absolute, XY plane
G01 X50 Y0 F1200               ; linear interpolation at 1200 mm/min
G03 X100 Y50 I0 J50 F800       ; counter-clockwise arc, center offset I,J from start
```

---

### Control Modes and Homing

| Mode | Controlled Quantity | Typical Application |
| --- | --- | --- |
| Torque/current | Motor torque | Tension control, force-limited pressing |
| Velocity | Speed | Conveyors, spindles |
| Position | Axis position | Indexing, positioning, contouring |

**Homing** establishes a repeatable reference for incremental-feedback axes, using limit switches, home sensors, index pulses, or hard stops. Absolute encoders avoid homing on every power-up but still require a one-time calibration.

---

### Networks and Programming Standards

#### Industrial Networks for Motion

| Network | Notes |
| --- | --- |
| EtherCAT | Processing-on-the-fly, Distributed Clocks for sub-microsecond synchronization, widely used for servo drives |
| PROFINET IRT | Isochronous real-time, with time-scheduled communication |
| SERCOS III | Ethernet-based, designed specifically for motion |
| CIP Motion (EtherNet/IP) | Motion over EtherNet/IP with time synchronization |
| Ethernet POWERLINK | Open real-time Ethernet |
| CANopen (CiA 402) | CAN-based, well-suited to compact drives |
| TSN (IEEE 802.1AS, 802.1Qbv) | Standards-based time-sensitive Ethernet foundation, with ecosystem adoption still evolving [Inference] |

#### CiA 402 Drive Profile

The **CiA 402** drive profile (also standardized as IEC 61800-7-201) defines a common drive state machine and object dictionary, so controllers can operate drives from different vendors.

| Object | Index | Purpose |
| --- | --- | --- |
| Controlword | 0x6040 | Commands the state machine |
| Statusword | 0x6041 | Reports drive state |
| Modes of operation | 0x6060 | Selects mode |
| Position actual value | 0x6064 | Measured position |
| Target position | 0x607A | Position command |

**Common modes:** Profile Position (PP), Profile Velocity (PV), Profile Torque (TQ), Homing (HM), Cyclic Synchronous Position (CSP), Cyclic Synchronous Velocity (CSV), Cyclic Synchronous Torque (CST). In the cyclic synchronous modes, the controller computes the trajectory and the drive closes the loops, which is the usual architecture for multi-axis coordination.

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown (0x06)
    ReadyToSwitchOn --> SwitchedOn: Switch On (0x07)
    SwitchedOn --> OperationEnabled: Enable Operation (0x0F)
    OperationEnabled --> SwitchedOn: Disable Operation (0x07)
    SwitchedOn --> ReadyToSwitchOn: Shutdown (0x06)
    ReadyToSwitchOn --> SwitchOnDisabled: Disable Voltage (0x00)
    OperationEnabled --> QuickStopActive: Quick Stop
    QuickStopActive --> SwitchOnDisabled: Quick stop complete
    OperationEnabled --> FaultReactionActive: fault detected
    FaultReactionActive --> Fault: automatic
    Fault --> SwitchOnDisabled: Fault Reset
```

#### PLCopen Motion Control (IEC 61131-3)

PLCopen defines standard function blocks (`MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveVelocity`, `MC_Stop`, `MC_Halt`, `MC_GearIn`, `MC_CamIn`, `MC_Reset`, and others) operating on an axis reference (`AXIS_REF`).

**Example**

```iecst
PROGRAM MoveAxis
VAR
    Axis1   : AXIS_REF;
    Power   : MC_Power;
    MoveAbs : MC_MoveAbsolute;
    Reset   : MC_Reset;
    bEnable : BOOL;
    bStart  : BOOL;
    bReset  : BOOL;
END_VAR

Power(
    Axis           := Axis1,
    Enable         := bEnable,
    EnablePositive := TRUE,
    EnableNegative := TRUE);

Reset(Axis := Axis1, Execute := bReset);

MoveAbs(
    Axis         := Axis1,
    Execute      := bStart AND Power.Status,
    Position     := 500.0,      // user units, e.g. mm
    Velocity     := 200.0,      // mm/s
    Acceleration := 1000.0,     // mm/s^2
    Deceleration := 1000.0,
    Jerk         := 5000.0,     // mm/s^3
    BufferMode   := MC_Aborting);

// MoveAbs.Done, .Busy, .Active, .CommandAborted, .Error, .ErrorID
```

Parameter sets, error codes, and some inputs differ between vendors, so consult the target platform's library documentation.

---

### Functional Safety

Safe drive functions are defined in **IEC 61800-5-2**:

| Function | Meaning |
| --- | --- |
| STO (Safe Torque Off) | Removes torque-producing energy to the motor |
| SS1 / SS2 (Safe Stop 1/2) | Controlled deceleration, then STO (SS1) or safe hold (SS2) |
| SOS (Safe Operating Stop) | Position held within a monitored window |
| SLS (Safely Limited Speed) | Speed monitored against a limit |
| SDI (Safe Direction) | Motion permitted only in one direction |
| SLP (Safely Limited Position) | Position monitored against limits |
| SBC (Safe Brake Control) | Safe control of holding brake |

Safety performance is quantified by **Performance Level (PL)** per ISO 13849-1 or **Safety Integrity Level (SIL)** per IEC 62061. Vertical axes need brakes and gravity-load consideration. Safety functions must be wired and validated independently of the standard control path.

---

### Worked Example: Axis Sizing

**Example**

A horizontal ball-screw axis carries a 50 kg payload, with screw lead $p = 10$ mm/rev, efficiency $\eta = 0.9$, and a friction force of 20 N. Requirements: maximum speed 0.5 m/s, acceleration 5 m/s², stroke 0.25 m. Assumed component inertias: screw 0.5×10⁻⁴ kg·m², coupling 0.1×10⁻⁴ kg·m², motor 1.5×10⁻⁴ kg·m².

**Step 1: Reflected load inertia**

$$J_{mass} = m\left(\frac{p}{2\pi}\right)^2 = 50\left(\frac{0.01}{2\pi}\right)^2 \approx 1.27\times10^{-4}\ \text{kg·m}^2$$



$$J_L = 1.27\times10^{-4} + 0.5\times10^{-4} + 0.1\times10^{-4} \approx 1.77\times10^{-4}\ \text{kg·m}^2$$

Inertia ratio $J_L/J_m \approx 1.2$.

**Step 2: Shaft speed and acceleration**

$$\omega_{max} = \frac{2\pi v}{p} = \frac{2\pi(0.5)}{0.01} \approx 314\ \text{rad/s}\ (\approx 3000\ \text{rpm})$$



$$\alpha = \frac{2\pi a}{p} = \frac{2\pi(5)}{0.01} \approx 3142\ \text{rad/s}^2$$

**Step 3: Torques**

$$T_{fric} = \frac{F_f\,p}{2\pi\eta} = \frac{20(0.01)}{2\pi(0.9)} \approx 0.035\ \text{N·m}$$



$$T_{acc} = (J_m + J_L)\alpha \approx (3.27\times10^{-4})(3142) \approx 1.03\ \text{N·m}$$



$$T_{peak} \approx T_{acc} + T_{fric} \approx 1.06\ \text{N·m (acceleration)}$$



$$T_{decel} \approx -T_{acc} + T_{fric} \approx -0.99\ \text{N·m}$$

**Step 4: RMS torque over a 1 s cycle**

Cycle: 0.1 s acceleration, 0.4 s cruise at 0.5 m/s, 0.1 s deceleration, 0.4 s dwell. Check: $2(\tfrac{1}{2})(0.5)(0.1)(0.1)\cdot$ distance per ramp is 0.025 m, cruise distance is 0.2 m, so the stroke is 0.25 m.

$$T_{rms} = \sqrt{\frac{(1.06)^2(0.1) + (0.035)^2(0.4) + (0.99)^2(0.1) + 0}{1.0}} \approx 0.46\ \text{N·m}$$

**Step 5: Regenerative energy per deceleration**

$$E = \tfrac{1}{2}(J_m + J_L)\omega_{max}^2 \approx \tfrac{1}{2}(3.27\times10^{-4})(314)^2 \approx 16\ \text{J}$$

**Selection checks**

| Check | Requirement |
| --- | --- |
| Peak torque | Motor peak torque (at bus voltage and speed) above 1.06 N·m, plus margin |
| RMS torque | Continuous torque rating (derated for ambient temperature) above 0.46 N·m |
| Speed | Rated speed above 3000 rpm at the available bus voltage |
| Inertia ratio | Within the manufacturer's guidance (1.2 here) |
| Regeneration | Bus capacitance or braking resistor can absorb about 16 J per stop plus margin |
| Resolution | Encoder resolution adequate for the positioning tolerance |

This calculation ignores viscous friction, gearbox backlash, efficiency effects on acceleration torque, and thermal derating, which a full sizing study would include.

---

### Worked Example: Cascaded Loop Simulation

This Python script simulates a cascaded position/velocity controller with an idealized first-order current loop, velocity and acceleration feedforward, and anti-windup, tracking a trapezoidal profile with a load-torque disturbance.

**Example**

```python
import numpy as np

# ---- Plant parameters (assumed) ----
J     = 2.0e-4      # total inertia, kg*m^2
B     = 1.0e-4      # viscous friction, N*m*s/rad
Kt    = 0.5         # torque constant, N*m/A
Imax  = 10.0        # current limit, A
tau_i = 5.0e-4      # current-loop time constant, s
dt    = 1.0e-4      # simulation step, s

# ---- Controller gains from target bandwidths ----
w_v   = 300.0               # velocity-loop bandwidth, rad/s
Kpv   = w_v * J / Kt        # A per (rad/s)
Kiv   = Kpv * w_v / 5.0     # integral gain
Kpp   = w_v / 5.0           # position-loop gain, 1/s

# ---- Trapezoidal profile generator ----
def trapezoid_profile(dist, vmax, amax):
    t_acc = vmax / amax
    d_acc = 0.5 * amax * t_acc**2
    if 2 * d_acc > dist:                       # triangular
        t_acc = np.sqrt(dist / amax)
        vpk, t_cr = amax * t_acc, 0.0
    else:
        vpk, t_cr = vmax, (dist - 2 * d_acc) / vmax
    T = 2 * t_acc + t_cr

    def f(t):
        if t < 0:
            return 0.0, 0.0, 0.0
        if t < t_acc:
            return 0.5 * amax * t**2, amax * t, amax
        if t < t_acc + t_cr:
            tc = t - t_acc
            return 0.5 * amax * t_acc**2 + vpk * tc, vpk, 0.0
        if t < T:
            td = t - t_acc - t_cr
            p = 0.5 * amax * t_acc**2 + vpk * t_cr + vpk * td - 0.5 * amax * td**2
            return p, vpk - amax * td, -amax
        return dist, 0.0, 0.0
    return f, T

profile, T = trapezoid_profile(dist=2*np.pi*5,     # 5 revolutions
                               vmax=2*np.pi*20,    # 20 rev/s
                               amax=2*np.pi*100)   # 100 rev/s^2

# ---- Simulation ----
theta = omega = i_act = integ = 0.0
max_err = 0.0
steps = int((T + 0.3) / dt)

for k in range(steps):
    t = k * dt
    p_ref, v_ref, a_ref = profile(t)

    e       = p_ref - theta
    v_cmd   = Kpp * e + v_ref                      # P loop + velocity feedforward
    ev      = v_cmd - omega
    i_unsat = Kpv * ev + integ + (J / Kt) * a_ref  # PI + acceleration feedforward
    i_cmd   = float(np.clip(i_unsat, -Imax, Imax))
    if abs(i_unsat) < Imax:                        # anti-windup: integrate only when unsaturated
        integ += Kiv * ev * dt

    i_act += dt / tau_i * (i_cmd - i_act)          # first-order current loop
    T_e    = Kt * i_act
    T_load = 0.05 if t > 0.5 * T else 0.0          # step load disturbance
    omega += (T_e - B * omega - T_load) / J * dt
    theta += omega * dt

    if t < T:
        max_err = max(max_err, abs(e))

print(f"Move time T = {T:.3f} s")
print(f"Peak tracking error during move = {max_err:.5f} rad")
print(f"Final position error = {(profile(T)[0] - theta):.6f} rad")
```

**Output**

Exact figures depend on the parameters above. Qualitatively, the script is expected to print a move time of roughly 0.4 s, a small peak tracking error during the move (a fraction of a milliradian to a few milliradians), and a final error that settles near zero after the load disturbance, because the integral term rejects the constant load torque [Inference: values not benchmarked]. Setting the feedforward terms to zero increases the peak error noticeably, which demonstrates their value.

---

### Commissioning and Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| High-pitched whine or buzz | Resonance excited, gains too high, noisy feedback | Lower velocity gain, add notch filter, check grounding and shielding |
| Low-frequency hunting at standstill | Excess integral gain, stick-slip friction, backlash | Reduce $K_{iv}$, add friction compensation, use dual-loop |
| Following-error fault during acceleration | Torque or current limit too low, wrong inertia, weak feedforward | Resize motor, reduce acceleration, tune feedforward |
| Overshoot at end of move | Position gain too high, insufficient damping | Reduce $K_{pp}$, use S-curve profile |
| Position drift or lost counts | Encoder noise (EMI), loose coupling, stepper step loss | Check shielding, retighten coupling, move to closed loop |
| Motor or drive overheating | RMS torque above continuous rating, poor cooling | Re-run sizing, lower duty, improve cooling |
| Vibration only at certain speeds | Mechanical resonance, gear mesh, cogging | Notch filter, avoid dwell speeds, adjust mechanics |
| Position error after reversal | Backlash or belt stretch | Load-side encoder, preload |

**Key metrics to record:** step response (rise time, overshoot, settling time), following error during a reference move, frequency response (Bode plot) of the velocity loop, torque ripple, and thermal steady state.

---

### CPS and Industry 4.0 Integration

- **Digital twins:** A model of the axis (inertia, friction, stiffness, drive dynamics) enables virtual commissioning, controller tuning before hardware exists, and what-if analysis of throughput changes.
- **Condition monitoring and predictive maintenance:** Drives expose motor current, torque, following error, temperature, and vibration. Trends in friction torque, backlash, resonance frequency, and torque ripple can indicate bearing wear, lubrication loss, belt tension change, or coupling looseness.
- **Edge analytics:** High-rate drive data is processed locally for anomaly detection, and summarized data is published upstream, since streaming raw data to the cloud is rarely practical.
- **Standardized data access:** OPC UA (and MQTT for lightweight telemetry) exposes axis state and diagnostics to MES, SCADA, and cloud platforms. OPC UA information models for machinery and motion are evolving, so check current companion specifications for the target platform [Unverified: coverage and maturity vary].
- **Converged networking:** TSN aims to carry deterministic motion traffic and IT traffic on the same Ethernet infrastructure.
- **Adaptive and learning control:** Auto-tuning, inertia estimation, vibration suppression, and iterative learning control adapt to payload and wear changes. AI-assisted tuning is an active development area [Speculation: benefits depend on application and validation].
- **Cybersecurity:** Networked drives enlarge the attack surface. Segmentation, authenticated access to drive parameters, signed firmware, and monitoring of parameter-change events are standard practice (see IEC 62443).

---

### Best Practices

**Key Points**

- Size from the load profile: verify peak torque, RMS torque, speed, bus voltage, regeneration, and inertia ratio together.
- Match motor and load inertia reasonably, via gear ratio where needed.
- Maximize mechanical stiffness first, because control cannot fully compensate for a compliant structure.
- Tune inside-out: current, then velocity, then position, then feedforward.
- Use jerk-limited profiles where vibration or settling time matters.
- Place feedback where the performance requirement is, using load-side measurement for accuracy and motor-side measurement for loop stability.
- Plan EMC and grounding at design time, since poor shielding mimics control problems.
- Implement safety functions per IEC 61800-5-2 and validate them independently.
- Use cyclic synchronous modes and distributed clocks for multi-axis coordination on real-time networks.
- Log drive diagnostics continuously, because they provide the data for predictive maintenance.

---

**Conclusion**

Motion control combines electrical, mechanical, control, and networking disciplines into a single closed-loop system. Performance depends on the whole chain, from trajectory generator through network, drive, motor, transmission, and load, and on how well feedback and feedforward are matched to the physical dynamics. In Industry 4.0 settings, the same axes also act as data sources and actuators within a larger CPS, which makes diagnostics, interoperability, and safety first-class design concerns alongside accuracy and speed.

**Related Topics**

- Servo motor sizing and thermal modeling
- Field-Oriented Control implementation and sensorless estimation
- Frequency-domain loop shaping, notch filter design, and active vibration suppression
- Robot kinematics, dynamics, and path planning
- CNC interpolation, look-ahead, and jerk-limited planning
- Electronic gearing, cam design, and flying shear applications
- EtherCAT, PROFINET IRT, and TSN configuration
- PLCopen Motion Control and CiA 402 programming
- Functional safety for drives (IEC 61800-5-2, ISO 13849-1)
- Predictive maintenance and digital twins for motion systems