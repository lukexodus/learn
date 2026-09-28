## Permanent Magnet DC Motors


### Overview

Permanent magnet DC (PMDC) motors are electric rotary actuators that use permanent magnets to establish a fixed stator magnetic field, combined with a current-carrying, commutated rotor (armature) to produce continuous rotational torque. PMDC motors are among the most widely used electric actuators in low-to-moderate power applications due to their simple control (torque and speed both scale directly and predictably with applied voltage/current), compact construction, and favorable cost, making them a foundational actuator technology within the electrical energy domain.

### Basic Construction

A PMDC motor consists of four primary components:

- **Stator (permanent magnets)**: fixed permanent magnets (typically ferrite, or higher-performance neodymium-iron-boron for compact high-torque designs) mounted to the motor housing, establishing a fixed magnetic field that interacts with the rotor's current-carrying windings.
- **Rotor (armature)**: the rotating assembly containing multiple wire windings distributed around a laminated iron core, through which current flows to generate torque via interaction with the stator's magnetic field.
- **Commutator**: a segmented, rotating electrical contact assembly mounted on the rotor shaft that mechanically switches current direction in each armature winding as the rotor turns, ensuring the torque-producing current-field interaction remains in a consistent rotational direction despite the rotor's continuous rotation.
- **Brushes**: stationary spring-loaded electrical contacts (typically carbon or carbon-graphite composite) that press against the rotating commutator, completing the electrical circuit from the stationary power supply to the rotating armature windings.

```mermaid
flowchart TD
    A["Permanent Magnet Stator<br/>(svg_diagram)"] -->|Fixed Magnetic Field| B[Armature/Rotor Windings]
    C[External DC Supply] --> D[Brushes]
    D --> E[Commutator]
    E --> B
    B -->|"Torque via F = IL x B"| F[Rotor Shaft Output]
```

### Operating Principle

Torque production in a PMDC motor follows directly from the Lorentz force law acting on a current-carrying conductor within a magnetic field:

$$\vec{F} = I\vec{L} \times \vec{B}$$

where $I$ is current, $\vec{L}$ is the conductor length vector, and $\vec{B}$ is the magnetic flux density. Summed and integrated across the full armature winding geometry, this produces net output torque proportional to armature current:

$$T = K_t I$$

where $K_t$ is the motor's **torque constant** (N·m/A), determined by the magnet strength, winding configuration, and physical geometry of the specific motor design. As the rotor turns within the magnetic field, the same windings also generate a **back-electromotive force (back-EMF)** opposing the applied voltage, proportional to angular velocity:

$$V_{emf} = K_e \omega$$

where $K_e$ is the **back-EMF constant** (V·s/rad), numerically equal to $K_t$ when both are expressed in consistent SI units — a fundamental and often-cited property of PMDC motors linking their torque-generating and voltage-generating behavior through a single motor constant.

### The Complete Electrical-Mechanical Motor Model

Combining the electrical circuit equation (accounting for armature resistance $R$ and inductance $L$) with the mechanical torque relationship gives the standard PMDC motor model:

$$V = IR + L\frac{dI}{dt} + K_e\omega$$



$$T = K_t I = J\frac{d\omega}{dt} + b\omega + T_{load}$$

where $J$ is the combined rotor and reflected load inertia, $b$ is a viscous friction coefficient, and $T_{load}$ is any additional external load torque. At steady state (constant speed, $dI/dt = 0$ and $d\omega/dt = 0$), this reduces to the simplified relations governing the motor's characteristic torque-speed curve.

### Torque-Speed Characteristic Curve

At a fixed applied voltage $V$, neglecting inductance and viscous friction for the steady-state case, the PMDC motor's torque-speed relationship is linear:

$$\omega = \frac{V}{K_e} - \frac{R}{K_e K_t}T$$

This yields two key boundary operating points:

- **No-load speed** ($T = 0$): $\omega_{no-load} = \dfrac{V}{K_e}$, the maximum speed achievable at the given voltage with no external load torque.
- **Stall torque** ($\omega = 0$): $T_{stall} = \dfrac{K_t V}{R}$, the maximum torque produced at zero speed, drawing the maximum ("stall") current $I_{stall} = V/R$ — a critical condition for thermal protection, since stall current is typically many times the motor's rated continuous current and can cause rapid winding overheating if sustained.

```mermaid
flowchart LR
    A["Stall Torque<br/>(omega = 0, T = T_stall)"] -->|"Linear Torque-Speed<br/>Relationship"| B["No-Load Speed<br/>(T = 0, omega = omega_no-load)"]
    C["Max Power Point<br/>(midpoint: T_stall/2, omega_no-load/2)"] -.occurs at.-> A
    C -.occurs at.-> B
```

### Speed and Torque Control

PMDC motor speed is controlled primarily through applied voltage, since no-load speed scales directly and linearly with voltage per $\omega_{no-load} = V/K_e$. In modern drive electronics, voltage control is typically implemented via **pulse-width modulation (PWM)**, where a switching transistor rapidly toggles full supply voltage on and off at high frequency, with the average (effective) voltage delivered to the motor controlled by the ratio of on-time to total switching period (duty cycle):

$$V_{avg} = D \times V_{supply}$$

where $D$ is the PWM duty cycle (0 to 1). PWM control offers high efficiency compared to linear (resistive) voltage control methods, since the switching transistor operates primarily in either a fully-on (low resistance, low loss) or fully-off (no current, no loss) state rather than dissipating power as heat across a range of intermediate resistances.

Torque control, when required independently of speed, is achieved by directly regulating armature current (since $T = K_t I$), typically through a current-feedback control loop within the motor drive electronics — a common architecture in torque-controlled or force-controlled actuator applications.

### Brushes and Commutation Considerations

The brush-commutator interface, while enabling simple two-wire DC operation, introduces several practical limitations characteristic of brushed motor technology:

- **Brush wear**: brushes gradually wear from continuous sliding contact against the commutator, eventually requiring replacement — a maintenance requirement absent in brushless motor alternatives.
- **Commutation sparking**: current switching at the brush-commutator interface generates electrical arcing/sparking, producing electromagnetic interference (EMI), brush erosion, and posing an ignition risk in explosive or flammable atmospheres unless specifically rated for such environments.
- **Speed and voltage limitations**: brush and commutator mechanical and electrical limits constrain maximum practical operating speed and voltage compared to brushless alternatives.
- **Simple two-wire control**: despite these limitations, the brush-commutator mechanism provides inherently simple control — a PMDC motor requires only a DC voltage source of appropriate polarity and magnitude to operate, without the electronic commutation circuitry required by brushless DC motors.

### Efficiency and Losses

PMDC motor efficiency is governed by the same loss mechanisms established under general efficiency and power flow analysis, specifically:

- **Copper (resistive) losses**: $P_{loss} = I^2R$ in the armature windings, the dominant loss mechanism at high torque/low speed operation near stall.
- **Core losses**: hysteresis and eddy-current losses in the laminated rotor core, increasing with rotational speed.
- **Mechanical losses**: brush friction, bearing friction, and windage, generally smaller than copper and core losses but non-negligible at high speed.
- **Brush contact resistance and voltage drop**: an additional loss mechanism specific to brushed motor construction, absent in brushless designs.

Peak efficiency for a PMDC motor typically occurs at a moderate fraction of no-load speed and stall torque (not at the maximum power point, which per the torque-speed curve occurs at the curve's midpoint) — [Inference] the exact speed/torque combination for peak efficiency depends on the specific balance between copper losses (dominant at low speed/high torque) and core/mechanical losses (dominant at high speed/low torque) for a given motor design, and should be verified against manufacturer efficiency curves rather than assumed as a fixed universal operating point.

### System-Level Framing

**Key Points**

- PMDC motors exhibit a fundamentally linear torque-speed relationship at fixed voltage, bounded by stall torque (zero speed) and no-load speed (zero torque), with maximum power delivered at the curve's midpoint.
- The torque constant $K_t$ and back-EMF constant $K_e$ are numerically identical in consistent SI units, directly linking the motor's torque-generating and voltage-generating behavior through a single characteristic parameter.
- Speed control is achieved primarily through voltage control (commonly via efficient PWM switching), while torque control is achieved through current control, reflecting the direct proportionality of each output to its respective electrical input.
- The brush-commutator mechanism, while enabling simple two-wire DC control, introduces wear, sparking/EMI, and speed/voltage limitations that motivate the use of brushless DC motor alternatives in applications demanding higher reliability, higher speed, or reduced maintenance.
- Stall current, often many times the motor's rated continuous current, represents a critical thermal protection consideration, since sustained stall conditions (e.g., a jammed mechanism) can rapidly overheat and damage armature windings if not limited by current protection circuitry.

### Illustrative Example

A PMDC motor has a torque constant $K_t = 0.05$ N·m/A, armature resistance $R = 2\ \Omega$, and is supplied with $V = 24$ V. Using $K_e = K_t = 0.05$ V·s/rad (consistent SI units):

No-load speed:

$$\omega_{no-load} = \frac{V}{K_e} = \frac{24}{0.05} = 480\ \text{rad/s} \approx 4585\ \text{RPM}$$

Stall torque:

$$T_{stall} = \frac{K_t V}{R} = \frac{0.05 \times 24}{2} = 0.6\ \text{Nm}$$

Stall current:

$$I_{stall} = \frac{V}{R} = \frac{24}{2} = 12\ \text{A}$$

If this motor's rated continuous current is specified as 2 A [Inference — a representative but illustrative figure, since continuous current rating depends on the specific motor's thermal design and is not derivable from $K_t$, $R$, and $V$ alone], the 12 A stall current would represent 6 times the continuous rating, confirming that sustained stall operation would rapidly exceed the motor's thermal capacity and require current-limiting protection in the drive electronics to prevent winding damage.

**Related Topics**

- Brushless DC Motors: Electronic Commutation Fundamentals
- PWM Motor Drive Circuits and Duty Cycle Control
- Motor Torque Constant and Back-EMF Constant Derivation
- Stall Current Protection and Thermal Management
- Current-Loop Torque Control Architectures
- Gear Reduction for PMDC Motor-Driven Actuators
- Brush Wear and Maintenance in Brushed Motor Systems