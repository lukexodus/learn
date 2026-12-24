## Synchronous Motor Construction and Operation


### Overview

A synchronous motor is an AC machine whose rotor rotates at exactly synchronous speed $n_s = 120f/P$, locked in step with the stator's Rotating Magnetic Field (RMF), with zero slip in steady-state operation. Unlike the induction motor, torque does not depend on induced rotor currents from relative slip; instead, the rotor carries (or forms) its own magnetic field, which locks onto and follows the stator field. This document covers construction variants, the electromagnetic locking principle, starting methods, and steady-state performance characteristics.

### Principle of Operation

The stator produces an RMF exactly as described under Rotating Magnetic Field Fundamentals: three-phase currents in spatially displaced windings sum to a constant-amplitude MMF wave rotating at $\omega_s = 2\pi n_s/60$. The rotor's own magnetic field (from a DC-excited winding, permanent magnets, or reluctance saliency) interacts with this rotating stator field through magnetic attraction between unlike poles.

If the rotor field is stationary relative to a fixed axis, the rotating stator field will pull the rotor's poles into alignment and drag them around at synchronous speed, provided the rotor can accelerate up to synchronous speed initially. Once locked in synchronism, the rotor poles trail the stator field poles by a **torque angle** (also called load angle) $\delta$, analogous to the angular displacement between two magnetically coupled points. As mechanical load increases, $\delta$ increases (up to a stability limit), but rotor speed itself remains fixed at $n_s$ — this is the defining characteristic distinguishing synchronous from asynchronous (induction) operation.

### Torque-Angle Relationship

For a cylindrical-rotor synchronous machine, developed torque as a function of torque angle $\delta$ is:

$$T = \frac{3 V_\phi E_f}{\omega_s X_s}\sin\delta$$

where $V_\phi$ is stator phase voltage, $E_f$ is the internal generated EMF (proportional to rotor excitation), $X_s$ is synchronous reactance, and $\omega_s$ is synchronous angular speed.

**Key Points**

- Maximum torque (pull-out torque) occurs at $\delta = 90°$; increasing load beyond this point causes the rotor to fall out of synchronism entirely — a condition called **pole slipping**, which stalls the motor.
- Stable operation is confined to $0° < \delta < 90°$, where torque increases monotonically with $\delta$.
- Increasing field excitation increases $E_f$, raising the maximum torque capability and improving the machine's stability margin at a given load.

### Rotor Construction Variants

#### Wound-Field (Salient-Pole) Rotor

- Rotor poles project radially outward from the rotor hub, each wound with a DC field coil.
- DC excitation supplied via slip rings and brushes (or, in modern designs, via a brushless exciter — a small AC generator on the same shaft whose output is rectified by rotating diodes, eliminating brush maintenance).
- Salient poles introduce a d-axis/q-axis reluctance asymmetry, contributing a reluctance torque component in addition to excitation torque, particularly relevant in salient-pole synchronous machine analysis.
- Common in lower-speed, higher-pole-count applications (e.g., large industrial drives, generators) where salient construction is mechanically practical.

#### Wound-Field (Cylindrical/Non-Salient) Rotor

- Field winding embedded in slots machined into a smooth cylindrical rotor forging, rather than projecting poles.
- Preferred for high-speed, low-pole-count machines (2- or 4-pole) such as turbo-generators, where mechanical robustness against centrifugal stress is critical.
- Produces a more sinusoidal air-gap flux distribution than salient designs due to the absence of discrete pole faces.

#### Permanent Magnet Synchronous Motor (PMSM)

- Rotor field is produced by permanent magnets (commonly rare-earth NdFeB or ferrite) mounted on or embedded within the rotor, eliminating field winding, slip rings, and field copper losses entirely.
- **Surface-mounted PM (SPM)**: magnets bonded to the rotor surface; simpler construction, effectively non-salient magnetic behavior.
- **Interior PM (IPM)**: magnets embedded within the rotor core; introduces magnetic saliency, enabling a reluctance torque contribution alongside magnet-alignment torque, and better mechanical containment at high speed.
- No external excitation source or slip rings needed, contributing to high efficiency and reduced maintenance — dominant in modern servo actuators, EV traction motors, and high-performance variable-speed drives, typically controlled via Field-Oriented Control referencing the rotating dq frame introduced under Rotating Magnetic Field Fundamentals.

#### Reluctance (Synchronous Reluctance) Rotor

- Rotor has no field winding or magnets; instead, its geometry creates deliberate magnetic saliency (alternating high- and low-permeability flux paths).
- Torque is produced entirely by reluctance torque — the rotor aligning itself to minimize magnetic reluctance (maximize inductance) along the applied field axis.
- Lower cost and no magnet material required, but generally lower power density and power factor than PMSM designs; increasingly paired with modern vector control for industrial efficiency applications.

#### Hysteresis Rotor

- Rotor constructed from a hard magnetic material exhibiting high hysteresis loss; the rotor develops torque from hysteresis lag between the applied rotating field and the rotor's magnetization, allowing self-starting and smooth synchronization without a separate starting mechanism.
- Common in low-power precision applications (clocks, timing motors, small instrumentation) requiring constant speed with minimal torque ripple.

### Starting Methods

A synchronous motor with a rotor field already energized cannot self-start from standstill using standard AC excitation: at zero speed, the stator field sweeps past the stationary rotor field so rapidly that the resulting torque alternates direction every half-cycle, averaging to zero. Practical starting methods include:

**Key Points**

- **Damper (amortisseur) windings**: short-circuited conductor bars embedded in the rotor pole faces, forming a squirrel-cage-like structure. During starting, these windings produce induction-motor-style torque exactly as described under Induction Motor Construction and Operation, accelerating the rotor asynchronously. As rotor speed approaches synchronous speed, slip becomes small enough that the DC-excited field can "pull in" and lock the rotor into synchronism; beyond this transition damper windings carry negligible current since there is no relative slip in steady state.
- **Pony motor starting**: an auxiliary motor (often smaller induction or DC motor) mechanically brings the synchronous motor rotor up to near-synchronous speed before field excitation and stator supply are applied together, allowing lock-in.
- **VFD ramped starting**: modern drives start at low frequency (correspondingly low synchronous speed) and ramp frequency up gradually, keeping the rotor continuously near synchronism throughout acceleration — the standard method for PMSM and reluctance machines in servo/drive applications, avoiding the need for damper windings altogether.

### Diagram: Torque vs. Torque Angle

```mermaid
flowchart LR
    A["delta=0 deg<br/>No Load, T=0"] --> B["delta increasing<br/>Torque increases as sin(delta)"]
    B --> C["delta=90 deg<br/>Maximum (Pull-out) Torque"]
    C --> D["delta greater than 90 deg<br/>Unstable - Pole Slipping"]
```

### Diagram: Salient-Pole Rotor Cross Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">
<title>Salient-Pole Synchronous Rotor (svg_diagram)</title>
<circle cx="200" cy="200" r="180" fill="none" stroke="#555" stroke-width="4" />
<text x="130" y="30" font-size="13" fill="#555">Stator Bore</text>
<g fill="#c0392b" stroke="#900" stroke-width="2">
<rect x="185" y="55" width="30" height="60" rx="6" />
<rect x="290" y="130" width="60" height="30" rx="6" transform="rotate(45 320 145)" />
<rect x="290" y="240" width="60" height="30" rx="6" transform="rotate(-45 320 255)" />
<rect x="185" y="285" width="30" height="60" rx="6" />
<rect x="50" y="240" width="60" height="30" rx="6" transform="rotate(45 80 255)" />
<rect x="50" y="130" width="60" height="30" rx="6" transform="rotate(-45 80 145)" />
</g>
<text x="220" y="70" font-size="11" fill="#c0392b">Salient Pole (N/S)</text>
<circle cx="200" cy="200" r="70" fill="#ddd" stroke="#333" stroke-width="2" />
<text x="160" y="205" font-size="11" fill="#333">Field Winding Core</text>
<circle cx="200" cy="200" r="12" fill="#333" />
</svg>

### Excitation and Power Factor Control

**Key Points**

- **Normal excitation**: field current set such that $E_f = V_\phi$ (approximately), yielding near-unity power factor.
- **Overexcitation**: increasing field current beyond normal raises $E_f > V_\phi$, causing the motor to draw leading reactive current — synchronous motors are frequently overexcited deliberately to supply reactive power (VARs) to the connected system, a function historically exploited in **synchronous condensers** operated with zero mechanical load purely for reactive power compensation.
- **Underexcitation**: reduces $E_f < V_\phi$, causing lagging power factor operation; sustained underexcitation risks reduced stability margin and pole-slipping under load.
- This tunability of reactive power independent of active power output is a distinguishing operational advantage of synchronous motors over induction motors, which always draw lagging reactive current for magnetization.

### V-Curves

Plotting armature current magnitude against field current at constant mechanical load produces a family of V-shaped curves: current is minimized at the excitation level giving unity power factor, and rises on either side as the motor draws increasingly leading (over-excited) or lagging (under-excited) reactive current. Higher mechanical load levels shift the V-curve minimum upward and to the right.

### Applications in Actuation Systems

Synchronous motors are selected in actuation contexts requiring precise constant-speed operation independent of load (line-driven synchronous applications), high-efficiency continuous operation without slip losses, or combined reactive power support. PMSM variants, controlled via VFD/FOC, dominate high-performance servo actuation, robotics, and traction applications due to superior power density and dynamic response relative to induction machines; synchronous reluctance and IPM designs are increasingly favored in premium-efficiency industrial drives seeking to avoid rare-earth magnet cost and supply risk.

**Related Topics**

- Rotating Magnetic Field Fundamentals
- Induction Motor Construction and Operation
- Permanent Magnet Synchronous Motor Vector Control (FOC)
- Damper Winding Design and Asynchronous Starting Torque
- Synchronous Condenser Reactive Power Applications
- Salient-Pole vs. Reluctance Torque Analysis
- V-Curve and Power Factor Control Techniques