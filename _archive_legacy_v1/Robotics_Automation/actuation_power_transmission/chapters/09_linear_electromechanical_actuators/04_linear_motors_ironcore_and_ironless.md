## Linear Motors: Ironcore and Ironless

### Overview

A linear motor produces direct linear thrust from electromagnetic force without any intermediate rotary-to-linear mechanical conversion mechanism such as a screw, belt, or rack and pinion. Conceptually, a linear motor is a rotary motor "unrolled" into a flat or tubular geometry: rotor becomes forcer, stator becomes track (magnet way). Ironcore and ironless designs represent the two dominant topologies within linear synchronous motor construction, distinguished primarily by whether the moving coil assembly is wound around a laminated steel core.

### Working Principle

**Key Points**

- A permanent-magnet linear synchronous motor consists of a magnet track (fixed array of alternating-polarity permanent magnets) and a forcer (moving coil assembly) that generates a traveling magnetic field via commutated multi-phase current
- Thrust is produced by the Lorentz force interaction between the forcer's energized coils and the magnet track's field, analogous to the torque-producing interaction in a rotary brushless permanent-magnet synchronous motor
- Motion is direct: forcer displacement equals the physical travel distance with no mechanical reduction or backlash-inducing linkage
- Commutation (control of current phase relative to magnet position) requires position feedback, typically from a linear encoder integrated with or mounted alongside the track

Thrust force for a given current is characterized by the motor's force constant $K_f$ (N/A):

$$F = K_f \times I$$

where $I$ is the commanded phase current (RMS or peak, depending on manufacturer convention). This direct proportionality (within the linear operating region before magnetic saturation) is a defining characteristic distinguishing linear motors from screw-based systems, where force depends on torque, lead, and efficiency.

### Ironcore Linear Motors

**Key Points**

- The forcer coils are wound around laminated steel (iron) cores, similar to conventional rotary motor stator construction
- The iron core concentrates magnetic flux, substantially increasing force density (force output per unit forcer volume/mass) compared to ironless designs
- Iron core presence creates **cogging force** (also called detent force): a periodic attractive force between the iron core teeth and the permanent magnets in the track, causing velocity ripple and reduced smoothness, particularly problematic at low speeds
- Also exhibits **attractive normal force** between the iron core and magnet track — often an order of magnitude larger than the useful thrust force — which must be reacted by the mechanical bearing/guide system, increasing bearing load and wear considerations

Ironcore motors are generally selected where high force density and compact size are priorities and where cogging force can be tolerated or compensated (via control algorithms, skewed magnet arrays, or mechanical design) and where the linear guide system is sized to handle the substantial attractive normal force.

### Ironless Linear Motors

**Key Points**

- The forcer coils are wound in air (or around a non-ferromagnetic support structure) with no iron core, and the coil assembly typically rides between two parallel rows of magnets (a "U-channel" magnet track configuration) rather than over a single-sided track
- Absence of iron eliminates cogging force entirely, producing very smooth force output and enabling superior velocity control at low speeds — advantageous for high-precision positioning and constant-velocity scanning applications
- Absence of iron also eliminates the large attractive normal force problem of ironcore designs, since there is no ferromagnetic mass to be attracted to the magnet track; the dual-sided (U-channel) magnet arrangement is often magnetically balanced
- Force density is substantially lower than ironcore designs for a given forcer size/mass, since the coil is not benefiting from iron's flux-concentrating effect; larger forcers or magnet arrays are needed for equivalent force output
- Reduced forcer mass (no iron core) can improve dynamic response (higher achievable acceleration) in applications where force requirements are moderate

### Comparison Summary

| Characteristic | Ironcore | Ironless |
| --- | --- | --- |
| Force density | High | Lower (for equivalent size) |
| Cogging force | Present (requires mitigation) | None |
| Attractive normal force | High (significant bearing load) | Minimal/balanced |
| Force smoothness / low-speed control | Lower (cogging ripple) | Very smooth |
| Forcer mass | Higher | Lower (faster dynamic response for given force) |
| Typical magnet track | Single-sided | Dual-sided (U-channel) |
| Typical use case | High-force, compact machine axes | High-precision, smooth-motion, scanning/metrology stages |

### Cogging Force Mitigation (Ironcore)

Where ironcore motors are used and cogging force is problematic, common mitigation approaches include:

- **Magnet skewing**: angling the magnets in the track relative to the direction of travel so that the core teeth do not align with magnet edges simultaneously across the full forcer width, smoothing the net cogging profile
- **Optimized pole/slot combinations**: selecting forcer coil pole count and slot count ratios that minimize the fundamental cogging harmonic
- **Software compensation**: feedforward cogging compensation tables, calibrated per-motor or per-unit-length, applied by the servo drive to counteract the known positional cogging force pattern

[Inference: the effectiveness of software cogging compensation depends on calibration accuracy and can degrade with thermal or manufacturing variation over the motor's service life, so mechanical mitigation is often combined with compensation rather than relied upon exclusively.]

### System Architecture

```mermaid
flowchart LR
    A[Servo Drive / Amplifier] --> B[Forcer Coil Assembly]
    B -->|Lorentz force interaction| C[Magnet Track]
    C --> D[Linear Guide Rails: reacts normal/moment loads]
    B --> D
    E[Linear Encoder Scale] -.position feedback.-> A
    F[Thermal Sensor on Forcer] -.thermal protection.-> A
    A -->|commutation current| B
```

- **Position feedback**: linear motors are inherently open-loop-unstable for commutation purposes and require continuous position feedback (typically a high-resolution linear encoder) for correct current commutation, distinguishing them architecturally from stepper-driven lead screw systems that can operate open-loop
- **Linear guide**: since the linear motor produces thrust only, all radial, normal (especially for ironcore), and moment loads must be carried entirely by an external linear guide/bearing system
- **Thermal management**: forcer coils generate resistive (I²R) heating; ironless forcers, lacking a large iron heat-sink mass, can be more thermally sensitive per unit force output, sometimes requiring integrated cooling (air, liquid, or heat-pipe) in high-duty-cycle applications
- **Cable management**: forcer motion requires a cable carrier (energy chain) or similar flexible cable management solution to route power and feedback cables to the moving forcer

### Diagram: Ironcore vs. Ironless Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 240">
<text x="260" y="18" font-size="14" text-anchor="middle" fill="black">Ironcore vs. Ironless Forcer Cross-Section (svg_diagram)</text>

<text x="120" y="40" font-size="12" text-anchor="middle" fill="black">Ironcore (single-sided)</text>

<rect x="40" y="140" width="160" height="20" fill="#888" />

<g fill="#c33">

<rect x="45" y="120" width="15" height="20" />

<rect x="75" y="120" width="15" height="20" />

<rect x="105" y="120" width="15" height="20" />

<rect x="135" y="120" width="15" height="20" />

<rect x="165" y="120" width="15" height="20" />

</g>

<rect x="60" y="60" width="100" height="55" fill="none" stroke="black" stroke-width="2" />

<g stroke="#333" stroke-width="2">

<line x1="70" y1="60" x2="70" y2="115" />

<line x1="90" y1="60" x2="90" y2="115" />

<line x1="110" y1="60" x2="110" y2="115" />

<line x1="130" y1="60" x2="130" y2="115" />

<line x1="150" y1="60" x2="150" y2="115" />

</g>

<text x="120" y="180" font-size="10" text-anchor="middle" fill="black">Laminated iron core + coils</text>

<text x="120" y="195" font-size="10" text-anchor="middle" fill="black">Magnet track (single row)</text>

<text x="400" y="40" font-size="12" text-anchor="middle" fill="black">Ironless (U-channel, dual-sided)</text>

<rect x="330" y="55" width="140" height="15" fill="#888" />

<rect x="330" y="150" width="140" height="15" fill="#888" />

<g fill="#c33">

<rect x="335" y="70" width="15" height="18" />

<rect x="365" y="70" width="15" height="18" />

<rect x="395" y="70" width="15" height="18" />

<rect x="425" y="70" width="15" height="18" />

<rect x="335" y="132" width="15" height="18" />

<rect x="365" y="132" width="15" height="18" />

<rect x="395" y="132" width="15" height="18" />

<rect x="425" y="132" width="15" height="18" />

</g>

<rect x="345" y="92" width="110" height="36" fill="none" stroke="black" stroke-width="2" rx="4" />

<text x="400" y="114" font-size="9" text-anchor="middle" fill="black">air-core coil</text>

<text x="400" y="190" font-size="10" text-anchor="middle" fill="black">Coil rides between two magnet rows</text>

</svg>

### Applications

**Ironcore**

- High-force industrial gantries and pick-and-place systems
- Machine tool axes requiring compact, high-force actuation with adequately sized linear guides
- Packaging and material handling equipment with high acceleration/deceleration cycles

**Ironless**

- Semiconductor wafer handling and inspection stages (low cogging critical for sub-micron positioning)
- Precision metrology and coordinate measuring machines (CMM)
- Laser scanning and optical inspection systems requiring constant, ripple-free velocity
- Scientific instrumentation and photonics alignment stages

### Design Considerations

- **Force ripple budget**: applications with tight velocity uniformity requirements (optical scanning, metrology) generally favor ironless designs or heavily cogging-compensated ironcore designs
- **Bearing/guide sizing**: ironcore designs require linear guides rated for substantially higher normal load than the useful thrust force alone would suggest, due to magnetic attraction between core and track
- **Thermal duty cycle**: continuous high-force operation may require forced cooling; peak force ratings for linear motors are often significantly higher than continuous force ratings and are time-limited by thermal rise
- **Cost and track length**: linear motor magnet tracks scale in cost with travel length (unlike a single motor + long screw), which can make linear motors comparatively more expensive for very long single-axis travel versus rack-and-pinion or belt-driven alternatives

**Related Topics**

- Linear Encoder Feedback Systems and Commutation
- Voice Coil Actuators (short-stroke linear motor variant)
- Air Bearings for Ultra-Precision Linear Stages
- Servo Drive Commutation and Current Loop Tuning
- Thermal Management in High-Duty-Cycle Actuators
- Cable Carrier (Energy Chain) Design for Moving Axes