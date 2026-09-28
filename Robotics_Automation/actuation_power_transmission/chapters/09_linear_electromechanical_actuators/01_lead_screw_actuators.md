## Lead Screw Actuators

### Overview

A lead screw actuator converts rotational motion from a motor into linear motion through a threaded screw shaft mated with a nut. As the screw rotates, the nut translates axially along the shaft (or vice versa, depending on which component is constrained against rotation). This mechanism forms the mechanical core of a large class of linear electromechanical actuators used wherever rotary motor torque must be converted to precise or high-force linear displacement.

### Working Principle

**Key Points**

- The screw shaft has a helical thread machined along its length, characterized by its lead (linear distance traveled per one full revolution) and pitch (axial distance between adjacent thread crests)
- A single-start thread has lead equal to pitch; a multi-start thread has lead equal to pitch multiplied by the number of starts
- The nut engages the thread profile and is constrained (typically by a linear guide or the load carriage itself) so it cannot rotate with the screw
- Rotational input at the screw (or nut, in reversed configurations) is converted to linear travel: $d = \frac{\theta}{2\pi} \times L$, where $d$ is linear displacement, $\theta$ is rotation angle in radians, and $L$ is the lead

The relationship between input torque and output linear force, ignoring efficiency losses, follows:

$$F = \frac{2\pi \eta T}{L}$$

where $F$ is axial force, $T$ is input torque, $\eta$ is mechanical efficiency, and $L$ is lead. Efficiency $\eta$ depends heavily on thread geometry and friction characteristics between screw and nut, discussed further below.

### Thread Types and Friction Characteristics

Lead screw actuators are broadly categorized by their thread-nut interface:

**ACME / Trapezoidal Lead Screws**

- Use a trapezoidal thread profile (29° or 30° included angle) with a conventional nut, typically bronze or engineered polymer, in sliding contact with the screw
- Friction is sliding (Coulomb) friction between metal and nut material, resulting in relatively low mechanical efficiency, commonly in the 20–50% range depending on lubrication and thread angle
- Low efficiency at low lead angles produces self-locking behavior: the screw resists back-driving from axial load, holding position without power applied. This occurs when the friction angle exceeds the helix (lead) angle
- Cost-effective and mechanically simple; well suited to applications where holding force under de-energized conditions matters more than speed or efficiency

**Ball Screws**

- Replace sliding contact with recirculating ball bearings riding in matched helical grooves machined into both the screw and nut
- Rolling-element contact substantially reduces friction, yielding mechanical efficiencies typically in the 85–95% range
- High efficiency generally eliminates self-locking; ball screws back-drive under axial load unless paired with a brake or the drivetrain includes sufficient reduction. [Inference: back-driving margins vary by lead angle, preload, and ball screw class, so this should be verified against the specific screw's datasheet for safety-critical holding applications.]
- Preferred where speed, positioning accuracy, repeatability, and service life under continuous duty are priorities (CNC axes, robotics, precision stages)

**Roller Screws (Planetary/Satellite Roller Screws)**

- Use threaded rollers arranged planetarily around the screw shaft, each meshing with both the screw and an internal ring gear-like nut structure
- Achieve very high load density and load capacity per unit diameter compared to ball screws, along with high efficiency (typically 80–90%) and long service life under heavy dynamic loading
- Common in aerospace actuation, industrial presses, and applications demanding compact form factor with very high thrust capacity

### Comparison Summary

| Characteristic | ACME/Trapezoidal | Ball Screw | Roller Screw |
| --- | --- | --- | --- |
| Contact type | Sliding | Rolling (balls) | Rolling (rollers) |
| Typical efficiency | 20–50% | 85–95% | 80–90% |
| Self-locking | Common | Rare | Rare |
| Backlash | Higher (unless preloaded) | Low (preloaded) | Very low (preloaded) |
| Load capacity density | Moderate | Moderate–High | Very High |
| Relative cost | Low | Moderate–High | High |
| Typical use | Cost-sensitive, holding-force applications | Precision motion, CNC, robotics | High-thrust, high-duty-cycle industrial/aerospace |

### Backlash and Preload

Backlash is axial play between screw and nut threads that manifests as lost motion on direction reversal. In precision applications this is mitigated by:

- **Preloading**: applying a controlled internal axial force between two opposing nut elements (double-nut preload in ball screws, or spring-loaded anti-backlash nuts in ACME screws) to eliminate clearance
- **Anti-backlash nuts**: split-nut designs with a spring element that maintains continuous thread contact against the drive-side flank regardless of direction

[Inference: Preload increases friction torque and reduces service life slightly due to elevated contact stress, so preload magnitude is typically selected as a trade-off against required positioning accuracy rather than maximized universally.]

### Critical Speed and Buckling

Two mechanical limits govern maximum usable screw length and rotational speed:

**Critical (whirling) speed** is the rotational speed at which the screw shaft's natural lateral vibration frequency is excited, causing destructive resonance. It scales inversely with the square of unsupported length:

$$N_c = C \frac{d}{L^2} \times 10^6$$

where $N_c$ is critical speed (rpm), $d$ is root diameter, $L$ is unsupported length between bearing supports, and $C$ is a constant dependent on end-fixity conditions (fixed-fixed, fixed-simple, simple-simple). [Unverified: exact constant values are manufacturer- and standard-dependent; consult the specific screw manufacturer's engineering data for design-stage calculations.]

**Column buckling** limits the maximum compressive axial load before the screw shaft buckles like a slender column, governed by Euler's formula and also strongly dependent on unsupported length and end-fixity. Long, slender screws under compressive (push) loading are more buckling-limited than those under tensile (pull) loading.

Both limits mean that longer strokes generally require larger screw diameters, additional intermediate supports, or a switch to tensile-loading configurations to maintain performance.

### System Architecture

A typical lead screw linear actuator assembly includes:

```mermaid
flowchart LR
    A[Motor: stepper / BLDC / servo] --> B[Coupling]
    B --> C[Bearing Support / Thrust Bearing]
    C --> D[Lead Screw Shaft]
    D --> E[Nut / Ball Nut / Roller Nut]
    E --> F[Carriage / Load Platform]
    F --> G[Linear Guide Rail]
    D --> H[End Bearing Support]
    I[Limit Switches / Encoder] -.feedback.-> A
```

- **Drive motor**: stepper motors are common for open-loop position control given the lead screw's inherent mechanical advantage and holding characteristics (especially with ACME screws); servo motors are used where closed-loop feedback and higher speed/accuracy are required
- **Thrust bearings**: absorb axial reaction forces at the driven end of the screw; radial bearings alone are insufficient since lead screws generate substantial axial thrust
- **Linear guide**: prevents the nut/carriage from rotating with the screw and carries radial/moment loads, since the screw-nut interface alone is not designed to resist bending or torsional loads from an unguided carriage
- **Coupling**: isolates the motor shaft from misalignment-induced radial loads; flexible or bellows couplings are typical

### Diagram: Ball Screw Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="250" y="20" font-size="14" text-anchor="middle" fill="black">Ball Screw Nut Cross-Section (svg_diagram)</text>
<line x1="40" y1="110" x2="460" y2="110" stroke="black" stroke-width="4" />
<path d="M60,110 Q75,95 90,110 Q105,125 120,110 Q135,95 150,110 Q165,125 180,110 Q195,95 210,110 Q225,125 240,110 Q255,95 270,110 Q285,125 300,110 Q315,95 330,110 Q345,125 360,110 Q375,95 390,110 Q405,125 420,110" fill="none" stroke="#555" stroke-width="1.5" />
<rect x="150" y="60" width="140" height="100" rx="10" fill="none" stroke="black" stroke-width="2" />
<circle cx="170" cy="90" r="6" fill="#888" />
<circle cx="195" cy="95" r="6" fill="#888" />
<circle cx="220" cy="100" r="6" fill="#888" />
<circle cx="245" cy="105" r="6" fill="#888" />
<circle cx="170" cy="140" r="6" fill="#888" />
<circle cx="195" cy="135" r="6" fill="#888" />
<circle cx="220" cy="130" r="6" fill="#888" />
<circle cx="245" cy="125" r="6" fill="#888" />
<path d="M290,70 Q310,80 310,110 Q310,140 290,150" fill="none" stroke="#333" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="220" y="180" font-size="11" text-anchor="middle" fill="black">Recirculating balls (ball nut)</text>
<text x="220" y="45" font-size="11" text-anchor="middle" fill="black">Nut body</text>
<text x="440" y="100" font-size="11" text-anchor="middle" fill="black">Screw shaft</text>
</svg>

### Applications

- CNC machine tool axes (X/Y/Z positioning tables)
- 3D printer Z-axis and some XY motion systems
- Automotive seat adjustment and steering column actuation
- Aerospace flight control surface actuation (roller screws, given high thrust density and reliability requirements)
- Industrial linear stages, jacks, and press mechanisms
- Robotics linear joints and gripper actuation

### Design Considerations

- **Duty cycle**: sliding-contact ACME screws generate more heat under continuous operation than ball or roller screws; thermal derating may apply
- **Lubrication**: ACME nuts require periodic lubrication to maintain efficiency and wear life; ball and roller screws also require lubrication (grease or oil) though typically at longer service intervals
- **Environmental sealing**: bellows or wiper seals are commonly added to protect thread surfaces from contamination in industrial environments
- **Positioning accuracy**: determined by lead accuracy (manufacturing tolerance on lead over length), backlash, and thermal expansion of the screw shaft under load or ambient temperature change

**Next Steps**

- Ball Screw Preload Mechanisms and Ratings (C0/Ca)
- Stepper Motor Open-Loop Control for Linear Positioning
- Closed-Loop Servo Control with Linear Encoders
- Timing Belt and Pulley Linear Actuators (comparison class)
- Rack-and-Pinion Linear Actuation Systems
- Actuator Sizing: Load, Speed, and Duty Cycle Calculations