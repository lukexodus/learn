## Digital and Analog Input Modules

### Overview

Input modules are the interface between physical field devices — sensors, switches, transmitters — and the PLC's internal logic. They convert real-world electrical signals into a digital representation the CPU can read during the input scan phase. Correctly specifying and wiring input modules requires understanding signal types, voltage/current ranges, isolation, and resolution requirements specific to the connected field devices.

### Key Points

- **Digital input modules** detect discrete on/off states (e.g., a switch open or closed, a sensor detecting presence or absence).
- **Analog input modules** measure continuously variable signals (e.g., temperature, pressure, flow) represented as a voltage or current level, converted to a numeric value via an Analog-to-Digital Converter (ADC).
- Signal type, voltage level, sourcing/sinking configuration, and isolation requirements must all be matched between field devices and the selected input module.
- Module resolution and sampling rate determine the precision and responsiveness of analog measurements.

### Digital Input Modules

Digital input modules detect binary field signals and convert them into single-bit values in the CPU's input image table.

**Common Voltage Ratings:**

- **24V DC** — the most common industrial standard for sensors and discrete switches
- **120V AC / 240V AC** — used in applications interfacing with mains-voltage control devices (e.g., older relay-based equipment, some limit switches)
- **5V DC (TTL-level)** — less common in general industrial use, found in some specialty or legacy applications

**Sourcing vs. Sinking Configuration:**

Digital DC input modules are wired according to one of two logic conventions:

- **Sinking Input (NPN-style)** — the field device switches the negative (0V/ground) side of the circuit; the module supplies current out, and the sensor "sinks" it to ground when active
- **Sourcing Input (PNP-style)** — the field device switches the positive (+24V) side of the circuit; the sensor "sources" current into the module's input terminal when active

[Inference] Sourcing (PNP) configuration is more commonly specified in North American installations, while sinking (NPN) is more traditionally associated with certain Asian and European sensor conventions, though both are widely available globally and the choice is ultimately a wiring convention decision made per project rather than a strict regional rule.

```mermaid
flowchart LR
    subgraph Sourcing["Sourcing (PNP) Input"]
        A1[+24V DC] --> A2[Sensor Output]
        A2 --> A3[PLC Input Terminal]
        A3 --> A4[0V Common]
    end
    subgraph Sinking["Sinking (NPN) Input"]
        B1[+24V DC] --> B2[PLC Input Terminal]
        B2 --> B3[Sensor Output]
        B3 --> B4[0V Common]
    end
```

### Digital Input Signal Processing

- **Input voltage threshold** — the module defines an "ON" state above a certain voltage threshold and an "OFF" state below a lower threshold, with a defined hysteresis band to prevent chattering near the threshold
- **Input filtering/debounce time** — a configurable delay (often a few milliseconds) during which the input signal must remain stable before the module registers a state change, filtering out electrical noise or mechanical switch bounce
- **Optical isolation** — most industrial digital input modules use opto-isolators to electrically separate field-side voltage from the internal backplane logic circuitry, protecting the CPU from field-side voltage spikes or faults

### Analog Input Modules

Analog input modules measure continuously variable field signals and convert them into a numeric value proportional to the signal magnitude.

**Common Signal Types:**

| Signal Type | Typical Range | Common Applications |
| --- | --- | --- |
| Voltage | 0–10V DC, ±10V DC, 0–5V DC | General-purpose sensors, some transmitters |
| Current | 4–20 mA, 0–20 mA | Industry-standard for process transmitters (pressure, flow, level) |
| Resistance Temperature Detector (RTD) | Varies by RTD type (e.g., PT100, PT1000) | Precise temperature measurement |
| Thermocouple | Millivolt-level, type-specific (J, K, T, etc.) | Wide-range temperature measurement |

**Why 4–20 mA is Widely Used:** The 4–20 mA current loop standard is favored in process industries because the signal is largely immune to voltage drop over long wire runs, and a live-zero of 4 mA (rather than 0 mA) allows the module to distinguish between a legitimate zero reading and a broken/disconnected wire (which would read 0 mA), providing a built-in wire-break detection capability.

### Analog-to-Digital Conversion

The analog input module's ADC converts the continuous field signal into a discrete digital value the CPU can process.

**Resolution** determines the smallest detectable change in signal, expressed in bits:

$$\text{Resolution (in units)} = \frac{\text{Full Scale Range}}{2^{n}}$$

Where $n$ is the ADC bit resolution (e.g., 12-bit, 16-bit).

**Example:** A 4–20 mA analog input module with 16-bit resolution measuring a 0–100 PSI pressure transmitter scaled across the 4–20 mA range would have a theoretical resolution of:

$$\text{Resolution} = \frac{100\,\text{PSI}}{2^{16}} \approx 0.0015\,\text{PSI per bit}$$

[Inference] This represents theoretical ADC resolution only; actual measurement accuracy is also constrained by the module's specified accuracy rating (often expressed as a percentage of full scale), noise, and calibration drift, all of which are typically coarser than the raw theoretical bit resolution and should be referenced from the module's datasheet accuracy specification.

### Analog Input Wiring Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">4-20mA Analog Input Loop (svg_diagram)</text>
<rect x="60" y="90" width="140" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="130" y="115" text-anchor="middle" font-size="12">Transmitter</text>
<text x="130" y="132" text-anchor="middle" font-size="11">(4-20mA)</text>
<rect x="480" y="90" width="160" height="60" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="560" y="115" text-anchor="middle" font-size="12">PLC Analog</text>
<text x="560" y="132" text-anchor="middle" font-size="11">Input Module</text>
<line x1="200" y1="105" x2="480" y2="105" stroke="#333" stroke-width="2" />
<line x1="200" y1="135" x2="480" y2="135" stroke="#333" stroke-width="2" />
<text x="340" y="95" text-anchor="middle" font-size="10">+ (Loop Power)</text>
<text x="340" y="155" text-anchor="middle" font-size="10">- (Return)</text>
<rect x="280" y="180" width="140" height="30" fill="none" stroke="#999" stroke-width="1" />
<text x="350" y="200" text-anchor="middle" font-size="11">24V DC Loop Power Supply</text>
</svg>

### Input Isolation Types

- **Non-isolated (common return)** — multiple input channels share a common ground/return reference, simpler and lower-cost but more susceptible to ground loop issues
- **Channel-to-channel isolated** — each input channel is electrically isolated from other channels on the same module, preventing noise or fault conditions on one channel from affecting others, at higher module cost
- **Isolated from backplane** — nearly universal in industrial analog modules, protecting the CPU and backplane from field-side voltage transients regardless of channel-to-channel isolation status

### Practical Sizing and Selection Considerations

- **Match voltage/current type exactly** to the connected field device specification (a 0-10V module cannot correctly measure a 4-20mA signal without appropriate external conversion)
- **Verify sourcing/sinking compatibility** between digital sensors and the input module before wiring
- **Consider sampling rate** for fast-changing analog signals; a module with a slow conversion time per channel may not capture rapid transients adequately for applications like vibration monitoring
- **Account for common-mode voltage limits** when multiple analog channels share a module, particularly in installations with significant ground potential differences across a facility

### Example: Digital Input Module Specification Excerpt

| Parameter | Typical Specification |
| --- | --- |
| Input Voltage | 24V DC |
| ON-State Voltage Threshold | Greater than 15V DC (per manufacturer datasheet) |
| OFF-State Voltage Threshold | Less than 5V DC (per manufacturer datasheet) |
| Input Filter Time | 1–20 ms, configurable |
| Points per Module | 8, 16, or 32 (common densities) |
| Isolation | Opto-isolated from backplane |

[Unverified] The specific threshold voltages, filter time ranges, and available point densities shown above are representative examples; exact values must be confirmed against the actual manufacturer datasheet for the specific module being specified, as these figures vary across product lines and manufacturers.

### Conclusion

Digital and analog input modules form the sensory interface of a PLC system, translating field-level electrical conditions into data the CPU can process each scan cycle. Digital inputs handle simple on/off detection with considerations around sourcing/sinking wiring conventions, while analog inputs require careful attention to signal type, resolution, and isolation to accurately capture continuously variable process measurements. Correct module selection, matched precisely to field device signal characteristics, is fundamental to reliable system operation.

**Related Topics**

- Digital and Analog Output Modules
- Signal Conditioning and Isolation Techniques
- Grounding and Shielding Practices in Control Panels
- High-Speed Counter Modules and Encoder Interfacing
- RTD and Thermocouple Measurement Fundamentals
- Analog Scaling and Engineering Unit Conversion in PLC Logic