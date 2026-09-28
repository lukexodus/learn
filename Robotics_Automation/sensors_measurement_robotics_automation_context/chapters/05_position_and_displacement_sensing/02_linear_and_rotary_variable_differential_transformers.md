## Linear and Rotary Variable Differential Transformers

### Definition and Conceptual Basis

A Variable Differential Transformer is a contactless, transformer-based position sensor that converts mechanical displacement into an AC voltage ratio via changing magnetic coupling between a primary excitation winding and two secondary windings. The **Linear Variable Differential Transformer (LVDT)** senses straight-line displacement of a moving ferromagnetic core, while the **Rotary Variable Differential Transformer (RVDT)** senses angular displacement of a moving ferromagnetic rotor using an analogous electromagnetic principle. Unlike the contact-based potentiometric sensors covered under Potentiometric Position Sensors, LVDTs/RVDTs have no sliding electrical contact between the moving element and the sensing structure, eliminating wear-related failure modes at the cost of requiring AC excitation and demodulation circuitry rather than a simple DC voltage divider.

### LVDT Operating Principle

**Key Points**

- An LVDT consists of a primary winding and two secondary windings wound around a hollow cylindrical form, with a free-moving ferromagnetic core positioned inside the form along its axis; the core is mechanically coupled to the object whose displacement is being measured.
- The primary winding is excited with an AC signal (typically in the 1 kHz to 10 kHz range); this AC excitation induces a voltage in each secondary winding via transformer action, with the induced voltage magnitude in each secondary depending on how much of the ferromagnetic core is positioned within that secondary's winding region.
- The two secondary windings are connected in **series opposition** (their outputs subtracted), so that when the core sits at the exact center (null position), the voltages induced in the two secondaries are equal and cancel, producing zero output; as the core moves off-center toward either secondary, that secondary's coupling increases while the opposite secondary's coupling decreases, producing a net differential output voltage whose magnitude is proportional to displacement and whose phase (relative to the excitation) indicates direction.

**LVDT Output Relationship**

For displacement $x$ within the linear operating range of the device:

$$V_{out} = k \cdot x$$

where $k$ is the sensor's sensitivity constant (typically specified in mV per volt of excitation per unit displacement, e.g., mV/V/mm), and the sign/phase of $V_{out}$ relative to the excitation signal indicates which side of the null position the core has moved toward.

### LVDT Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420">
<text x="400" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">LVDT Internal Structure (svg_diagram)</text>
<rect x="100" y="150" width="600" height="100" rx="10" fill="none" stroke="#333" stroke-width="2" />
<rect x="130" y="160" width="150" height="80" fill="#fff3e0" stroke="#d58a3a" stroke-width="2" />
<text x="205" y="205" font-size="12" text-anchor="middle" fill="#8f4d1a">Secondary 1</text>
<rect x="325" y="160" width="150" height="80" fill="#eaf3ff" stroke="#3a7bd5" stroke-width="2" />
<text x="400" y="200" font-size="12" text-anchor="middle" fill="#1a4d8f">Primary</text>
<text x="400" y="216" font-size="12" text-anchor="middle" fill="#1a4d8f">(AC Excitation)</text>
<rect x="520" y="160" width="150" height="80" fill="#fff3e0" stroke="#d58a3a" stroke-width="2" />
<text x="595" y="205" font-size="12" text-anchor="middle" fill="#8f4d1a">Secondary 2</text>
<rect x="360" y="140" width="80" height="120" rx="15" fill="#c0c0c0" stroke="#555" stroke-width="2" />
<text x="400" y="290" font-size="12" text-anchor="middle" fill="#333">Ferromagnetic Core</text>
<text x="400" y="308" font-size="12" text-anchor="middle" fill="#333">(mechanically coupled to moving part)</text>
<line x1="400" y1="330" x2="400" y2="360" stroke="#333" stroke-width="1" stroke-dasharray="4,3" />
<text x="400" y="378" font-size="12" text-anchor="middle" fill="#555">Null position (core centered → secondaries cancel)</text>
<path d="M 250 140 L 250 260" stroke="#c0392b" stroke-width="1" stroke-dasharray="2,2" />
<path d="M 550 140 L 550 260" stroke="#c0392b" stroke-width="1" stroke-dasharray="2,2" />
<text x="250" y="120" font-size="11" fill="#c0392b" text-anchor="middle">← core displaced left</text>
<text x="550" y="120" font-size="11" fill="#c0392b" text-anchor="middle">core displaced right →</text>
</svg>

### RVDT Operating Principle

**Key Points**

- An RVDT applies the same series-opposition, differential-transformer principle as the LVDT, but replaces the linearly-moving cylindrical core with a rotating ferromagnetic rotor shaped to vary its magnetic coupling with the stator windings as a function of rotation angle rather than linear position.
- RVDTs typically provide a usable linear range over a limited angular span (commonly around ±40° from the null position, though specific designs vary), beyond which the output becomes increasingly non-linear as the rotor shape's coupling characteristic deviates from the ideal linear response.
- RVDTs are used where LVDT-like contactless, high-reliability sensing is needed for angular rather than linear displacement, such as control-surface position feedback in aerospace applications and precision angular measurement in industrial equipment.

### Signal Conditioning: Excitation and Demodulation

**Key Points**

- Because the LVDT/RVDT output is an AC signal whose *amplitude* (not simply its DC level) encodes displacement magnitude, and whose *phase* relative to the excitation encodes direction, a complete signal conditioning chain requires both an excitation oscillator and a demodulator, unlike the simple DC ratiometric measurement sufficient for a potentiometer.
- **Excitation oscillator:** generates a stable-amplitude, stable-frequency AC signal (commonly a sine wave, though square-wave excitation is also used in some designs) to drive the primary winding; excitation amplitude stability directly affects measurement accuracy in the same manner as reference voltage stability affects a ratiometric DC sensor.
- **Phase-sensitive demodulation (synchronous detection):** the secondary output signal is multiplied by a reference signal synchronized to the excitation (rather than simple rectification), which correctly recovers both the magnitude and the sign (direction) of the displacement; this technique is specifically necessary because simple rectification alone cannot distinguish which side of the null position the core has moved to, since both produce an AC signal of similar amplitude, differing only in phase.
- Many modern LVDT/RVDT signal conditioning solutions are implemented as an integrated IC or module that provides the excitation oscillator, phase-sensitive demodulator, and output filtering in a single package, simplifying design integration considerably compared to discrete implementation.

### LVDT Signal Conditioning Chain

```mermaid
flowchart LR
    A[Excitation Oscillator<br/>AC sine/square wave] --> B[LVDT Primary Winding]
    B --> C[LVDT Secondary Windings<br/>series opposition]
    C --> D[Phase-Sensitive Demodulator]
    A -.->|Reference phase signal| D
    D --> E[Low-Pass Filter]
    E --> F[DC Output ∝ Displacement<br/>Sign = Direction]
```

### Example: LVDT Displacement Calculation

An LVDT with a rated sensitivity of 200 mV/V/mm is excited at 5 V RMS. After phase-sensitive demodulation and filtering, the measured output is 350 mV. The displacement from the null position:

$$x = \frac{V_{out}}{k \cdot V_{EX}} = \frac{350\,\text{mV}}{200\,\text{mV/V/mm} \times 5\,\text{V}} = \frac{350}{1000}\,\text{mm} = 0.35\,\text{mm}$$

The sign/phase of the demodulated output additionally indicates whether this displacement is toward Secondary 1 or Secondary 2 (i.e., which direction from null), information that would be lost with simple (non-phase-sensitive) rectification alone.

### Comparison with Potentiometric Sensing

**Key Points**

- **Contactless operation:** the core (LVDT) or rotor (RVDT) never physically contacts the winding structure, eliminating the mechanical wear, contact-resistance noise, and contamination sensitivity that are inherent failure modes of potentiometric sensors.
- **Infinite theoretical resolution:** because the output is a continuous electromagnetic coupling effect rather than a discrete resistive element, LVDT/RVDT resolution is limited only by the signal conditioning electronics' noise floor, not by any physical step size (unlike wirewound potentiometer tracks).
- **Higher circuit complexity and cost:** the requirement for AC excitation and phase-sensitive demodulation makes LVDT/RVDT signal conditioning inherently more complex (and typically more costly) than a simple DC-excited potentiometric voltage divider, a direct tradeoff for the reliability and resolution advantages.
- **Frequency response limitation:** because the measurement relies on a modulated AC carrier (the excitation frequency) that must be demodulated, the maximum rate at which displacement changes can be tracked is fundamentally limited by the excitation frequency (typically requiring the mechanical displacement bandwidth to be well below the excitation frequency, often by a factor of 5–10× or more, for the demodulation process to accurately track the modulation envelope) — a constraint not present in DC-excited potentiometric sensing.

**Selection Guidance Table**

| Consideration | Potentiometer | LVDT/RVDT |
| --- | --- | --- |
| Contact wear | Yes (sliding wiper) | None (contactless) |
| Signal conditioning complexity | Low (DC divider) | Higher (AC excitation + demodulation) |
| Resolution limit | Track material/noise-limited | Electronics noise-limited (typically finer) |
| Environmental robustness | Sensitive to contamination | Robust (sealed, no sliding contact) |
| Bandwidth | High (DC-coupled) | Limited by excitation frequency |
| Typical cost | Lower | Higher |

**Related Topics**

- Phase-sensitive (synchronous) demodulation techniques
- Rotary and linear encoders as digital alternatives to LVDT/RVDT sensing
- Hall-effect and magnetoresistive position sensors as alternative contactless technologies
- Excitation oscillator design and amplitude stability requirements
- AC bridge measurement techniques (related electromagnetic sensing principle)
- Environmental sealing and robustness advantages of contactless sensors in harsh robotic environments