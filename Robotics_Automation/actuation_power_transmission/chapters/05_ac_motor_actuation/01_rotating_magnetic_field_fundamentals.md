## Rotating Magnetic Field Fundamentals

### Overview

The rotating magnetic field (RMF) is the physical mechanism by which polyphase AC stator windings produce a magnetic field vector that sweeps continuously around the machine's air gap. This rotating flux is the foundation of torque production in induction motors, synchronous motors, and most AC actuation systems. Understanding RMF is prerequisite to analyzing slip, synchronous speed, torque-speed curves, and field-oriented control.

### Physical Basis: Superposition of Stationary Pulsating Fields

A single-phase winding excited by an AC current produces a magnetic field whose axis is fixed in space but whose magnitude pulsates sinusoidally with time — a stationary (pulsating) field, not a rotating one. It can be decomposed mathematically into two counter-rotating fields of equal magnitude.

For a coil with axis aligned along a fixed direction, excited by current $i(t) = I_m\cos(\omega t)$, the resulting magnetomotive force (MMF) wave is:

$$F(\theta, t) = F_m \cos(\omega t)\cos(\theta)$$

where $\theta$ is the spatial angle around the air gap. Using the product-to-sum identity:

$$F(\theta, t) = \frac{F_m}{2}\cos(\theta - \omega t) + \frac{F_m}{2}\cos(\theta + \omega t)$$

This shows the pulsating field is the sum of two traveling waves of equal amplitude ($F_m/2$), one rotating in the $+\theta$ direction and one in the $-\theta$ direction, each at angular velocity $\omega$. In a single-phase machine these two waves cancel torque contributions at standstill (hence the need for starting mechanisms), but in a properly phased polyphase winding, the backward-rotating components from each phase cancel each other while the forward components reinforce.

### Three-Phase Winding Construction

A standard three-phase stator has three windings physically displaced by 120 electrical degrees around the air gap, excited by currents that are 120 electrical degrees apart in time:

$$i_a(t) = I_m\cos(\omega t)$$



$$i_b(t) = I_m\cos(\omega t - 120^\circ)$$



$$i_c(t) = I_m\cos(\omega t + 120^\circ)$$

Each phase produces its own pulsating MMF along its own spatial axis (spatially separated by 120°):

$$F_a(\theta,t) = F_m\cos(\omega t)\cos(\theta)$$



$$F_b(\theta,t) = F_m\cos(\omega t - 120^\circ)\cos(\theta - 120^\circ)$$



$$F_c(\theta,t) = F_m\cos(\omega t + 120^\circ)\cos(\theta + 120^\circ)$$

### Derivation of the Resultant Rotating Field

Summing the three phase contributions and applying trigonometric expansion, each phase's backward-traveling component is phase-shifted by 120° both in the temporal and spatial terms. When added together, the three backward components sum to zero (they are three equal-magnitude vectors at 120° apart), while the three forward components — all in phase with one another after summation — add constructively.

The result:

$$F(\theta, t) = \frac{3}{2}F_m \cos(\theta - \omega t)$$

This is a single traveling wave of constant amplitude $\frac{3}{2}F_m$, rotating at angular velocity $\omega$ (electrical radians/second) in the $+\theta$ direction. This constant-amplitude, constant-velocity wave is the rotating magnetic field. Its two defining properties, both consequences of the derivation above, are:

- **Constant magnitude**: unlike the pulsating single-phase field, the resultant amplitude does not vary with time.
- **Constant angular velocity**: the field pattern translates around the air gap at a fixed rate set by supply frequency and winding pole count, without accelerating or decelerating.

### Synchronous Speed

The mechanical rotational speed of the field depends on the number of magnetic poles $P$ formed by the winding layout. For a supply frequency $f$ (Hz):

$$n_s = \frac{120 f}{P} \quad \text{(RPM)}$$

or in mechanical radians per second:

$$\omega_s = \frac{2\omega}{P} = \frac{4\pi f}{P}$$

where $\omega = 2\pi f$ is the electrical angular frequency. A 2-pole machine's field rotates at the full electrical angular velocity; a 4-pole machine's field rotates at half that mechanical speed for the same supply frequency, because each electrical cycle only sweeps the field through $360°/(\text{pole pairs})$ mechanical degrees.

| Poles ($P$) | Pole Pairs | $n_s$ at 60 Hz (RPM) | $n_s$ at 50 Hz (RPM) |
| --- | --- | --- | --- |
| 2 | 1 | 3600 | 3000 |
| 4 | 2 | 1800 | 1500 |
| 6 | 3 | 1200 | 1000 |
| 8 | 4 | 900 | 750 |

### Direction Reversal

The direction of field rotation is set by the phase sequence applied to the spatially fixed windings. Swapping the connections of any two of the three supply lines (e.g., exchanging phase B and phase C) reverses the temporal phase sequence relative to the fixed spatial sequence, which reverses the sign of the traveling-wave term, reversing rotation direction. This is the standard method for reversing induction motor rotation and requires no mechanical change.

### Space Vector Representation

RMF is conveniently represented as a rotating space vector in the complex plane, foundational to field-oriented control (FOC) and space vector modulation (SVM):

$$\vec{F}(t) = F_a(t) + F_b(t)e^{j120^\circ} + F_c(t)e^{j240^\circ}$$

For balanced sinusoidal three-phase excitation, this reduces to a vector of constant magnitude rotating at $\omega$:

$$\vec{F}(t) = \frac{3}{2}F_m e^{j\omega t}$$

This representation underlies the Clarke ($\alpha\beta$) and Park ($dq$) transformations used in modern AC drive control, where the rotating field is mapped into a reference frame rotating synchronously with it, converting AC quantities into DC-like quantities for controller design.

### Relationship to Torque Production

**Key Points**

- In an induction motor, the rotating stator field induces currents in the rotor conductors (via transformer action / relative motion), and these induced currents interact with the same rotating field to produce torque via the Lorentz force law.
- Torque exists only while there is relative motion (slip) between the rotating field and the rotor in an induction machine; a synchronous machine's rotor locks to the field and rotates at exactly $n_s$.
- The direction of torque always acts to reduce the relative velocity between rotor and field, consistent with Lenz's law.

### Air Gap Flux Density Waveform

Ideally, the RMF produces a sinusoidally distributed flux density around the air gap:

$$B(\theta, t) = B_m \cos(\theta - \omega t)$$

Real machines deviate from this ideal due to discrete winding slot placement, saturation, and winding pitch/distribution factors, producing space harmonics superimposed on the fundamental. Winding design techniques — distributed windings, coil pitch shortening (chording), and skewing — are used specifically to suppress these harmonics and approximate the idealized sinusoidal RMF.

### Diagram: Vector Sum at a Given Instant (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 420">
<title>Rotating Magnetic Field Vector Sum (svg_diagram)</title>
<circle cx="210" cy="210" r="150" fill="none" stroke="#888" stroke-width="1.5" />
<line x1="210" y1="210" x2="210" y2="60" stroke="#c0392b" stroke-width="3" />
<text x="215" y="55" font-size="14" fill="#c0392b">A-axis</text>
<line x1="210" y1="210" x2="80" y2="285" stroke="#2980b9" stroke-width="3" />
<text x="40" y="300" font-size="14" fill="#2980b9">B-axis</text>
<line x1="210" y1="210" x2="340" y2="285" stroke="#27ae60" stroke-width="3" />
<text x="345" y="300" font-size="14" fill="#27ae60">C-axis</text>
<line x1="210" y1="210" x2="300" y2="120" stroke="#000" stroke-width="4" />
<polygon points="300,120 288,132 308,138" fill="#000" />
<text x="305" y="110" font-size="15" fill="#000">Resultant F (rotating)</text>
<circle cx="210" cy="210" r="4" fill="#000" />
<text x="150" y="400" font-size="13" fill="#333">Three fixed-axis phase MMFs sum to one rotating resultant vector</text>
</svg>

### Mermaid Diagram: Conceptual Signal Flow

```mermaid
flowchart LR
    A[Three-Phase Supply<br/>120 deg apart in time] --> B[Phase A Winding<br/>0 deg spatial axis]
    A --> C[Phase B Winding<br/>120 deg spatial axis]
    A --> D[Phase C Winding<br/>240 deg spatial axis]
    B --> E[Pulsating MMF Fa]
    C --> F[Pulsating MMF Fb]
    D --> G[Pulsating MMF Fc]
    E --> H[Vector Summation]
    F --> H
    G --> H
    H --> I[Constant-Amplitude<br/>Rotating MMF Wave]
    I --> J[Synchronous Speed<br/>ns = 120f/P]
```

### Practical Implications for Actuation Systems

- **Variable Frequency Drives (VFDs)**: control synchronous speed by varying supply frequency $f$ while typically maintaining a constant $V/f$ ratio to hold air-gap flux density constant and avoid saturation.
- **Pole-changing motors**: achieve discrete speed steps by physically reconfiguring winding connections to change $P$.
- **Field-Oriented Control**: relies on accurately tracking the instantaneous RMF vector position (via encoder feedback or sensorless flux estimation) to independently control torque- and flux-producing current components.

**Related Topics**

- Synchronous Speed and Slip Calculation
- Induction Motor Torque-Speed Characteristics
- Clarke and Park Transformations
- Space Vector Pulse Width Modulation (SVPWM)
- Winding Distribution and Pitch Factors
- V/f Control in Variable Frequency Drives
- Field-Oriented Control (FOC) Architecture