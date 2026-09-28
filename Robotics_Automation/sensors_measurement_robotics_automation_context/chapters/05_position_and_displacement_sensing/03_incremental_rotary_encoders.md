## Incremental Rotary Encoders

### Definition and Conceptual Basis

An incremental rotary encoder is a position/motion sensor that generates a train of digital pulses as its shaft rotates, with the pulse count representing relative angular displacement rather than an absolute angular position. Unlike the potentiometric and LVDT/RVDT sensors covered in prior items, which produce an output directly proportional to absolute position, an incremental encoder produces only *change* information — the controlling system must count pulses over time (starting from a known reference) to track position, making incremental encoders inherently relative rather than absolute position sensors. This distinction is fundamental to their use as the canonical proprioceptive sensor for wheel odometry, as introduced under Proprioceptive, Exteroceptive, and Exproprioceptive Classification.

### Operating Principle

**Key Points**

- Most incremental rotary encoders use an optical sensing method: a rotating disk mounted on the shaft contains alternating transparent and opaque segments arranged radially; a light source (typically an infrared LED) on one side of the disk and a photodetector on the other side generate a pulse each time a segment boundary passes between them, producing a square-wave output whose frequency is proportional to rotational speed.
- Alternative sensing methods include magnetic incremental encoders (using an alternating-pole magnetized ring and a magnetoresistive or Hall-effect sensor) and, less commonly, capacitive incremental encoders — all producing the same fundamental quadrature pulse-train output regardless of the underlying transduction principle.
- The encoder's resolution is specified in **Pulses Per Revolution (PPR)** or, equivalently, **lines per revolution**, determined by the number of alternating segments on the disk (or magnetized poles on the ring); a higher PPR provides finer angular resolution per pulse but requires higher-speed pulse-counting electronics to keep pace at a given rotational speed.

### Quadrature Encoding

**Key Points**

- Nearly all incremental encoders used for motion sensing (as opposed to simple pulse counting for speed-only measurement) provide **two output channels, A and B, in quadrature** — i.e., phase-shifted by 90 electrical degrees relative to each other — enabling both direction sensing and 4× resolution multiplication, rather than a single-channel output that could only indicate speed/count with no direction information.
- **Direction determination:** by observing which channel (A or B) leads the other in phase, the direction of rotation can be unambiguously determined; if channel A leads channel B, the shaft is rotating in one direction, and if B leads A, it is rotating in the other — a standard, well-documented decoding principle implemented in both dedicated quadrature decoder ICs and in microcontroller/FPGA logic.
- **Quadrature decoding (4× multiplication):** because each of the four possible AB state transitions (00→01→11→10→00, or the reverse sequence) can be counted as a distinct edge, a quadrature decoder can resolve four counts per physical encoder line, effectively multiplying the encoder's native PPR rating by 4 in the final position resolution achieved by the counting electronics.

**Quadrature State Sequence Table**

| State (A,B) | Transition (Forward) | Transition (Reverse) |
| --- | --- | --- |
| 00 | → 01 | → 10 |
| 01 | → 11 | → 00 |
| 11 | → 10 | → 01 |
| 10 | → 00 | → 11 |

### Quadrature Waveform and Decoding Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Quadrature Encoder Channels A and B (svg_diagram)</text>

<text x="60" y="90" font-size="13" fill="`#3a7bd5`">A</text>

<path d="M 90 70 L 90 110 L 170 110 L 170 70 L 250 70 L 250 110 L 330 110 L 330 70 L 410 70 L 410 110 L 490 110 L 490 70 L 570 70 L 570 110 L 650 110 L 650 70 L 730 70" stroke="`#3a7bd5`" stroke-width="2.5" fill="none" />

<text x="60" y="180" font-size="13" fill="`#d58a3a`">B</text>

<path d="M 130 160 L 130 200 L 210 200 L 210 160 L 290 160 L 290 200 L 370 200 L 370 160 L 450 160 L 450 200 L 530 200 L 530 160 L 610 160 L 610 200 L 690 200 L 690 160" stroke="`#d58a3a`" stroke-width="2.5" fill="none" />

<line x1="90" y1="230" x2="90" y2="330" stroke="#888" stroke-width="1" stroke-dasharray="3,2" />
<line x1="170" y1="230" x2="170" y2="330" stroke="#888" stroke-width="1" stroke-dasharray="3,2" />
<line x1="250" y1="230" x2="250" y2="330" stroke="#888" stroke-width="1" stroke-dasharray="3,2" />
<line x1="330" y1="230" x2="330" y2="330" stroke="#888" stroke-width="1" stroke-dasharray="3,2" />

<text x="90" y="250" font-size="11" text-anchor="middle" fill="#333">00</text>

<text x="170" y="250" font-size="11" text-anchor="middle" fill="#333">01</text>

<text x="250" y="250" font-size="11" text-anchor="middle" fill="#333">11</text>

<text x="330" y="250" font-size="11" text-anchor="middle" fill="#333">10</text>

<text x="400" y="290" font-size="12" text-anchor="middle" fill="#555">A leads B → forward rotation; each state edge counted → 4× resolution</text>

<text x="400" y="310" font-size="12" text-anchor="middle" fill="#555">B leads A (not shown) → reverse rotation</text>

</svg>

### The Index (Z) Channel

**Key Points**

- Many incremental encoders provide a third output channel, commonly labeled **Z** (or "index" or "marker"), which produces a single pulse once per full mechanical revolution, typically aligned to a specific, fixed angular reference position on the disk.
- The Z channel serves as a periodic reference/reset point, useful for detecting missed counts (if the running quadrature count at each Z pulse does not match the expected PPR-derived count, a counting error has occurred) and for establishing a repeatable "home" reference position during a homing/calibration routine at system startup.
- The Z channel does **not** make the encoder an absolute position sensor — it provides only a once-per-revolution reference, meaning the system must still track cumulative rotation count separately if position across multiple revolutions (rather than just within a single revolution) must be known, unlike a true absolute (multi-turn) position sensor.

### Position and Velocity Derivation from Pulse Counts

**Key Points**

- Angular position is derived by accumulating (counting up or down, per the decoded direction) the quadrature-decoded pulse count and converting to angle:

$$\theta = \frac{N_{count}}{4 \times PPR} \times 360°$$

where $N_{count}$ is the accumulated (signed) quadrature count and the factor of 4 accounts for quadrature multiplication.

- Angular velocity can be derived either by counting pulses over a fixed time window (**frequency/pulse-counting method**, well-suited to higher speeds where many pulses occur per sample window) or by measuring the time interval between successive pulse edges (**period-measurement method**, better suited to low speeds where the pulse-counting method would otherwise yield poor resolution due to few pulses per sample window); many practical implementations switch between or combine both methods (sometimes termed M/T or hybrid velocity measurement) to maintain good resolution across a wide speed range.

**Example**

A quadrature encoder rated at 500 PPR is used on a wheel with a 10 cm diameter. After quadrature decoding (4× multiplication), the effective resolution per wheel revolution is $4 \times 500 = 2000$ counts. The angular resolution per count:

$$\Delta\theta = \frac{360°}{2000} = 0.18°\,\text{per count}$$

Converting to linear wheel travel distance per count (relevant for the odometry calculation introduced under Proprioceptive, Exteroceptive, and Exproprioceptive Classification):

$$\Delta d = \frac{\pi \times D_{wheel}}{2000} = \frac{\pi \times 10\,\text{cm}}{2000} \approx 0.0157\,\text{cm/count}$$

### Incremental Encoder Signal Processing Pipeline

```mermaid
flowchart LR
    A[Encoder Disk<br/>Optical/Magnetic] --> B[Channel A Pulse Train]
    A --> C[Channel B Pulse Train]
    A --> D[Channel Z Index Pulse]
    B --> E[Quadrature Decoder<br/>Direction + 4x Multiplication]
    C --> E
    E --> F[Position/Velocity<br/>Accumulator]
    D --> G[Reference/Reset<br/>and Error Detection]
    G --> F
    F --> H[Motion Controller /<br/>Odometry Estimate]
```

### Practical Considerations and Limitations

**Key Points**

- **Loss of position on power interruption:** because an incremental encoder's absolute position exists only in the accumulated count maintained by external counting electronics/software, a power loss or microcontroller reset erases this accumulated position, requiring a homing routine (often using the Z channel or an external limit switch/reference) to re-establish a known position after any power interruption — a fundamental limitation motivating the use of absolute encoders in applications where this cannot be tolerated.
- **Missed pulse/count errors:** at very high rotational speeds relative to the counting electronics' maximum pulse-processing rate, or in the presence of severe electrical noise on the A/B channels (per the coupling mechanisms in Noise Sources and Coupling Mechanisms), individual pulses can be missed or spuriously added, causing an accumulated position error that persists (and can compound) until the next Z-channel reference or explicit re-homing event.
- **Output signal types:** incremental encoders are commonly available with single-ended (TTL/CMOS logic level) outputs or differential line-driver outputs (e.g., RS-422-compatible); differential outputs are strongly preferred in electrically noisy robotic environments for the common-mode noise rejection benefits discussed under Grounding, Shielding, and Twisted-Pair Wiring Techniques.
- [Inference] The choice between optical and magnetic incremental encoder sensing technology in a given application is typically driven by environmental robustness requirements (magnetic encoders are generally more tolerant of dust, dirt, and moisture contamination than optical encoders, whose light path can be occluded by contamination), though optical encoders often provide higher achievable PPR resolution for a given disk size — this reflects general encoder selection practice rather than a fixed universal rule, since specific product performance varies by manufacturer and model.

**Next Steps**

- Absolute rotary encoders (single-turn and multi-turn) as a position-retaining alternative
- Wheel odometry and dead-reckoning error accumulation (proprioceptive positioning limitations)
- Quadrature decoder hardware implementations (dedicated ICs vs. microcontroller peripheral/software decoding)
- Differential line-driver encoder interfacing (RS-422-compatible signaling)
- Encoder mounting and coupling considerations (backlash, shaft alignment, mechanical loading)