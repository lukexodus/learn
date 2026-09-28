## Feedback Devices: LVDTs, Encoders, Resolvers


### Overview

Position and motion feedback devices are the sensing foundation that makes closed-loop electrohydraulic control possible. While magnetostrictive transducers were introduced in the context of electrohydraulic actuators as a common cylinder position sensing technology, this topic provides a more detailed, comparative treatment of the broader family of feedback devices used across fluid power control systems: LVDTs, encoders (incremental and absolute), and resolvers — each with distinct operating principles, strengths, and typical application fit.

### LVDT (Linear Variable Differential Transformer)

**Operating Principle**

An LVDT consists of a primary coil and two secondary coils wound around a hollow cylindrical form, with a moveable ferromagnetic core positioned inside. The primary coil is excited with an AC signal; as the core moves, it changes the magnetic coupling between the primary and each secondary coil differently, inducing voltages in the two secondaries that vary oppositely with core position. The difference between the two secondary voltages (hence "differential") provides a signal proportional to core displacement, with the direction of displacement from center indicated by the phase relationship between the secondary signal and the primary excitation signal.

**Key Characteristics**

- **Non-contact, frictionless sensing**: the core does not physically contact the coil windings, eliminating mechanical wear from the sensing mechanism itself (though the core must still be mechanically coupled to the moving element being measured, which involves its own coupling mechanism considerations)
- **Infinite resolution (theoretically)**: as an analog device, an LVDT's output is a continuous analog voltage rather than discrete steps, so resolution is limited by the signal conditioning electronics and noise floor rather than by the sensor's inherent physical construction
- **Absolute position output within its range**: at any given core position within its measurement range, the LVDT provides a corresponding voltage output immediately, without requiring a reference/homing move
- **Limited stroke range compared to some alternatives**: LVDTs are generally used for shorter linear displacement ranges (a spectrum from very short precision measurement ranges up to a moderate range, depending on the specific LVDT model) compared to magnetostrictive transducers, which can be built to accommodate substantially longer cylinder stroke lengths [Inference — this relative stroke range comparison reflects general characteristics widely noted in position sensor selection literature; exact ranges are highly product-specific]

**Typical Fluid Power Applications**

LVDTs are commonly used as the internal spool position feedback sensor within closed-loop proportional and servo valves themselves (as referenced in earlier proportional/servo valve discussion), rather than as the primary actuator (cylinder rod) position sensor in most systems, where magnetostrictive transducers or encoders are more commonly favored for the longer stroke lengths typical of cylinder applications. [Inference — this application-fit distinction (LVDT favored for internal valve spool sensing, other technologies favored for longer actuator stroke sensing) reflects a widely observed general pattern in electrohydraulic system design, though LVDTs are certainly also used directly for shorter-range linear position measurement applications outside valve internals.]

### Encoders

**Incremental Encoders**

An incremental encoder generates a pulse train as it moves (linearly or rotationally), with each pulse representing a fixed increment of travel. Position is determined by counting pulses from a known reference point, meaning the encoder itself has no inherent knowledge of absolute position — only relative displacement from wherever counting began.

- **Quadrature output**: most incremental encoders provide two pulse channels (A and B) offset in phase, allowing direction of travel to be determined (based on which channel leads the other) in addition to simple pulse counting for magnitude
- **Homing requirement**: because incremental encoders have no absolute position knowledge, systems using them typically require a homing routine at startup (moving to a known reference/limit position) to establish a position baseline before normal operation can begin
- **Index/marker pulse**: many incremental encoders include a single index pulse per revolution (rotary) or at a specific reference point (linear), used to establish a repeatable reference position during homing

**Absolute Encoders**

An absolute encoder provides a unique output code corresponding to each distinct position within its range, meaning actual position is known immediately upon power-up without requiring a homing move — a significant advantage in applications where an unplanned power loss during operation would otherwise require a full re-homing cycle before resuming.

- **Single-turn vs. multi-turn**: a single-turn absolute rotary encoder provides absolute position within one revolution only, while a multi-turn absolute encoder tracks position across multiple revolutions (using additional internal mechanisms, historically geared counter wheels, more recently often battery-backed or self-powered turn-counting electronics)
- **Higher cost than incremental**: absolute encoders are generally more expensive than incremental encoders of comparable resolution, reflecting their more complex internal construction required to generate a unique code per position rather than a simple repeating pulse pattern

**Optical vs. Magnetic Encoding**

- **Optical encoders**: use a patterned disk or scale with a light source and photodetector; generally offer high resolution but can be more sensitive to contamination (dust, oil mist) obscuring the optical path in harsh industrial/mobile environments
- **Magnetic encoders**: use a magnetized scale or disk with a magnetic field sensor (e.g., Hall effect or magnetoresistive sensing); generally more tolerant of contamination and vibration than optical designs, though sometimes at a resolution trade-off compared to high-end optical encoders [Inference — this general contamination-tolerance trade-off between optical and magnetic encoding technologies is a widely recognized characteristic in industrial sensor selection literature; specific performance depends on the particular product's sealing and design.]

### Resolvers

**Operating Principle**

A resolver is an electromechanical rotary position sensor, conceptually related to a rotary transformer: a primary winding (typically on the rotor) is excited with an AC reference signal, and two stator windings positioned 90° apart from each other receive induced signals whose relative amplitudes vary as sine and cosine functions of the rotor's angular position. The rotor angle can be calculated from the ratio of these two induced signal amplitudes.

**Key Characteristics**

- **Inherently absolute within one revolution**: like a single-turn absolute encoder, a resolver's sine/cosine output pair directly corresponds to rotor angle without requiring homing (within one mechanical revolution)
- **Robust in harsh environments**: resolvers are generally considered more tolerant of high temperature, vibration, shock, and contamination than optical encoders, since they have no optical components and rely on electromagnetic coupling rather than a physically read pattern, making them historically favored in demanding industrial and aerospace/military applications [Inference — this robustness characteristic and its historical favor in demanding environments is a widely cited general characteristic of resolver technology in motion control literature]
- **Requires signal conditioning electronics (resolver-to-digital converter)**: unlike an encoder's typically simpler pulse/digital output, a resolver's analog sine/cosine output requires dedicated conversion electronics to translate into a usable digital position signal for a controller

### Comparative Summary

| Attribute | LVDT | Incremental Encoder | Absolute Encoder | Resolver |
| --- | --- | --- | --- | --- |
| Output type | Analog voltage | Pulse train (quadrature) | Unique digital code per position | Analog sine/cosine (requires conversion) |
| Absolute position on power-up | Yes (within range) | No — requires homing | Yes | Yes (within one revolution for single-turn) |
| Typical motion type | Linear | Linear or rotary | Linear or rotary | Rotary |
| Contamination/environmental robustness | Good (non-contact) | Varies (optical lower, magnetic higher) | Varies (optical lower, magnetic higher) | Very good |
| Relative cost | Moderate | Lower | Higher | Moderate-higher |
| Typical fluid power application | Valve spool position feedback | Rotary motor speed/position where homing is acceptable | Cylinder/motor position where power-loss recovery matters | Harsh-environment rotary position (mobile/off-highway, aerospace-adjacent) |

[Inference — this comparative table synthesizes generally recognized characteristics of each technology from widely available motion control and sensor literature; specific product performance varies by manufacturer and model, and exact suitability should be verified against application-specific requirements.]

### Feedback Device Signal Types (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Feedback Device Output Signal Comparison (svg_diagram)</text>


<text x="100" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333">LVDT</text>

<line x1="40" y1="100" x2="170" y2="100" stroke="#333" stroke-width="1" />

<path d="M 40 100 L 170 70" stroke="`#2e6ea6`" stroke-width="2" fill="none" />

<text x="100" y="130" text-anchor="middle" font-size="9" fill="`#2e6ea6`">Analog voltage vs. position</text>



<text x="280" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333">Incremental Encoder</text>

<path d="M 220 100 h10 v-20 h10 v20 h10 v-20 h10 v20 h10 v-20 h10 v20 h10 v-20 h10 v20" stroke="`#c0392b`" stroke-width="2" fill="none" />

<path d="M 220 130 h10 v-15 h10 v15 h10 v-15 h10 v15 h10 v-15 h10 v15 h10 v-15 h10 v15" stroke="`#1a6b34`" stroke-width="2" fill="none" />

<text x="280" y="150" text-anchor="middle" font-size="9" fill="#333">Quadrature pulse trains (A/B)</text>



<text x="480" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333">Absolute Encoder</text>

<rect x="420" y="70" width="15" height="60" fill="`#f5eadd`" stroke="#333" />

<rect x="440" y="70" width="15" height="60" fill="`#e8f4fc`" stroke="#333" />

<rect x="460" y="70" width="15" height="60" fill="`#f0e0e0`" stroke="#333" />

<rect x="480" y="70" width="15" height="60" fill="`#dfeee0`" stroke="#333" />

<rect x="500" y="70" width="15" height="60" fill="`#f5eadd`" stroke="#333" />

<text x="480" y="150" text-anchor="middle" font-size="9" fill="#333">Unique code per position</text>



<text x="620" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="#333">Resolver</text>

<path d="M 590 100 Q 605 70, 620 100 T 650 100" stroke="`#c0392b`" stroke-width="2" fill="none" />

<path d="M 590 100 Q 605 130, 620 100 T 650 100" stroke="`#2e6ea6`" stroke-width="2" fill="none" />

<text x="620" y="150" text-anchor="middle" font-size="9" fill="#333">Sine/cosine amplitude ratio</text>

<text x="340" y="200" text-anchor="middle" font-size="10" fill="#333">Sensor selection depends on: absolute vs. relative position need,</text>

<text x="340" y="215" text-anchor="middle" font-size="10" fill="#333">environmental robustness requirement, and required resolution/cost balance</text>

</svg>

### Selection Considerations

```mermaid
flowchart TD
    A[Determine motion type: linear or rotary] --> B{Absolute position required on power-up?}
    B -->|No - homing acceptable| C{Environment harshness}
    B -->|Yes| D{Linear or rotary?}
    C -->|Standard industrial| E[Incremental optical encoder]
    C -->|Harsh - dust/vibration| F[Incremental magnetic encoder]
    D -->|Linear| G[Magnetostrictive transducer or absolute linear encoder]
    D -->|Rotary, harsh environment| H[Resolver]
    D -->|Rotary, standard environment| I[Absolute rotary encoder]
    A --> J{Sensing valve internal spool position?}
    J -->|Yes| K[LVDT - established standard for internal valve feedback]
```

### Installation and Signal Integrity Considerations

- **Mechanical coupling**: LVDT cores and encoder shafts/scales require mechanical coupling to the moving element; misalignment or coupling backlash can introduce measurement error independent of the sensor's inherent accuracy
- **Cable shielding**: as noted in wiring and control panel considerations, analog outputs (LVDT, resolver) benefit from shielded cabling and careful grounding to avoid noise pickup, while digital pulse outputs (encoders) are generally more noise-tolerant but still benefit from good wiring practice over longer runs
- **Homing routine design**: for incremental encoder-based systems, the homing routine (typically driving to a limit switch or index pulse at a controlled, safe speed) should be designed to avoid mechanical shock or excessive cycle time impact on machine startup

### Key Points

- LVDTs provide non-contact, absolute-within-range analog position sensing and are widely used for internal proportional/servo valve spool feedback.
- Incremental encoders are cost-effective and widely used but require a homing routine to establish position reference after power-up; absolute encoders eliminate this at higher cost.
- Resolvers offer strong environmental robustness (temperature, vibration, contamination) at the cost of requiring dedicated signal conversion electronics, historically favored in demanding industrial and mobile applications.
- Optical encoding generally offers higher resolution but lower contamination tolerance than magnetic encoding.
- Sensor selection should weigh absolute-position necessity, environmental conditions, required resolution, and cost against the specific application's control requirements.

**Related Topics**

- Electrohydraulic actuators (magnetostrictive transducers and application-level sensor integration)
- Closed-loop position, velocity, and force control (how feedback signals are used in control algorithms)
- Servo valve construction and operation (LVDT use in internal spool feedback)
- CAN bus and digital sensor communication in mobile hydraulic equipment
- Signal conditioning and resolver-to-digital converter circuits