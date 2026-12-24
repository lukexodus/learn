## Potentiometric Position Sensors

### Definition and Conceptual Basis

A potentiometric position sensor (potentiometer) is a resistive sensing element in which a mechanical wiper moves along a fixed resistive track, producing an output voltage proportional to the wiper's linear or rotary position. It is one of the oldest and structurally simplest position-sensing technologies, converting mechanical displacement directly into a voltage-divider ratio without requiring active signal conditioning beyond a stable excitation source — a contrast to the bridge-based resistive sensing (strain gauges) covered under Wheatstone Bridge Circuits for Resistive Sensors, where the resistance change itself is the tiny measurand requiring bridge amplification, rather than a large, directly usable ratiometric division.

### Operating Principle

**Key Points**

- The resistive track is excited end-to-end with a fixed voltage (typically a stable DC reference), and the wiper — mechanically coupled to the moving part whose position is being measured — taps off a voltage at an intermediate point along the track, proportional to the wiper's position along the track's total resistive length.
- The output follows the standard voltage-divider relationship:

$$V_{out} = V_{EX} \cdot \frac{x}{L}$$

where $x$ is the wiper's position along the track and $L$ is the total track length (for linear potentiometers) or total angular range (for rotary potentiometers).

- Because the output is a *ratio* of wiper position to total track length, and both are referenced to the same excitation voltage, potentiometric sensors are inherently **ratiometric**: if the excitation voltage drifts, the output voltage drifts proportionally, but the *ratio* $V_{out}/V_{EX}$ — and thus the derived position — remains accurate, provided the measurement system reads the output ratiometrically (i.e., using the same excitation as the ADC reference) rather than as an absolute voltage.

### Linear and Rotary Potentiometer Types

**Key Points**

- **Linear (slide) potentiometers:** the wiper travels along a straight resistive track, used for measuring linear displacement (e.g., valve stem position, linear actuator stroke position, slide/joystick position sensing).
- **Rotary (rotational) potentiometers:** the wiper rotates around a circular resistive track, used for measuring angular position (e.g., joint angle in a low-cost robotic arm, throttle/steering position sensing, control knob position).
- **Multi-turn rotary potentiometers:** use a helical resistive track allowing the wiper to traverse multiple full rotations (commonly 3, 5, or 10 turns) before reaching the end of travel, providing finer angular resolution per turn at the cost of losing absolute single-turn position information (the sensor alone cannot distinguish which turn the wiper is currently on without an additional turn-counting mechanism).

**Type Comparison Table**

| Type | Motion Sensed | Typical Application | Key Limitation |
| --- | --- | --- | --- |
| Linear (slide) | Straight-line displacement | Valve position, linear actuator feedback | Limited travel length per unit size |
| Rotary (single-turn) | Angular position, one revolution | Robotic joint angle, control knob | Limited angular range (typically <350°) |
| Rotary (multi-turn) | Angular position, multiple revolutions | High-resolution angular measurement | No absolute turn-count without added hardware |

### Track Materials and Resistance Characteristics

**Key Points**

- **Wirewound tracks:** resistive wire wound around a form; low cost and good power handling, but resolution is fundamentally limited by the discrete wire turns (the wiper output changes in small discrete steps as it crosses each wire turn), producing quantization-like steps rather than a perfectly continuous output.
- **Conductive plastic (cermet-free polymer) tracks:** a continuous resistive film, providing effectively infinite (continuous) resolution limited only by electrical noise and mechanical positioning precision, at generally higher cost than wirewound and typically lower power-handling capability.
- **Cermet (ceramic-metal) tracks:** a thick-film resistive element fired onto a ceramic substrate, offering good stability, moderate cost, and continuous (non-stepped) resolution, commonly used in precision trimming and moderate-precision position-sensing potentiometers.

### Example: Rotary Potentiometer Joint Angle Sensing

A robotic arm joint uses a single-turn rotary potentiometer with a 270° mechanical travel range and 5 V excitation to sense joint angle. At a measured output of 2.8 V:

$$\theta = \frac{V_{out}}{V_{EX}} \cdot \theta_{max} = \frac{2.8}{5.0} \cdot 270° = 151.2°$$

If the excitation voltage is read ratiometrically — i.e., the same 5 V rail supplies both the potentiometer excitation and the ADC's reference voltage — then a drift in the 5 V supply (e.g., to 4.9 V) affects both $V_{out}$ and $V_{EX}$ proportionally, and the computed ratio $V_{out}/V_{EX}$ (and therefore the derived angle) remains unaffected, a key practical advantage of ratiometric measurement exploited in most potentiometer-based sensing circuits.

### Potentiometer Signal Conditioning Circuit Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Ratiometric Potentiometer Measurement (svg_diagram)</text>
<line x1="350" y1="60" x2="350" y2="320" stroke="#333" stroke-width="3" />
<text x="380" y="65" font-size="12" fill="#c0392b">+V_EX</text>
<text x="380" y="325" font-size="12" fill="#333">GND</text>
<polygon points="330,150 370,150 355,190 " fill="#eaf3ff" stroke="#3a7bd5" stroke-width="2" />
<line x1="350" y1="150" x2="450" y2="150" stroke="#3a7bd5" stroke-width="2" />
<text x="460" y="155" font-size="13" fill="#1a4d8f">Wiper (V_out)</text>
<circle cx="350" cy="150" r="5" fill="#3a7bd5" />
<rect x="480" y="120" width="150" height="60" rx="6" fill="#eafaf0" stroke="#3ab56a" stroke-width="2" />
<text x="555" y="145" font-size="12" text-anchor="middle" fill="#1a6b3a">ADC Input</text>
<text x="555" y="163" font-size="12" text-anchor="middle" fill="#1a6b3a">(same V_EX as ref)</text>
<line x1="450" y1="150" x2="480" y2="150" stroke="#3ab56a" stroke-width="2" />
<line x1="350" y1="60" x2="500" y2="60" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="500" y1="60" x2="500" y2="120" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="510" y="90" font-size="11" fill="#c0392b">V_EX also feeds ADC ref</text>

<text x="350" y="360" font-size="12" text-anchor="middle" fill="#555">Wiper position along track sets V_out/V_EX ratio;</text>

<text x="350" y="378" font-size="12" text-anchor="middle" fill="#555">using the same rail as ADC reference cancels excitation drift</text>

</svg>

### Wear, Reliability, and Failure Modes

**Key Points**

- Potentiometric sensors are **contact-based** — the wiper physically slides against the resistive track — meaning they are inherently subject to mechanical wear over the sensor's operating life, unlike the contactless position-sensing technologies (e.g., magnetic Hall-effect or inductive sensors, covered in later items) increasingly preferred in high-cycle-count or long-service-life applications.
- Common failure modes include contact wear (progressively increasing contact resistance or intermittent "dropout" as the wiper surface degrades), contamination (dust, moisture, or debris ingress affecting wiper-track contact, particularly relevant in unsealed or poorly-sealed potentiometers used in outdoor/industrial robotic applications), and track wear (localized wear at frequently-used positions in applications with a limited, repetitive range of motion).
- **Electrical noise from wiper contact:** as the wiper transitions across the track, especially near a worn or contaminated region, momentary contact resistance fluctuations can introduce electrical noise into the output signal — distinct from, and additive to, the intrinsic and extrinsic noise sources discussed under Noise Sources and Coupling Mechanisms, and generally mitigated only by mechanical sensor maintenance/replacement or by low-pass filtering the output at the cost of response bandwidth.

### Practical Design Considerations

**Key Points**

- **Loading error:** if the downstream measurement circuit's input impedance is not sufficiently high relative to the potentiometer's total track resistance, the load draws current from the wiper node, distorting the ideal linear voltage-divider relationship into a non-linear one; using a high-input-impedance buffer (a simple op-amp voltage follower, per Operational Amplifiers and Instrumentation Amplifiers) between the wiper and any downstream loading circuit eliminates this error.
- **End resistance and linearity tolerance:** real potentiometers specify a linearity tolerance (deviation from the ideal proportional relationship) and non-zero end resistance (residual resistance even at the extreme wiper positions), both of which set the fundamental accuracy floor of the sensor independent of the signal conditioning circuit's own precision.
- **Excitation power dissipation:** continuous excitation current through the resistive track dissipates power ($P = V_{EX}^2 / R_{track}$) even when the sensor's position is not actively being read; in battery-powered or power-constrained robotic systems, this can motivate switched (duty-cycled) excitation rather than continuous excitation, at the cost of added circuit complexity and settling-time considerations after each excitation switch-on.

**Next Steps**

- Contactless position sensing alternatives: Hall-effect and inductive position sensors
- Linear Variable Differential Transformers (LVDTs) as a contactless linear position alternative
- Rotary encoders (incremental and absolute) as digital alternatives to potentiometric sensing
- Signal conditioning for ratiometric sensors: matched excitation/reference circuit design
- Environmental sealing (IP rating) considerations for potentiometers in industrial/outdoor robotics