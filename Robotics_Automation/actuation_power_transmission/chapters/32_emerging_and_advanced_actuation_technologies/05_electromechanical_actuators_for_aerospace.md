## Electromechanical Actuators for Aerospace


### Overview

Electromechanical Actuators (EMAs) are power-by-wire actuators that convert electrical power directly into mechanical linear or rotary motion via an electric motor coupled to a mechanical transmission, without any hydraulic fluid intermediary. In aerospace applications, EMAs are a core enabling technology for "more electric aircraft" (MEA) architectures, progressively displacing centralized hydraulic actuation for flight control surfaces, landing gear, and utility actuation systems, driven by the goals of reduced weight, reduced maintenance burden (no hydraulic fluid servicing/leak management), and improved system modularity.

### Fundamental Operating Principle

An EMA consists of an electric motor (typically brushless DC or permanent magnet synchronous), a mechanical transmission that converts motor rotation into the required output motion (linear translation or reduced-speed rotation), and integrated position/velocity/current feedback sensors closing a control loop through dedicated motor drive electronics. Unlike an EHA, there is no hydraulic fluid stage — motor torque is transmitted purely mechanically to the load, which gives EMAs a direct, stiff, backlash-sensitive force path in contrast to the inherently compliant fluid path of a hydraulic actuator.

**Key Points**

- EMAs belong to the Power-By-Wire (PBW) actuator family alongside Electrohydrostatic Actuators (EHAs); the key architectural distinction is the transmission medium — mechanical (ballscrew/roller screw/gear train) for EMA versus hydraulic fluid for EHA.
- Because the mechanical transmission provides a rigid, near-zero-backlash load path in a well-designed EMA, position control accuracy is typically higher than in fluid-based actuators, but this same rigidity makes EMAs more susceptible to catastrophic jamming failure modes than hydraulic actuators, which can often still flow fluid around a partially obstructed path.

### System Architecture

```mermaid
flowchart LR
    A[Flight Control Computer] --> B[Motor Controller / Drive Electronics]
    B --> C[Electric Motor - BLDC/PMSM]
    C --> D[Gear Reduction Stage]
    D --> E[Ballscrew or Roller Screw]
    E --> F[Linear Output / Control Surface]
    F --> G[Position Sensor - LVDT/RVDT]
    G --> A
    C --> H[Motor Resolver/Encoder]
    H --> A
    C --> I[Current Sensor]
    I --> B
    J[No-Back / Brake Device] --> E
```

### Core Subsystems

**Electric Motor**

Brushless DC (BLDC) or permanent magnet synchronous motors (PMSM) dominate due to high power density, absence of brush-related arcing/wear/maintenance, and compatibility with field-oriented control (FOC) for precise torque control. Motor selection balances torque density against thermal limits, since aerospace EMAs frequently must sustain high stall-torque conditions (holding a control surface against aerodynamic load) with minimal cooling airflow.

**Mechanical Transmission**

- **Ballscrew**: converts rotary motor motion into linear output via recirculating ball bearings running in helical grooves, offering high efficiency (typically 90%+ mechanically, though efficiency is component- and load-dependent) and good load capacity; a standard choice for primary flight control EMAs.
- **Roller screw (planetary or recirculating)**: uses rollers instead of balls in a planetary arrangement around the screw shaft, offering substantially higher load capacity and fatigue life per unit volume than an equivalent ballscrew, at higher unit cost — increasingly favored in high-force primary flight control and landing gear EMA applications.
- **Gear reduction stages**: spur, planetary, or harmonic drive gear trains used ahead of or integrated with the screw mechanism to match motor speed/torque characteristics to the load requirement.

**No-Back / Irreversibility Devices**

A critical aerospace-specific subsystem: a mechanical brake or no-back device that prevents external (aerodynamic or mechanical) loads from back-driving the actuator and rotating the motor when unpowered or in a failure state, which would otherwise cause uncommanded control surface movement (a flutter/instability risk). This is a design requirement largely unique to EMAs used in primary flight control, since the mechanical transmission (particularly ballscrews, which have relatively low intrinsic irreversibility/self-locking compared to some worm-gear designs) can otherwise be back-driven by external load.

**Sensing and Control**

Redundant position feedback (LVDT/RVDT) on the actuator output, combined with motor-integrated resolver/encoder feedback for commutation and closed-loop velocity control, and current sensing for torque estimation and overload protection. Control architecture is typically a nested loop: inner current/torque loop, middle velocity loop, outer position loop, executed by dedicated motor drive electronics that may be physically integrated with the actuator (a "smart actuator" or Electromechanical Actuator Control Electronics, EACE, architecture) or remotely mounted.

### Jamming and Fault Tolerance

The dominant design and certification concern specific to aerospace EMAs is the jam failure mode: because the mechanical transmission provides a rigid load path, a mechanical obstruction (debris, bearing failure, screw/nut seizure) can lock the actuator at its current position, potentially rendering the associated control surface immovable. This risk profile differs meaningfully from hydraulic actuators, where a comparable internal fault more often results in reduced performance or free movement rather than a hard lock.

**Key Points**

- **Dual-redundant load paths**: some EMA designs use two independent, load-sharing transmission paths (e.g., dual ballscrews) so that a jam in one path does not lock the actuator, at the cost of increased mechanical complexity and mass.
- **Torque limiters / shear sections**: mechanical elements designed to fail or slip at a defined torque threshold, isolating a jammed downstream component from continuing to apply load, sometimes combined with a disconnect mechanism to allow a secondary actuator or manual reversion system to take over.
- **Health monitoring**: continuous current, torque, and vibration signature monitoring is used in modern EMA control electronics to detect developing bearing wear, lubrication degradation, or misalignment before a jam occurs, feeding into prognostics/health management (PHM) systems.
- **[Inference]** Jam-tolerant design remains an active area of research and certification discussion in aerospace EMA development, since achieving jam probability low enough to meet primary flight control certification requirements without excessive weight/complexity penalty is a widely acknowledged open engineering challenge rather than a fully standardized solved problem.

### Comparison to Related Actuator Architectures

| Property | EMA | EHA | Conventional Hydraulic (valve-controlled) |
| --- | --- | --- | --- |
| Power source | Local electric only | Local electric + local hydraulics | Central hydraulic supply |
| Transmission medium | Mechanical (screw/gear) | Hydraulic fluid | Hydraulic fluid |
| Hydraulic fluid required | No | Yes (local, sealed) | Yes (central) |
| Positional stiffness | High (rigid mechanical path) | Moderate (fluid compressibility/compliance) | Moderate |
| Dominant unique failure risk | Mechanical jam | Pump cavitation, thermal limits | Central system leak/failure affects multiple actuators |
| Maintenance profile | No fluid servicing; bearing/screw wear monitoring | Local fluid servicing; smaller volume than central systems | Central fluid servicing across shared system |
| Typical current aerospace use | Secondary flight controls widely; primary flight control adoption growing | Primary and secondary flight controls on MEA platforms | Legacy standard, still dominant on many in-service platforms |

**[Inference]** The "typical current aerospace use" characterization reflects general industry adoption trends reported in more-electric-aircraft literature as of the knowledge cutoff; the specific mix of EMA versus EHA versus conventional hydraulic actuation varies by aircraft program and continues to evolve, so this table should not be read as describing any single specific aircraft.

### Illustration: EMA Linear Actuator Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<rect width="700" height="320" fill="#ffffff" />
<text x="350" y="28" font-size="18" text-anchor="middle" font-family="sans-serif" font-weight="bold">Electromechanical Actuator (EMA) — Linear Configuration (svg_diagram)</text>

<rect x="40" y="120" width="90" height="70" fill="none" stroke="#333333" stroke-width="2" />
<text x="85" y="150" font-size="11" text-anchor="middle" font-family="sans-serif">Electric</text>
<text x="85" y="165" font-size="11" text-anchor="middle" font-family="sans-serif">Motor</text>

<circle cx="170" cy="155" r="25" fill="none" stroke="#555555" stroke-width="2" />
<circle cx="170" cy="155" r="10" fill="none" stroke="#555555" stroke-width="2" />
<text x="170" y="200" font-size="10" text-anchor="middle" font-family="sans-serif">Gear</text>
<text x="170" y="212" font-size="10" text-anchor="middle" font-family="sans-serif">reduction</text>
<line x1="130" y1="155" x2="145" y2="155" stroke="#333333" stroke-width="2" />

<line x1="195" y1="155" x2="480" y2="155" stroke="#888888" stroke-width="8" />
<path d="M195,148 Q210,162 225,148 Q240,162 255,148 Q270,162 285,148 Q300,162 315,148 Q330,162 345,148 Q360,162 375,148 Q390,162 405,148 Q420,162 435,148 Q450,162 465,148 Q480,162 480,155" stroke="#333333" stroke-width="1" fill="none" />
<text x="330" y="130" font-size="11" text-anchor="middle" font-family="sans-serif">Ballscrew / Roller Screw Shaft</text>

<rect x="360" y="135" width="40" height="40" fill="#cc3333" fill-opacity="0.7" stroke="#cc3333" stroke-width="1" />
<text x="380" y="195" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc3333">Nut/carriage</text>

<line x1="400" y1="155" x2="560" y2="155" stroke="#333333" stroke-width="6" />
<rect x="555" y="140" width="20" height="30" fill="#888888" />
<text x="500" y="130" font-size="11" text-anchor="middle" font-family="sans-serif">Output Rod → Control Surface</text>

<rect x="230" y="220" width="80" height="30" fill="none" stroke="#3366cc" stroke-width="1.5" />
<text x="270" y="239" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#3366cc">No-Back Device</text>
<line x1="270" y1="195" x2="270" y2="220" stroke="#3366cc" stroke-width="1.5" stroke-dasharray="3,2" />

<rect x="450" y="220" width="90" height="30" fill="none" stroke="#cc3333" stroke-width="1.5" />
<text x="495" y="239" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc3333">LVDT Position Sensor</text>
<line x1="495" y1="175" x2="495" y2="220" stroke="#cc3333" stroke-width="1.5" stroke-dasharray="3,2" />

<text x="350" y="290" font-size="11" text-anchor="middle" font-family="sans-serif" fill="`#555555`">Rigid mechanical load path from motor to output — no hydraulic fluid stage</text>

</svg>

### Governing Relationships

Linear output velocity from a ballscrew/roller-screw EMA is a function of motor speed, gear reduction ratio, and screw lead:

$$v = \frac{\omega_m}{N_g} \cdot L_s$$

Where $\omega_m$ is motor angular speed (rad/s), $N_g$ is the gear reduction ratio, and $L_s$ is the screw lead (linear travel per screw revolution).

Output force is related to motor torque through the reduction ratio and screw efficiency:

$$F = \frac{T_m \cdot N_g \cdot \eta_s \cdot 2\pi}{L_s}$$

Where $T_m$ is motor torque and $\eta_s$ is the mechanical efficiency of the screw mechanism (accounting for friction losses, typically high for ballscrews and roller screws relative to plain lead screws, though the exact value is design-specific).

Reflected inertia at the motor shaft, which governs the actuator's dynamic response and drive electronics sizing, scales with the square of the reduction ratio:

$$J_{reflected} = J_{load} \cdot \left(\frac{1}{N_g}\right)^2$$

This quadratic relationship is why even modest increases in gear reduction ratio substantially reduce the load inertia's dynamic impact on the motor, at the cost of reduced output speed for a given motor speed.

### Thermal and Duty-Cycle Considerations

Aerospace EMAs, particularly those on primary flight control surfaces, must frequently sustain high-torque, low-or-zero-velocity conditions (holding a control surface at a fixed deflection against continuous aerodynamic load), which produces continuous resistive (I²R) heating in the motor windings with minimal convective cooling from motion-induced airflow. Motor and drive electronics thermal design must account for this stall-torque duty cycle, often the limiting factor in motor sizing rather than peak dynamic torque or speed requirements.

**[Inference]** This stall-torque-driven thermal sizing consideration is a widely documented characteristic of aerospace EMA design; specific thermal margins and duty-cycle rating methodologies are program- and certification-specific rather than governed by a single universal figure.

### Failure Modes and Health Monitoring

**Key Points**

- **Mechanical jam**: the primary aerospace-specific concern, addressed through load-path redundancy, torque limiting, and health monitoring as described above.
- **Bearing degradation**: progressive wear in screw support bearings or the screw/nut interface itself, typically preceded by detectable changes in torque signature, vibration, or backlash — a key target of prognostics/health management (PHM) monitoring.
- **Winding insulation failure / short**: motor winding degradation from thermal cycling, addressed through redundant winding sets in fault-tolerant motor designs (dual three-phase winding architectures are common in safety-critical aerospace EMAs) so a single winding fault does not fully disable the actuator.
- **Drive electronics failure**: mitigated through redundant channel architecture (dual-lane or triplex control electronics) in primary flight control applications, consistent with broader flight-critical system redundancy requirements.

### Applications

- **Primary flight control surfaces**: ailerons, elevators, rudders — adoption is program-specific and growing as jam-tolerance and certification confidence in EMA technology matures.
- **Secondary flight control and high-lift systems**: flaps, slats, trim actuation — an area where EMAs have seen more mature, widespread adoption than in primary flight control, given somewhat more forgiving failure-tolerance requirements in some configurations.
- **Landing gear actuation**: gear extension/retraction and, in some designs, electromechanical braking, benefiting from the elimination of hydraulic lines running to the gear bay.
- **Thrust reverser actuation**: EMAs are used on some platforms for thrust reverser deployment, an application with well-defined, largely symmetric duty cycles suited to electromechanical actuation.
- **Utility and cargo door actuation**: lower criticality applications where EMA adoption has been comparatively rapid due to relaxed certification burden relative to primary flight controls.

### Advantages and Limitations Summary

**Key Points**

- **Advantages**: no hydraulic fluid required (eliminates fluid servicing, leak risk, and associated weight of hydraulic lines/reservoirs), high positional stiffness and accuracy from the rigid mechanical load path, modular line-replaceable-unit design simplifying maintenance, strong alignment with more-electric-aircraft weight and maintenance-cost reduction goals.
- **Limitations**: mechanical jam risk requiring dedicated fault-tolerant design (load-path redundancy, torque limiting, no-back devices), thermal design challenges under sustained stall-torque duty cycles, generally less inherent compliance/damping than hydraulic actuation (which can be a control-design consideration for surfaces subject to high-frequency aerodynamic loading), and continued certification conservatism for primary flight control applications relative to the more hydraulically mature legacy baseline.

### Related Topics

- Electrohydrostatic Actuators (EHA) — comparison of hydraulic vs mechanical power-by-wire actuation
- More Electric Aircraft (MEA) Architecture
- Ballscrew vs Roller Screw Transmission Design
- Jam-Tolerant Actuator Design and Torque Limiting Devices
- Prognostics and Health Management (PHM) for Flight-Critical Actuators
- Field-Oriented Control (FOC) for Brushless DC/PMSM Motors
- Redundant Winding and Dual-Lane Control Electronics Architectures