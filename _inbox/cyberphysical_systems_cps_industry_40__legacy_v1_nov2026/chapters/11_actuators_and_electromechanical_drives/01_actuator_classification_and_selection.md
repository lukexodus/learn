## Actuator Classification and Selection


In a Cyber-Physical System (CPS), an **actuator** is the device that converts a control signal (electrical, pneumatic, or hydraulic command) plus an energy source into physical action: motion, force, torque, heat, or a change in flow. Sensors close the loop by observing the physical world, and actuators close it by changing it. In Industry 4.0 plants, actuators drive conveyors, robot joints, machine-tool axes, valves, grippers, pumps, presses, and positioning stages, and their selection determines throughput, precision, energy consumption, safety, maintainability, and lifecycle cost. Choosing an actuator is a systems-engineering task: define the motion and load requirements, match them to an energy domain and actuator family, size the device with margin, verify the controller, power, and environment fit, and confirm safety and lifecycle requirements.

### 1. Fundamentals of Actuation

#### 1.1 Actuator Signal and Energy Chain

An actuation channel typically contains a controller, a power stage (amplifier, drive, or valve), the actuator itself, a transmission or mechanism, and the load, with feedback sensors closing the loop.

```mermaid
flowchart LR
    C["Controller: PLC, motion controller, edge node"] --> D["Power stage: drive, amplifier, valve driver, contactor"]
    E["Energy source: electrical, pneumatic, hydraulic"] --> D
    D --> A["Actuator: motor, cylinder, valve operator, solenoid"]
    A --> T["Transmission: gearbox, screw, belt, linkage"]
    T --> L["Load: axis, arm, valve stem, conveyor"]
    L --> S["Feedback sensors: encoder, position, force, flow"]
    S --> C
```

#### 1.2 Key Physical Quantities

| Quantity | Symbol / Unit | Relation |
| --- | --- | --- |
| Force | $F$ (N) | $F = m\,a$ for a translating mass |
| Torque | $T$ (N·m) | $T = J\,\alpha$ for a rotating inertia |
| Linear power | $P$ (W) | $P = F\,v$ |
| Rotary power | $P$ (W) | $P = T\,\omega = T \cdot 2\pi n/60$ ($n$ in rpm) |
| Inertia | $J$ (kg·m²) | Resistance to angular acceleration |
| Efficiency | $\eta$ | $\eta = P_{out}/P_{in}$ |
| Duty cycle | $ED$ (%) | Fraction of time under load, drives thermal limits |
| Stiffness | $k$ (N/m or N·m/rad) | Deflection per unit load, sets positioning accuracy and resonance |
| Bandwidth | $f_{-3dB}$ (Hz) | Frequency at which output amplitude falls by 3 dB |
| Power density | W/kg or W/cm³ | Relevant in mobile or compact designs |

**Mechanical power and torque at the shaft:**

$$P = T\,\omega, \qquad T\,[\text{N·m}] = \frac{9.5493\,P\,[\text{W}]}{n\,[\text{rpm}]}$$

**Example:** A 1.5 kW motor at 1500 rpm delivers $T = 9.5493 \times 1500/1500 = 9.55\ \text{N·m}$. At 3000 rpm the same power gives 4.77 N·m, which shows why gearing (torque-speed trade-off) is central to selection.

### 2. Classification of Actuators

Actuators can be classified along several complementary axes. No single scheme is complete, so engineers use several at once.

#### 2.1 By Energy Source

| Energy Domain | Working Medium | Typical Devices | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Electric | Electrical power | DC, AC induction, PMSM/BLDC, servo, stepper, linear motors, voice coils, solenoids | Precise control, clean, efficient, easy to network and monitor, low maintenance | Lower force density than hydraulics, thermal limits, drive electronics needed |
| Pneumatic | Compressed air (commonly 4 to 8 bar) | Cylinders, rotary actuators, air motors, grippers, vacuum cups, pneumatic muscles | Simple, fast, low cost, clean, inherently safe in explosive atmospheres | Poor stiffness and positioning (air compresses), lower efficiency, compressed-air generation is energy-intensive |
| Hydraulic | Pressurized oil (commonly 100 to 350 bar, and higher in special cases) | Cylinders, hydraulic motors, servo-valves, pumps, proportional valves | Very high force and power density, good stiffness, holds load | Leaks, contamination, noise, heat, maintenance, pump and reservoir infrastructure |
| Thermal | Heat | Shape-memory alloy (SMA) actuators, bimetallic elements, wax-motor valves, thermal expansion | Simple, silent, compact | Slow, low efficiency, limited cycle life and control bandwidth |
| Piezoelectric | Electric field in a crystal or ceramic | Stack actuators, bender, ultrasonic (traveling wave) motors, inertial stick-slip drives | Nanometer resolution, very fast response, high force in small stroke | Very small stroke, high voltage, hysteresis and creep, brittle |
| Magnetostrictive / electroactive | Magnetic or electric field-induced strain | Terfenol-D actuators, dielectric elastomers, ionic polymers | High force (magnetostrictive), large strains (elastomers) | Specialized, costly, limited industrial maturity |
| Chemical / other | Fuel or reaction | Pyrotechnic, combustion actuators | High energy density | Single-use or niche |

[Inference: the pressure ranges above are typical industrial values, and specific components vary widely. Verify against the manufacturer ratings.]

#### 2.2 By Motion Type

| Motion | Examples |
| --- | --- |
| Rotary (continuous) | Motors, air motors, hydraulic motors |
| Rotary (limited angle / part-turn) | Quarter-turn valve actuators, rotary vane, torque motors, galvanometers |
| Linear | Cylinders, linear motors, ball-screw or belt-driven axes, voice coils, solenoids, electric cylinders |
| Multi-axis / parallel | Delta robots, hexapods (Stewart platforms), gantries |
| Oscillatory / vibratory | Ultrasonic transducers, vibratory feeders, shakers |
| Gripping / clamping | Pneumatic, electric, or hydraulic grippers, magnetic chucks, vacuum grippers |

#### 2.3 By Control Type

| Control Class | Behavior | Examples |
| --- | --- | --- |
| On/off (binary, two-position) | Fully on or fully off, position set by end stops | Solenoid valves, pneumatic cylinders with end-position switches, contactor-driven motors |
| Discrete multi-position | A finite set of positions or speeds | Multi-position valves, pole-changing motors, indexing tables |
| Proportional / continuous | Output tracks a continuous command | Proportional valves, servo valves, variable-speed drives |
| Servo (closed-loop) | Feedback regulates position, speed, or torque | Servo motors with encoders, servo-hydraulics, linear-motor stages |
| Open-loop stepping | Discrete steps without feedback (or with optional encoder) | Stepper motors |

#### 2.4 By Level of Integration

| Class | Description |
| --- | --- |
| Basic (dumb) | Responds directly to a signal or power (a solenoid, a contactor-driven motor) |
| Smart / intelligent | Embedded electronics provide local control, diagnostics, and networking (integrated servo motors, smart valve positioners, electric actuators with fieldbus) |
| Mechatronic module | Motor, drive, gearing, sensors, and controller in one unit (electric cylinders, integrated linear axes) |

#### 2.5 By Application Category

| Category | Typical Actuators |
| --- | --- |
| Motion control (machines, robots) | Servo motors, steppers, linear motors, direct-drive torque motors |
| Process control (flow, level, pressure, temperature) | Control valves with pneumatic, electric, or hydraulic operators and positioners, variable-speed pumps and fans |
| Material handling | Induction motors with VFDs, geared motors, pneumatic cylinders |
| Clamping, gripping, pressing | Pneumatic and hydraulic cylinders, electric presses, servo presses |
| Heating and thermal | Solid-state relays with heating elements, thermoelectric coolers |
| Safety and emergency | Spring-return actuators (fail-safe), safety valves, brakes |

### 3. Electric Actuator Families

#### 3.1 Comparison of Common Electric Motors

| Motor Type | Control | Speed / Torque Behavior | Positioning Ability | Typical Uses | Notes |
| --- | --- | --- | --- | --- | --- |
| Brushed DC | Voltage or PWM | Torque proportional to current, speed proportional to voltage | Good with encoder | Small devices, low-cost drives | Brush wear and electrical noise |
| Brushless DC (BLDC) and PMSM | Electronic commutation (drive) | High torque density, efficient, wide speed range | Excellent with encoder or resolver | Servo axes, robots, pumps, fans | Requires a drive with commutation feedback |
| AC induction (squirrel-cage) | Line-fed, or VFD (scalar or vector) | Robust, rated speed near synchronous minus slip | Limited unless vector control with feedback | Pumps, fans, conveyors, compressors | Low cost, robust. Efficiency classes IE1 to IE5 |
| Synchronous reluctance and PM-assisted | VFD | High efficiency without rotor windings | Moderate | Energy-efficient drives | Increasingly used to replace induction motors |
| Stepper (hybrid) | Pulse and direction with a microstepping driver | High holding torque at low speed, torque falls with speed | Open loop (loses steps if overloaded) | 3D printers, light positioning, instruments | Closed-loop steppers add encoder correction |
| Linear motor | Servo drive | Direct thrust, no mechanical transmission | Very high (sub-micron possible) | High-speed, high-precision stages | Expensive, heat and magnet attraction management |
| Voice coil | Current drive | Force proportional to current, limited stroke | Excellent, fast | Fast short-stroke positioning, focusing | Limited stroke |
| Torque motor (direct drive) | Servo drive | High torque at low speed, no gearbox | Excellent | Rotary tables, telescopes, robot joints | Large diameter, costly |
| Solenoid | On/off (or PWM for holding) | Force rises steeply as the air gap closes | Two-position | Valves, latches, locks | Force depends on stroke |

#### 3.2 Motor Fundamentals for Selection

For a permanent-magnet DC-type motor (also a useful model for BLDC/PMSM in the d-q frame at the torque-producing level):

$$T = K_t\,I, \qquad V = K_e\,\omega + I\,R$$

where $K_t$ is the torque constant (N·m/A) and $K_e$ is the back-EMF constant (V·s/rad). In SI units, $K_t = K_e$ for a well-defined line-to-line or phase-equivalent definition. Copper loss (heating) is:

$$P_{cu} = I^2 R$$

Because winding heat scales with $I^2$, and torque with $I$, thermal limits define the **continuous torque** rating, and the drive/magnet limits define the **peak torque** rating.

**Speed-torque curve:** for a DC-type motor at voltage $V$, the torque decreases linearly with speed:

$$T(\omega) = \frac{K_t}{R}\left(V - K_e\,\omega\right)$$

Stall torque (at $\omega = 0$) is $K_t V/R$, and no-load speed (at $T = 0$) is $V/K_e$. Servo systems operate within an envelope bounded by the continuous (thermal) torque line, the intermittent (peak) torque line, and the bus-voltage speed limit.

**Induction motor:** synchronous speed depends on supply frequency $f$ and pole pairs $p$:

$$n_s = \frac{60\,f}{p}\ \text{rpm}, \qquad s = \frac{n_s - n}{n_s}$$

**Example:** A 4-pole (2 pole pairs) induction motor at 50 Hz has $n_s = 60 \times 50/2 = 1500$ rpm. At a slip of 3%, the shaft speed is $1500 \times 0.97 = 1455$ rpm.

**Stepper motor:** step angle $\theta_{step} = 360^\circ / (N_{steps/rev})$. A 200 step/rev motor has 1.8° per full step, and 16× microstepping gives 0.1125° per microstep (positioning accuracy is worse than the microstep resolution suggests, because microstep accuracy depends on torque and load).

#### 3.3 Electric Linear Actuation Mechanisms

| Mechanism | Efficiency | Speed | Accuracy | Notes |
| --- | --- | --- | --- | --- |
| Ball screw | High (around 90%) | Moderate | High | Backdriveable (needs a brake for vertical loads), critical speed limits with long screws |
| Lead screw (acme or trapezoidal) | Low to moderate (about 20 to 50%) | Low | Moderate | Often self-locking, wears, low cost |
| Roller screw | High | Moderate | High | Very high load capacity and life |
| Belt drive | High | High | Moderate | Long strokes, elastic. Not suitable for high-force vertical loads without care |
| Rack and pinion | Moderate to high | High | Moderate (backlash) | Long strokes, high force |
| Linear motor (direct) | High | Very high | Very high | No mechanical wear on the drive path |
| Electric cylinder | Depends on the internal mechanism | Moderate | High | Integrated rod, motor, and guidance that directly replaces a pneumatic cylinder |

**Ball-screw conversion:** for lead $p$ (m/rev), screw efficiency $\eta$, and axial force $F$:

$$T_{screw} = \frac{F\,p}{2\pi\,\eta}, \qquad v = p\,\frac{n}{60}$$

**Example:** Raising a 500 N axial load with a 10 mm lead ($p = 0.010$ m) and $\eta = 0.9$: $T = 500 \times 0.010/(2\pi \times 0.9) = 0.884\ \text{N·m}$ at steady speed, before adding acceleration torque and friction.

### 4. Fluid Power Actuators

#### 4.1 Pneumatic Actuators

Force from a cylinder of bore diameter $D$ (piston area $A = \pi D^2/4$) at gauge pressure $p$:

$$F = p\,A\,\eta_{cyl}$$

The retract (rod-side) force uses the annular area $A_{ann} = \pi (D^2 - d^2)/4$ with rod diameter $d$. Friction and seal losses are captured in $\eta_{cyl}$, commonly around 0.85 to 0.95 for well-lubricated cylinders [Inference: depends on seals, speed, and pressure].

**Example:** A cylinder with a 50 mm bore at 6 bar (0.6 MPa): $A = \pi (0.05)^2/4 = 1.963\times10^{-3}\ \text{m}^2$. The theoretical force is $0.6\times10^6 \times 1.963\times10^{-3} = 1178\ \text{N}$. With $\eta_{cyl} = 0.9$, the usable extend force is about 1060 N. A common sizing practice applies a load ratio (the required force divided by the available force) of no more than about 50 to 70% for dynamic motion, so this cylinder suits a load of roughly 530 to 740 N [Inference: a design rule that varies with speed and application].

**Pneumatic characteristics**

- **Compressibility:** air behaves as a spring, so position control is poor, and stopping at intermediate positions needs proportional valves and feedback. Most cylinders are used end-to-end with mechanical stops and cushioning.
- **Speed control** uses flow-control valves (meter-out is generally preferred for stability with an active load).
- **Fail-safe behavior** is easy: spring-return actuators and valves default to a safe position on loss of air.
- **Energy:** compressed-air systems have low overall efficiency, so leaks and idle consumption matter.
- **Air quality:** filtration, regulation, and lubrication (or oil-free design) affect life, and the required air quality is specified by the manufacturer.
- **Vacuum handling:** ejectors and vacuum cups grip parts using a pressure difference.

#### 4.2 Hydraulic Actuators

Hydraulic cylinder force and speed follow the same area relations, and the hydraulic power is:

$$P_{hyd} = p\,Q$$

where $Q$ is volumetric flow (m³/s) and $p$ is pressure (Pa). Cylinder speed is $v = Q/A$.

**Example:** A cylinder with a 63 mm bore at 160 bar (16 MPa): $A = \pi (0.063)^2/4 = 3.117\times10^{-3}\ \text{m}^2$. Force $= 16\times10^6 \times 3.117\times10^{-3} \approx 49.9\ \text{kN}$. For a speed of 0.2 m/s the flow is $Q = A\,v = 3.117\times10^{-3} \times 0.2 = 6.23\times10^{-4}\ \text{m}^3/\text{s} \approx 37.4\ \text{L/min}$, and the hydraulic power is $16\times10^6 \times 6.23\times10^{-4} = 9.97\ \text{kW}$ (motor and pump inefficiency raises the electrical input).

**Hydraulic characteristics**

- **High force density and stiffness** because oil is nearly incompressible, so hydraulics dominate presses, heavy lifting, injection molding, and mobile machinery.
- **Servo-hydraulic and proportional valves** provide precise force and position control at high bandwidth.
- **Electro-hydraulic and electro-hydrostatic actuators (EHA)** combine an electric motor-pump with a local hydraulic circuit, reducing plumbing and centralizing power. Servo-pump drives (a variable-speed motor driving a fixed pump) cut standby losses compared with constant-speed pumps.
- **Drawbacks:** leakage, fluid conditioning and contamination control, temperature management, noise, and fire risk with mineral oils.

#### 4.3 Comparison of Electric, Pneumatic, and Hydraulic

| Criterion | Electric | Pneumatic | Hydraulic |
| --- | --- | --- | --- |
| Force / power density | Moderate | Low to moderate | Very high |
| Positioning accuracy | Excellent | Poor to moderate | Good to excellent (servo) |
| Speed | Wide range | High (light loads) | Moderate to high |
| Stiffness | High (with a rigid mechanism) | Low | High |
| Energy efficiency | High | Low | Moderate |
| Controllability and programmability | Excellent | Limited without proportional valves | Good with servo valves |
| Cleanliness | Clean | Clean (exhaust air, oil mist if lubricated) | Leak risk |
| Maintenance | Low | Low to moderate | Higher |
| Initial cost | Moderate to high | Low | Moderate to high |
| Diagnostics and connectivity | Excellent | Limited (improving with smart valves) | Improving |
| Hazardous-area suitability | Needs protection (Ex) | Naturally suitable | Needs care (fire risk) |
| Typical uses | Robotics, machine tools, packaging | Pick-and-place, clamping, simple automation | Presses, heavy lifting, mobile equipment |

### 5. Process Actuators: Control Valves and Their Operators

In process industries, the final control element is often a **control valve** with an actuator and positioner.

| Valve Motion | Valve Types | Actuator Types |
| --- | --- | --- |
| Linear (stem) | Globe, gate, diaphragm, needle | Pneumatic spring-diaphragm, piston, electric linear, electro-hydraulic |
| Rotary (quarter-turn) | Ball, butterfly, plug, damper | Pneumatic scotch-yoke or rack-and-pinion, electric part-turn, hydraulic |
| Multi-turn | Gate, sluice | Electric multi-turn with gear unit |

**Key elements**

- **Positioner:** a device that compares the command (commonly 4-20 mA, with a HART, fieldbus, or IO-Link digital option) to the stem position and adjusts air supply to reduce error. Smart positioners provide diagnostics (friction, stiction, travel, and air consumption).
- **Fail action:** spring-return (fail-open or fail-closed) on air loss, double-acting (fail-in-place), and battery or capacitor backup for electric actuators. The choice follows the process safety analysis.
- **Valve flow coefficient:** for liquids, the flow relation uses $C_v$ (US) or $K_v$ (metric):

$$Q = K_v\sqrt{\frac{\Delta p}{\rho/\rho_w}}$$

with $Q$ in m³/h, $\Delta p$ in bar, and $\rho/\rho_w$ the relative density. Sizing normally follows IEC 60534 (or ISA equivalents), including checks for cavitation, flashing, choked flow, and noise.

- **Actuator sizing:** thrust or torque must overcome the fluid forces (unbalanced plug area times $\Delta p$), packing friction, seat load for tight shutoff, and a safety margin. Manufacturers' sizing software follows the valve data.
- **Valve characteristics:** linear, equal-percentage, quick-opening. The installed characteristic depends on the ratio of valve pressure drop to system pressure drop.
- **Stroking speed:** water hammer and process dynamics limit closure time.
- **Partial-stroke testing (PST):** periodically moves a safety valve through a small portion of its travel to detect sticking, without interrupting the process (a functional-safety technique).

**Variable-speed drives as final control elements.** For pumps and fans, a VFD adjusts flow by speed instead of throttling. By the affinity laws:

$$\frac{Q_2}{Q_1} = \frac{n_2}{n_1}, \quad \frac{H_2}{H_1} = \left(\frac{n_2}{n_1}\right)^2, \quad \frac{P_2}{P_1} = \left(\frac{n_2}{n_1}\right)^3$$

**Example:** Reducing a fan to 80% speed cuts flow to 80% but the shaft power to $0.8^3 = 51.2\%$, which explains the large energy savings of speed control in variable-load centrifugal applications (real savings depend on the system curve and drive losses).

### 6. Specification Parameters for Selection

#### 6.1 Requirements Definition Checklist

| Category | Questions to Answer |
| --- | --- |
| Motion | Stroke or angle, velocity, acceleration, jerk, move profile, cycle time, dwell |
| Load | Mass and inertia, external forces (gravity, process, friction), orientation (horizontal or vertical), side loads and moments, overhung loads |
| Precision | Positioning accuracy, repeatability, resolution, settling time, following error, stiffness needs |
| Duty | Continuous or intermittent, duty cycle, operating hours, cycles per year, expected life |
| Energy and power | Available supply (voltage, air or oil pressure), power budget, regeneration, peak demand |
| Environment | Temperature range, humidity, ingress protection (IP rating), washdown, dust, corrosive media, vibration, radiation, cleanroom class, altitude |
| Hazardous area | Explosive atmospheres (ATEX, IECEx, NEC/CEC zones and divisions) |
| Safety | Fail-safe position, holding brake, safe torque off, required Safety Integrity Level (SIL) or Performance Level (PL), emergency stop behavior |
| Integration | Control interface (analog, pulse/direction, fieldbus, industrial Ethernet, IO-Link), mounting, size and weight limits, connector standards |
| Lifecycle | Maintenance access, spare parts, supplier support, standardization across the plant, expected service life |
| Cost | Purchase price, installation, commissioning, energy, maintenance, and downtime cost (total cost of ownership) |

#### 6.2 Typical Performance Metrics

- **Continuous (rated) torque or force:** what the actuator can deliver indefinitely without overheating, at a specified ambient temperature and cooling.
- **Peak torque or force:** available for short durations (acceleration), limited by the drive current and magnetic saturation.
- **RMS load:** the equivalent thermal load over the duty cycle. Compare it against the continuous rating.
- **Speed and stroke limits:** maximum speed, critical speed of screws, and bearing limits.
- **Resolution and repeatability:** feedback resolution, mechanical backlash, and compliance.
- **Bandwidth and settling time:** how fast the actuator responds, relevant for control loops.
- **Backlash and lost motion:** matter for positioning accuracy and stability.
- **Efficiency and heat dissipation:** determine cooling needs and energy use.
- **Holding capability:** whether the actuator holds position unpowered (self-locking screw, brake, hydraulic check valve) or needs continuous power (some electric motors, air cylinders with pressure).
- **Ingress protection and certifications:** IP ratings, ATEX/IECEx, UL/CSA, and functional-safety certifications.

### 7. Sizing Methodology for Electric Servo Axes

The standard procedure is: define the motion profile, compute load torque and inertia reflected to the motor, calculate peak and RMS torque and required speed, apply a safety margin, and check the motor-drive-gearbox combination against the limits.

```mermaid
flowchart TD
    A["1. Define motion profile: distance, time, velocity, acceleration, dwell"] --> B["2. Model the mechanism: screw, belt, gearbox, mass, friction"]
    B --> C["3. Reflect load inertia and torque to the motor shaft"]
    C --> D["4. Compute torque profile: accelerate, constant, decelerate, dwell"]
    D --> E["5. Determine peak torque, RMS torque, maximum speed"]
    E --> F["6. Select motor: T_cont >= T_rms with margin, T_peak >= T_max, speed within rating"]
    F --> G["7. Check inertia ratio, drive current and voltage, brake, regeneration"]
    G --> H{"All constraints met?"}
    H -- No --> I["Adjust: gear ratio, screw lead, motor size, profile"]
    I --> B
    H -- Yes --> J["8. Verify thermal, life, safety, and integration, then document"]
```

#### 7.1 Reflected Inertia and Gear Ratio

With gear ratio $N$ (motor turns per load turn, $N > 1$ for a reducer) and gearbox efficiency $\eta_g$, the load inertia $J_L$ reflected to the motor shaft and the load torque $T_L$ reflected to the motor shaft are:

$$J_{L,refl} = \frac{J_L}{N^2}, \qquad T_{L,refl} = \frac{T_L}{N\,\eta_g}$$

For a linear load of mass $m$ driven by a screw of lead $p$, the equivalent rotary inertia at the screw is:

$$J_{m,eq} = m\left(\frac{p}{2\pi}\right)^2$$

The total inertia at the motor shaft is $J_{tot} = J_{motor} + J_{coupling} + J_{screw} + J_{L,refl}$.

**Inertia matching.** The ratio $J_{L,refl}/J_{motor}$ influences controllability and settling. Low ratios (roughly 1:1 to 5:1) are common guidance for dynamic, precise axes, while higher ratios (10:1 and beyond) are used for less demanding motions with a well-tuned drive and a rigid coupling [Inference: guideline values that vary by manufacturer and control method]. For a purely inertial load with a fixed motor and ratio, peak acceleration torque is minimized when the reflected load inertia equals the motor inertia, giving the classical "matched inertia" gear ratio:

$$N_{opt} = \sqrt{\frac{J_L}{J_{motor}}}$$

#### 7.2 Torque Components

For a motor accelerating total inertia $J_{tot}$ at angular acceleration $\alpha$, with friction torque $T_f$ and load torque $T_{load}$ at the motor shaft:

$$T_{motor} = J_{tot}\,\alpha + T_f + T_{load}$$

For a vertical axis, the gravity torque ($m g p/(2\pi\eta)$ for a screw) is always present and must be handled by a holding brake or a counterbalance.

#### 7.3 Move Profile Calculations

For a **trapezoidal profile** covering distance $s$ in time $t_{tot}$ with equal acceleration and deceleration time $t_a$ and a constant-velocity phase $t_c$ (so $t_{tot} = 2t_a + t_c$), the peak velocity is:

$$v_{max} = \frac{s}{t_{tot} - t_a}$$

and the acceleration is $a = v_{max}/t_a$. A **triangular profile** (no constant-velocity phase, $t_c = 0$) needs $v_{max} = 2s/t_{tot}$ and $a = 4s/t_{tot}^2$, which is the minimum-time move for a given peak acceleration. S-curve (jerk-limited) profiles reduce vibration, at the cost of a slightly higher peak acceleration for the same move time.

#### 7.4 RMS Torque

The equivalent thermal load is the RMS torque over the complete cycle, including dwell:

$$T_{rms} = \sqrt{\frac{\sum_{i} T_i^2\,t_i}{\sum_i t_i}}$$

The continuous torque rating (at the actual ambient temperature and mounting) should exceed $T_{rms}$ with margin. Also check the peak torque against the motor peak rating and the drive's peak current, and the maximum speed against the motor and bus-voltage limit (because the back-EMF at high speed limits the available torque).

#### 7.5 Worked Example: Ball-Screw Servo Axis

**Requirements.** A horizontal axis moves a 40 kg carriage 0.30 m in 0.5 s (move) with a 0.5 s dwell (cycle time 1.0 s). Ball screw lead $p = 10$ mm/rev, efficiency 0.9, screw inertia $1.0\times10^{-4}\ \text{kg·m}^2$, coupling inertia $0.2\times10^{-4}\ \text{kg·m}^2$, friction force (guides) 40 N, direct drive (no gearbox, $N = 1$). Use a triangular-style profile with a short constant-velocity phase for simplicity: accelerate for 0.15 s, constant velocity 0.2 s, decelerate 0.15 s.

**Step 1: Profile.**

- $v_{max} = s/(t_{tot} - t_a) = 0.30/(0.5 - 0.15) = 0.857\ \text{m/s}$.
- $a = v_{max}/t_a = 0.857/0.15 = 5.71\ \text{m/s}^2$ (about 0.58 g).
- Screw speed at $v_{max}$: $n = v_{max}/p \times 60 = 0.857/0.010 \times 60 = 5143\ \text{rpm}$ ($\omega = 538.6$ rad/s).

**Step 2: Check screw critical speed** against the manufacturer's data for the chosen screw length and diameter. The critical speed depends on the screw geometry and end supports. This example assumes it is above 5143 rpm with margin.

**Step 3: Force and torque.**

- Acceleration force: $F_a = m a = 40 \times 5.71 = 228.4\ \text{N}$; friction $F_f = 40\ \text{N}$.
- Force during acceleration: $228.4 + 40 = 268.4\ \text{N}$. During constant velocity: $40\ \text{N}$. During deceleration: $-228.4 + 40 = -188.4\ \text{N}$.
- Equivalent screw torque (per Section 3.3, $T = F p/(2\pi\eta)$, with forward efficiency applied when the motor drives the load): $T = F \times 0.010/(2\pi \times 0.9) = F \times 1.768\times10^{-3}\ \text{N·m per N}$.
- Load torque: acceleration $0.4746\ \text{N·m}$, constant velocity $0.0707\ \text{N·m}$, deceleration (the load helps, so an efficiency factor of the reverse direction applies, approximated here as $F p \eta/(2\pi)$) $-188.4 \times 0.010 \times 0.9/(2\pi) = -0.2699\ \text{N·m}$.

**Step 4: Rotary inertia.**

- Carriage reflected inertia: $J_m = m(p/2\pi)^2 = 40 \times (0.010/6.2832)^2 = 40 \times 2.533\times10^{-6} = 1.013\times10^{-4}\ \text{kg·m}^2$.
- Load-side total (carriage + screw + coupling) $= 1.013\times10^{-4} + 1.0\times10^{-4} + 0.2\times10^{-4} = 2.213\times10^{-4}\ \text{kg·m}^2$.

**Step 4b: Candidate motor.** Assume a servo motor with rotor inertia $J_{motor} = 0.8\times10^{-4}\ \text{kg·m}^2$, continuous torque 1.3 N·m, peak torque 4.0 N·m, and rated speed 6000 rpm (values for illustration). Inertia ratio $= 2.213\times10^{-4}/0.8\times10^{-4} = 2.77$, which is comfortably low.

**Step 5: Total torque profile.** Total inertia $J_{tot} = 2.213\times10^{-4} + 0.8\times10^{-4} = 3.013\times10^{-4}\ \text{kg·m}^2$. Angular acceleration $\alpha = a\,(2\pi/p) = 5.71 \times 628.32 = 3588\ \text{rad/s}^2$. The inertial torque for the motor rotor itself is $J_{motor}\,\alpha = 0.8\times10^{-4} \times 3588 = 0.287\ \text{N·m}$. The mechanical load torque already includes carriage acceleration (via force), so add the screw and coupling inertia terms: $(1.0 + 0.2)\times10^{-4} \times 3588 = 0.4306\ \text{N·m}$.

| Phase | Duration (s) | Load torque (N·m) | Added rotor, screw, coupling inertial torque (N·m) | Total $T_i$ (N·m) |
| --- | --- | --- | --- | --- |
| Accelerate | 0.15 | 0.4746 | $+(0.287 + 0.4306) = +0.7176$ | 1.192 |
| Constant velocity | 0.20 | 0.0707 | 0 | 0.071 |
| Decelerate | 0.15 | -0.2699 | $-0.7176$ | -0.988 |
| Dwell | 0.50 | 0 | 0 | 0 |

**Step 6: RMS and peak.**

$$T_{rms} = \sqrt{\frac{1.192^2(0.15) + 0.071^2(0.20) + 0.988^2(0.15) + 0}{1.0}} = \sqrt{0.2131 + 0.0010 + 0.1464} = \sqrt{0.3605} \approx 0.60\ \text{N·m}$$

- $T_{peak} = 1.19\ \text{N·m}$, well below 4.0 N·m.
- $T_{rms} = 0.60\ \text{N·m}$ versus 1.3 N·m continuous, a margin of about 2.2×.
- Speed 5143 rpm is within 6000 rpm, but at 86% of the rating, so check that the drive bus voltage provides the required torque at this speed (torque-speed curve), because back-EMF reduces available torque near rated speed.
- Mechanical power at peak: $T \omega \approx 1.19 \times 538.6 \approx 641\ \text{W}$ during acceleration, and the drive and any braking resistor must handle regeneration during deceleration.

**Conclusion of the example:** the candidate motor meets the requirements with thermal margin, provided the torque-speed curve confirms available torque at 5143 rpm and the screw critical speed is adequate. If the speed limit were tight, a screw with a larger lead would lower the rpm, at the cost of more motor torque and lower resolution. [Inference: all component data in this example are illustrative, so use manufacturer values for real designs.]

#### 7.6 Python Sizing Helper

```python
import numpy as np

def size_screw_axis(m, s, t_a, t_c, t_dwell, p, eta, f_fric,
                    J_screw, J_coupling, J_motor, N=1.0):
    """Simple trapezoidal-profile sizing of a horizontal ball-screw axis.
    Units: kg, m, s, N, kg*m^2. Returns torque phases and summary values."""
    t_move = 2 * t_a + t_c
    v_max = s / (t_move - t_a)
    a = v_max / t_a
    k = 2 * np.pi / p                        # rad per metre at the screw
    alpha = a * k * N                        # motor-side accel (N = motor/screw)
    omega = v_max * k * N

    J_carriage = m * (p / (2 * np.pi)) ** 2
    J_load_refl = (J_carriage + J_screw + J_coupling) / N ** 2
    J_total = J_load_refl + J_motor

    def tq(force, driving):
        eff = 1 / eta if driving else eta
        return force * p / (2 * np.pi) * eff / N

    F_acc = m * a + f_fric
    F_dec = -m * a + f_fric
    T_acc = tq(F_acc, True) + (J_screw + J_coupling) * alpha / N**2 + J_motor * alpha
    T_cv = tq(f_fric, True)
    T_dec = tq(F_dec, F_dec > 0) - ((J_screw + J_coupling) * alpha / N**2 + J_motor * alpha)

    phases = [(T_acc, t_a), (T_cv, t_c), (T_dec, t_a), (0.0, t_dwell)]
    cycle = sum(t for _, t in phases)
    T_rms = np.sqrt(sum(T**2 * t for T, t in phases) / cycle)
    T_peak = max(abs(T_acc), abs(T_dec))

    return dict(v_max=v_max, a=a, rpm=omega * 60 / (2 * np.pi),
                T_acc=T_acc, T_cv=T_cv, T_dec=T_dec,
                T_peak=T_peak, T_rms=T_rms,
                inertia_ratio=J_load_refl / J_motor)

res = size_screw_axis(m=40, s=0.30, t_a=0.15, t_c=0.20, t_dwell=0.50,
                      p=0.010, eta=0.9, f_fric=40,
                      J_screw=1.0e-4, J_coupling=0.2e-4, J_motor=0.8e-4)
for k, v in res.items():
    print(f"{k:14s} {v:8.3f}")

# Margins against a candidate motor (illustrative values)
T_cont, T_pk, rpm_max = 1.3, 4.0, 6000
print(f"\nThermal margin  : {T_cont / res['T_rms']:.2f}x")
print(f"Peak margin     : {T_pk / res['T_peak']:.2f}x")
print(f"Speed usage     : {100 * res['rpm'] / rpm_max:.0f}% of rating")
```

**Output** (approximate, rounded. The script computes the same profile as the worked example, so small differences arise from rounding and from the simplified deceleration-efficiency handling)

```text
v_max             0.857
a                 5.714
rpm            5142.857
T_acc             1.193
T_cv              0.071
T_dec            -0.988
T_peak            1.193
T_rms             0.600
inertia_ratio     2.767

Thermal margin  : 2.17x
Peak margin     : 3.35x
Speed usage     : 86% of rating
```

### 8. Sizing Pneumatic and Hydraulic Actuators

#### 8.1 Pneumatic Cylinder Sizing Steps

1. **Determine the required force** including load, friction, and acceleration ($F = m a + F_{load} + F_{friction}$), then divide by the target load ratio (for example 0.5 to 0.7) to find the required theoretical force.
2. **Choose the operating pressure** below the supply pressure, allowing for regulator and line drops (for example 5 to 6 bar working pressure from a 7 bar supply).
3. **Compute the bore:** $D = \sqrt{4F_{th}/(\pi p)}$, and round up to the next standard bore.
4. **Check the rod** for buckling (Euler) on long strokes with compressive load, and check side loads and bearing limits.
5. **Compute air consumption** for the required cycle rate, to size the valve, tubing, and compressor capacity. Free-air volume per stroke is approximately $V_{stroke}\,(p_{abs}/p_{atm})$.
6. **Select speed control and cushioning:** the kinetic energy at the stroke end must not exceed the cushion rating.
7. **Choose valve size** to reach the target speed. The required flow (or $C_v$) increases with piston area and speed.

**Example: Air Consumption.** A 50 mm bore, 200 mm stroke cylinder at 6 bar gauge (7 bar absolute; take atmospheric pressure as 1.013 bar) requires per extend stroke: $V = 1.963\times10^{-3} \times 0.2 = 3.93\times10^{-4}\ \text{m}^3 = 0.393\ \text{L}$. Free-air volume $= 0.393 \times 7.0/1.013 \approx 2.72\ \text{L}$. At 30 double strokes per minute (ignoring the rod-side volume for simplicity), consumption is about $2.72 \times 30 = 82\ \text{L/min}$ of free air, for one direction. Both directions and dead volumes increase this, so compressor and valve sizing must include them.

**Example: Required Bore.** A load of 300 N with a 0.6 load ratio needs a theoretical force of 500 N. At 6 bar: $D = \sqrt{4\times500/(\pi\times0.6\times10^{6})} = \sqrt{1.061\times10^{-3}} = 0.0326\ \text{m}$, so choose the next standard bore (40 mm in common series).

#### 8.2 Hydraulic Sizing Steps

1. **Force and speed requirement:** required force $F$ and speed $v$ across the cycle.
2. **System pressure:** choose from standard levels (for example 160 or 210 bar), then bore $D = \sqrt{4F/(\pi p \eta)}$.
3. **Flow:** $Q = A v$ during the fastest motion. Combine cylinder flows to size pump and valves, and account for area ratio differences in single-rod cylinders (the return flow from the rod-side is smaller than the flow into the cap side).
4. **Pump and motor:** $P_{motor} = p\,Q/\eta_{total}$, and choose pump displacement and speed for the flow.
5. **Valves and lines:** keep pressure drops and velocities within recommended limits to avoid heat and noise.
6. **Heat balance:** inefficiency becomes heat. A cooler and reservoir sizing may be required.
7. **Safety:** relief valves, load-holding valves, accumulators, and filtration.

### 9. Thermal, Environmental, and Reliability Considerations

- **Thermal derating:** motor continuous torque falls with ambient temperature above the rated value (commonly 40 °C), altitude, and restricted cooling. Check the manufacturer's derating curves. Winding insulation class limits the maximum temperature.
- **Duty and thermal time constant:** short bursts may exceed continuous ratings if the thermal time constant is long relative to the burst.
- **Ingress protection (IP code):** IP65 (dust-tight, water jets), IP67 (temporary immersion), IP69K (high-pressure hot washdown) suit different environments. Verify seals on cables and connectors as well.
- **Hazardous areas:** electric actuators need explosion-protected construction (flameproof, increased safety, or intrinsic safety) certified for the zone, whereas pneumatic actuators are commonly acceptable for hazardous zones when their electronics (positioners, solenoids) are certified.
- **Vibration, shock, and mounting:** verify with manufacturer specifications for shock loads and mounting orientation.
- **Contamination:** dust in pneumatics, coolant and swarf near machine tools, and clean-room outgassing all restrict material and lubricant choices.
- **Lifetime estimation:** bearing life follows $L_{10} = (C/P)^{p}$ (in millions of revolutions) with $p = 3$ for ball bearings and $10/3$ for roller bearings. Ball-screw life is calculated from the dynamic load rating and the equivalent load. Cylinder life depends on seal wear, side loading, and stroke length. Reliability metrics such as MTBF and B10 life are used at the system level.
- **Mechanical resonance:** compliance in couplings, belts, and structures produces resonances that limit servo bandwidth. Stiffer transmission elements raise the resonant frequency, and notch filters in the drive can suppress it.
- **Backlash:** affects positioning and may cause limit cycles under closed-loop control. Preloaded ball screws and zero-backlash gearboxes reduce it.
- **Brakes:** holding brakes (spring-applied, electrically released) hold vertical loads on power loss. They are intended for holding, not for routine dynamic braking, unless rated for it.

### 10. Safety and Functional Safety

- **Safe states and fail actions:** define whether the actuator should fail open, fail closed, fail in place, or drive to a specific position on loss of power, signal, or air. The process hazard analysis (HAZOP, LOPA) sets the requirement.
- **Functional safety standards:** IEC 61508 and IEC 61511 (process) define Safety Integrity Levels (SIL 1 to 4) for safety instrumented functions that include actuators and final elements. ISO 13849-1 (Performance Levels a to e) and IEC 62061 (SIL) apply to machinery. Final-element components are commonly certified with failure rate data ($\lambda_{DU}$, safe failure fraction, PFDavg) and proof-test requirements.
- **Safe drive functions:** modern drives include Safe Torque Off (STO), Safe Stop 1 and 2 (SS1, SS2), Safely Limited Speed (SLS), and Safe Direction, described in IEC 61800-5-2.
- **Redundancy and diagnostics:** dual-channel shutoff, valve partial-stroke testing, and monitoring of position feedback improve diagnostic coverage.
- **Mechanical hazards:** pinch points, stored energy (compressed air, hydraulic accumulators, springs, gravity), and unexpected motion during maintenance require lockout/tagout and energy-isolation design.
- **Force and speed limiting for collaborative operation:** collaborative robots limit force and speed according to ISO 10218 and ISO/TS 15066 principles, which influences actuator selection (low-inertia, backdriveable, torque-sensing joints).
- **Cybersecurity:** networked drives and smart positioners have write access to speed, torque, and limit parameters, so protect them with authentication, network segmentation, and change logging.

[Inference: specific certification requirements and standard editions differ by industry and region. Verify against the current standards.]

### 11. Control Interfaces and Integration

| Interface | Typical Use | Notes |
| --- | --- | --- |
| Discrete I/O (24 V DC) | Solenoid valves, contactors, limit switches | Simple, and diagnostics are limited to end-position feedback |
| Analog (4-20 mA, 0-10 V, ±10 V) | Positioners, proportional valves, drive speed or torque references | Susceptible to noise and drift, and live-zero on 4-20 mA gives fault detection |
| Pulse and direction / quadrature | Stepper drives, simple servo positioning | Fast, but no feedback of status without extra signals |
| HART over 4-20 mA | Smart positioners and valve controllers | Configuration and diagnostics over existing wiring |
| IO-Link | Smart pneumatic valve terminals, grippers, small electric actuators | Point-to-point digital link with parameterization and diagnostics |
| Fieldbus and industrial Ethernet (PROFINET, EtherCAT, EtherNet/IP, Modbus TCP, CANopen) | Servo drives, drive-based axes, valve islands | Cyclic process data plus acyclic configuration. Deterministic options (EtherCAT, PROFINET IRT, TSN) support synchronized motion |
| Motion profiles (CiA 402, PLCopen Motion Control) | Standardized drive control models and function blocks | Improves portability across vendors |
| OPC UA | Vendor-neutral integration with MES, historians, and cloud | Companion specifications exist for some device families |

**Diagnostics and condition monitoring in Industry 4.0.** Smart actuators expose motor current, temperature, vibration, position error, cycle counts, air consumption, and valve signatures. Analysis of these signals supports predictive maintenance: rising friction (worn guides, stiction in valves), backlash growth, bearing degradation, seal leakage (increased pneumatic consumption or slower stroke), and gradual thermal drift. Configure data collection with timestamps and metadata so trends are meaningful.

**Energy management.** Regenerative drives return braking energy to the DC bus or grid. Servo-pump hydraulics avoid idling losses. Pneumatic energy is reduced by leak management, pressure optimization, and shut-off valves on idle machines. Compare options by energy per cycle and by total cost of ownership.

### 12. Selection Methodology

#### 12.1 Decision Flow

```mermaid
flowchart TD
    A["Define motion, load, precision, duty, environment, safety"] --> B{"Very high force or power, compact, stiff?"}
    B -- Yes --> H["Hydraulic or servo-hydraulic"]
    B -- No --> C{"Precise position, velocity, or force control, or programmable profiles?"}
    C -- Yes --> E["Electric servo, stepper, linear motor, or electric cylinder"]
    C -- No --> D{"Simple end-to-end motion, low cost, fast, clean, hazardous area?"}
    D -- Yes --> P["Pneumatic cylinder or rotary actuator"]
    D -- No --> F{"Continuous rotation at mostly constant load: pumps, fans, conveyors?"}
    F -- Yes --> M["Induction or synchronous motor with VFD"]
    F -- No --> G{"Very small stroke with nanometer resolution?"}
    G -- Yes --> Z["Piezoelectric or voice coil"]
    G -- No --> R["Re-examine requirements or consider hybrid solutions"]
```

#### 12.2 Quick Selection Guide

| Application | Typical Actuator Choice | Reasoning |
| --- | --- | --- |
| CNC and machine-tool axes | Servo motor with ball screw, or linear motor | High precision, stiffness, and dynamics |
| Robot joints | PMSM servo with a low-backlash reducer, or direct-drive torque motors | High torque density, precision, and integration |
| Pick-and-place, light assembly | Pneumatic cylinders or small electric axes | Low cost and speed for end-to-end motions |
| Conveyors, mixers, pumps, fans | Induction motor plus VFD | Robust, efficient, and speed adjustable |
| Fine positioning (optics, semiconductor) | Piezo stages, voice coils, air-bearing linear motors | Nanometer to micrometer resolution |
| Presses, heavy forming | Hydraulic cylinders, servo-hydraulics, or servo-electric presses | Very high forces |
| Process control valves | Pneumatic diaphragm or piston actuator with a positioner, or electric quarter-turn or multi-turn | Fail-safe and proportional control |
| Machine safety (locks, clamps) | Spring-applied, fail-safe solenoids and pneumatic clamps | Safe state on power loss |
| Grippers | Pneumatic (fast, cheap), or electric (programmable force and stroke) | Trade-off between cost and flexibility |
| Small indexing and 3D printing | Stepper motors (closed-loop if needed) | Low cost, open-loop positioning at modest loads |

#### 12.3 Weighted Decision Matrix

For multi-criteria comparison of alternatives, assign weights $w_j$ (summing to 1) to criteria (performance, cost, energy, maintenance, integration, safety, lifetime), score each candidate $s_{ij}$ (for example 1 to 5), and compute:

$$S_i = \sum_j w_j\,s_{ij}$$

**Example:** For a packaging axis with weights performance 0.30, total cost 0.25, energy 0.15, maintenance 0.15, integration 0.15:

| Option | Perf. | Cost | Energy | Maint. | Integr. | Weighted score |
| --- | --- | --- | --- | --- | --- | --- |
| Pneumatic cylinder with a positioner | 2 | 5 | 2 | 4 | 3 | $0.6 + 1.25 + 0.3 + 0.6 + 0.45 = 3.20$ |
| Electric cylinder | 4 | 3 | 5 | 5 | 5 | $1.2 + 0.75 + 0.75 + 0.75 + 0.75 = 4.20$ |
| Servo motor with belt axis | 5 | 2 | 4 | 4 | 5 | $1.5 + 0.5 + 0.6 + 0.6 + 0.75 = 3.95$ |

Scores and weights are subjective, so run a sensitivity analysis: change each weight and check whether the ranking changes. The matrix supports, but does not replace, engineering judgment and requirement checks (a candidate that fails a hard constraint is excluded regardless of its score).

#### 12.4 Total Cost of Ownership

$$TCO = C_{purchase} + C_{install} + C_{energy} + C_{maint} + C_{downtime} + C_{disposal}$$

Energy cost over $N$ years is $C_{energy} = P_{avg}\,h\,c_e\,N$ (with average electrical power $P_{avg}$ in kW, annual operating hours $h$, and electricity price $c_e$ per kWh). For continuously running actuators such as pumps, fans, and compressed-air systems, energy typically exceeds the purchase price many times over across the equipment life, so efficiency is a primary selection criterion for those applications [Inference: the ratio depends on the application and energy prices].

**Example:** A 5.5 kW pump motor with an average electrical input of 4.5 kW, 6000 h/year, at 0.12 per kWh gives an annual energy cost of $4.5 \times 6000 \times 0.12 = 3240$ (currency units per year). Over 10 years this is about 32 400, which is many times the motor's purchase price, so a higher-efficiency motor or a VFD that saves even 10% pays back quickly.

### 13. Common Pitfalls and Troubleshooting

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Sizing on peak torque only | Motor overheats (RMS torque exceeds the continuous rating) | Compute RMS over the full cycle, including dwell and dwell temperature |
| Ignoring reflected inertia | Poor tuning, oscillation, long settling | Check the inertia ratio, adjust the gear ratio, or pick a higher-inertia motor |
| Neglecting torque-speed limits | Insufficient torque at high speed (back-EMF and bus voltage) | Check the torque-speed curve at the operating speed |
| Underestimating friction and process forces | Stalled or slow actuator | Include static and dynamic friction with margin, and measure where possible |
| Running pneumatics at full load ratio | Erratic speed, stall, wear | Keep the load ratio moderate (about 50 to 70% guideline) |
| Ignoring pressure drop in pneumatic lines and valves | Insufficient speed or force | Size tubing and valves for flow at the required speed |
| Not accounting for gravity on vertical axes | Load drops on power loss | Add a brake, counterbalance, or self-locking mechanism, and verify safe stop behavior |
| Selecting a screw beyond its critical speed | Whip, vibration, failure | Check critical speed and column buckling with manufacturer data |
| Overlooking ambient temperature and derating | Premature thermal shutdowns | Apply the derating curve and improve cooling |
| Mismatching fail-safe action to the process hazard | Unsafe state after a fault | Derive the fail action from the hazard analysis, and test it |
| Overspecifying (oversizing) | Higher cost, inefficiency, poor resolution or power factor | Size with sensible margins (commonly 20 to 30% torque margin [Inference: practice varies]) |
| Ignoring regeneration | Drive overvoltage faults | Size braking resistors or a regenerative unit |
| Poor cable, grounding, and shielding on drives | EMI, faults in encoders and networks | Follow drive installation guidance with shielded motor cables and 360° terminations |
| Stiction and backlash in valves | Limit cycling in control loops | Use a positioner, check packing, and tune the loop, or use a valve with low friction |
| Skipping commissioning verification | Latent errors | Verify with move tests, torque, current, temperature, and stop-time measurements |

**Key Points**

- Actuators convert control signals and energy into physical action. Classify them by energy source (electric, pneumatic, hydraulic, thermal, piezo), motion type, control type, and level of integration, and use several axes at once.
- Electric actuators excel in precision, controllability, efficiency, and diagnostics. Pneumatic actuators are simple, fast, and clean but compressible. Hydraulic actuators offer the highest force density and stiffness at the cost of complexity and maintenance.
- Selection starts from a requirements checklist covering motion, load, precision, duty, environment, safety, integration, and lifecycle cost, before any product is chosen.
- Servo sizing works from the motion profile to reflected inertia, torque profile, peak and RMS torque, and speed, and checks them against continuous torque, peak torque, and torque-speed limits with margin. Inertia ratio and gear ratio influence dynamic performance.
- Pneumatic and hydraulic sizing use force = pressure × area, with load-ratio margins, flow for speed, and attention to air consumption or heat generation.
- Process valves need actuator thrust or torque to overcome fluid forces, friction, and seat load, together with a positioner and a fail action derived from the safety analysis.
- Thermal derating, environment ratings, hazardous-area certification, and lifetime calculations decide whether a nominally suitable actuator survives in service.
- Functional safety (IEC 61508, IEC 61511, ISO 13849, IEC 62061) and safe drive functions (STO, SS1, SLS) shape the choice of drives, brakes, and fail-safe elements.
- In Industry 4.0, smart actuators supply diagnostics and energy data over fieldbus, IO-Link, and OPC UA, which enables predictive maintenance, provided that cybersecurity and change control protect write access.
- Decision matrices and total-cost-of-ownership analysis support the final choice, but hard requirements and engineering judgment take precedence over any score.

**Conclusion**

Actuator selection is a structured process of translating physical and operational requirements into an energy domain, an actuator family, and a properly sized, safe, integrable device. Electric drives dominate where precision, efficiency, and connectivity matter, pneumatics remain the economical choice for simple, fast, end-to-end motions, and hydraulics remain unmatched for very high forces. A disciplined workflow of defining requirements, calculating profiles and loads (including reflected inertia, RMS torque, and forces), applying margins, checking environmental, safety, and control-interface fit, and comparing lifecycle cost yields actuators that perform reliably and can be monitored, maintained, and secured as part of a connected Industry 4.0 system.

**Related Topics**

- DC, BLDC, and PMSM motor modeling and control (field-oriented control)
- AC induction motors and variable-frequency drives
- Stepper motor drive techniques: microstepping and closed-loop operation
- Servo drive tuning: current, velocity, and position loops
- Gearboxes and transmissions: backlash, stiffness, and reflected inertia
- Linear motors and direct-drive systems
- Pneumatic system design: valves, air preparation, and energy efficiency
- Hydraulic system design and servo-hydraulic control
- Control valves: sizing (IEC 60534), positioners, and diagnostics
- Piezoelectric actuators and nanopositioning
- Functional safety for drives and final elements (IEC 61800-5-2, IEC 61511)
- Motion control networks and profiles: EtherCAT, PROFINET IRT, CiA 402, PLCopen