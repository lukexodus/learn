## Servo Motors and Stepper Motors


Servo motors and stepper motors are the two main families of motors used for precise positioning and motion control in automated machinery. A servo system is a closed-loop arrangement: a motor (usually a permanent-magnet synchronous or brushless DC type), a feedback device such as an encoder or resolver, and a servo drive that continuously compares commanded and actual position, speed, and torque and corrects any error. A stepper system moves in discrete angular increments: a stepper motor with many magnetic poles is energized in a sequence by a stepper drive, and each pulse or step command advances the shaft by a fixed angle. Stepper systems are traditionally operated open loop, trusting that the motor follows every commanded step. For PLC practitioners, both appear on packaging machines, pick-and-place axes, labelers, feeders, indexing tables, cutting and printing equipment, valve and damper actuators, and small robots. The PLC commands them through pulse and direction outputs, analog references, or industrial Ethernet motion networks, and it must understand their torque limits, feedback, and fault behavior to apply them correctly.

**Key Points**

- A servo motor is not a distinct motor technology: it is a motor plus feedback plus a closed-loop drive. Most industrial servo motors are permanent-magnet synchronous (PMSM) or brushless DC machines.
- A stepper motor divides a revolution into a fixed number of full steps (commonly 200 steps per revolution, or 1.8° per step, for a hybrid stepper). Microstepping subdivides each full step into smaller increments.
- Steppers run open loop in basic form. If the load torque exceeds the motor's available torque, the rotor loses steps, and the controller does not know. Servos detect and correct position error through feedback.
- Stepper torque falls steeply as speed rises, because winding inductance limits how fast current can build in each step. Servo motors hold rated torque over a wide speed range.
- Servos offer higher speed, higher dynamic performance, higher torque density, and better efficiency, at higher cost and with tuning effort. Steppers offer low cost, simplicity, and good holding torque at standstill for moderate-speed, light-dynamic applications.
- Closed-loop (hybrid) steppers add an encoder to detect lost steps and adjust current, narrowing the gap between the two technologies.
- Sizing depends on the load's torque, inertia, speed profile, and duty cycle. Inertia ratio, RMS torque, and peak torque are central checks.
- Both motor types are controlled by drives that the PLC must enable, monitor for faults, and keep independent of safety functions. A PLC output is not an energy-isolating device.

### Concept Comparison

| Characteristic | Servo Motor System | Stepper Motor System |
| --- | --- | --- |
| Control structure | Closed loop (position, speed, current) | Open loop (basic), closed loop (enhanced) |
| Motor type | PMSM or brushless DC (sometimes brushed DC or induction) | Variable reluctance, permanent magnet, or hybrid stepper |
| Feedback | Encoder, resolver, or Hall sensors (always) | None (basic), encoder (closed-loop steppers) |
| Typical resolution | Limited by encoder counts per revolution | Full step angle (for example 1.8°) subdivided by microstepping |
| Torque vs speed | Roughly flat up to rated speed, then field weakening | High at low speed, falls steeply at higher speed |
| Peak speed | High (thousands of rpm) | Moderate (commonly a few hundred to about 1000-1500 rpm usable) |
| Holding torque at standstill | Active, requires the drive to correct position | Natural, with current applied in the windings |
| Lost-step risk | None in normal operation (error is corrected or faulted) | Possible if overloaded in open loop |
| Tuning | Required (loop gains, filters) | Minimal (current, microstep setting, ramps) |
| Heat at standstill | Low when idle | Motors run warm because current flows constantly |
| Cost | Higher | Lower |
| Typical use | Dynamic, high-speed, high-precision axes | Low-cost positioning, light loads, indexing, small stages |

[Inference] The speed and resolution ranges shown are typical. Actual limits depend on motor size, drive, supply voltage, and load, so use manufacturer data.

### Servo Motors

#### System Architecture

A servo system consists of the controller (a PLC, motion controller, or drive acting alone), the servo drive, the motor, the feedback device, and the mechanical load.

```mermaid
flowchart LR
    A["PLC or motion controller: position command"] --> B["Servo drive: position loop"]
    B --> C["Speed loop"]
    C --> D["Current (torque) loop"]
    D --> E["PWM power stage"]
    E --> F["Servo motor"]
    F --> G["Mechanical load"]
    F --> H["Feedback device: encoder or resolver"]
    H --> B
    H --> C
    F --> I["Phase current sensing"]
    I --> D
```

The innermost current loop is fastest, the speed loop is slower, and the position loop is slowest. [Inference] A common rule of thumb is to separate bandwidths by roughly 3 to 10 times from one loop to the next, but the best separation depends on the mechanics, the feedback resolution, and the drive manufacturer's guidance.

#### Motor Types Used as Servo Motors

| Motor Type | Description | Notes |
| --- | --- | --- |
| Permanent-magnet synchronous (PMSM) | Sinusoidal back-EMF, field-oriented control | The dominant industrial servo motor |
| Brushless DC (BLDC) | Trapezoidal back-EMF, six-step or FOC control | Common in lower-cost servo drives and compact systems |
| Brushed DC servo | Mechanical commutator, simple drive | Legacy and low-cost systems, brush wear |
| Induction servo (vector-controlled) | Squirrel-cage induction motor with vector drive | Large, high-speed spindle and some industrial axes |
| Linear servo motor | Flat or tubular, direct-drive linear motion | High-speed linear stages, no mechanical transmission |
| Direct-drive torque motor | High-pole-count, low-speed, high-torque | Rotary tables, no gearbox |

Torque of a PMSM in the rotating $d$-$q$ frame is:

$$T = \frac{3}{2}\,p\,\left[\lambda_m\,I_q + (L_d - L_q)\,I_d\,I_q\right]$$

where $p$ is the number of pole pairs, $\lambda_m$ is the permanent-magnet flux linkage, $I_d$ and $I_q$ are the direct and quadrature axis currents, and $L_d$ and $L_q$ are the axis inductances. For a surface-mount PM motor, $L_d \approx L_q$, and setting $I_d = 0$ gives maximum torque per ampere, so:

$$T = K_t\,I_q \qquad K_t = \frac{3}{2}\,p\,\lambda_m$$

The back-EMF constant $K_e$ and torque constant $K_t$ are equal in consistent SI units for an ideal motor, so a motor datasheet's $K_e$ in V per 1000 rpm converts to V·s/rad by dividing by 104.72.

#### Feedback Devices

| Device | Output | Strengths | Limitations |
| --- | --- | --- | --- |
| Incremental encoder (optical or magnetic) | A/B quadrature pulses, optional Z index | Precise, widely available | Loses position at power-down, needs homing and commutation initialization |
| Absolute encoder (single-turn) | Position within one revolution | Position known at power-up | Higher cost, interface specific |
| Absolute multi-turn encoder | Position across many revolutions | No homing in many applications | Battery or mechanical gear for turn counting, higher cost |
| Resolver | Analog sine and cosine signals | Very rugged: high temperature, shock, contamination | Needs resolver-to-digital conversion, lower resolution than high-end encoders |
| Sin/cos analog encoder | Sine and cosine analog signals interpolated in the drive | Very high effective resolution | Sensitive to noise and cable quality |
| Hall sensors | Six commutation states per electrical revolution | Simple and robust | Coarse, used mainly for commutation |
| Digital serial encoders (for example EnDat, BiSS, HIPERFACE DSL, EtherCAT-based) | Serial position data | High resolution, plus motor data in some cases | Drive and encoder protocol must match |

Counts per revolution are often quoted after quadrature decoding, which multiplies the line count by four:

$$\text{counts/rev} = 4 \times \text{line count}$$

The smallest position increment of the motor shaft is then:

$$\Delta\theta = \frac{360°}{\text{counts/rev}}$$

**Example**

An incremental encoder has 2500 lines per revolution.

$$\text{counts/rev} = 4 \times 2500 = 10{,}000 \qquad \Delta\theta = \frac{360°}{10{,}000} = 0.036°$$

**Output**

| Quantity | Value |
| --- | --- |
| Counts per revolution | 10,000 |
| Angular resolution | 0.036° (about 2.16 arcminutes) |

Resolution at the load also depends on the transmission. With a ball screw of lead $L$ (mm/rev) directly coupled, linear resolution is $L/\text{counts per rev}$. A 10 mm lead with 10,000 counts per revolution gives 0.001 mm per count. Mechanical backlash, compliance, and the feedback location determine true positioning accuracy, which is different from resolution.

#### Commutation and Startup

A PMSM drive must know the rotor's electrical angle to orient the current correctly. With absolute encoders or Hall sensors, the angle is known at power-up. With incremental encoders, the drive performs commutation initialization (for example, a short alignment move or a phase-finding routine) or uses the Z index. [Inference] The specific routine, motion required, and applicable restrictions depend on the drive, so confirm with the manufacturer, especially for vertical axes or axes with tight mechanical limits.

#### Operating Limits of a Servo Motor

A servo motor's torque-speed envelope has several regions:

| Region | Description |
| --- | --- |
| Continuous torque zone | Torque the motor can deliver indefinitely within its thermal limit |
| Intermittent (peak) zone | Higher torque available for short durations, limited by thermal accumulation and peak current |
| Constant-torque region | Up to base speed, set by the available DC bus voltage and back-EMF |
| Field-weakening (constant-power) region | Above base speed, with reduced torque, where supported by the motor |
| Voltage limit | The maximum speed at which back-EMF equals the available inverter voltage |

The mechanical power for a given torque and speed is:

$$P = T\,\omega = \frac{2\pi\,N\,T}{60}$$

Rated speed is the highest speed at which rated torque can be sustained with the drive's bus voltage. Verify the motor and drive combination, because the available DC bus voltage (which depends on the supply) changes the speed at which torque begins to fall.

### Stepper Motors

#### Principle of Operation

A stepper motor has a stator with multiple phases (windings) and a rotor with teeth or magnets. Energizing the stator phases in sequence rotates the magnetic field by a fixed angle, and the rotor aligns to the new field direction. Each change of phase excitation produces one step.

$$\text{Step angle} = \frac{360°}{N_{steps/rev}}$$

For a typical 2-phase hybrid stepper with 50 rotor teeth:

$$N_{steps/rev} = 4 \times 50 = 200 \quad\Rightarrow\quad \text{step angle} = 1.8°$$

More generally, steps per revolution equal the number of phases times twice the number of rotor teeth for a hybrid stepper in full-step operation with two-phase-on or one-phase-on excitation, so confirm using the datasheet's step angle.

#### Stepper Motor Types

| Type | Construction | Typical Step Angle | Characteristics |
| --- | --- | --- | --- |
| Variable reluctance (VR) | Soft-iron toothed rotor, no magnets | Large (for example 15°) | Low torque, no detent torque when unpowered, rare today |
| Permanent magnet (PM / can-stack) | Magnetized rotor, claw-pole stator | Coarse (for example 7.5° or 15°) | Low cost, low resolution, used in small devices |
| Hybrid | Toothed rotor with axial magnet, toothed stator poles | Fine (1.8°, 0.9°) | Highest torque and resolution, dominant industrial stepper |
| Linear stepper | Stepper with integrated lead screw | Fine linear increments | Compact linear actuator |

#### Winding Configurations

| Configuration | Leads | Description | Drive Notes |
| --- | --- | --- | --- |
| Unipolar | 5 or 6 | Center-tapped windings, current flows in one direction per half-winding | Simple drive, lower torque from partial winding use |
| Bipolar | 4 | Single winding per phase, current reverses | Better torque utilization, needs an H-bridge per phase |
| 8-lead | 8 | Windings can be wired as unipolar, bipolar series, or bipolar parallel | Flexible; series gives higher torque at low speed, parallel gives better high-speed performance |

Wiring the two coil halves of an 8-lead motor in series raises inductance (about four times that of parallel) and gives higher torque at low speed with lower current. Parallel connection reduces inductance and extends the usable speed range, at higher current. Choose based on the drive's current rating and the speed requirement.

#### Excitation Modes

| Mode | Description | Effect |
| --- | --- | --- |
| Wave drive (one phase on) | Only one phase energized at a time | Lower torque and lower power use |
| Full step (two phases on) | Both phases energized | Rated torque, 1.8° steps (typical) |
| Half step | Alternates one-phase and two-phase states | 0.9° steps, somewhat uneven torque |
| Microstepping | Phase currents set to sine and cosine proportions | Fine subdivision (for example 1/16, 1/256), smoother motion |

In microstepping, the two phase currents approximate:

$$I_A = I_{peak}\cos\theta_e \qquad I_B = I_{peak}\sin\theta_e$$

where $\theta_e$ is the electrical angle. Each microstep corresponds to a small change in $\theta_e$.

**Important Note:** Microstepping improves smoothness and reduces resonance, but it does not give a proportional improvement in accuracy. The incremental torque available to hold the rotor at a microstep position falls as the step is subdivided, so the actual position error under load can be much larger than the nominal microstep. Positioning accuracy of a full-step position is typically better than that of an intermediate microstep. [Inference] Typical hybrid steppers specify a full-step accuracy on the order of a few percent of a step, but check the datasheet.

#### Pulse and Direction Commanding

The PLC or controller usually commands a stepper drive through two signals: a step (pulse) input and a direction input. Each pulse advances the motor one microstep in the commanded direction. Position and speed follow from the pulse count and pulse frequency.

$$\text{Step frequency (Hz)} = \frac{N_{rpm}}{60}\times N_{steps/rev}\times \mu$$

where $\mu$ is the microstepping factor.

**Example**

A stepper has 200 full steps per revolution, the drive is set to 1/16 microstepping, and the target speed is 600 rpm.

$$f_{step} = \frac{600}{60}\times 200\times 16 = 10\times 3200 = 32{,}000\ \text{Hz}$$

**Output**

| Quantity | Value |
| --- | --- |
| Pulses per revolution | 3200 |
| Required pulse frequency at 600 rpm | 32 kHz |

The controller's pulse output must be capable of this frequency. Many standard PLC transistor outputs are limited in pulse rate, and a dedicated high-speed output, pulse-train module, or motion module may be needed. [Inference] Maximum pulse rates vary widely between PLC platforms and modules, so confirm in the output module's documentation.

The motor's pull-out torque curve also limits usable speed, regardless of the pulse source.

#### Torque-Speed Characteristics

Stepper torque is highest at standstill (holding torque) and falls as speed increases. The winding inductance $L$ opposes rapid current change, and the time for current to reach its target in each step shrinks as step frequency rises. Back-EMF also rises with speed, further reducing current.

The electrical time constant of a winding is:

$$\tau_e = \frac{L}{R}$$

A drive with a higher supply voltage (relative to the motor's rated voltage) forces current to rise more quickly and preserves torque at higher speed. Drives use chopper (current-regulating) circuits to limit current while using a high supply voltage.

| Curve | Meaning |
| --- | --- |
| Holding torque | Maximum static torque with rated current, no rotation |
| Detent torque | Small torque with windings unpowered, due to rotor magnet interaction with stator teeth |
| Pull-in curve | Maximum torque and speed at which the motor can start, stop, or reverse instantly without ramping |
| Pull-out curve | Maximum torque and speed at which the motor can run once accelerated, without losing steps |

Use acceleration ramps to move from the pull-in region to the pull-out region without losing steps.

#### Resonance and Lost Steps

A stepper motor and its load form a mass-spring system, and the magnetic restoring force acts like a spring. Stepping at a rate near the system's natural frequency can cause oscillation and a loss of torque. Resonance effects are most notable at low speeds in full-step mode.

| Mitigation | Description |
| --- | --- |
| Microstepping | Smooths torque and avoids large step excitation |
| Mechanical damping | Viscous or friction dampers, inertial dampers |
| Drive anti-resonance features | Electronic damping in the drive |
| Acceleration through resonance bands | Ramp quickly past the resonant speed |
| Change in load inertia or coupling | Moves the natural frequency |

Common causes of lost steps in open loop include: acceleration too fast, torque demand above the pull-out curve, insufficient current, low supply voltage, resonance, mechanical binding, and a sudden load change.

#### Closed-Loop Steppers

A closed-loop stepper (also called a hybrid servo or servo stepper) adds an encoder and a drive that adjusts current and field angle according to load. Variants include:

| Variant | Behavior |
| --- | --- |
| Stall or loss-of-sync detection | Encoder detects position error and raises a fault, but current stays constant |
| Current-boost (load-adaptive) | Current rises only as needed, lowering heat and noise at light loads |
| Full closed-loop vector control | Field-oriented control similar to a servo, with step-and-direction input |

Closed-loop steppers retain the stepper's low cost and high low-speed torque while reducing lost-step risk and heat. [Inference] Their performance relative to a true servo depends on motor design and drive algorithm, so check manufacturer specifications.

### Choosing Between Servo and Stepper

```mermaid
flowchart TD
    A["Define motion requirement: speed, torque, accuracy, duty cycle"] --> B{"High speed or high dynamics needed?"}
    B -- "Yes" --> C["Servo system"]
    B -- "No" --> D{"Load varies or must never lose position?"}
    D -- "Yes" --> E{"Cost-sensitive?"}
    E -- "Yes" --> F["Closed-loop stepper"]
    E -- "No" --> C
    D -- "No" --> G{"Light load, moderate speed, simple control?"}
    G -- "Yes" --> H["Open-loop stepper"]
    G -- "No" --> C
```

| Factor | Favors Servo | Favors Stepper |
| --- | --- | --- |
| Speed | High speeds | Low to moderate speeds |
| Dynamics | Rapid acceleration, changing loads | Predictable, light dynamic demands |
| Torque at speed | Needed across wide range | Needed mainly at low speed or standstill |
| Position integrity | Must be assured under all conditions | Acceptable if margin is applied or closed-loop is used |
| Efficiency and heat | Important | Less critical |
| Cost and simplicity | Less critical | Dominant |
| Noise and smoothness | Quiet, smooth operation | Audible at some speeds unless microstepped |
| Tuning effort | Acceptable | Preferred minimal |
| Holding position without energy cost | Active holding needed, may use a brake | Natural holding with current (still dissipates heat) |

### Drives and Power Stages

#### Servo Drives

A servo drive converts AC mains (or DC supply) into a DC bus, then uses an inverter to produce controlled three-phase output. It runs the three nested control loops, interfaces with the feedback device, and communicates with the controller.

| Drive Function | Description |
| --- | --- |
| Control modes | Torque (current), velocity, and position modes |
| Command interface | Analog ±10 V, pulse and direction, quadrature A/B, or fieldbus |
| Fieldbus and motion networks | EtherCAT, PROFINET IRT, SERCOS III, CANopen, EtherNet/IP with CIP Motion, Modbus, and others |
| Protection | Overcurrent, overvoltage, undervoltage, overtemperature, following error, encoder fault |
| Braking and regeneration | Braking resistor, bus sharing, regenerative front end |
| Safety functions | Safe Torque Off (STO) and in some drives SS1, SLS, SBC, and others |
| Auto-tuning | Estimates inertia and sets loop gains |

Drives following the CiA 402 profile (CANopen and EtherCAT) expose a standard state machine with control and status words, operation modes (profile position, profile velocity, cyclic synchronous position, velocity, and torque, homing), and standardized object entries. [Inference] Implementation details and supported modes vary by manufacturer, so refer to the drive's documentation.

#### Stepper Drives

| Feature | Description |
| --- | --- |
| Chopper current regulation | Switches the supply voltage to hold winding current at a set level |
| Current setting | Run current and reduced idle (standstill) current to limit heat |
| Microstep resolution selection | Selectable by DIP switches or parameters |
| Decay modes | Fast, slow, or mixed decay, affecting current ripple and high-speed torque |
| Anti-resonance and damping | Electronic compensation for mid-band instability |
| Step and direction input | Optically isolated inputs, often 5 V to 24 V with specified minimum pulse width |
| Enable and fault signals | Disable output, fault or alarm output |
| Protection | Overcurrent, overtemperature, undervoltage |

Setting the drive's current to match the motor's rated phase current, and enabling idle-current reduction when the motor is stationary, reduces heating.

**Important Note:** Do not connect or disconnect a stepper motor from its drive while the drive is powered. The inductive energy in the windings can generate voltage spikes that damage the drive's output stage.

#### Supply Voltage Selection for Stepper Drives

A higher supply voltage extends the usable speed range, but it must stay within the drive's rating. As a rough guide used in practice, drive supply voltage is often chosen as a multiple of the motor's rated winding voltage (nominal $V = I\cdot R$) to speed current rise. [Inference] Many references cite supply voltages of around 5 to 25 times the motor's rated voltage for chopper drives, but the correct choice depends on the motor, drive, and speed, so follow the drive manufacturer's recommendations.

### Sizing and Selection

#### Load Torque and Inertia

For a rotating load coupled through a transmission with ratio $i$ (motor turns per load turn), the torque required at the motor shaft and the reflected inertia are:

$$T_{motor} = \frac{T_{load}}{i\,\eta_{trans}} + J_{total}\,\alpha \qquad J_{ref} = \frac{J_{load}}{i^{2}}$$

where $\eta_{trans}$ is the transmission efficiency, $\alpha$ is angular acceleration, and $J_{total} = J_{motor} + J_{ref} + J_{coupling}$.

For a ball-screw axis of lead $L$ (m/rev) moving a mass $m$, the linear force and acceleration translate to motor torque through:

$$T = \frac{F\,L}{2\pi\,\eta_{screw}} \qquad J_{screw,load} = m\left(\frac{L}{2\pi}\right)^{2}$$

The inertia of the screw itself and the coupling must be added.

**Example**

A horizontal ball-screw axis moves a 20 kg mass with a 10 mm lead (L = 0.010 m/rev), screw efficiency 0.9, friction force 30 N, and a required acceleration of 5 m/s².

Force at the screw during acceleration:

$$F = m\,a + F_{friction} = 20\times 5 + 30 = 130\ \text{N}$$

Torque at the screw:

$$T = \frac{130\times 0.010}{2\pi\times 0.9} = \frac{1.3}{5.655} \approx 0.230\ \text{N·m}$$

Reflected load inertia of the mass:

$$J_{mass} = 20\times\left(\frac{0.010}{2\pi}\right)^{2} = 20\times 2.533\times 10^{-6} = 5.07\times 10^{-5}\ \text{kg·m}^2$$

**Output**

| Quantity | Value |
| --- | --- |
| Linear force at the screw | 130 N |
| Peak torque for load only (excluding rotor and screw inertia) | About 0.23 N·m |
| Reflected inertia of the 20 kg mass | About 5.1 × 10⁻⁵ kg·m² |

The motor's own rotor inertia, the screw and coupling inertia, and the torque to accelerate them must be added before selecting a motor. The remaining acceleration torque is $J_{total}\,\alpha$ with $\alpha = a\cdot 2\pi/L$ in rad/s² (here $\alpha = 5\times 2\pi/0.010 = 3142\ \text{rad/s}^2$), so even small rotor inertias matter at this acceleration.

#### Inertia Ratio

The ratio of reflected load inertia to motor rotor inertia affects controllability and settling:

$$\text{Inertia ratio} = \frac{J_{ref}}{J_{motor}}$$

| System | Typical Guidance |
| --- | --- |
| High-performance servo axis | Low ratio, often in the single digits or lower |
| General servo applications | Higher ratios may work with good mechanics and tuning |
| Stepper motor | Commonly recommended to keep the ratio low, often around 10:1 or below for smooth operation |

[Inference] These ranges are common guidelines only. Acceptable ratios depend on the drive's algorithms, the feedback resolution, and mechanical stiffness. Always check manufacturer guidance.

A gearbox reduces the reflected inertia by $1/i^2$, so a gearhead can bring a large inertia mismatch within a manageable ratio, at the cost of added backlash, compliance, and reduced maximum output speed.

#### RMS Torque and Duty Cycle

Because motor heating is proportional to the square of the current, and current is proportional to torque, the continuous-torque requirement is the RMS of the torque profile:

$$T_{rms} = \sqrt{\frac{\sum_i T_i^{2}\,t_i}{\sum_i t_i}}$$

**Example**

A cycle consists of 0.1 s acceleration at 3.0 N·m, 0.3 s constant speed at 0.8 N·m, 0.1 s deceleration at -2.5 N·m, and 0.5 s dwell at 0.2 N·m (holding).

$$T_{rms} = \sqrt{\frac{3.0^{2}(0.1) + 0.8^{2}(0.3) + 2.5^{2}(0.1) + 0.2^{2}(0.5)}{1.0}} = \sqrt{0.9 + 0.192 + 0.625 + 0.02} = \sqrt{1.737} \approx 1.32\ \text{N·m}$$

**Output**

| Quantity | Value |
| --- | --- |
| RMS torque | About 1.32 N·m |
| Peak torque | 3.0 N·m |

The motor needs a continuous rated torque above about 1.32 N·m (at the relevant speeds, with margin) and peak torque capability above 3.0 N·m. For torque-speed envelope checks, the RMS speed and the peak speed at peak torque also matter.

#### Stepper Sizing Checks

| Check | Description |
| --- | --- |
| Torque margin | Required torque at the working speed should be well below the pull-out curve. A safety margin (commonly 30 to 50 percent or more) is widely recommended in open loop. |
| Acceleration | Choose ramps that keep torque demand under the pull-out curve across the speed range. |
| Speed | Confirm that torque at the required speed is adequate with the chosen supply voltage and winding. |
| Holding | Verify holding torque exceeds the maximum external load torque and the sum with any gravity or process loads. |
| Resonance | Check the speed range for resonance bands. |
| Thermal | Evaluate motor temperature with the chosen current and duty, and reduce idle current when possible. |

[Inference] The 30 to 50 percent margin is a common rule of thumb and the correct value varies with the application and tolerance for lost steps.

#### Servo Sizing Checks

| Check | Description |
| --- | --- |
| Peak torque | Maximum torque demand (including friction, load, and acceleration) is below the motor's peak torque and the drive's peak current |
| RMS torque | Continuous torque requirement is below the motor's rated continuous torque, with margin |
| Speed | Maximum speed is below the motor's rated speed and the speed at which available DC bus voltage allows required torque |
| Inertia ratio | Within the range for stable, well-damped tuning |
| Regenerated energy | Braking resistor or other means can absorb deceleration energy |
| Brake | If vertical or if holding power-off is needed, a holding brake with sufficient torque |
| Environmental | Enclosure, ambient temperature, shock, vibration, contamination, and washdown |
| Feedback | Resolution and interface suit the accuracy and the drive |

### Holding Brakes and Vertical Axes

Servo motors can be fitted with a spring-applied, power-off holding brake. The brake holds the shaft when power is removed, and it releases when its coil is energized. A holding brake is intended to hold a stationary load, and it is not generally a means of stopping a moving load except in emergencies, which wears it. Sequence the brake and the drive enable so that:

1. Before motion, the drive is enabled and holding torque is established, and then the brake is released.
2. After motion ends, the brake is applied, and then the drive is disabled after the brake has engaged.

This prevents a vertical axis from dropping during brake release or drive disablement. Brake release and engage times are on the datasheet, and should be accounted for in the sequence timing.

Steppers can also have brakes, and many applications with vertical loads use them to avoid dropping when the motor current is removed.

**Important Note:** For vertical axes where a fall could injure a person, a standard holding brake and software logic may not be adequate. A risk assessment may call for safety-rated brake control, redundant braking, or mechanical stops. Use certified safety components and architectures as determined by the applicable standards.

### Interfacing with a PLC

#### Interface Options

| Interface | Signals | Typical Use |
| --- | --- | --- |
| Pulse and direction (digital outputs) | Step pulse train and direction bit | Stepper drives, many servo drives in position mode |
| High-speed output or pulse-train module | Dedicated hardware generating pulses with acceleration profiles | Stepper and servo positioning without CPU load |
| Analog reference ±10 V | Speed or torque command | Servo drives in velocity or torque mode with the position loop in the controller |
| Quadrature encoder feedback to PLC | A/B/Z pulses into a high-speed counter | Closing the position loop in the PLC or monitoring |
| Fieldbus and industrial Ethernet motion | Cyclic control and status words, setpoints, diagnostics | Coordinated multi-axis motion |
| Drive-resident motion (positioning in the drive) | PLC sends target, speed, and start bit; drive runs profile | Simple point-to-point moves |
| Discrete I/O | Enable, reset, ready, fault, brake status, limit and home switches | Basic control |

#### Motion Control Blocks

Many PLC platforms provide standardized motion function blocks based on PLCopen Motion Control. Typical blocks include power (enable axis), reset, home, move absolute, move relative, move velocity, halt, stop, and gear or cam coupling functions. The axis is represented by an axis reference with an associated state machine.

```mermaid
flowchart TD
    A["Disabled"] --> B["Standstill (enabled)"]
    B --> C["Homing"]
    B --> D["Discrete motion"]
    B --> E["Continuous motion"]
    B --> F["Synchronized motion"]
    C --> B
    D --> B
    E --> B
    F --> B
    B --> G["Stopping"]
    D --> G
    E --> G
    F --> G
    G --> B
    B --> H["Error stop"]
    D --> H
    E --> H
    F --> H
    H --> A
```

[Inference] The names and exact transitions of the axis states come from the PLCopen state diagram, but each vendor's implementation varies, so refer to the platform's motion documentation.

#### Homing

An axis needs a reference to a known position, especially with incremental encoders and open-loop steppers. Typical homing methods:

| Method | Description |
| --- | --- |
| Home switch plus index | Move to a switch, then find the encoder Z pulse for repeatability |
| Limit switch | Back off from a limit switch to a defined point |
| Hard stop | Drive to a mechanical stop with limited torque and detect the stall |
| Absolute encoder | Set the offset once during commissioning |
| Torque or current limit detection | Used with hard-stop homing in steppers and servos |

Limit switches wired normally closed provide broken-wire detection, so a wire fault is read as a limit condition. Hardware travel limits and mechanical stops should exist in addition to software limits.

#### Example: Pulse Counting and Position Estimation

A stepper axis controlled in open loop can keep a position estimate in the PLC by integrating commanded pulses. This estimate reflects commanded position, not true position.

```iecst
(* PULSES_PER_REV : pulses per motor revolution (steps x microstepping)
   LEAD_MM        : mm of travel per revolution (ball screw lead)
   PULSE_COUNT    : DINT, net commanded pulses since homing (from a pulse-output block)
   POS_MM         : REAL, estimated position in mm *)

IF PULSES_PER_REV > 0 THEN
    POS_MM := DINT_TO_REAL(PULSE_COUNT) / DINT_TO_REAL(PULSES_PER_REV) * LEAD_MM;
ELSE
    POS_MM := 0.0;
END_IF;
```

**Important Note:** In open-loop stepper control, `POS_MM` is a calculated value. If steps are lost, the real position differs from the estimate, and the PLC will not know unless an encoder, a limit switch, or a stall-detect signal provides a check. Platform function blocks for pulse outputs, and the names of the counter variables, vary.

#### Example: Axis Enable, Brake, and Fault Sequencing

```iecst
(* Inputs (BOOL):
   STOP_OK, SAFETY_OK   : NC-wired or healthy-high signals, TRUE = healthy
   MOVE_REQ             : motion allowed request from the machine sequence
   DRV_READY, DRV_FAULT : drive status
   BRAKE_RELEASED_FB    : brake feedback, TRUE = released
   Outputs: Q_DRV_ENABLE, Q_BRAKE_RELEASE, AXIS_FAULT *)

ENABLE_REQ := MOVE_REQ AND STOP_OK AND SAFETY_OK AND NOT DRV_FAULT AND NOT AXIS_FAULT;

Q_DRV_ENABLE := ENABLE_REQ;

(* Release brake only after the drive is ready and holding torque is established *)
HOLD_TMR(IN := Q_DRV_ENABLE AND DRV_READY, PT := T#300ms);   (* TON *)
Q_BRAKE_RELEASE := HOLD_TMR.Q;

(* Brake feedback supervision *)
BRK_TMR(IN := Q_BRAKE_RELEASE XOR BRAKE_RELEASED_FB, PT := T#1s);  (* TON *)
AXIS_FAULT := DRV_FAULT OR BRK_TMR.Q;
```

**Important Note:** The delays are illustrative. Use the brake and drive manufacturers' data. This logic supervises normal operation only. Safe Torque Off, emergency stops, and brake control for hazardous vertical axes must be implemented with certified safety components, independent of standard PLC logic. Instruction syntax and timer behavior vary by platform.

#### Signals to Monitor

| Signal | Purpose |
| --- | --- |
| Following error (servo) | Difference between commanded and actual position, a primary health indicator |
| Motor current and torque | Overload and mechanical binding detection |
| Drive and motor temperature | Thermal monitoring |
| DC bus voltage | Regeneration and supply problems |
| Home and limit switch status | Positioning and safety |
| Drive state, warnings, and fault codes | Diagnostics |
| Encoder status (signal quality, alarm) | Feedback integrity |
| Brake status | Hold and release verification |

### Tuning (Servo)

Servo tuning matches loop gains to the mechanics. A typical procedure is:

1. **Verify mechanics and wiring**, with the motor uncoupled where practical, and confirm the feedback direction matches the command direction.
2. **Enter motor and feedback data**, set current and speed limits to the motor and mechanical limits.
3. **Tune the current loop**, usually pre-set by the drive from motor data, and adjust only if needed.
4. **Tune the velocity loop** by raising proportional gain until the response is fast but not oscillatory, then add integral action for steady-state accuracy.
5. **Apply filters** (notch filters for mechanical resonance, low-pass filters for noise) after identifying resonance frequencies.
6. **Tune the position loop** (proportional gain), and add velocity and acceleration feedforward to reduce following error during moves.
7. **Test with representative moves** at full speed, load, and acceleration, and check following error, settling time, and overshoot.
8. **Check robustness**, with margins against load variation and temperature changes.

A simple position loop with proportional gain $K_p$ (1/s) and a perfect inner velocity loop gives a following error during constant-velocity motion of:

$$e_{ss} = \frac{v}{K_p}$$

where $v$ is the commanded velocity. Velocity feedforward reduces this error toward zero. [Inference] In practice, the inner loop's finite bandwidth, friction, and mechanical compliance cause deviation from this ideal, and higher gains risk instability if mechanical resonance is present.

| Symptom | Typical Tuning Response |
| --- | --- |
| Motor oscillates or buzzes | Gain too high or unfiltered resonance: lower gain, add notch filter |
| Slow settling, sluggish response | Gain too low: raise gain carefully |
| Overshoot after moves | Insufficient damping, high integral gain, or high inertia mismatch |
| Large following error in motion | Add feedforward, raise gains, check torque limit |
| Hunting at standstill | Backlash, friction, or encoder noise: adjust integral action, deadband, or filters |

### Mechanical Considerations

| Element | Consideration |
| --- | --- |
| Couplings | Zero-backlash, torsionally stiff couplings preserve accuracy and tuning performance |
| Gearboxes | Planetary gearheads reduce reflected inertia and multiply torque, with backlash and compliance as trade-offs |
| Belts and pulleys | Belt stretch and compliance limit stiffness, tension affects accuracy |
| Ball screws and lead screws | Lead sets resolution and speed, efficiency and wear affect torque, vertical use may back-drive |
| Rack and pinion | Long travel, backlash must be managed |
| Direct drive | Eliminates backlash and compliance, requires high torque and larger motors |
| Bearings and loads | Check radial and axial load limits on the motor shaft |
| Resonance and stiffness | Low mechanical stiffness lowers the usable control bandwidth |

Back-driving matters for vertical or incline axes. A lead screw with a low lead or high friction may be self-locking, while a high-lead ball screw back-drives easily and drops the load when torque is removed.

### Wiring, EMC, and Installation

- Use shielded motor cables with the shield bonded at both ends per the drive manufacturer's instructions, and keep motor power cables away from encoder and signal cables.
- Use shielded twisted-pair cables for encoder, resolver, and pulse signals, and observe maximum cable lengths for the signal type and interface.
- Provide a proper protective earth connection, and follow the manufacturer's grounding and filtering guidance.
- Observe the drive's rated supply voltage, and use proper fusing and line protection.
- Observe the maximum motor cable length given by the drive manufacturer, because long cables cause voltage reflections and bearing and insulation stress.
- Keep stepper drive pulse inputs wired with the correct polarity, voltage, and common (sourcing or sinking) arrangement, and add series resistors only when the drive documentation requires them for higher control voltages.
- Wire hardware limit switches and emergency stops independently of the PLC where required, and prefer normally closed contacts for fail-safe behavior.

### Commissioning

1. **Lock out and tag out** the supply, and verify absence of voltage. A PLC output, stop button, or software interlock is not an energy-isolating device. Wait the manufacturer's discharge time for drive DC bus capacitors, and verify with a meter.
2. **Verify nameplate and datasheet data:** motor torque and current ratings, voltage, feedback type, brake data, and drive ratings.
3. **Check wiring** of power, feedback, brake, thermal sensors, enable, limits, and safety circuits. For steppers, confirm coil pairs and winding configuration. A wrong coil pairing causes rough motion or stalls.
4. **Set drive parameters:** motor model or data, current limits, feedback type and resolution, control mode, microstepping or electronic gearing, and acceleration limits.
5. **Test with the load uncoupled** where practical: check rotation direction, feedback polarity, and basic jog.
6. **Test safety and limit functions** (STO, emergency stop, hardware limits, brake) before loaded motion.
7. **Couple the load and tune** (servo) or set ramps and currents (stepper), starting with reduced speed and torque limits.
8. **Home and verify** position repeatability, and check for lost steps or following error across the full range of travel and motion profiles.
9. **Test fault and power-loss behavior**: loss of enable, loss of feedback, supply interruption, and brake engagement, particularly for vertical axes.
10. **Document parameters** and back up the drive configuration and PLC program.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Stepper hums but does not move | Wrong coil pairing, insufficient current, torque above pull-in curve, no pulses | Verify winding wiring, current setting, pulse signal and enable |
| Stepper loses steps | Acceleration too high, torque beyond pull-out, low supply voltage, resonance, binding | Slow ramps, raise margin or supply voltage, check mechanics, use microstepping or closed loop |
| Stepper runs rough or noisy at low speed | Resonance, full-step mode, poor current setting | Enable microstepping and anti-resonance, adjust current |
| Stepper overheats | Current set too high, constant holding current, high ambient | Reduce run and idle current, improve cooling, verify duty |
| Stepper drive faults | Overcurrent, short in wiring, disconnected motor under power, undervoltage | Check wiring and supply, power down before connecting |
| Wrong travel distance | Incorrect pulses-per-revolution, lead, or gear ratio setting | Recalculate scaling and verify microstep setting |
| Servo oscillates or buzzes | Gains too high, mechanical resonance, loose coupling, encoder noise | Lower gains, add notch filter, check coupling and cabling |
| Servo following-error fault | Torque limit, mechanical binding, undersized motor, gains too low, wrong feedback direction | Check load, torque limits, tuning, and feedback polarity |
| Servo drives to full speed uncontrolled at enable | Feedback polarity reversed, wrong commutation offset | Stop immediately, verify feedback direction and commutation setup |
| Servo overcurrent or overload fault | Excessive acceleration, mechanical jam, wrong motor data, short in cable | Check profile, mechanics, parameters, and insulation |
| Overvoltage fault on deceleration | Regenerated energy raises DC bus | Lengthen deceleration, add braking resistor or regeneration |
| Position drift or lost counts | Encoder noise, loose coupling, grounding or shielding problems | Check shields, grounding, and coupling |
| Axis falls when disabled | No brake, brake wear or wrong sequencing, back-drivable mechanism | Check brake wiring and timing, add brake or counterbalance |
| Intermittent encoder alarms | Cable damage, connector problems, electrical noise, supply voltage to encoder | Inspect cable and connectors, check shielding and supply |

### Safety Considerations

- **Unexpected motion:** An enabled servo or stepper drive can move at any time. Use controlled enables, interlocks, and certified safety functions such as Safe Torque Off where a risk assessment requires, and never rely on a standard PLC output for personnel protection.
- **Stored energy:** Drive DC bus capacitors can hold dangerous voltage after power removal. Follow the manufacturer's wait time and verify with a meter.
- **Generated voltage:** A turning permanent-magnet motor generates voltage at its terminals even when the drive is off. Treat motor terminals as live while the shaft can rotate.
- **Vertical and suspended loads:** Plan for the load dropping when torque or power is lost, using brakes, counterbalance, mechanical stops, and safety-rated controls where needed.
- **Pinch and crush hazards:** Servo and stepper axes can produce high forces and rapid motion. Guarding, speed limits, and force limits are needed where people can reach the axis.
- **Hot surfaces:** Stepper motors especially run hot at rated current, and surfaces can cause burns. Provide guarding or warnings as appropriate.
- **Magnet hazards:** Strong permanent magnets can cause pinching injuries and affect pacemakers and sensitive devices. Follow the manufacturer's handling and disassembly procedures.
- **Qualified persons:** Installation, programming, and commissioning should be done by qualified personnel under the applicable codes, standards, and regulations.

### Common Mistakes

- Treating a stepper as if its commanded position is guaranteed under all loads, and omitting a margin, feedback, or periodic re-homing.
- Choosing a stepper for a high-speed, high-dynamics axis where torque falls below what the load needs.
- Sizing on peak torque and ignoring RMS torque, or ignoring the torque required to accelerate the motor's own rotor and the transmission.
- Ignoring inertia mismatch and then struggling to tune the axis.
- Setting stepper drive current above the motor's rating, or leaving full holding current on at standstill without need.
- Confusing microstep resolution with accuracy.
- Exceeding the PLC output's maximum pulse frequency, so pulses are lost or the commanded speed is not reached.
- Connecting or disconnecting a stepper motor with the drive powered.
- Reversing encoder polarity or phase order on a servo and enabling at full gain, causing runaway.
- Setting servo gains by copying values from another machine, without regard to the new mechanical system.
- Omitting a holding brake on vertical axes, or enabling and releasing the brake in the wrong order.
- Running motor and encoder cables together, causing noise and position errors.
- Relying on software limits and PLC enables alone, and omitting hardware limits and certified safety functions.
- Forgetting the braking resistor or regeneration capability, leading to overvoltage faults on deceleration.
- Assuming resolution at the motor shaft equals accuracy at the load, ignoring backlash, compliance, and thermal growth.

**Conclusion**

Servo motors and stepper motors both provide precise controlled motion, but they achieve it differently. A servo system closes position, speed, and current loops around a PMSM or brushless motor using a feedback device, giving high speed, flat torque, and corrected position, at the cost of tuning and expense. A stepper system moves in fixed angular increments from a pulse sequence, giving simple, low-cost positioning with strong low-speed and holding torque, but with torque that falls steeply with speed and a risk of lost steps in open loop. Closed-loop steppers narrow the gap. Good application depends on matching the technology to the speed, torque, accuracy, and cost requirements, sizing for peak and RMS torque with the correct inertia and gearing, supplying a suitable drive and feedback, sequencing enable and brakes correctly, handling regeneration and wiring practices, and keeping safety functions on certified hardware independent of standard PLC logic. This material is educational; real installations must be designed, validated, and maintained by qualified persons under the applicable codes, standards, and regulations.

**Related Topics**

- DC motors and brushless DC motors
- Synchronous motors and permanent-magnet synchronous motors
- Field-oriented control and servo loop tuning
- Encoders, resolvers, and absolute feedback protocols
- PLCopen motion control function blocks
- EtherCAT, PROFINET IRT, SERCOS, and CIP Motion networks
- CiA 402 drive profile and cyclic synchronous modes
- High-speed counters, pulse outputs, and motion modules
- Electronic gearing and camming
- Safe Torque Off and drive-integrated safety functions
- Braking resistors, regeneration, and DC bus sharing
- Ball screws, gearboxes, couplings, and mechanical sizing
- Closed-loop stepper systems and stall detection