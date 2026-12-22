## Proportional and Servo Valves


### Overview and Purpose

**Proportional valves** and **servo valves** are electrically modulated hydraulic (and pneumatic) control valves whose output flow or pressure is continuously proportional to an electrical command signal. Unlike an on/off solenoid directional valve, which only shifts between discrete spool positions, these valves position the spool anywhere within its stroke. This enables:

- **Variable actuator speed** (flow control) with programmable acceleration and deceleration ramps.
- **Variable force or torque** (pressure control).
- **Closed-loop position, velocity, and force control** when combined with feedback sensors.

The PLC (or a dedicated motion or hydraulic controller) generates an analog or fieldbus command. A valve amplifier (driver card) converts it into a coil current and, in most modern valves, closes an internal spool-position loop with an LVDT.

**Key Points**

- A proportional valve is a *flow or pressure modulating* device, and a servo valve is a *high-dynamic-response* precision device. The boundary between the two has blurred with modern high-response proportional valves.
- Flow through the valve depends on both the spool opening and the **pressure drop** across the metering edges, so load changes can alter flow unless compensated.
- Servo valves generally require much cleaner fluid than standard proportional valves, because small orifices and tight clearances are sensitive to contamination.
- Valve command and enable signals must default to a safe state on PLC fault, power loss, or wire break.

---

### Fundamental Principles

#### Orifice Flow Equation

Flow through a metering edge follows the turbulent orifice equation:

$$Q = C_d\, A(x)\,\sqrt{\frac{2\,\Delta p}{\rho}}$$

where $Q$ is volumetric flow, $C_d$ is the discharge coefficient (typically around 0.6 to 0.7 for sharp-edged orifices), $A(x)$ is the opening area as a function of spool position $x$, $\Delta p$ is the pressure drop across the edge, and $\rho$ is the fluid density.

For catalog-style units (flow in L/min, pressure drop in bar), valve flow scales with the square root of pressure drop relative to a rated condition:

$$Q = Q_N \cdot \frac{u}{u_{max}} \cdot \sqrt{\frac{\Delta p}{\Delta p_N}}$$

where $Q_N$ is the nominal flow at nominal pressure drop $\Delta p_N$ (commonly 5 bar per land or 10 bar per valve, depending on manufacturer), and $u/u_{max}$ is the normalized command. Always check the manufacturer's definition of $\Delta p_N$ (per edge, or total across P to A and B to T).

**Example**

A valve is rated 40 L/min at $\Delta p_N = 35$ bar total (across both metering edges) at 100% command. If the actual total drop is 20 bar and the command is 60%:

$$Q = 40 \times 0.6 \times \sqrt{\frac{20}{35}} \approx 24 \times 0.756 \approx 18.1\ \text{L/min}$$

**Output**

| Condition | Flow |
| --- | --- |
| Rated (100% command, 35 bar) | 40 L/min |
| 60% command, 35 bar | 24 L/min |
| 60% command, 20 bar | approx. 18.1 L/min |

This illustrates why load pressure variation changes speed, and why pressure compensation is used where constant flow is required.

#### Pressure Drop Allocation in an Actuator Circuit

For a cylinder driven by a 4-way valve, the supply pressure $p_s$ is divided among the valve edges and the load:

$$p_s = \Delta p_{P\to A} + p_L + \Delta p_{B\to T}$$

where $p_L$ is the load pressure (difference between actuator chamber pressures). A common design guideline is to allocate roughly one-third of the supply pressure to the valve and two-thirds to the load for good controllability, which maximizes power transfer. This is a rule of thumb, and optimal allocation depends on the duty cycle and the loop requirements.

#### Valve Gain Characteristics

- **Flow gain:** $K_q = \partial Q / \partial u$ (slope of flow versus command).
- **Pressure gain:** $K_p = \partial p_L / \partial u$ at zero flow (a high value gives stiffness).
- **Flow-pressure coefficient:** $K_c = -\partial Q / \partial p_L$ (leakage and damping behavior).

The **spool lap condition** shapes these gains near null:

| Spool Lap | Description | Effect |
| --- | --- | --- |
| Overlapped (positive lap) | Spool lands wider than ports | Deadband near center; low leakage |
| Zero lapped (critical center) | Land width equals port width | Linear flow gain; small leakage; typical of servo valves |
| Underlapped (negative lap) | Lands narrower than ports | Continuous leakage at null; high pressure gain; faster dynamics |

---

### Proportional Valves

#### Operating Principle

A **proportional solenoid** produces a force proportional to coil current over its working stroke, with an almost flat force-stroke characteristic. The force acts against a centering spring, so spool displacement is proportional to current:

$$x \approx \frac{F_{sol}}{k_s} \propto I$$

where $k_s$ is the spring rate. Two main architectures exist:

| Architecture | Description | Features |
| --- | --- | --- |
| **Direct-operated** | Solenoid(s) move the main spool directly | Compact; limited to low flow (typically up to about 40 to 80 L/min depending on size) due to flow forces |
| **Pilot-operated (two-stage)** | A small proportional pilot valve positions the main spool via hydraulic pressure | Higher flow capacity (hundreds of L/min or more); needs pilot pressure supply |

**Position feedback:** Many valves include an LVDT (Linear Variable Differential Transformer) on the spool, and the on-board electronics close a spool-position loop. This reduces hysteresis (often to under 1% of full scale, depending on the model) and improves repeatability.

#### Types of Proportional Valves

| Type | Function | Typical Application |
| --- | --- | --- |
| Proportional directional valve | Controls direction and flow | Cylinder and motor speed control |
| Proportional pressure relief valve | Electrically adjustable relief setting | Variable system pressure, force control |
| Proportional pressure reducing valve | Electrically adjustable reduced pressure | Clamp force control |
| Proportional flow control valve | Regulates flow, usually pressure-compensated | Constant speed independent of load |
| Proportional cartridge valve | Compact, manifold-mounted | Large flows, integrated blocks |
| Proportional pump controller | Controls swash plate angle or pressure | Variable-displacement pump control |

#### Common Spool Configurations

- **4/3 proportional directional valve** with symmetrical metering (equal flow in both directions) for double-rod cylinders and motors.
- **Asymmetrical (e.g., 2:1) spools** for single-rod cylinders, which compensate for the area ratio so that extension and retraction speeds are better matched.
- **Fail-safe spool positions:** spring-centered (all ports blocked, tandem, or float) or fail to an end position, selected according to the safe state of the machine.

---

### Servo Valves

#### Operating Principle

A **servo valve** is a high-performance valve with very fast response, high resolution, and low hysteresis. Two classic architectures:

**Nozzle-flapper servo valve (two-stage, torque motor)**

1. A torque motor deflects an armature and flapper between two nozzles in response to current.
2. The flapper creates a pressure differential across the ends of the main spool.
3. The spool moves until the feedback wire or spring generates a restoring torque that balances the torque motor, so spool position is proportional to input current.

**Jet-pipe servo valve**

- A jet pipe directs a stream of oil toward two receiver ports. Jet deflection produces a differential pressure that positions the spool. The larger orifices tolerate contamination somewhat better than a nozzle-flapper design, and a jet-pipe valve fails to a centered, neutral condition in some designs.

**Direct-drive servo valve (DDV)**

- A linear force motor drives the spool directly with an electronic LVDT feedback loop, without a pilot stage. This eliminates pilot leakage and the need for a minimum pilot pressure, and is common in high-performance electrohydraulic axes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="2">
<title>Two-Stage Servo Valve Block Structure (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Two-Stage Servo Valve Block Structure (svg_diagram)</text>
</g>
<rect x="30" y="150" width="120" height="60" />
<line x1="150" y1="180" x2="210" y2="180" marker-end="url(#arrs)" />
<rect x="215" y="140" width="150" height="80" />
<line x1="365" y1="180" x2="425" y2="180" marker-end="url(#arrs)" />
<rect x="430" y="140" width="150" height="80" />
<line x1="580" y1="180" x2="640" y2="180" marker-end="url(#arrs)" />
<rect x="645" y="150" width="125" height="60" />
<polyline points="505,220 505,290 290,290 290,224" marker-end="url(#arrs)" stroke-dasharray="5,4" />
<polyline points="705,150 705,90 90,90 90,146" marker-end="url(#arrs)" stroke-dasharray="5,4" />
<polyline points="505,140 505,110 705,110" stroke-width="1" stroke-dasharray="2,3" />
<g fill="currentColor" stroke="none">
<text x="90" y="178" text-anchor="middle">Input current</text>
<text x="90" y="196" text-anchor="middle">(command)</text>
<text x="290" y="174" text-anchor="middle">Torque motor</text>
<text x="290" y="192" text-anchor="middle">and pilot stage</text>
<text x="505" y="174" text-anchor="middle">Main spool</text>
<text x="505" y="192" text-anchor="middle">(second stage)</text>
<text x="707" y="178" text-anchor="middle">Flow to</text>
<text x="707" y="196" text-anchor="middle">actuator</text>
<text x="400" y="310" text-anchor="middle" font-size="11">Mechanical feedback (wire or spring) returns spool position to the torque motor</text>
<text x="400" y="82" text-anchor="middle" font-size="11">Outer loop: PLC or controller closes position, velocity, or force loop</text>
</g>
</svg>

#### Servo vs. Proportional Comparison

| Attribute | Standard Proportional | High-Response Proportional | Servo Valve |
| --- | --- | --- | --- |
| Typical bandwidth (-3 dB, at +/-25% input) | A few Hz to tens of Hz | Roughly 50 to 150 Hz | Roughly 100 to several hundred Hz |
| Hysteresis | Often 1 to 5% without LVDT | Typically under 1% | Typically under 0.5% |
| Null leakage | Low to moderate | Moderate | Higher (continuous null flow) |
| Contamination sensitivity | Moderate | Moderate to high | High (very clean fluid needed) |
| Typical recommended cleanliness | Around ISO 4406 18/16/13 | Around 17/15/12 to 16/14/11 | Around 16/14/11 or cleaner (nozzle-flapper often cleaner) |
| Relative cost | Low | Medium | High |
| Typical applications | Speed ramps, press force | Injection molding, positioning | Flight simulators, testing machines, high-precision motion |

All values vary significantly with manufacturer and model, so consult the datasheet.

---

### Valve Electronics and Command Signals

#### Amplifier (Driver) Functions

A valve amplifier, which is either an external card or on-board electronics (OBE), typically provides:

- **Current regulation** of the solenoid coil, to compensate for coil resistance changes with temperature.
- **PWM drive** with a **dither** signal (a small high-frequency oscillation, commonly in the range of about 60 to 400 Hz) to reduce stiction and hysteresis.
- **Ramp generation** (adjustable up and down times).
- **Deadband compensation (jump)** to skip the overlap region.
- **Gain and offset (zero) adjustment**, and sometimes characteristic curve linearization.
- **Spool position control** (with LVDT), and enable input and fault output.
- **Cable-break detection** and monitoring output.

#### Command Signal Types

| Signal | Typical Range | Notes |
| --- | --- | --- |
| Voltage | 0 to 10 V, or ±10 V (bipolar) | Susceptible to noise; keep cable shielded |
| Current | 4 to 20 mA, or ±10 mA/±20 mA | Better noise immunity; 4 mA can serve as a wire-break indicator |
| Fieldbus | IO-Link, PROFINET, EtherCAT, CANopen, CC-Link IE, and others | Allows parameterization and diagnostics through the network |
| Enable | 24 V DC digital | Valve active only when enabled |

The **spool position feedback** (often ±10 V or 4–20 mA) can be wired back to a PLC analog input for diagnostics or closed-loop spool monitoring.

#### Analog Scaling of Command

The PLC works with normalized values (for example, -100.0% to +100.0%) converted to a raw analog output count. For a ±10 V output module with a range of ±27648 counts (typical of Siemens-style modules, so confirm in the vendor documentation):

$$Raw = \frac{u_{\%}}{100} \times 27648$$

| Command (%) | Voltage | Raw Output |
| --- | --- | --- |
| +100 | +10 V | 27648 |
| +50 | +5 V | 13824 |
| 0 | 0 V | 0 |
| -50 | -5 V | -13824 |
| -100 | -10 V | -27648 |

For a 4–20 mA command, 12 mA typically represents the null (zero-flow) point on a valve with a 4–20 mA bipolar-equivalent mapping. Confirm with the valve datasheet, because some valves use a different mapping.

---

### Fundamental Control Loop Architecture

```mermaid
flowchart LR
    SP["PLC setpoint (position, velocity, or force)"] --> SUM(("Sum"))
    FB["Feedback sensor value"] --> SUM
    SUM --> CTRL["PLC controller (P, PI, PID plus feed-forward)"]
    CTRL --> CMP["Deadband compensation, limiter, and ramp"]
    CMP --> AO["PLC analog output or fieldbus"]
    AO --> AMP["Valve amplifier and spool loop"]
    AMP --> VALVE["Proportional or servo valve"]
    VALVE --> ACT["Cylinder or motor with load"]
    ACT --> SENS["Position, pressure, or speed sensor"]
    SENS --> FB
```

#### Modes of Control

| Mode | Feedback | Typical Use |
| --- | --- | --- |
| Open-loop speed (ramped) | None or spool LVDT only | Simple speed and acceleration control |
| Closed-loop position | Linear transducer, encoder | Positioning, tracking |
| Closed-loop velocity | Derived from position or tachometer | Constant-speed processes |
| Closed-loop pressure or force | Pressure transmitter or load cell | Pressing, clamping, tension |
| Pressure/flow (p/Q) control | Pump and valve pressure, flow | Injection molding, presses |
| Cascade or override control | Multiple (position with pressure limit) | Position control with force limiting |

---

### Controller Design for Electrohydraulic Axes

#### Integrating Behavior

A valve-controlled cylinder behaves approximately as an integrator from valve command to position, because the valve sets velocity:

$$G_{plant}(s) \approx \frac{K_v}{s}\cdot\frac{\omega_h^2}{s^2 + 2\zeta_h\omega_h s + \omega_h^2}$$

where $K_v$ is the velocity gain (m/s per unit command), $\omega_h$ is the hydraulic natural frequency, and $\zeta_h$ is the hydraulic damping ratio (usually low, roughly 0.1 to 0.3 for typical industrial systems, so [Inference] damping varies widely with leakage and friction).

Hydraulic natural frequency for a double-acting cylinder at mid-stroke:

$$\omega_h = \sqrt{\frac{4\,\beta\,A^2}{V_t\,m}}$$

with $\beta$ the effective bulk modulus, $A$ the piston area, $V_t$ the total trapped fluid volume, and $m$ the load mass.

#### Practical Tuning Guidance

- **Proportional gain $K_p$ dominates position loops.** The loop gain (velocity-error constant) is $K_{v,loop}=K_p K_v$ and the achievable bandwidth is limited by $\omega_h$. A common design guideline is to keep the open-loop crossover frequency below roughly one-third to one-half of $\omega_h$ (and to keep gain margin above about 6 dB), though exact limits depend on the system.
- **Integral action** removes steady-state error caused by valve offset and leakage, but reduces stability margin. Use it sparingly and with anti-windup.
- **Derivative action** is typically avoided because of sensor noise, and pressure or acceleration feedback is used instead to add damping.
- **Velocity and acceleration feed-forward** greatly improve tracking, because the plant is mostly an integrator:

$$u_{ff}(t) = \frac{1}{K_v}\,\dot{x}_{ref}(t)$$

- **Pressure (dynamic) feedback** or differential-pressure feedback can damp the hydraulic resonance, and is a common technique for heavy-inertia axes.
- **Nonlinear gain compensation** can offset the square-root dependence of flow on $\Delta p$ and the asymmetry between extension and retraction in single-rod cylinders.

**Example**

Compute the achievable position loop gain for a cylinder with $\omega_h = 400$ rad/s (about 64 Hz). If the design guideline is a crossover of one-third of $\omega_h$:

$$\omega_c \approx \frac{400}{3} \approx 133\ \text{rad/s}$$

For a position loop dominated by an integrator and proportional gain, crossover is approximately $\omega_c \approx K_p K_v$, so:

$$K_p K_v \approx 133\ \text{s}^{-1}$$

If the valve velocity gain is $K_v = 0.5$ (m/s per unit command, for a normalized command of ±1) and position error is in meters, then $K_p \approx 267$ (command units per meter). That means 1 mm of error produces 0.267 (26.7%) of full valve command. This is only a starting point and is subject to final tuning with gain margin checks.

**Output**

| Parameter | Value |
| --- | --- |
| Hydraulic natural frequency | 400 rad/s (about 64 Hz) |
| Target crossover | approx. 133 rad/s (about 21 Hz) |
| Initial proportional gain | approx. 267 command units per m |
| Command at 1 mm error | approx. 26.7% |

#### Deadband and Null Compensation

If the valve spool has overlap, add a *jump* to the command to bypass the deadband:

$$u_{out} = \begin{cases} u + u_{jump} & u > 0 \\ 0 & u = 0 \\ u - u_{jump} & u < 0 \end{cases}$$

where $u_{jump}$ is the deadband width in normalized units. Many amplifiers perform this internally, and it should not be applied twice. Also, excessive compensation can cause limit-cycle oscillation (hunting) near the setpoint.

---

### Pneumatic Proportional and Servo Valves

Proportional control is also used in pneumatics, which is part of this chapter's scope.

| Type | Description | Applications |
| --- | --- | --- |
| Proportional pressure regulator (electro-pneumatic) | Outputs pressure proportional to a 0–10 V or 4–20 mA command; internal pressure sensor closes a loop | Variable clamp force, web tension, pressure profiling |
| Proportional flow valve | Controls flow with a spool or poppet position | Speed control of pneumatic cylinders |
| Pneumatic servo valve | Fast closed-loop air servo, often with position feedback | Positioning with pneumatic cylinders |

**Pneumatic differences relative to hydraulics:**

- Air is highly compressible, so natural frequencies are far lower, and response is slower.
- Choked (sonic) flow occurs when the pressure ratio exceeds about 0.528 (for air), which makes flow depend on upstream pressure only.
- Stick-slip friction and low stiffness make pneumatic positioning harder, so higher-quality seals and tuned feedback are common.

Flow through a pneumatic valve is often specified by the **flow coefficient** (Cv, Kv, or sonic conductance C and critical pressure ratio b under ISO 6358). Use the manufacturer's data to size valves.

---

### PLC Hardware and Programming Considerations

#### Typical I/O List

| Signal | Type | Device | Notes |
| --- | --- | --- | --- |
| Valve command | AO | ±10 V or 4–20 mA | Dedicated analog output, ideally isolated |
| Valve enable | DO | 24 V DC | Interlocked with safe state |
| Valve ready/fault | DI | Amplifier diagnostic | Monitored; trips the sequence |
| Spool position monitor | AI | LVDT output | Compared to the command for fault detection |
| Actuator position | AI / SSI / IO-Link / fieldbus | Magnetostrictive or encoder | Closed-loop feedback |
| Pressure A and B | AI | 4–20 mA transmitters | Force estimate and pressure limit |
| Supply pressure OK | DI/AI | HPU permissive | Enable condition |
| Pilot pressure OK | DI | Pressure switch | For two-stage valves needing external pilot pressure |

#### Execution Timing

- Closed-loop control should run in a **fixed-interval, high-priority task** (commonly 1 to 5 ms), or inside a dedicated motion/hydraulic control module or technology object, rather than in the free-running main cycle. A variable cycle time degrades the derivative, integral, and ramp calculations.
- Make sure analog input conversion time, module update time, bus cycle time, and the program cycle together are well below the closed-loop time constant. [Inference] A common rule of thumb is a sample rate at least 10 to 20 times the intended loop bandwidth.
- Use isochronous or synchronized I/O (for example PROFINET IRT or EtherCAT distributed clocks) for multi-axis synchronized motion.

#### Safety Interlocks

- The **valve enable** should drop immediately on emergency stop, loss of hydraulic permissive, sensor fault, or watchdog timeout.
- Define the fail-safe position of the valve (spring-centered, all ports blocked, or float) according to the machine's risk assessment, and add load-holding valves where needed.
- Do not rely on a standard PLC and a proportional valve alone as a safety function. Safety-rated components and logic are required for functions such as safe stop and safe limited speed (see ISO 13849-1 and ISO 4413).

---

### Structured Text Example: Proportional Valve Position Controller

**Example**

The following function block implements a closed-loop position controller with a profile ramp, velocity feed-forward, deadband compensation, output limiting, anti-windup, sensor validation, following-error supervision, and enable logic. It is intended to be called from a fixed-interval cyclic task, and syntax can vary between vendors. All gains and limits are illustrative.

```pascal
FUNCTION_BLOCK FB_PropPosCtrl
VAR_INPUT
    xEnable        : BOOL;     // axis enable (permissives satisfied)
    rSetpoint_mm   : REAL;     // target position
    rActual_mm     : REAL;     // measured position (scaled)
    xSensorValid   : BOOL;     // result of range/plausibility check
    xReset         : BOOL;
    tCycle         : REAL := 0.005;   // task cycle in seconds (match the task interval)
END_VAR

VAR_OUTPUT
    rCmd_pct       : REAL;     // valve command, -100.0 .. +100.0 %
    xValveEnable   : BOOL;
    xInPosition    : BOOL;
    xFault         : BOOL;
    wFaultCode     : WORD;
    rRefPos_mm     : REAL;     // profiled reference position
    rFollowErr_mm  : REAL;
END_VAR

VAR
    // ---- Parameters (illustrative) ----
    rKp            : REAL := 0.8;     // %command per mm
    rKi            : REAL := 0.2;     // %command per (mm*s)
    rKvff          : REAL := 0.05;    // %command per (mm/s) feed-forward
    rVmax_mmps     : REAL := 200.0;   // max profile speed
    rAmax_mmps2    : REAL := 1000.0;  // max profile acceleration
    rJump_pct      : REAL := 4.0;     // deadband compensation
    rCmdMax_pct    : REAL := 100.0;
    rInPosBand_mm  : REAL := 0.2;
    rFollowErrMax  : REAL := 15.0;
    rIntMax_pct    : REAL := 20.0;

    // ---- Internal ----
    rRefVel_mmps   : REAL;
    rErr_mm        : REAL;
    rIntegral_pct  : REAL;
    rCmdRaw_pct    : REAL;
    rVelStop_mmps  : REAL;
    rDistToGo_mm   : REAL;
    rVelAllowed    : REAL;
    tonFollow      : TON;
    rtReset        : R_TRIG;
    xSaturated     : BOOL;
END_VAR

rtReset(CLK := xReset);

IF NOT xEnable OR NOT xSensorValid THEN
    // Disabled: hold profile at actual position, clear integrator, drop valve enable
    rRefPos_mm    := rActual_mm;
    rRefVel_mmps  := 0.0;
    rIntegral_pct := 0.0;
    rCmd_pct      := 0.0;
    xValveEnable  := FALSE;
    xInPosition   := FALSE;
    IF xEnable AND NOT xSensorValid THEN
        xFault := TRUE;
        wFaultCode := 16#0100;        // sensor invalid
    END_IF;
ELSIF xFault THEN
    rCmd_pct     := 0.0;
    xValveEnable := FALSE;
    IF rtReset.Q THEN
        xFault := FALSE;
        wFaultCode := 16#0000;
        rRefPos_mm := rActual_mm;
        rRefVel_mmps := 0.0;
        rIntegral_pct := 0.0;
    END_IF;
ELSE
    // ---- 1. Trapezoidal profile with braking-distance limiting ----
    rDistToGo_mm := rSetpoint_mm - rRefPos_mm;
    // Maximum speed that still allows stopping at the target: v = sqrt(2*a*d)
    rVelAllowed := SQRT(2.0 * rAmax_mmps2 * ABS(rDistToGo_mm));
    IF rVelAllowed > rVmax_mmps THEN
        rVelAllowed := rVmax_mmps;
    END_IF;
    IF rDistToGo_mm < 0.0 THEN
        rVelAllowed := -rVelAllowed;
    END_IF;

    // Accelerate (or decelerate) the reference velocity toward rVelAllowed
    IF rRefVel_mmps < rVelAllowed THEN
        rRefVel_mmps := MIN(rRefVel_mmps + rAmax_mmps2 * tCycle, rVelAllowed);
    ELSIF rRefVel_mmps > rVelAllowed THEN
        rRefVel_mmps := MAX(rRefVel_mmps - rAmax_mmps2 * tCycle, rVelAllowed);
    END_IF;
    rRefPos_mm := rRefPos_mm + rRefVel_mmps * tCycle;

    // Snap to target when within one step to avoid chatter
    IF ABS(rSetpoint_mm - rRefPos_mm) < ABS(rRefVel_mmps * tCycle) AND ABS(rRefVel_mmps) < (rAmax_mmps2 * tCycle * 2.0) THEN
        rRefPos_mm   := rSetpoint_mm;
        rRefVel_mmps := 0.0;
    END_IF;

    // ---- 2. Control law: P + I (with anti-windup) + velocity feed-forward ----
    rErr_mm := rRefPos_mm - rActual_mm;
    rFollowErr_mm := rErr_mm;

    IF NOT xSaturated THEN
        rIntegral_pct := rIntegral_pct + rKi * rErr_mm * tCycle;
        rIntegral_pct := LIMIT(-rIntMax_pct, rIntegral_pct, rIntMax_pct);
    END_IF;

    rCmdRaw_pct := rKp * rErr_mm + rIntegral_pct + rKvff * rRefVel_mmps;

    // ---- 3. Deadband (valve overlap) compensation ----
    IF rCmdRaw_pct > 0.0 THEN
        rCmdRaw_pct := rCmdRaw_pct + rJump_pct;
    ELSIF rCmdRaw_pct < 0.0 THEN
        rCmdRaw_pct := rCmdRaw_pct - rJump_pct;
    END_IF;

    // ---- 4. Output limiting and saturation flag ----
    xSaturated := (ABS(rCmdRaw_pct) >= rCmdMax_pct);
    rCmd_pct   := LIMIT(-rCmdMax_pct, rCmdRaw_pct, rCmdMax_pct);

    // ---- 5. In-position and supervision ----
    xInPosition := (ABS(rSetpoint_mm - rActual_mm) <= rInPosBand_mm) AND (rRefVel_mmps = 0.0);
    tonFollow(IN := ABS(rErr_mm) > rFollowErrMax, PT := T#300MS);
    IF tonFollow.Q THEN
        xFault := TRUE;
        wFaultCode := 16#0200;        // following error
        rCmd_pct := 0.0;
        xValveEnable := FALSE;
    ELSE
        xValveEnable := TRUE;
    END_IF;
END_IF;

END_FUNCTION_BLOCK
```

**Output** (illustrative behavior for a 100 mm step command at 200 mm/s max speed and 1000 mm/s² max acceleration)

| Phase | Reference Velocity | Valve Command |
| --- | --- | --- |
| Acceleration (0 to 0.2 s) | 0 to 200 mm/s | Rises with feed-forward and error |
| Constant speed | 200 mm/s | Approx. feed-forward plus a small P term |
| Deceleration | 200 to 0 mm/s | Falls to zero; may go slightly negative |
| In position | 0 mm/s | Approaches zero, with small integral holding term |

Here the trapezoid reaches full speed over $v/a = 0.2$ s (covering 20 mm), and the speed-limited braking distance is also 20 mm, so the cruise segment covers about 60 mm. Actual behavior depends on the plant dynamics and tuning, and requires commissioning verification.

#### Open-Loop Ramp Example (Speed Control)

For simple speed control without closed-loop feedback, a command ramp prevents hydraulic shock:

```pascal
FUNCTION_BLOCK FB_CmdRamp
VAR_INPUT
    rTarget_pct : REAL;          // desired command, -100..+100
    rUpRate     : REAL := 50.0;  // % per second
    rDownRate   : REAL := 80.0;  // % per second
    tCycle      : REAL := 0.01;  // seconds
    xEnable     : BOOL;
END_VAR
VAR_OUTPUT
    rOut_pct    : REAL;
END_VAR
VAR
    rStep : REAL;
END_VAR

IF NOT xEnable THEN
    rOut_pct := 0.0;
ELSE
    // Use the larger rate when moving toward zero, the smaller when moving away
    IF ABS(rTarget_pct) >= ABS(rOut_pct) AND (rTarget_pct * rOut_pct >= 0.0) THEN
        rStep := rUpRate * tCycle;
    ELSE
        rStep := rDownRate * tCycle;
    END_IF;

    IF rTarget_pct > rOut_pct THEN
        rOut_pct := MIN(rOut_pct + rStep, rTarget_pct);
    ELSIF rTarget_pct < rOut_pct THEN
        rOut_pct := MAX(rOut_pct - rStep, rTarget_pct);
    END_IF;
END_IF;

END_FUNCTION_BLOCK
```

---

### Sizing and Selection

#### Selection Procedure

1. **Define the load cycle:** required force or torque, speed, stroke, and acceleration.
2. **Determine the actuator size** (cylinder bore, or motor displacement) from force and pressure.
3. **Calculate the required peak flow:** $Q = A \cdot v$ (convert units carefully).
4. **Allocate pressure drop** (roughly one-third of supply pressure across the valve as a starting point).
5. **Choose the valve nominal flow** with a margin (commonly 10 to 30%) above the peak requirement, using the manufacturer's flow characteristic (the $Q \propto \sqrt{\Delta p}$ relationship).
6. **Check the dynamic requirement:** valve bandwidth should be a few times higher than the desired loop bandwidth (commonly 3 to 5 times is cited as a rule of thumb).
7. **Verify cleanliness and filtration** needs, and the pilot pressure and flow requirement for two-stage valves.
8. **Select the spool type and failure state** (lap, symmetrical or asymmetrical, fail-safe position).
9. **Select the electronics:** analog or fieldbus interface, supply voltage, command signal, and enable logic.

**Example**

A cylinder (bore 80 mm, rod 45 mm) must extend at 0.30 m/s. Supply pressure is 210 bar, load pressure during motion is about 130 bar, and the valve is allocated the remaining drop.

Cap-side area:

$$A_{cap} = \frac{\pi \times 8^2}{4} \approx 50.3\ \text{cm}^2$$

Required flow:

$$Q = 6 \times A \times v = 6 \times 50.3 \times 0.30 \approx 90.5\ \text{L/min}$$

Available pressure drop (ignoring line losses and rod-side back pressure for simplicity): $210 - 130 = 80$ bar, so the total drop across both metering edges is about 80 bar.

Convert to a rated-condition basis. If the manufacturer's rating is $Q_N$ at $\Delta p_N=35$ bar (total):

$$Q_N = Q \cdot \sqrt{\frac{\Delta p_N}{\Delta p}} = 90.5 \times \sqrt{\frac{35}{80}} \approx 90.5 \times 0.661 \approx 59.9\ \text{L/min}$$

With a 20% margin: $Q_N \approx 72\ \text{L/min}$, so a valve with a nominal flow of 80 L/min at 35 bar would be a reasonable candidate (subject to the actual rating basis and the rod-side metering, which in a single-rod cylinder carries a different flow).

**Output**

| Step | Result |
| --- | --- |
| Required extend flow | approx. 90.5 L/min |
| Available valve drop | approx. 80 bar |
| Equivalent nominal flow at 35 bar | approx. 60 L/min |
| With 20% margin | approx. 72 L/min |
| Candidate valve | 80 L/min nominal at 35 bar (verify datasheet basis) |

Note that during retraction the rod-side flow is smaller, but during extension the rod-side return flow through the B-to-T edge is $Q \times (A_{rod}/A_{cap})$. Here $A_{rod} = \pi(8^2-4.5^2)/4 \approx 34.4$ cm², so the return flow is about 61.9 L/min. An asymmetrical spool or a careful check of the return edge is therefore recommended.

---

### Fluid, Filtration, and Installation

- **Cleanliness:** follow the valve manufacturer's ISO 4406 / NAS 1638 (or SAE AS4059) requirements. Servo valves are especially sensitive, and silting (gradual deposit of fine particles) can raise hysteresis and null shift. Use fine pressure filtration (often 3 to 10 µm absolute, with beta ratio of 200 or higher) directly upstream of servo valves, with an element that includes a differential pressure indicator.
- **Viscosity and temperature:** valve dynamics and gain change with viscosity, so avoid large temperature swings. Many manufacturers specify an optimum fluid temperature band, such as 30 to 50 °C, for best performance. [Inference] Warm-up time before precision operation may be needed.
- **Mounting:** use flat, clean mounting surfaces (ISO 4401 / ISO 10372 patterns for subplate mounting), with correct torque on bolts and correct O-rings.
- **Pilot supply (two-stage valves):** supply internal or external pilot pressure as specified, and ensure the minimum pilot pressure is available at all times. Pilot drain must be unrestricted.
- **Tank line back pressure:** keep it low and stable, because it affects both spool forces and the pressure drop across the valve.
- **Short, rigid connections** between valve and actuator (ideally manifold-mounted directly on the cylinder) increase the hydraulic natural frequency and reduce volume.
- **Electrical:** use shielded cables, ground the shield at one end (typically the cabinet side) as the vendor recommends, separate valve wiring from power cables, and supply the amplifier from a stable 24 V DC source with sufficient current capability.

---

### Commissioning Procedure

1. **Verify supply conditions:** correct fluid, cleanliness (take an oil sample or check the particle counter), pressure, and temperature. Flush the system with a bypass plate or flushing block installed in place of the servo valve before the first run.
2. **Check wiring:** polarity, shielding, enable input, analog range, and signal grounding. Verify with the PLC that the analog command output is ±10 V (or the correct range) and the feedback signals scale correctly.
3. **Initial valve power-up with the actuator unloaded or disconnected:** apply the enable and a zero command, and verify the spool is centered (spool position monitor reads zero).
4. **Adjust amplifier settings:** set ramp times, gain, offset (null), dither, and deadband (jump) according to the manual.
5. **Null adjustment:** with the cylinder free and the loop open, adjust the offset until the actuator is stationary at zero command (or per the manufacturer's procedure).
6. **Open-loop test:** apply small step commands and verify the direction, speed range, and symmetry of extension and retraction. Check actuator movement against the polarity of the position feedback so that the loop sign is negative (stabilizing).
7. **Close the position loop at low gain:** start with a small $K_p$, increase gradually, and test with small steps, watching for oscillation or buzz.
8. **Add feed-forward and compensation:** introduce the velocity feed-forward, then deadband compensation, and finally integral action if needed.
9. **Verify supervision functions:** following-error trip, sensor-fault trip, enable-drop behavior, and the response to an emergency stop.
10. **Load test and thermal check:** run the complete motion profile at rated load and operating temperature, and record the response as a baseline.
11. **Document:** keep all amplifier settings, PLC gains, limits, and baseline plots for future service.

---

### Troubleshooting

| Symptom | Probable Causes | Checks |
| --- | --- | --- |
| Actuator drifts at zero command | Valve null offset, spool contamination, amplifier zero drift, underlapped spool | Adjust null, check spool position feedback, inspect fluid cleanliness |
| No movement or weak response | Enable not active, loss of pilot pressure, wrong command range, blocked pilot orifice | Check enable and fault outputs, pilot pressure, analog signal |
| Oscillation or hunting | Gain too high, hydraulic resonance, deadband compensation too large, air in the system, sensor noise | Reduce gain, bleed air, verify compensation values, check sensor shielding |
| Jerky, stick-slip motion | Insufficient dither, actuator seal friction, low pressure | Adjust dither, inspect seals, verify supply pressure |
| Different speed in each direction | Asymmetrical areas, spool asymmetry, offset or gain mismatch | Use asymmetrical spool or direction-dependent gain, adjust offset |
| Speed varies with load | Lack of pressure compensation, supply pressure droop | Use compensated valve or feed-forward on pressure drop; check pump response |
| Increasing hysteresis or slow response over time | Contamination or silting, spool wear, aged coil | Oil analysis, filter condition, valve overhaul or replacement |
| Valve overheats | High ambient, continuous high duty, incorrect supply voltage, coil insulation fault | Check amplifier current, ambient, supply voltage |
| Spool position monitor differs from command | LVDT fault, spool stuck, wrong scaling, mechanical damage | Compare to the datasheet, inspect connectors, test the valve on a bench |
| Pressure spikes at deceleration | Ramp too short, overrunning load without counterbalance, valve closing too fast | Increase the ramp, add counterbalance or cross-line relief |
| Valve at fail-safe position, fault LED lit | Cable break, supply fault, internal diagnostic | Check cable continuity, 24 V supply, and the fault code in the diagnostics |

---

### Safety Considerations

- **Fail-safe behavior:** know what happens to the actuator when the valve loses power or command (spring-centered with ports blocked, tandem, or float). Select this based on risk assessment. For example, a vertical load needs load-holding and cannot rely on a spring-centered valve alone.
- **Runaway hazard:** a sensor failure (such as lost position feedback) can cause the controller to command full valve opening. Use plausibility checks, following-error supervision, and an independent hardware limit.
- **Stored energy and unexpected movement:** pressure can still be present after shutdown, and valves can leak slightly. Use isolation, bleed-down, and lockout procedures.
- **Safety function integrity:** standard proportional and servo valves are not safety-rated components by default. Safety functions (safe stop, safely limited speed, and so on) require suitable architecture and valve monitoring per ISO 13849-1 and ISO 4413, and in some cases specially certified valves with spool-position monitoring.
- **Fluid injection and hot oil:** high-pressure leaks from valve connections can cause serious injury.
- **Fluid compatibility and flammability:** verify seals and fluid choice.
- **Electromagnetic compatibility:** noise on analog lines can cause unintended valve movement, so use shielded twisted-pair cables and consider digital or fieldbus interfaces for noisy environments.

**Key Points**

- Always provide an independent shutdown path (valve enable and hardware stop) for runaway conditions.
- Supervise the feedback sensor and following error, because a closed-loop hydraulic axis can accelerate rapidly if feedback is lost.
- Treat the PLC valve command as non-safety-rated unless the system is explicitly designed and validated otherwise.

---

### Common Design Mistakes

- Selecting the valve only by flow at a rated pressure drop without correcting for the actual drop.
- Ignoring the area ratio of single-rod cylinders, resulting in unequal speed or oversized return flow.
- Running the control loop in the slow, variable-time main PLC task.
- Applying deadband compensation twice (in the amplifier and in the PLC).
- Using derivative action on a noisy position signal instead of feed-forward or pressure feedback.
- Using long hoses between valve and actuator, which lowers the hydraulic natural frequency and limits bandwidth.
- Insufficient filtration for servo valves, and no allowance for flushing before installation.
- No enable-based fail-safe and no following-error supervision.
- Neglecting temperature effects on viscosity, valve gain, and cushions.
- Relying on a proportional valve to hold a load, when spool leakage will cause drift.

---

**Conclusion**

Proportional and servo valves convert an electrical command from the PLC into precisely controlled hydraulic or pneumatic flow or pressure. Proportional valves offer economical, flexible speed and force control with built-in ramps and spool-position feedback, while servo valves provide the highest dynamic response and resolution at higher cost and with stricter cleanliness requirements. Good designs begin with correct sizing (flow at the real pressure drop, appropriate spool type, and adequate bandwidth), proper fluid conditioning, and short hydraulic connections, and continue with a well-structured controller that combines proportional gain, feed-forward, deadband compensation, anti-windup, and supervision in a fast, deterministic task. Because a closed-loop hydraulic axis can move quickly and with great force, enable logic, plausibility checks, load-holding devices, and independent safety measures are essential parts of the design.

**Related Topics**

- Hydraulic Directional, Pressure, and Flow Control Valves
- Valve Amplifiers, Dither, and On-Board Electronics
- Closed-Loop Position, Velocity, and Force Control (PID, Feed-Forward)
- Hydraulic Natural Frequency and Damping Analysis
- Pressure and Flow (p/Q) Control for Pumps and Presses
- Multi-Axis Synchronization and Motion Control Interfaces (PROFINET IRT, EtherCAT)
- Electro-Pneumatic Proportional Regulators and Servo-Pneumatics
- Hydraulic Fluid Cleanliness and Filtration for Servo Valves (ISO 4406)
- Analog I/O Scaling, Shielding, and Signal Conditioning
- Safety Functions for Fluid Power (ISO 4413, ISO 13849-1)
- Condition Monitoring and Diagnostics of Hydraulic Valves
- Hydraulic Cylinders and Motors