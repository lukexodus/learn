## Resolvers and Synchro Systems

### Definition and Conceptual Basis

A resolver is a rotary electromagnetic transducer that reports absolute angular position by outputting two AC voltage signals proportional to the sine and cosine of the shaft angle, rather than a digital code (as in absolute encoders) or a simple ratiometric DC voltage (as in potentiometers). A synchro is a closely related electromagnetic angular position transducer, historically predating the resolver, that encodes angle across three AC output windings spaced 120° apart rather than resolver's two windings spaced 90° apart. Both belong to the same family of transformer-based rotary position sensors as the RVDT covered previously, sharing the fundamental principle of angle-dependent magnetic coupling between a rotating and stationary winding structure, but differing in their specific winding arrangement and output encoding.

### Resolver Operating Principle

**Key Points**

- A resolver consists of a rotor winding (typically excited with an AC reference signal, coupled to the rotor via a rotating transformer to avoid the need for slip rings/brushes in most modern designs) and two stator windings physically arranged 90° apart from each other around the stator.
- As the rotor turns through angle $\theta$, the magnetic coupling from the rotor winding to each of the two stator windings varies according to the sine and cosine of the shaft angle, producing two AC output signals:

$$V_{sin} = V_{ref} \cdot \sin(\theta) \cdot \sin(\omega t)$$



$$V_{cos} = V_{ref} \cdot \cos(\theta) \cdot \sin(\omega t)$$

where $V_{ref}$ is the excitation amplitude, $\omega$ is the excitation (carrier) angular frequency, and $\theta$ is the mechanical shaft angle being measured.

- The absolute shaft angle is recovered from the ratio of the two demodulated envelope amplitudes:

$$\theta = \arctan\left(\frac{V_{sin}}{V_{cos}}\right)$$

using a four-quadrant arctangent calculation (accounting for the individual signs of $V_{sin}$ and $V_{cos}$, not just their ratio) to correctly resolve the angle across the full 360° range rather than only a single 180° or 90° ambiguous span.

### Resolver Structure and Signal Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Resolver: Sine/Cosine Winding Arrangement (svg_diagram)</text>
<circle cx="400" cy="220" r="120" fill="#f0f0f0" stroke="#333" stroke-width="2" />
<circle cx="400" cy="220" r="60" fill="#eaf3ff" stroke="#3a7bd5" stroke-width="2" />
<text x="400" y="215" font-size="12" text-anchor="middle" fill="#1a4d8f">Rotor</text>
<text x="400" y="231" font-size="12" text-anchor="middle" fill="#1a4d8f">(AC excited)</text>
<line x1="400" y1="100" x2="400" y2="340" stroke="#c0392b" stroke-width="2" />
<text x="400" y="90" font-size="12" text-anchor="middle" fill="#c0392b">Cosine winding</text>
<text x="400" y="360" font-size="12" text-anchor="middle" fill="#c0392b">(0°/180°)</text>
<line x1="280" y1="220" x2="520" y2="220" stroke="#1a6b3a" stroke-width="2" />
<text x="245" y="225" font-size="12" text-anchor="middle" fill="#1a6b3a">Sine</text>
<text x="555" y="225" font-size="12" text-anchor="middle" fill="#1a6b3a">winding (90°/270°)</text>
<line x1="400" y1="220" x2="470" y2="160" stroke="#333" stroke-width="3" />
<text x="490" y="150" font-size="12" fill="#333">θ (shaft angle)</text>

<text x="400" y="400" font-size="12" text-anchor="middle" fill="#555">θ = arctan(V_sin / V_cos), resolved to full 360° via signs of both signals</text>

</svg>

### Resolver-to-Digital Conversion (RDC)

**Key Points**

- Because the resolver's raw output is an AC amplitude-modulated sine/cosine signal pair rather than a directly usable digital or DC value, a **Resolver-to-Digital Converter (RDC)** — either a dedicated IC or an equivalent software/firmware tracking-loop algorithm — is required to demodulate the two channels and compute the resulting digital angle.
- A common RDC architecture uses a **tracking-loop (Type II servo loop)** approach: rather than computing $\arctan(V_{sin}/V_{cos})$ directly via a one-shot calculation, the RDC maintains an internal digital angle estimate and continuously adjusts it via a feedback loop that drives an internally-generated sine/cosine reference to match the resolver's actual output, providing inherent noise filtering and smooth angular velocity output as a byproduct of the tracking-loop's internal rate-of-change term, at the cost of a small tracking lag during rapid angular acceleration.
- Modern RDC ICs typically output both a digital angle word (parallel or serial) and, from the tracking loop's internal state, a velocity signal proportional to the rate of angle change — providing angular velocity information without requiring separate differentiation of position data (and its associated noise amplification) downstream.

### Synchro Systems

**Key Points**

- A synchro (short for "synchronous" transmitter/receiver) uses a rotor winding and three stator windings spaced 120° apart (a "Y" or "wye" configuration resembling a three-phase electrical system), rather than the resolver's two windings at 90°.
- The classic synchro application is **angle transmission** rather than digitization: a synchro transmitter (mechanically coupled to the angle being measured) and a synchro receiver (mechanically free-running, at a remote location) are electrically connected stator-to-stator; exciting the transmitter's rotor causes the receiver's rotor to physically rotate to match the transmitter's angle, providing direct remote angle *replication* via pure electromagnetic coupling, historically used in applications such as naval gun/turret position repeaters and aircraft instrument systems long before digital position sensing and communication became practical.
- Modern synchro use has substantially declined in favor of resolvers (for direct angle sensing feeding an RDC) and absolute encoders (for direct digital angle output), though synchro systems remain in service in some legacy aerospace, marine, and military systems, and synchro-to-digital converters (analogous in function to RDCs) exist to interface legacy synchro-based equipment with modern digital control systems.

**Resolver vs. Synchro Comparison**

| Characteristic | Resolver | Synchro |
| --- | --- | --- |
| Stator windings | 2, at 90° | 3, at 120° |
| Primary historical use | Angle sensing (feeding RDC) | Angle transmission/replication |
| Modern relevance | Common in motor/servo feedback | Largely legacy, some aerospace/marine use |
| Digital interface | Resolver-to-Digital Converter (RDC) | Synchro-to-Digital Converter (analogous) |

### Robustness Characteristics and Application Domain

**Key Points**

- Resolvers are inherently rugged, contactless (in modern rotating-transformer-coupled designs, requiring no brushes/slip rings), and tolerant of high temperature, vibration, and shock, characteristics that have made them the standard absolute position feedback sensor in demanding servo motor applications — particularly in industrial and aerospace/military electric motor drives, where the operating environment (heat from the motor, mechanical vibration, potential exposure to contaminants) can be harsher than typical absolute optical encoders can reliably tolerate.
- Because the resolver's excitation and output are AC electromagnetic signals rather than a semiconductor sensing element, resolvers are also inherently more tolerant of high ambient temperatures than most optical or magnetic encoder electronics, which is a key reason for their continued use in electric motor feedback within traction drives (electric/hybrid vehicles) and other high-temperature motor applications.
- The tradeoff for this ruggedness is the need for the more complex RDC signal processing chain (versus a directly digital absolute encoder output) and generally coarser native angular resolution compared to a high-bit-count optical absolute encoder, though a well-designed RDC can achieve resolution (in terms of output digital angle word width) comparable to moderate-resolution digital encoders despite the underlying resolver being an inherently analog transducer.

### Resolver Signal Chain

```mermaid
flowchart LR
    A[Excitation Oscillator] --> B[Resolver Rotor Winding]
    B --> C[Sine Stator Winding]
    B --> D[Cosine Stator Winding]
    C --> E[Resolver-to-Digital<br/>Converter - Tracking Loop]
    D --> E
    A -.->|Reference phase| E
    E --> F[Digital Angle Output]
    E --> G[Velocity Output<br/>from tracking loop derivative]
```

### Example: Motor Feedback Resolver in a Servo Drive

An industrial servo motor uses a resolver for rotor position feedback in a field-oriented control (FOC) algorithm. The RDC continuously tracks the resolver's sine/cosine output and provides a 12-bit digital angle word (4096 discrete positions per revolution) at an update rate matching the motor control loop's requirements (often tens of kHz for high-performance servo control). The motor drive's commutation algorithm uses this angle directly to determine the correct phase currents to apply, and the RDC's simultaneously-available velocity output feeds the control loop's velocity feedback term without requiring separate numerical differentiation of the position signal — differentiation that would otherwise amplify high-frequency measurement noise, a consideration directly connected to the noise-sensitivity concerns discussed under Noise Sources and Coupling Mechanisms.

**Related Topics**

- Field-oriented control (FOC) and motor commutation feedback requirements
- Resolver-to-digital converter (RDC) tracking-loop implementation details
- Absolute rotary encoders as a digital-native alternative to resolver-based feedback
- LVDT/RVDT electromagnetic sensing principle (closely related transformer-based technique)
- High-temperature and harsh-environment sensor selection criteria for motor drive applications
- Legacy synchro-to-digital conversion for interfacing older aerospace/marine equipment