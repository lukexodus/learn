## Servo Motor and Drive Fundamentals


A servo system is a closed-loop motion control system that regulates position, velocity, and/or torque of a mechanical load by continuously comparing a commanded value against measured feedback and correcting the error. A complete servo system consists of a controller (a PLC, motion controller, or the drive itself), a servo drive (amplifier), a servo motor, a feedback device (encoder or resolver), and the mechanical load (gearbox, leadscrew, belt, or direct coupling). Servo systems provide high dynamic response, accurate positioning, high torque at low speed, and precise speed regulation, which distinguishes them from open-loop stepper systems and general-purpose variable frequency drives (VFDs).

Parameter names, ratings, and behaviors vary by manufacturer, model, and firmware. The concepts below are vendor-neutral; confirm exact details in the specific motor and drive documentation.

### System Architecture

```mermaid
flowchart LR
    A[PLC or Motion Controller: Profile Generator] -->|Position or velocity command| B[Servo Drive]
    B --> C[Position Loop]
    C --> D[Velocity Loop]
    D --> E[Current/Torque Loop]
    E --> F[Power Stage: PWM Inverter]
    F --> G[Servo Motor]
    G --> H[Mechanical Load]
    G -.shaft position/speed.-> I[Feedback Device: Encoder or Resolver]
    I -.feedback.-> B
    B -.status and diagnostics.-> A
```

#### Component Roles

| Component | Function |
| --- | --- |
| Controller (PLC / motion controller) | Generates motion profiles, coordinates axes, executes machine logic |
| Servo drive | Runs the control loops, converts the command into motor current, protects the system |
| Servo motor | Converts electrical power to precise torque and motion |
| Feedback device | Reports rotor position and speed to the drive |
| Mechanics | Transmission (gearbox, belt, screw) and load |
| Power supply / DC bus | Supplies energy and absorbs regenerated energy (may include braking resistor) |

### Servo Motor Types

#### Permanent Magnet Synchronous Motor (PMSM) and Brushless DC (BLDC)

The dominant servo motor type. The rotor carries permanent magnets (commonly rare-earth such as neodymium-iron-boron) and the stator carries three-phase windings.

- **Sinusoidal back-EMF (PMSM):** Driven with sinusoidal currents using field-oriented control for smooth torque with low ripple.
- **Trapezoidal back-EMF (BLDC):** Driven with six-step commutation, typically using Hall sensors. Simpler, with more torque ripple.
- Advantages: High torque density, high efficiency, low rotor inertia, low maintenance (no brushes), good heat removal because losses are mainly in the stator.

#### Brushed DC Servo Motors

Use mechanical commutation. Simple drives and low cost, but brush wear limits life and maintenance intervals. Mostly found in legacy or low-cost applications.

#### AC Induction Servo Motors (Vector-Controlled)

Rugged and suited to high-power and high-speed spindles. Lower dynamic performance than PMSM at similar sizes because of higher rotor inertia and slip.

#### Linear Servo Motors

Produce direct linear force without mechanical transmission, eliminating backlash and compliance. Used in high-speed, high-accuracy positioning. Forces are specified in N rather than N·m.

#### Direct-Drive (Torque) Motors

High-pole-count, low-speed, high-torque motors that couple directly to the load (rotary tables, robotic joints), removing gearbox backlash.

#### Comparison

| Type | Dynamic response | Maintenance | Typical use |
| --- | --- | --- | --- |
| PMSM / BLDC servo | Very high | Low | General motion control, robotics, packaging |
| Brushed DC | High | Brush wear | Small or legacy systems |
| Induction (vector) | Moderate | Low | Spindles, high power |
| Linear | Very high | Low | Semiconductor, inspection, high-speed positioning |
| Direct-drive | High, no backlash | Low | Rotary tables, precision joints |

### Servo Motor versus Stepper Motor versus VFD-Driven Induction Motor

| Feature | Servo | Stepper (open loop) | VFD with induction motor |
| --- | --- | --- | --- |
| Feedback | Encoder/resolver (closed loop) | Usually none | Optional |
| Position accuracy | High | Moderate (can lose steps) | Low (not intended for positioning) |
| Torque at high speed | Maintained | Falls off quickly | Constant power region above base speed |
| Dynamic response | Very high | Limited | Moderate |
| Overload capability | High peak torque (commonly several times continuous) | Limited | Limited (about 150% for short periods) |
| Cost | Higher | Lower | Lowest per kW |
| Typical use | Precision motion, coordinated axes | Simple positioning | Fans, pumps, conveyors |

### Motor Electromagnetic Fundamentals

#### Torque Production

For a PMSM, torque is proportional to the quadrature-axis current:

$$T = K_t \cdot I_q$$

Where $K_t$ is the torque constant (N·m/A) and $I_q$ is the torque-producing current component (A). In more general form for a surface-mounted PMSM:

$$T = \frac{3}{2} \cdot p \cdot \lambda_{m} \cdot I_q$$

Where $p$ is the number of pole pairs and $\lambda_m$ is the permanent magnet flux linkage.

#### Back-EMF

The motor generates a voltage proportional to speed:

$$V_{bemf} = K_e \cdot \omega$$

Where $K_e$ is the back-EMF constant (V·s/rad) and $\omega$ is mechanical angular velocity (rad/s). In SI units, $K_t$ and $K_e$ are numerically equal when both are expressed in consistent units (line-to-line and phase definitions must be checked in the datasheet).

#### Electrical Speed and Pole Pairs

$$\omega_e = p \cdot \omega_m$$

The electrical frequency that the drive must produce is:

$$f_e = \frac{p \cdot N}{60}$$

**Example:** An 8-pole motor (4 pole pairs) at 3000 RPM requires $f_e = \frac{4 \times 3000}{60} = 200$ Hz.

#### Voltage Equation and Speed Limit

At steady state, the required terminal voltage rises with speed:

$$V \approx \sqrt{(K_e \omega)^2 + (I R)^2}$$

Maximum speed is limited by the available DC bus voltage, because back-EMF cannot exceed what the inverter can supply. Operating above this speed requires field weakening, which reduces torque capability and is applied mainly to interior-magnet or specially designed motors.

#### Electrical and Mechanical Time Constants

$$\tau_e = \frac{L}{R}$$



$$\tau_m = \frac{J \cdot R}{K_t \cdot K_e}$$

Where $L$ is winding inductance, $R$ is winding resistance, and $J$ is rotor inertia. A low mechanical time constant indicates fast acceleration capability.

#### Acceleration Capability

$$\alpha = \frac{T_{peak} - T_{load}}{J_{motor} + J_{load,reflected}}$$

**Example:** A motor with 10 N·m peak torque, a 2 N·m friction load, and a total inertia of 0.0008 kg·m² gives $\alpha = \frac{10 - 2}{0.0008} = 10{,}000$ rad/s².

### Motor Ratings and Specification Terms

| Parameter | Meaning |
| --- | --- |
| Continuous stall torque | Torque available at zero speed without exceeding thermal limits |
| Rated (continuous) torque and speed | Torque available at rated operating speed |
| Peak torque | Maximum short-duration torque (limited by drive current and magnet demagnetization) |
| Rated / peak current | Corresponding current values |
| Torque constant $K_t$ | N·m per ampere |
| Back-EMF constant $K_e$ | Volts per rad/s (or per kRPM) |
| Rotor inertia $J_m$ | kg·m² |
| Winding resistance and inductance | Phase or line-to-line, verify definition |
| Maximum speed | Mechanical or voltage-limited |
| Thermal time constant | Time for winding temperature to rise |
| Pole count | Number of poles (or pole pairs) |
| Insulation class | Maximum winding temperature |
| Brake option | Holding brake specifications |
| IP rating | Ingress protection |

#### Torque-Speed Curve

```mermaid
flowchart TD
    A[Torque-Speed Curve Regions] --> B[Continuous Duty Region: below the continuous torque line, indefinitely sustainable]
    A --> C[Intermittent Duty Region: between continuous and peak, limited duration]
    A --> D[Voltage Limit: torque falls at high speed as back-EMF approaches bus voltage]
```

Servo motors publish a torque-speed curve with a continuous-duty zone and an intermittent (peak) zone. The applied torque profile must stay within these limits at each speed.

#### RMS Torque Check

The motor's thermal loading depends on the root-mean-square (RMS) torque over the duty cycle:

$$T_{RMS} = \sqrt{\frac{\sum_{i} T_i^2 \, t_i}{\sum_{i} t_i}}$$

The RMS torque must be less than the motor's rated continuous torque (with margin). Because winding heating is proportional to $I^2 R$, RMS current serves the same purpose:

$$I_{RMS} = \frac{T_{RMS}}{K_t}$$

**Example:** A cycle with 6 N·m for 0.2 s (acceleration), 2 N·m for 1.0 s (constant velocity), 4 N·m for 0.2 s (deceleration), and 0 N·m for 0.6 s (dwell):

$$T_{RMS} = \sqrt{\frac{6^2 \times 0.2 + 2^2 \times 1.0 + 4^2 \times 0.2 + 0}{2.0}} = \sqrt{\frac{7.2 + 4 + 3.2}{2.0}} = \sqrt{7.2} \approx 2.68\ \text{N·m}$$

The selected motor must have a continuous rating comfortably above 2.68 N·m at the relevant speeds, and a peak rating above 6 N·m.

### Feedback Devices

The drive requires rotor position for commutation and, in most systems, for velocity and position loops.

#### Incremental Encoder

Produces quadrature pulses (channels A and B, plus an index pulse Z). Position is obtained by counting pulses relative to a starting point.

$$\text{Resolution (counts/rev)} = 4 \times PPR$$

for x4 quadrature decoding.

**Example:** A 2500 PPR encoder yields 10,000 counts per revolution, corresponding to $\frac{360}{10000} = 0.036°$ per count.

- Requires a commutation-initialization method at power-up (Hall sensor tracks, commutation search, or phasing routine), because absolute rotor angle is not directly known.
- Speed computed from the count rate:

$$N\ [\text{RPM}] = \frac{60 \cdot f_p}{4 \cdot PPR}$$

Where $f_p$ is the pulse frequency per channel.

#### Sin/Cos (Analog) Encoder

Outputs analog sine and cosine signals (often 1 Vpp) per line. The drive interpolates within each period to reach very high effective resolution (thousands of counts per line).

#### Absolute Encoder

Reports the absolute shaft position at power-up.

- **Single-turn:** Absolute within one revolution.
- **Multi-turn:** Also tracks the number of revolutions (battery-backed or gear/Wiegand-based), which retains position through power loss without homing.
- Common serial protocols include EnDat, BiSS, Hiperface, SSI, and manufacturer-specific interfaces (for example, Nikon, Tamagawa, or Mitsubishi serial protocols).

#### Resolver

An electromagnetic rotary transformer that outputs sine and cosine envelopes when excited by an AC reference. Very rugged, tolerant of high temperature, vibration, and contamination, with moderate resolution (converted by a resolver-to-digital converter in the drive).

#### Hall Sensors

Three digital sensors that provide coarse rotor sector information (six states per electrical revolution), commonly used for BLDC commutation or as a backup for incremental encoders.

#### Comparison

| Device | Resolution | Absolute? | Robustness | Typical use |
| --- | --- | --- | --- | --- |
| Incremental encoder | Medium to high | No | Moderate | General servo |
| Sin/cos encoder | Very high | No (or serial absolute variants) | Moderate | High-precision axes |
| Absolute serial encoder | High | Yes | Moderate | Multi-axis machines, no homing needed |
| Resolver | Moderate | Single-turn absolute | Very high | Harsh environments |
| Hall sensors | Coarse | Sector only | High | BLDC commutation |

**Key Points**

- Encoder cabling requires shielded twisted pairs and careful routing away from motor power cables to avoid noise-induced count errors.
- Resolution and accuracy are different: resolution is the smallest reportable increment, while accuracy is the deviation from true position.
- Feedback loss detection is a standard drive protection function.

### Servo Drive Architecture

A servo drive contains the same three power stages as a VFD (rectifier, DC bus, inverter) but with a control section built for high-bandwidth, feedback-based regulation.

```mermaid
flowchart LR
    A[AC Mains] --> B[Rectifier]
    B --> C[DC Bus and Capacitors]
    C --> D[IGBT Inverter]
    D --> E[Servo Motor]
    C --> F[Brake Chopper and Resistor]
    G[Control Board DSP/FPGA] --> D
    H[Current Sensors] --> G
    I[Encoder Interface] --> G
    J[Fieldbus / Pulse / Analog Command] --> G
    E -.feedback.-> I
    D -.phase current.-> H
```

Key hardware features:

- **Current sensors** on at least two motor phases for high-speed current control.
- **Encoder/resolver interface** supporting the motor's feedback type.
- **Safe Torque Off (STO)** inputs and often additional safety functions.
- **Brake chopper** and connection for an external braking resistor.
- **Fieldbus option or built-in network interface** (for example, EtherCAT, PROFINET, EtherNet/IP, SERCOS, CANopen, or Modbus).
- **Multi-axis platforms:** A common power supply feeds several inverter modules over a shared DC bus.

### Cascaded Control Structure

A servo drive typically uses nested loops. The inner loops are faster than the outer loops, and each loop's bandwidth is set well below the one inside it.

| Loop | Regulated variable | Typical update rate | Typical bandwidth |
| --- | --- | --- | --- |
| Current (torque) loop | Motor current $I_q$, $I_d$ | 16–125 µs (8–62 kHz) | Highest (kHz range) |
| Velocity loop | Shaft speed | 62.5–250 µs (typical) | Tens to hundreds of Hz |
| Position loop | Shaft position | 125 µs–1 ms | Roughly tens of Hz |

*Values are representative and vary by drive.*

```mermaid
flowchart LR
    A[Position Command] --> B((Sum))
    P[Position Feedback] -.-> B
    B --> C[Position Controller Kp]
    C --> D((Sum))
    V[Velocity Feedback] -.-> D
    D --> E[Velocity Controller PI]
    E --> F((Sum))
    I[Current Feedback] -.-> F
    F --> G[Current Controller PI]
    G --> H[PWM Inverter]
    H --> M[Motor and Load]
    M --> P
    M --> V
    M --> I
```

#### Current (Torque) Loop

The innermost loop regulates motor phase currents using proportional-integral (PI) control. It uses field-oriented control (FOC), also called vector control.

**Field-Oriented Control Steps**

1. Measure phase currents $i_a, i_b$ (and infer $i_c$).
2. Clarke transform converts three-phase currents into a two-axis stationary frame ($i_\alpha, i_\beta$):

$$i_\alpha = i_a, \qquad i_\beta = \frac{i_a + 2 i_b}{\sqrt{3}}$$

3. Park transform rotates into the rotor reference frame ($i_d, i_q$) using electrical angle $\theta_e$:

$$i_d = i_\alpha \cos\theta_e + i_\beta \sin\theta_e$$



$$i_q = -i_\alpha \sin\theta_e + i_\beta \cos\theta_e$$

4. Two PI controllers regulate $i_d$ (commanded to zero for surface-mounted PMSM below base speed) and $i_q$ (proportional to the torque command).
5. Inverse Park and space vector PWM generate the inverter gate signals.

The torque command is limited by the drive's peak current and the motor's peak current, whichever is lower.

#### Velocity Loop

A PI (or PI plus feed-forward) controller converts velocity error into a torque (current) command:

$$T_{cmd} = K_{vp} \, e_v + K_{vi} \int e_v \, dt$$

Where $e_v = \omega_{cmd} - \omega_{fbk}$. Velocity is typically derived by differentiating position feedback, often with filtering, or from an observer.

#### Position Loop

A proportional controller (often with velocity and acceleration feed-forward) converts position error into a velocity command:

$$\omega_{cmd} = K_{pp} \, e_p + \text{FF terms}$$

Where $e_p = \theta_{cmd} - \theta_{fbk}$. The relationship between following error and velocity in steady state is:

$$e_{p,ss} = \frac{\omega}{K_{pp}}$$

**Example:** At a velocity of 100 rad/s with a position loop gain of 50 s⁻¹, the steady-state following error is $\frac{100}{50} = 2$ rad (without feed-forward).

**Key Points**

- Tune from the inside out: current loop first (usually pre-tuned by the drive or set by the motor identification), then velocity, then position.
- Velocity feed-forward reduces following error during constant-speed moves; acceleration feed-forward (inertia-based) reduces error during acceleration.
- Loop bandwidth should follow the ordering: current > velocity > position, with commonly used ratios of several times between adjacent loops. [Inference] A ratio of 3–10× is often cited as a rule of thumb.

### Control Modes

| Mode | Command from controller | Drive regulates | Typical use |
| --- | --- | --- | --- |
| Torque (current) mode | Torque or current reference | Motor current only | Tension control, force control, press applications |
| Velocity mode | Speed reference (analog, network, or pulse) | Velocity and current loops | Conveyor drives, spindles, when the controller closes the position loop |
| Position mode | Target position or pulse/direction, or network position setpoints | Position, velocity, and current loops | Point-to-point moves, indexing, cam profiles |
| Cyclic synchronous modes (CSP, CSV, CST) | Position, velocity, or torque setpoint each cycle over a real-time network | Depends on mode; controller often closes outer loop | Multi-axis coordinated motion |

**Where the position loop lives**

- **Drive-closed position loop:** The drive contains the position controller and accepts targets or profiled commands. Easier to tune and less network-dependent.
- **Controller-closed position loop:** The drive runs velocity or torque mode and the PLC/motion controller closes the position loop. Enables tightly coordinated multi-axis control, at the cost of network determinism requirements.

### Command Interfaces

| Interface | Description | Notes |
| --- | --- | --- |
| Analog ±10 V | Velocity or torque reference | Simple, noise and drift sensitive, no feedback data |
| Pulse and direction / CW-CCW / quadrature | Each pulse equals an increment of position | High-speed counter output on the PLC, no built-in diagnostics |
| Serial or fieldbus (Modbus, CANopen) | Command and status words, parameters | Moderate speed |
| Real-time Ethernet (EtherCAT, PROFINET IRT, SERCOS III, EtherNet/IP with CIP Motion, POWERLINK, Mechatrolink) | Cyclic synchronized setpoints and feedback | Supports coordinated multi-axis motion and rich diagnostics |

#### Pulse Train Scaling

$$\text{Pulses per revolution of the motor} = \frac{\text{Encoder counts per rev} \times N_{num}}{N_{den}}$$

Where $N_{num}/N_{den}$ is the electronic gear ratio parameter. To move a linear axis by a chosen engineering unit, the pulse frequency is:

$$f_{pulse} = \frac{v \cdot \text{pulses per unit}}{1}$$

**Example:** For a leadscrew with 10 mm pitch and a motor requiring 10,000 pulses per revolution, one pulse moves $\frac{10}{10000} = 0.001$ mm. To reach 200 mm/s, the PLC must output $\frac{200}{0.001} = 200{,}000$ pulses per second (200 kHz), which must be within the PLC output's maximum frequency.

### Mechanical Transmission and Load Matching

#### Reflected Inertia

Inertia reflected to the motor through a gearbox of ratio $N$ (motor turns per load turn):

$$J_{reflected} = \frac{J_{load}}{N^2}$$

For a leadscrew of pitch $p$ (m/rev) moving mass $m$:

$$J_{screw,load} = m \left(\frac{p}{2\pi}\right)^2$$

**Example:** A 50 kg mass on a 10 mm pitch (0.01 m/rev) leadscrew gives $J = 50 \times \left(\frac{0.01}{2\pi}\right)^2 \approx 1.27 \times 10^{-4}$ kg·m², plus the screw's own inertia.

#### Inertia Ratio

$$\text{Inertia ratio} = \frac{J_{load,reflected}}{J_{motor}}$$

- Lower ratios (commonly about 1:1 to 5:1) give easier tuning and better dynamic performance.
- Higher ratios (10:1 and above) are achievable in some systems but often require lower bandwidth or careful tuning; compliance, backlash, and resonance become dominant issues. [Inference] Acceptable ratios depend on the drive's tuning algorithms and mechanical stiffness.

#### Optimal Gear Ratio for Inertia Matching

$$N_{opt} = \sqrt{\frac{J_{load}}{J_{motor}}}$$

This ratio maximizes load acceleration for a given motor, though practical designs also weigh backlash, cost, and speed limits.

#### Torque Required at the Motor

$$T_{motor} = \frac{J_{total} \cdot \alpha_{motor} + T_{friction} + T_{external}}{\eta}$$

With the load-side quantities reflected through the transmission ratio and $\eta$ representing transmission efficiency.

**Example:** A load requiring 30 N·m accelerating torque and 5 N·m friction at the load side, through a 10:1 gearbox at 90% efficiency:

$$T_{motor} = \frac{(30 + 5)/10}{0.9} \approx 3.89\ \text{N·m}$$

#### Mechanical Considerations

- **Backlash:** Play in gears or couplings causes positioning error and can destabilize tight loops.
- **Compliance and resonance:** Elastic couplings, belts, and shafts create resonant frequencies that limit loop bandwidth. Notch filters or low-pass filters are used to suppress them.
- **Coupling selection:** Zero-backlash, torsionally stiff couplings (bellows, disc) suit high-performance servos.
- **Friction and stiction:** Cause limit cycles and hunting near zero velocity if integral gain is aggressive.

### Motion Profiles

The controller generates a trajectory that the servo follows.

| Profile | Description | Characteristics |
| --- | --- | --- |
| Trapezoidal velocity | Constant acceleration, cruise, constant deceleration | Simple, but acceleration steps cause jerk |
| S-curve (jerk-limited) | Limits rate of change of acceleration | Smoother, reduces vibration and mechanical wear |
| Cam profile (electronic cam) | Position of slave axis as a function of master position | Complex synchronized motion (cutters, flying shears) |
| Electronic gearing | Follower position = ratio × master position | Synchronizing conveyors and processes |

#### Trapezoidal Move Calculations

For a move of distance $D$ with maximum velocity $v_{max}$ and acceleration $a$ (symmetric accel/decel):

Acceleration time and distance:

$$t_a = \frac{v_{max}}{a}, \qquad d_a = \frac{v_{max}^2}{2a}$$

Cruise distance and time (if $D > 2 d_a$):

$$d_c = D - 2 d_a, \qquad t_c = \frac{d_c}{v_{max}}$$

Total move time:

$$t_{total} = 2 t_a + t_c$$

**Example:** $D = 500$ mm, $v_{max} = 1000$ mm/s, $a = 5000$ mm/s²:

$$t_a = 0.2\ \text{s},\quad d_a = 100\ \text{mm},\quad d_c = 300\ \text{mm},\quad t_c = 0.3\ \text{s},\quad t_{total} = 0.7\ \text{s}$$

If $D < 2 d_a$, the profile is triangular with peak velocity $v_{peak} = \sqrt{a D}$.

### Tuning Fundamentals

#### Tuning Approaches

- **Auto-tuning:** The drive injects test signals, estimates inertia and mechanical response, and sets loop gains. Effective for a first pass; always verify stability and performance.
- **Manual tuning:** Adjust gains while observing step responses, following error, and torque commands with a scope or trace tool.
- **Load-inertia estimation:** Many drives measure total inertia during autotune to scale gains automatically.
- **Filters:** Low-pass, notch, and torque-command filters reduce resonance and noise.

#### General Manual Tuning Sequence

1. Confirm motor data, feedback direction, and current limits.
2. Verify the current loop (usually factory-tuned).
3. Set velocity loop proportional gain low, increase until the response is fast, and reduce when oscillation or audible noise appears.
4. Add integral action to eliminate steady-state velocity error, taking care to avoid overshoot.
5. Add position loop proportional gain, increasing until stable and fast without overshoot.
6. Add feed-forward (velocity, acceleration) to reduce following error during motion.
7. Apply notch filters at identified mechanical resonances.
8. Validate at real operating conditions and across load variations.

#### Symptoms and Adjustments

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| High-frequency buzz or squeal | Excessive gain or noise amplification | Reduce velocity loop gain, add filter |
| Low-frequency oscillation | Position loop gain too high relative to velocity loop | Reduce position gain or increase velocity gain |
| Overshoot on moves | Too much integral gain, insufficient damping | Reduce integral gain, add feed-forward or profile smoothing |
| Large following error | Low gain or absent feed-forward | Increase gain or feed-forward |
| Hunting at standstill | Friction with high integral gain, backlash | Reduce integral action, add deadband or friction compensation |
| Instability when load changes | Inertia ratio varies | Re-tune, use gain scheduling if supported |

#### Following Error Supervision

Drives monitor the difference between commanded and actual position and trip if it exceeds a set window. This detects mechanical jams, feedback problems, or excessive gains.

### Homing and Referencing

Incremental-feedback systems need a homing routine to establish a repeatable machine reference position. Absolute multi-turn encoders can retain position without homing, subject to battery and mechanical integrity conditions.

Common homing methods:

- Home to a limit switch
- Home to a home (reference) sensor
- Home to sensor plus encoder index (Z) pulse for improved repeatability
- Home to a hard stop (torque or current limit detection)
- Set current position as home (absolute encoders after calibration)

```mermaid
flowchart TD
    A[Start Homing] --> B[Move toward home sensor at search speed]
    B --> C{Sensor triggered?}
    C -- No --> B
    C -- Yes --> D[Reverse slowly off the sensor]
    D --> E[Detect encoder index pulse]
    E --> F[Latch position and set as origin]
    F --> G[Apply home offset]
    G --> H[Homing complete]
```

### Servo Drive Protection and Diagnostics

| Function | Purpose |
| --- | --- |
| Overcurrent / short-circuit | Protects the inverter and motor |
| Motor and drive overload (I²t) | Limits thermal stress |
| Motor thermal sensor (PTC, KTY, PT1000) | Direct winding temperature monitoring |
| DC bus overvoltage / undervoltage | Bus and regeneration protection |
| Following error | Detects loss of tracking |
| Overspeed | Protects against runaway |
| Feedback fault | Encoder or resolver loss, signal error, cable break |
| Regeneration/brake resistor overload | Protects the braking resistor |
| Ground fault | Detects insulation failure |
| Hardware and software limit switches | Constrain travel |
| Safe Torque Off | Hardware removal of torque |

Diagnostic tools include scope/trace functions, event logs, operating hours counters, and temperature and load monitors.

### Holding Brakes, Regeneration, and Safety

#### Holding Brakes

Most servo motors offer a spring-applied, electrically released holding brake integrated into the motor. It is intended for holding at standstill and emergency stops, not routine dynamic braking. The drive sequences the brake: enable the drive and build torque, release the brake, then move; on stopping, decelerate to zero, apply the brake, and remove torque after a brief delay. Vertical axes must be evaluated for load-drop risk.

#### Regeneration

Servo deceleration generates short high-power regenerative pulses. Drives typically have an internal braking resistor and a brake chopper, with an option for an external resistor. Multi-axis systems often share a DC bus so that one axis's regeneration feeds another's motoring. Regenerative front ends can return energy to the AC supply.

#### Safety Functions

Servo drives commonly support functions defined in IEC 61800-5-2:

| Function | Description |
| --- | --- |
| STO (Safe Torque Off) | Removes energy that could generate torque |
| SS1 (Safe Stop 1) | Controlled deceleration, then STO |
| SS2 (Safe Stop 2) | Controlled deceleration, then safe operating stop |
| SOS (Safe Operating Stop) | Monitors standstill while torque is maintained |
| SLS (Safely Limited Speed) | Monitors speed below a limit |
| SBC (Safe Brake Control) | Safe control of the holding brake |
| SDI (Safe Direction) | Monitors motion direction |

Availability and achievable safety level (SIL or Performance Level) depend on the specific drive, feedback device, and safety design.

### PLC Integration

#### Structured Text Example: Basic Servo Axis Control Using PLCopen-Style Function Blocks

PLCopen Motion Control defines standard function blocks that abstract the drive's state machine. Block names are standardized, but availability and parameter details depend on the PLC platform.

```iecst
VAR
    Axis1           : AXIS_REF;
    fbPower         : MC_Power;
    fbHome          : MC_Home;
    fbMoveAbs       : MC_MoveAbsolute;
    fbReset         : MC_Reset;
    fbHalt          : MC_Halt;

    Enable_Axis     : BOOL;
    Cmd_Home        : BOOL;
    Cmd_Move        : BOOL;
    Cmd_Reset       : BOOL;
    Cmd_Halt        : BOOL;
    Target_Pos      : LREAL := 250.0;   // mm
    Target_Vel      : LREAL := 500.0;   // mm/s
    Target_Acc      : LREAL := 2000.0;  // mm/s^2
    Target_Dec      : LREAL := 2000.0;  // mm/s^2
    Target_Jerk     : LREAL := 20000.0; // mm/s^3
END_VAR

// Enable the axis (power stage on)
fbPower(Axis := Axis1, Enable := Enable_Axis, Enable_Positive := TRUE, Enable_Negative := TRUE);

// Reset axis errors
fbReset(Axis := Axis1, Execute := Cmd_Reset);

// Homing (only when powered)
fbHome(Axis := Axis1, Execute := Cmd_Home AND fbPower.Status, Position := 0.0);

// Absolute move
fbMoveAbs(
    Axis         := Axis1,
    Execute      := Cmd_Move AND fbPower.Status AND fbHome.Done,
    Position     := Target_Pos,
    Velocity     := Target_Vel,
    Acceleration := Target_Acc,
    Deceleration := Target_Dec,
    Jerk         := Target_Jerk
);

// Controlled stop
fbHalt(Axis := Axis1, Execute := Cmd_Halt, Deceleration := Target_Dec, Jerk := Target_Jerk);
```

**Output:** After the axis is enabled and homed, a rising edge on `Cmd_Move` commands the drive to move to 250 mm with the specified velocity, acceleration, and jerk. The `Done`, `Busy`, `Active`, and `Error` outputs report the status of each block.

#### PLCopen Axis State Diagram (Simplified)

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill: MC_Power enabled
    Standstill --> DiscreteMotion: MC_MoveAbsolute / MC_MoveRelative
    Standstill --> ContinuousMotion: MC_MoveVelocity
    Standstill --> Homing: MC_Home
    Standstill --> SynchronizedMotion: MC_GearIn / MC_CamIn
    DiscreteMotion --> Standstill: Move done
    ContinuousMotion --> Stopping: MC_Stop
    DiscreteMotion --> Stopping: MC_Stop
    Stopping --> Standstill: Stop complete and Execute low
    Homing --> Standstill: Homing done
    SynchronizedMotion --> Standstill: Decoupled
    Standstill --> ErrorStop: Axis error
    DiscreteMotion --> ErrorStop: Axis error
    ErrorStop --> Standstill: MC_Reset and error cleared
    Standstill --> Disabled: MC_Power disabled
```

#### Programming Practices

- Monitor the axis `Error` and `ErrorID` outputs and handle faults with a defined reset sequence.
- Use the axis status (`Standstill`, `Homed`, `Moving`) to interlock other logic.
- Enforce software travel limits in both drive and PLC.
- Set scaling (units per revolution) once in the axis configuration so the program works in engineering units.
- Confirm the update cycle and task priority for motion tasks, since jitter degrades synchronization.

### Sizing a Servo System

#### Sizing Workflow

```mermaid
flowchart TD
    A[Define motion requirements: distance, time, accuracy, duty cycle] --> B[Model mechanics: mass, inertia, friction, gear ratio]
    B --> C[Compute torque and speed profile at motor shaft]
    C --> D[Check peak torque, RMS torque, and max speed against motor curves]
    D --> E[Check inertia ratio and stiffness]
    E --> F[Select drive: continuous and peak current, feedback and interface support]
    F --> G[Size braking resistor or regeneration path]
    G --> H[Verify bus voltage headroom and safety functions]
    H --> I[Add margin: typically 20-30%]
```

#### Sizing Checks

| Check | Criterion |
| --- | --- |
| Peak torque | Required peak torque less than motor and drive peak capability |
| RMS torque | RMS torque below continuous rating (considering speed and ambient conditions) |
| Maximum speed | Below motor and voltage-limited speed |
| Peak current | Motor peak current within drive peak current |
| Inertia ratio | Within recommended range for stable tuning |
| Regenerated energy | Within braking resistor or regeneration capacity |
| Resolution | Encoder counts per engineering unit meet the accuracy requirement |
| Environment | Temperature, altitude, and IP rating suitability |

**Example: Positioning Requirement.** A table must achieve 0.01 mm resolution on a 10 mm pitch leadscrew. Required counts per revolution:

$$\text{Counts per rev} \geq \frac{10}{0.01} = 1000$$

To allow for interpolation margin and smooth velocity control, an encoder providing at least ten times this resolution is commonly chosen. [Inference] The margin factor is a design practice rather than a fixed rule.

### Wiring, Grounding, and EMC

- Use manufacturer-specified motor power cables and feedback cables. These are shielded and often have separately shielded pairs.
- Terminate power cable shields with 360° clamps at the drive and motor.
- Route feedback and signal cables separately from power cables (crossing at right angles when unavoidable).
- Keep motor cable length within the drive's specified limit; long cables may need output reactors or dv/dt filters.
- Provide a solid, low-impedance ground connection between drive, motor, and machine frame.
- Use line filters and proper panel layout to satisfy EMC requirements.
- Verify motor phase order and feedback direction during commissioning.

### Commissioning Procedure

| Step | Action |
| --- | --- |
| 1 | Verify wiring, shielding, grounding, and STO/E-stop circuits |
| 2 | Configure drive with correct motor and feedback data (or select the motor from an electronic data plate if supported) |
| 3 | Set current limits, safe speed, and position limits |
| 4 | Run motor identification or commutation setup (phasing) if required |
| 5 | Jog the motor uncoupled at low speed; verify direction, feedback polarity, and counting |
| 6 | Couple the load and run autotune |
| 7 | Set network or command interface parameters and confirm communications |
| 8 | Configure homing and software limits |
| 9 | Test PLC motion blocks at reduced speed and acceleration |
| 10 | Optimize tuning, filters, and profiles |
| 11 | Test brake sequencing, safety functions, and fault reactions |
| 12 | Back up drive and PLC parameters; document the configuration |

**Key Points**

- Incorrect feedback polarity typically causes an immediate runaway or overspeed fault when the loop is closed.
- Set conservative torque limits for the first run.
- Never bypass hardware safety functions during commissioning.

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Runaway or overspeed on enable | Reversed feedback direction, wrong motor phase order, incorrect commutation offset | Correct polarity, verify phasing, repeat commutation setup |
| Following error fault | Excessive acceleration, low gains, mechanical jam, weak feed-forward | Reduce profile demands, retune, inspect mechanics |
| Vibration or buzzing | Loop gain too high, resonance, loose coupling, feedback noise | Lower gains, add notch or low-pass filters, check coupling and cabling |
| Position drift or lost counts | Encoder noise, ground loops, incorrect scaling, slipping coupling | Improve shielding and grounding, verify scaling, tighten coupling |
| Motor overheats | RMS torque exceeds rating, high ambient, poor mounting heat sinking | Recompute duty, reduce profile, improve cooling |
| Feedback fault | Broken cable, connector issue, encoder supply problem | Inspect cable and connector, check supply voltage |
| Overvoltage during deceleration | Regeneration exceeds capacity | Add or enlarge braking resistor, lengthen deceleration, share DC bus |
| Poor repeatability | Backlash, low encoder resolution, thermal growth, poor tuning | Improve mechanics, use higher resolution or dual-loop feedback |
| Axis will not enable | STO open, safety chain not satisfied, drive fault active, wrong control mode | Check safety circuit, clear faults, confirm mode and enable sequence |
| Axis holds but does not move | Torque limit too low, brake not released, mode mismatch | Check limits, brake sequencing, and command source |
| Communication loss | Network wiring, cycle time mismatch, configuration error | Check cabling and network settings, confirm cycle time and node addressing |

### Best Practices

1. **Size with margin.** Verify both RMS and peak torque against motor curves, and include friction, efficiency, and inertia uncertainty.
2. **Match inertia sensibly.** Keep the inertia ratio within the drive's recommended range, and use gearing when required.
3. **Choose feedback for the requirement.** Use absolute feedback where homing is inconvenient, and higher resolution where fine positioning or smooth low-speed velocity is needed.
4. **Tune from the inside out,** and validate with real load conditions.
5. **Use feed-forward** to reduce following error rather than only raising gains.
6. **Filter resonances** rather than lowering bandwidth across the board.
7. **Standardize on a motion interface** (such as PLCopen blocks and a real-time network) for reusable code.
8. **Design safety in from the start,** including STO, brake control, and safe stop behavior, validated as a complete safety chain.
9. **Manage regeneration** with appropriately sized resistors, DC bus sharing, or regenerative supplies.
10. **Document and back up** drive parameters, PLC code, firmware versions, and tuning results.

### Conclusion

A servo system achieves precise motion by combining a permanent-magnet synchronous motor, a high-resolution feedback device, and a servo drive that runs nested current, velocity, and position loops using field-oriented control. Compared with VFD-driven induction motors and open-loop steppers, servos deliver higher dynamic response, better torque at low speed, and accurate position control, while requiring careful sizing, mechanical design, tuning, and wiring. The PLC or motion controller generates motion profiles and coordinates axes through analog, pulse, fieldbus, or real-time Ethernet interfaces, commonly using PLCopen motion function blocks. Success depends on matching motor torque, speed, and thermal limits to the load profile, managing inertia ratio and mechanical compliance, selecting suitable feedback, providing braking and safety functions, and validating the entire system through structured commissioning. Since ratings, parameters, and features differ by manufacturer and firmware, the motor and drive documentation are the authoritative sources for exact values.

**Related Topics**

- Field-oriented control and vector control mathematics
- Servo drive tuning, notch filters, and resonance suppression
- Encoder types, interfaces, and signal conditioning
- EtherCAT, SERCOS, and PROFINET IRT for motion control
- PLCopen Motion Control function blocks and axis state machines
- Electronic gearing, camming, and multi-axis synchronization
- Servo sizing, inertia matching, and mechanical transmission design
- Stepper motor systems and closed-loop stepper hybrids
- Linear motors and direct-drive applications
- Safe motion functions (STO, SS1, SLS, SBC)
- Regenerative energy management in multi-axis systems
- Servo commissioning, diagnostics, and preventive maintenance