## Linear Motors and Voice Coil Actuators


### Introduction and Role in CPS and Industry 4.0

Linear motors and voice coil actuators (VCAs) produce straight-line force and motion directly, without a rotary-to-linear transmission such as a lead screw, belt, or rack and pinion. Removing the transmission eliminates backlash, windup, and most friction, and it raises the achievable acceleration, bandwidth, and positioning accuracy. The price is higher cost, direct exposure of the motor to the load's disturbances, and the need for high-quality position feedback.

- **Linear motors** are, conceptually, a rotary electric machine "unrolled" along a straight line. The most common industrial forms are permanent magnet synchronous linear motors (LSM or PMLSM), and less often linear induction motors (LIM) and linear stepper (variable-reluctance or hybrid) motors.
- **Voice coil actuators** are a special case of a permanent magnet linear motor: a coil moves in a radial magnetic field in a short-stroke, brushless (or sliding) arrangement. The name comes from the loudspeaker cone drive.

In Cyber-Physical Systems (CPS) and Industry 4.0 environments, these actuators appear in semiconductor wafer steppers and inspection stages, pick-and-place heads, laser processing, coordinate measuring machines, high-speed packaging, magnetic-levitation (maglev) conveyors and transport systems, hard-disk head positioners, active vibration isolation, haptic devices, camera autofocus and optical image stabilization, and medical devices such as ventilators, pumps, and surgical tools. Modern drives expose position, force, current, and temperature data over industrial Ethernet, which makes them data sources for monitoring and model-based diagnostics.

**Key Points**

- Direct-drive linear actuation eliminates mechanical transmission errors, at the cost of higher drive demands and direct coupling to load disturbances.
- Force is proportional to current in both linear motors and voice coil actuators, with the same Lorentz-force physics as the brushed and brushless DC machine.
- Linear motors are for long strokes (from centimeters to many meters), and voice coils for short strokes (typically sub-millimeter to a few centimeters).
- Feedback resolution, thermal management, and bearing or guide quality frequently limit performance more than the motor itself.

```mermaid
flowchart TD
    A["Linear motion requirement"] --> B{"Stroke length"}
    B -->|"Short, about 1 mm to a few cm"| C["Voice coil actuator"]
    B -->|"Medium to very long"| D["Linear motor"]
    D --> E{"Type"}
    E --> F["Permanent magnet synchronous: iron-core or ironless"]
    E --> G["Linear induction motor"]
    E --> H["Linear stepper or reluctance motor"]
    C --> I["Moving coil or moving magnet"]
    F --> J["Flat, U-channel, or tubular geometry"]
```

---

### Physical Principles

#### Lorentz Force

A conductor of length $l$ carrying current $i$ in a perpendicular magnetic flux density $B$ experiences a force:

$$F = B\,i\,l$$

For a coil with $N$ turns whose active length $l$ lies in the field, the force is:

$$F = N\,B\,l\,i = K_f\,i$$

where $K_f = N B l$ is the **force constant** (N/A). The same conductors moving at velocity $v$ through the field produce a back-EMF:

$$e = N\,B\,l\,v = K_e\,v$$

In consistent SI units, the force constant (N/A) and the back-EMF constant (V·s/m) are numerically equal, which follows from energy conservation: electrical power converted to mechanical power satisfies $e\,i = F\,v$.

#### Electrical and Mechanical Equations

For a single-coil actuator (voice coil, or a single-phase equivalent):

$$V = R\,i + L\frac{di}{dt} + K_e\,v$$



$$m\frac{dv}{dt} = K_f\,i - b\,v - F_L$$

where $m$ is the moving mass (including payload), $b$ is viscous damping, and $F_L$ is external load force (gravity, cable drag, process force). Friction in guides is simplified here. Real systems have Coulomb friction, stiction, and force ripple that this model omits.

With $F_L = 0$, the voltage-to-velocity transfer function has the same second-order form as a brushed DC motor:

$$\frac{V_{vel}(s)}{V(s)} = \frac{K_f}{(L s + R)(m s + b) + K_f K_e}$$

#### Motor Constant

The figure of merit that separates actuator size from winding choice is the **motor constant** $K_m$ (sometimes called the motor constant or force-per-root-watt):

$$K_m = \frac{K_f}{\sqrt{R}}$$

It is approximately independent of the number of turns, because doubling turns doubles $K_f$ and increases $R$ roughly fourfold. The power dissipated while producing force $F$ is:

$$P = i^2 R = \frac{F^2}{K_m^2}$$

Two actuators can therefore be compared by $K_m$: a higher value produces the same force with less heat. Winding selection then trades current against voltage: more turns give a higher $K_f$ and lower current but higher terminal voltage and inductance.

#### Time Constants

$$\tau_e = \frac{L}{R} \qquad \tau_m \approx \frac{m\,R}{K_f\,K_e}$$

The electrical time constant is usually much shorter than the mechanical one in well-designed actuators, which allows fast current loops. Voice coils with low inductance often reach current-loop bandwidths in the kHz range.

**Key Points**

- Heat dissipation scales with force squared, so continuous force is almost always thermally limited.
- The motor constant, not the force constant alone, describes how efficiently a design converts electrical to mechanical power.
- Force capability and bandwidth depend on the drive voltage as well as the motor: back-EMF at high speed consumes voltage headroom.

---

### Linear Motor Types

#### Permanent Magnet Synchronous Linear Motor (PMLSM)

The PMLSM is the dominant type in precision automation. It consists of two parts:

- **Forcer (primary, coil assembly):** three-phase windings, typically with a sensor-mounted position reference and temperature sensors, embedded in a housing.
- **Magnet track (secondary, stator):** a row of alternating-polarity permanent magnets, usually rare-earth (NdFeB), mounted on a steel back plate.

The magnet track defines a pole pitch $\tau_p$ (the distance between adjacent magnets of opposite polarity). The synchronous speed of the traveling field is:

$$v_s = 2\,\tau_p\,f$$

where $f$ is the electrical supply frequency. Control applies the same field-oriented principles as rotary permanent-magnet synchronous motors, with linear position mapped to electrical angle:

$$\theta_e = \frac{\pi}{\tau_p}\,x$$

where $x$ is the forcer position. For a surface-mounted (non-salient) machine, thrust is:

$$F = \frac{3}{2}\,\frac{\pi}{\tau_p}\,\lambda_m\,i_q$$

where $\lambda_m$ is the permanent magnet flux linkage seen by a phase and $i_q$ is the quadrature-axis current. The direct-axis current is commonly held at zero below the speed limit (maximum force per ampere).

**Forcer construction variants:**

| Variant | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Iron-core (slotted) | Coils wound in slots of a laminated steel core | High force density, good heat path | Cogging force, strong attraction force to magnets |
| Ironless (slotless, air-core) | Coil assembly without iron, typically epoxy-encapsulated | No cogging, no attractive force, very smooth motion, low moving mass | Lower force density, poorer cooling |
| Iron-core with cogging compensation | Skewed magnets, optimized slot and pole combinations, or notching | Reduced cogging with high force | More complex design |

**Magnet track geometry variants:**

- **Flat (single-sided or double-sided) motors:** a forcer travels over or between one or two magnet tracks. Double-sided magnet arrangements cancel the attractive force on iron-core-free designs.
- **U-channel motors:** the coil assembly (ironless) travels inside a U-shaped channel with magnets on both inner walls. They provide a high-quality field, low moving mass, and no net attractive force.
- **Tubular motors:** a cylindrical shaft of magnets moves through a cylindrical coil assembly, which gives a compact, self-contained rod-style actuator with a fully enclosed magnetic circuit, often used as a direct replacement for pneumatic cylinders.

#### Linear Induction Motor (LIM)

A LIM is an unrolled induction motor: a primary winding creates a traveling magnetic field that induces currents in a conductive secondary (often an aluminum or copper sheet on a steel back iron, known as a reaction plate). Thrust arises from the interaction of induced currents and the traveling field, and the secondary moves slower than the field by the slip:

$$s = \frac{v_s - v}{v_s}$$

LIMs need no magnets on the track, so long tracks cost less, and they are used in long-stroke transport systems, people movers, some roller coasters and launch systems, and material handling. They have lower efficiency and power factor than PMLSMs, and they exhibit **end effects**: the finite length of the primary causes entry and exit edge phenomena that reduce thrust and efficiency at higher speeds. The magnitude depends on speed, slip, and geometry.

#### Linear Stepper Motors

Hybrid linear stepper motors use the same incremental-step principle as rotary hybrid steppers, with a toothed forcer moving over a toothed steel platen. They provide open-loop positioning with moderate accuracy, typically in low-cost, moderate-force applications. Like rotary steppers, they can lose steps when overloaded, and they need an air bearing or mechanical guide to maintain the air gap.

#### Linear Reluctance and Switched Reluctance Motors

Linear switched-reluctance designs use a toothed steel secondary with no magnets and produce thrust by reluctance minimization as phases are energized in sequence. They are simple and robust, and research and special applications use them, but force ripple and control complexity limit their use in high-precision automation.

#### Comparison of Linear Motor Types

| Criterion | PMLSM (ironless) | PMLSM (iron-core) | LIM | Linear Stepper |
| --- | --- | --- | --- | --- |
| Force density | Moderate | High | Moderate | Low to moderate |
| Force smoothness | Excellent | Good, with cogging | Good | Moderate, step ripple |
| Attractive force | None | Very high (often several times rated thrust) | Moderate (when iron-backed) | High |
| Track cost | High (magnets) | High (magnets) | Low | Moderate (toothed platen) |
| Typical stroke | Short to long | Short to long | Long to very long | Short to medium |
| Control | FOC, closed loop | FOC, closed loop | Vector or V/f | Open or closed loop |
| Typical applications | Semiconductor, metrology, scanning | Machine tool axes, high-force pick-and-place | Transport, material handling | Low-cost positioning |

The table contains typical qualitative values. Specific performance varies with design and manufacturer.

---

### Linear Motor Performance Parameters

**Force ratings**

- **Continuous force ($F_c$):** the force the motor can sustain indefinitely without exceeding winding temperature limits at specified cooling conditions.
- **Peak force ($F_p$):** the maximum force for a short duration (seconds or less), limited by the drive current and the thermal time constant.
- **Force constant ($K_f$):** N per ampere (RMS for sinusoidal commutation, with the phase convention stated by the manufacturer).
- **Cogging force:** a position-dependent force from interaction between iron-core teeth and magnets, present with no current. It introduces velocity ripple at low speed.
- **Force ripple:** total variation in thrust from cogging, winding and commutation nonuniformities, and end effects. It is often specified as a percentage of rated force.

**Speed and acceleration**

The maximum speed is limited by supply voltage and back-EMF:

$$v_{max} \approx \frac{V_{bus,eff}}{K_e}$$

where $V_{bus,eff}$ accounts for the line-to-line voltage available after modulation limits. The maximum acceleration for a given force is:

$$a = \frac{F - F_L}{m}$$

**Thermal behavior**

- Winding resistance rises with temperature (about 0.39% per °C for copper near room temperature), so effective $K_m$ falls as the coil heats.
- A simple first-order thermal model relates winding temperature to power:

$$T_w(t) = T_{amb} + R_{th}\,P\,\left(1 - e^{-t/\tau_{th}}\right)$$

where $R_{th}$ is the thermal resistance from winding to ambient and $\tau_{th}$ is the thermal time constant. Real systems often require multi-node models, since winding, housing, and mounting structure have different thermal time constants.

- Cooling options include natural convection, forced air, and liquid cooling plates built into the forcer. Precision applications must manage heat transfer to the machine structure, because thermal expansion affects accuracy.

**Key Points**

- Moving mass includes the forcer, cable carrier contribution, payload, and fixtures. Underestimating it undersizes the motor.
- Ironless motors suit low-mass, smooth-motion, high-accuracy axes. Iron-core motors suit high-force, heavy-payload axes.
- Attractive force in iron-core motors loads the bearings, so the guide system must be rated for it.

**Example**

A linear axis moves a 6 kg payload plus forcer and fixtures, for a total moving mass of 10 kg. It must accelerate at 20 m/s² (about 2 g) on a horizontal axis. Friction in the linear guides is 15 N. Cable drag is 5 N.

- Acceleration force: $F_a = m\,a = 10 \times 20 = 200$ N
- Total peak force (constant acceleration): $F_{pk} = 200 + 15 + 5 = 220$ N
- For a move profile with acceleration for 0.05 s, cruise for 0.10 s at a speed of $v = a\,t = 20 \times 0.05 = 1$ m/s, deceleration for 0.05 s, and a dwell of 0.30 s, the forces are approximately: 220 N (accel), 20 N (cruise, friction and drag only), $-200 + 20 = -180$ N (decel, friction and drag still opposing motion in the direction of travel, which reduces the braking force needed), and 0 N (dwell).

Using $F_{decel} = -m\,a + F_{friction+drag} = -200 + 20 = -180$ N:

$$F_{rms} = \sqrt{\frac{220^2(0.05) + 20^2(0.10) + 180^2(0.05) + 0^2(0.30)}{0.50}}$$



$$F_{rms} = \sqrt{\frac{2420 + 40 + 1620}{0.50}} = \sqrt{8160} \approx 90.3\ \text{N}$$

**Output**

The motor must provide a peak force above about 220 N and a continuous force above about 90 N at the application's cooling conditions, with margin (commonly 20% to 30% or more, depending on uncertainty in mass, friction, and ambient temperature). The travel distance of each stroke in this profile is $\tfrac{1}{2} a t^2 \times 2 + v \times 0.10 = 0.025 + 0.025 + 0.10 = 0.15$ m per move, so stroke and cycle time define the average power and heating.

---

### Voice Coil Actuators

#### Construction

A voice coil actuator consists of a cylindrical coil (the voice coil) located in the radial magnetic field of a permanent-magnet assembly with a steel return path. The two arrangements are:

- **Moving coil:** the coil moves, and the magnet assembly is fixed. The moving mass is small, and the coil needs flexible leads (and thus flexing fatigue is a design consideration), which makes it common in high-bandwidth applications.
- **Moving magnet:** the magnet assembly moves and the coil is fixed. The wiring is stationary, and heat from the coil is easier to remove, at the cost of higher moving mass.

A typical VCA is a **single-phase, non-commutated** actuator, so no commutation electronics or position-dependent switching are needed. Force is produced by a DC current and direction is reversed by reversing current polarity. This makes drive electronics simple: a linear amplifier or a bipolar PWM current driver.

#### Stroke, Force, and Linearity

Force is nearly constant over the working stroke where the coil overlaps uniform field, then falls toward the ends of travel as the coil leaves the field. The linear stroke is typically designed so force is within a specified variation (for example a few percent) across the useful range. Stroke ranges from fractions of a millimeter to a few centimeters in standard designs, and some long-stroke designs reach several centimeters.

A key distinction: a short-stroke actuator can have a very high force constant and efficiency for a given size, while long-stroke designs lose efficiency because more of the coil or magnet length is unused at any instant.

Force per unit stroke and current gives the **force sensitivity**, and the common specification is **continuous force** (thermal limit), **peak force** (short-duration limit), **force constant $K_f$**, and **stroke**.

#### Electrical Characteristics

- **Low inductance:** often below a few millihenries, and many designs below 1 mH, which gives high current-loop bandwidth.
- **Low mechanical time constant:** the moving mass is small.
- **Back-EMF at speed:** as with any motor, back-EMF reduces available voltage, so high-speed operation needs voltage headroom.
- **Thermal limits:** the coil is the main heat source and has a small thermal mass, so peak current can only be applied briefly.

#### Closed-Loop Operation

Because force is proportional to current, a VCA is an ideal **force (or pressure) actuator**: driving with a current source produces a known force with no position feedback. Combined with a force sensor or load cell, this supports precise force control for contact processes such as lapping, polishing, insertion, and testing.

For position control, a position sensor (linear encoder, LVDT, capacitive sensor, Hall sensor, or optical sensor) closes a position loop around the current loop. Because the plant is approximately a double integrator at frequencies above the mechanical corner, the position controller typically needs a lead or derivative term:

$$\frac{X(s)}{F(s)} = \frac{1}{m s^2 + b s + k}$$

where $k$ is an effective spring constant (from flexures, cable forces, or magnetic stiffness). With a flexure suspension, the open-loop resonance is:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

A VCA with no spring has $k = 0$ and behaves as a double integrator, which is conditionally stable in closed loop and needs phase lead from the controller.

**Example**

A voice coil actuator has a force constant $K_f = 8\ \text{N/A}$, a coil resistance $R = 4\ \Omega$, and inductance $L = 0.6\ \text{mH}$. The moving mass is 50 g, with no spring.

- Motor constant: $K_m = 8/\sqrt{4} = 4\ \text{N/}\sqrt{\text{W}}$
- To produce a continuous force of 10 N: $i = 10/8 = 1.25$ A, and power $P = 1.25^2 \times 4 = 6.25$ W. Check using $P = F^2/K_m^2 = 100/16 = 6.25$ W.
- Peak acceleration with 20 N of force: $a = 20/0.05 = 400\ \text{m/s}^2$ (about 41 g), which requires a current of 2.5 A.
- Electrical time constant: $\tau_e = 0.6\ \text{mH}/4\ \Omega = 0.15$ ms
- Back-EMF at 1 m/s: $e = K_e v = 8 \times 1 = 8$ V. The terminal voltage required at 2.5 A and 1 m/s is approximately $2.5 \times 4 + 8 = 18$ V (ignoring inductance).

**Output**

The drive needs a supply above about 18 V for this operating point, plus margin for the amplifier saturation voltage, and the 6.25 W continuous dissipation for the 10 N force must be removed by the housing or heat sink. The 20 N peak current of 2.5 A would be permissible only for a limited duration given the thermal time constant of the coil.

#### Applications

- Short-stroke positioning: fast steering mirrors, optical focus and lens actuation, hard-disk head positioning (rotary voice coil), fast tool servos for diamond turning.
- Force control: constant-force contact devices, pick-and-place Z-axes with controlled touch-down force, test-handler contacting, polishing.
- Vibration control: active isolation tables and inertial actuators.
- Medical and laboratory: ventilator valves, cell manipulation, pipetting, and needle insertion.
- Consumer devices: autofocus and optical image stabilization in camera modules, haptic actuators in phones, and loudspeakers.

---

### Comparison of Linear Motors, Voice Coils, and Mechanical Transmissions

| Criterion | Voice Coil Actuator | Linear Motor | Rotary Motor + Ball Screw | Pneumatic Cylinder |
| --- | --- | --- | --- | --- |
| Stroke | Very short to short | Short to very long | Short to long | Short to long |
| Backlash | None | None | Present (preload reduces it) | None (but compliance present) |
| Speed | High (limited by stroke) | Very high (several m/s) | Limited by screw critical speed | Moderate |
| Acceleration | Very high | High to very high | Moderate | Moderate |
| Accuracy | High (with feedback) | Very high (with feedback and scale) | High (depends on screw grade) | Low |
| Maintenance | Low (moving-coil flex leads may fatigue) | Low (no contact in drive) | Screw wear, lubrication | Seals, air supply |
| Force capability | Low to moderate | Moderate to high | High (by ratio) | High |
| Self-locking when unpowered | No | No | Depends on screw lead (often back-drivable) | Depends on design |
| Cost | Low to moderate | High | Moderate | Low |
| Energy efficiency | High (for short strokes) | High | Moderate | Low (compressed air) |

Performance statements are typical ranges. Specific values depend on design and manufacturer.

---

### Drive Electronics and Control

#### Drive Architecture

- **Voice coil drive:** a single-channel current amplifier (linear or PWM) driving the coil. The loop structure is a current loop (innermost), and optional velocity and position loops around it.
- **Three-phase linear motor drive:** a servo drive identical to rotary PMSM servo drives, using three-phase inverter outputs. The drive needs the motor's electrical pitch (pole pitch) and the feedback resolution in counts per meter.

#### Commutation

For three-phase PMLSMs, the drive must know the electrical angle from linear position, which requires:

- **Incremental encoder with Hall sensors:** Hall sensors give coarse commutation at power-up, then the encoder takes over.
- **Absolute linear scale:** provides position and commutation angle directly at power-up.
- **Phase-finding (auto-commutation, also called commutation-angle search):** at power-up, the drive injects current pulses or a slow DC current and observes the resulting motion to find the electrical angle. This works with only an incremental encoder, but it needs the axis free to move a small distance, and performance depends on friction and payload. For vertical axes, brake release and gravity compensation require special procedures.

#### Cascaded Control

As in rotary servos, three nested loops are common:

1. **Current loop:** PI regulators for $i_d$ and $i_q$ (or a single loop for a VCA), at the highest bandwidth.
2. **Velocity loop:** PI controller with velocity estimated from the encoder (often with filtering).
3. **Position loop:** proportional controller plus velocity and acceleration feedforward.

Acceleration feedforward supplies the current needed to accelerate the moving mass, with gain $m/K_f$ in matching units, and is especially effective because direct-drive axes have little friction and a stiff, well-known mass.

**Compensation of disturbances unique to linear drives:**

- **Cogging and force ripple compensation:** a lookup table (indexed by position) of measured ripple force is added as a current feedforward, or an adaptive or iterative learning controller reduces repetitive error.
- **Gravity compensation** on vertical axes: counterbalance springs, pneumatic balance cylinders, or a constant current offset. A brake or counterbalance is needed, since a direct-drive vertical axis falls when power is removed.
- **Cable drag and dress-pack disturbances:** treat as a position-dependent force disturbance.
- **Reaction forces:** a moving mass on a flexible base excites the machine frame. Counter-mass (momentum compensation) or dual-axis gantry arrangements reduce reaction-force coupling in high-acceleration machines.

#### Feedback

Because there is no rotary transmission to divide position errors, linear feedback directly sets resolution:

| Sensor | Principle | Typical Characteristics |
| --- | --- | --- |
| Incremental optical linear scale | Glass or steel scale with grating, optical read head | Sub-micrometer to nanometer resolution with interpolation |
| Magnetic linear scale | Magnetized tape with magnetic read head | Robust, lower resolution and accuracy than optical, tolerant of contamination |
| Laser interferometer | Interference of reflected laser beam | Highest accuracy, used in metrology and lithography, sensitive to environment |
| Linear variable differential transformer (LVDT) | Differential inductive sensing | Continuous analog output, robust, short-range |
| Capacitive and eddy-current sensors | Sensing gap change | Nanometer-scale for very short range |
| Hall-effect sensors | Magnetic field strength | Low cost, limited accuracy, often used for commutation or VCA feedback |

Interpolation of sinusoidal encoder signals raises effective resolution, and the resulting resolution is limited by signal quality and noise rather than the digital count alone. Quadrature decoding gives four counts per scale period. For example, a scale with 20 µm signal period and 4096× interpolation yields a nominal resolution near 5 nm, but accuracy depends on scale grading, mounting, and thermal stability.

**Key Points**

- The position feedback loop is the heart of the system. Mount the read head rigidly and close to the load to avoid compliance between sensor and payload.
- Auto-commutation and phase finding must be validated for each axis, particularly for vertical axes and axes with large friction.
- Cogging compensation and acceleration feedforward typically bring the largest improvements in tracking error.

---

### Mechanical Design and Integration

#### Guide and Bearing Systems

- **Recirculating ball or roller guides:** most common and cost-effective, with friction and a finite life. The attractive force of iron-core motors adds to bearing preload and wear.
- **Crossed-roller bearings:** compact, high stiffness, used for shorter strokes.
- **Air bearings:** frictionless and very smooth, used in ultra-precision stages, and require a clean compressed air supply and careful design of air gap and preload.
- **Magnetic levitation (maglev):** the forcer or mover floats over the track, which enables contactless, wear-free transport. Mover and track need active control in multiple degrees of freedom.
- **Flexure guides:** used in short-stroke VCAs and nanopositioners, offering zero friction and zero backlash, but providing limited stroke and a stiffness that adds to the plant model.

#### Air Gap and Magnetic Design

The air gap between forcer and magnet track affects force constant and attractive force. A larger gap reduces both. The gap is typically specified by the manufacturer with a tolerance, and the bearings must maintain it across the stroke. Thermal expansion of the magnet track and frame changes the gap and the alignment.

#### Magnet Track Hazards

Rare-earth magnet tracks have strong fields and require safety precautions:

- Strong attractive forces between the track and ferromagnetic tools or objects can cause pinching or crushing injuries.
- Cardiac pacemakers and some implants can be affected by strong magnetic fields, so personnel with implants need to keep a safe distance. Safe distances depend on the device and field strength.
- Magnetically sensitive media and devices must be kept away from tracks.
- Shipping regulations can apply to large magnet assemblies.

#### End Stops, Brakes, and Cable Management

- Hard stops and bumpers protect against runaway and overtravel, and limit switches or software limits define travel limits.
- Failure of the drive, loss of feedback, or power loss can leave a direct-drive axis uncontrolled, so safety-critical axes use brakes (spring-applied, electrically released) or electrical shorting of windings for dynamic braking. Shorting the windings produces a braking force proportional to velocity.
- Flexible cable carriers carry current and feedback signals to the moving forcer. Cable drag and fatigue are design considerations, and high-flex cables are recommended.

---

### Implementation Examples

#### Voice Coil Step Response Simulation (Python)

This script simulates a voice coil with a current-driven model and a simple position PD controller, including a velocity-proportional damping term and a spring-free plant.

```python
import numpy as np

# Voice coil parameters
Kf = 8.0        # N/A
R = 4.0         # ohm
L = 0.6e-3      # H
m = 0.05        # kg
b = 0.5         # N*s/m (viscous damping)

# Controller (PD on position, output is a current command)
Kp = 400.0      # A/m
Kd = 12.0       # A*s/m

dt = 1e-5
t_end = 0.1
n = int(t_end / dt)

# State variables
i = 0.0
v = 0.0
x = 0.0
x_ref = 0.001   # 1 mm step

# Current-loop: simple proportional voltage controller with back-EMF feedforward
Kp_i = 50.0     # V/A
Imax = 3.0      # A (current limit)

log_x = np.zeros(n)
for k in range(n):
    # Outer position loop (PD) gives current reference
    i_ref = Kp * (x_ref - x) - Kd * v
    i_ref = max(-Imax, min(Imax, i_ref))

    # Inner current loop: P controller plus feedforward of R*i_ref and back-EMF
    V = Kp_i * (i_ref - i) + R * i_ref + Kf * v

    # Plant
    di = (V - R * i - Kf * v) / L
    i += di * dt
    F = Kf * i
    dv = (F - b * v) / m
    v += dv * dt
    x += v * dt
    log_x[k] = x

overshoot = (log_x.max() - x_ref) / x_ref * 100
band = np.abs(log_x - x_ref) < 0.02 * x_ref
settle_idx = n - np.argmax(band[::-1] == False) if not band.all() else 0
print(f"Final position: {log_x[-1] * 1000:.4f} mm")
print(f"Overshoot:      {max(overshoot, 0):.1f} %")
print(f"Settling (2%):  {settle_idx * dt * 1000:.1f} ms")
```

**Output**

The script prints the final position (close to the 1 mm target), the overshoot percentage, and an approximate 2% settling time. Exact numbers depend on the gains and on the discrete-time integration, and the simulation ignores amplifier voltage saturation, sensor noise, and mechanical resonances, so real systems behave differently.

#### PMLSM Electrical Angle and Commutation (C)

```c
#include <stdint.h>
#include <math.h>

typedef struct {
    float pole_pitch_m;     /* magnet pole pitch (N to S), in meters */
    float enc_res_m;        /* encoder resolution, meters per count */
    float angle_offset_rad; /* commutation offset from phase finding */
} lin_motor_t;

/* Electrical angle from linear position count. One electrical cycle
   spans two pole pitches (N-S-N). */
float elec_angle(const lin_motor_t *m, int32_t count)
{
    float x = (float)count * m->enc_res_m;
    float theta = (float)M_PI * x / m->pole_pitch_m + m->angle_offset_rad;
    /* wrap to [0, 2*pi) */
    theta = fmodf(theta, 2.0f * (float)M_PI);
    if (theta < 0.0f) theta += 2.0f * (float)M_PI;
    return theta;
}

/* Force command to quadrature current command.
   Kf is in N per A (amplitude convention of the drive). */
float force_to_iq(float force_cmd_N, float Kf)
{
    return force_cmd_N / Kf;
}
```

In production code, the angle wrap is usually done with fixed-point arithmetic, where the electrical angle is a 16 or 32-bit unsigned integer that wraps naturally. The amplitude convention of $K_f$ (peak versus RMS, phase versus line) must match the drive's definition, or the force command will be scaled incorrectly.

#### Cogging Force Lookup Table Compensation (Python)

```python
import numpy as np

def build_cogging_table(positions_m, measured_force_N, pole_pitch_m, bins=64):
    """Average measured no-current force over one electrical period
    (2 * pole pitch), and return a per-bin force table."""
    period = 2.0 * pole_pitch_m
    phase = np.mod(positions_m, period) / period       # 0..1 over one period
    idx = np.minimum((phase * bins).astype(int), bins - 1)
    table = np.zeros(bins)
    counts = np.zeros(bins)
    for i, f in zip(idx, measured_force_N):
        table[i] += f
        counts[i] += 1
    counts[counts == 0] = 1
    return table / counts

def cogging_feedforward_current(pos_m, table, pole_pitch_m, Kf):
    """Return the current that cancels the cogging force at this position."""
    bins = len(table)
    period = 2.0 * pole_pitch_m
    phase = (pos_m % period) / period
    x = phase * bins
    i0 = int(x) % bins
    i1 = (i0 + 1) % bins
    frac = x - int(x)
    f_cog = (1 - frac) * table[i0] + frac * table[i1]   # linear interpolation
    return -f_cog / Kf

# Synthetic demonstration
tau_p = 0.015   # 15 mm pole pitch
pos = np.linspace(0, 0.3, 6000)
rng = np.random.default_rng(0)
f_meas = 2.0 * np.sin(2 * np.pi * pos / (2 * tau_p) * 6) + rng.normal(0, 0.1, pos.size)
tbl = build_cogging_table(pos, f_meas, tau_p)
print("Compensation current at x = 10 mm:",
      f"{cogging_feedforward_current(0.010, tbl, tau_p, Kf=25.0):+.4f} A")
```

The demonstration uses synthetic data in which cogging force repeats at six cycles per electrical period. In practice, the table is measured by moving the axis slowly under closed-loop position or velocity control and recording the average holding current versus position. The cogging period depends on the slot and pole combination, so the period used for the table must match the machine's actual periodicity.

---

### Protection, Safety, and Reliability

**Electrical and thermal protection**

- Overcurrent protection with hardware comparators faster than firmware.
- Winding temperature monitoring with PTC thermistors, NTC thermistors, PT1000 sensors, or thermal switches embedded in the forcer. Drives derate or trip on overtemperature.
- Drive I²t protection, which models heating from the current history.
- DC bus overvoltage protection from regeneration, with brake resistors or regenerative front ends.
- Loss-of-feedback detection, because loss of position signal can produce uncontrolled motion on a direct-drive axis.

**Mechanical and motion safety**

- Following error limits fault the drive when tracking error exceeds a threshold.
- Hardware and software travel limits protect against overtravel.
- A vertical axis without a counterbalance or brake drops when power is lost, so such axes use brakes, counterbalance mechanisms, or both.
- Functional safety functions such as Safe Torque Off (STO), Safe Stop 1 (SS1), and Safely Limited Speed (SLS) follow IEC 61800-5-2. Required performance levels follow from a risk assessment per ISO 13849-1 or IEC 62061, and the achieved level depends on the entire safety function.
- Strong magnetic fields and pinch hazards from rare-earth tracks require handling procedures and guarding.

**Reliability considerations**

- Linear guides and bearings are the main wear items. There is no mechanical contact between forcer and magnet track in the motor itself.
- Cable carriers and flex cables fatigue, so their lifetime is part of axis reliability.
- Contamination by ferrous particles accumulates on magnet tracks, and covers or wipers may be needed. Coolant and dust affect encoders and scales.
- Overheating can demagnetize magnets or damage winding insulation. The limits depend on magnet grade and insulation class.

---

### Industry 4.0 Integration

**Communication and profiles**

- Linear motor drives use the same industrial networks as rotary servos: EtherCAT, PROFINET IRT, SERCOS III, Ethernet POWERLINK, CANopen, and EtherNet/IP. CiA 402 and PROFIdrive provide standard operating modes, including Cyclic Synchronous Position, Velocity, and Torque.
- Distributed clock synchronization allows multiple axes to sample and actuate on a common time base, which matters in multi-axis gantries and coordinated motion. Achievable synchronization depends on network design.
- **Independent cart technology** (multi-mover linear transport systems, for example those built on maglev or linear-motor tracks with individually controlled movers) enables flexible, reconfigurable product transport in packaging, assembly, and lab automation. Motion of each mover is coordinated by a central controller, and software defines the track segments and motion profiles, which supports the flexible, batch-size-of-one production typical of Industry 4.0. Specific capabilities vary by vendor.
- PLCopen Motion Control function blocks provide vendor-neutral programming, including coordinated and camming functions.

**Condition monitoring and predictive maintenance**

- Trends in the force-to-current relationship at constant trajectory indicate rising friction, degrading guides, or contamination.
- Following error statistics and vibration signatures indicate bearing wear, loose mounting, and resonance changes.
- Forcer temperature, track temperature, and current history support thermal-life estimates.
- Encoder and scale diagnostics (signal amplitude, error counters) indicate contamination or head misalignment.
- Edge analytics preprocess high-rate signals and forward summary features to MES or cloud platforms. Thresholds and model accuracy need tuning for each installation and may vary.

**Digital twin and commissioning.** The force, electrical, and thermal equations above form a model-based digital twin. It supports virtual commissioning, where trajectories, feedforward gains, and cycle time are tested in simulation before the axis is built, and parameter identification keeps the twin aligned with the physical axis as it ages.

**Typical applications**

- Semiconductor and electronics: wafer stages, die bonders, pick-and-place heads, inspection stages.
- Machine tools: high-speed milling feed axes, laser cutting heads, grinding.
- Metrology and optics: coordinate measuring machines, scanning stages, fast steering mirrors.
- Packaging and logistics: flexible linear transport systems, sorters, high-speed indexing.
- Laboratory automation: pipetting heads, sample handling.
- Medical: ventilators, infusion pumps, surgical robotics.
- Transportation: maglev trains (research and commercial), launch and catapult systems.
- Vibration control: active isolation and semi-active suspensions.

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Linear motor jumps or runs away at enable | Wrong commutation offset or phase-finding error, reversed feedback polarity | Verify encoder direction, rerun phase finding, confirm pole pitch setting |
| Axis vibrates or buzzes | Loop gains too high, mechanical resonance | Reduce velocity loop gain, apply notch filter, check mounting stiffness |
| Uneven velocity at low speed | Cogging, force ripple, encoder interpolation errors | Apply cogging compensation, check encoder signal quality |
| Following error faults during acceleration | Acceleration too high, insufficient force, wrong mass parameter | Recompute force budget, check inertia or mass setting, add feedforward |
| Forcer overheats | Duty cycle above continuous force, poor heat removal | Recompute RMS force, improve cooling, check ambient temperature |
| Vertical axis drifts or falls when disabled | No counterbalance or brake | Add a brake or counterbalance mechanism, use a safe-stop strategy |
| Position offset changes during operation | Thermal expansion of forcer, track, or scale | Reduce heat input, use thermal compensation, isolate the heat path |
| Phase finding fails | Friction too high, axis against a hard stop, payload too heavy | Move axis to mid-stroke, adjust phase-finding current, use Hall or absolute scale |
| Voice coil drifts or has position offset | Temperature-dependent coil resistance, sensor drift, cable forces | Use position feedback with integral action, check sensor offset |
| Voice coil moving-lead failure | Flex-lead fatigue | Use high-flex leads, reduce bend strain, consider moving-magnet design |
| Drive overvoltage fault on deceleration | Regenerated energy raising the DC bus | Add a brake resistor, lengthen deceleration |
| Noise on encoder signal | Electromagnetic interference, poor shielding | Improve shielding and grounding, separate power and signal wiring |

---

### Conclusion

Linear motors and voice coil actuators deliver direct-drive linear motion using the same Lorentz-force physics as rotary machines, with force proportional to current and back-EMF proportional to velocity. By removing the mechanical transmission, they offer high acceleration, bandwidth, and positioning accuracy, but they also expose the axis directly to disturbances, heat, and feedback limitations, which makes thermal design, guide selection, and feedback quality central to a successful design. Permanent magnet synchronous linear motors serve long and medium strokes in precision automation, linear induction motors serve long-distance transport, and voice coil actuators serve short-stroke, high-bandwidth, and force-controlled tasks. In CPS and Industry 4.0 systems, these actuators operate as networked, instrumented axes whose data supports coordinated motion, flexible transport, and model-based maintenance.

**Related Topics**

- Linear motor sizing with thermal models and duty-cycle analysis
- Cogging and force ripple compensation, including iterative learning control
- Air bearing and magnetic levitation stage design
- Nanopositioning and flexure-guided actuators
- Fast steering mirrors and optical actuation
- Independent cart and multi-mover linear transport systems
- Linear encoder technologies and interferometry
- Dual-axis gantry control and reaction-force compensation
- Active vibration isolation with voice coil actuators
- Force control and impedance control for contact tasks
- Functional safety for motion (STO, SS1, SLS per IEC 61800-5-2)
- Predictive maintenance for direct-drive axes