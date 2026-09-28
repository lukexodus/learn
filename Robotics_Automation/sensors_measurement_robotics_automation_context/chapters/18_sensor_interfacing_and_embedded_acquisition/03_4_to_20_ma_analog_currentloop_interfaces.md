## 4 to 20 mA Analog Current-Loop Interfaces

### Overview

The 4–20 mA current loop is a legacy but still-dominant analog signaling standard for transmitting sensor measurements over long distances in industrial and automation environments. Instead of encoding a measurement as a voltage, the sensor (transmitter) modulates the current flowing through a series loop circuit proportional to the measured physical quantity (pressure, temperature, level, flow). The receiving device measures this current, typically via a precision shunt resistor, and reconstructs the sensor value.

Its persistence in industrial robotics and automation — despite the availability of digital fieldbuses — stems from its immunity to voltage drop over long cable runs and its built-in fault detection via the live-zero convention.

### Key Points

- **Live zero**: The 4 mA lower bound (rather than 0 mA) is deliberate — it allows the receiving system to distinguish a valid "minimum reading" (4 mA) from a broken wire, disconnected sensor, or power loss (0 mA), which would otherwise be indistinguishable from a legitimate zero reading in a 0–20 mA scheme.
- **Voltage-drop immunity**: Because the signal is current, not voltage, resistance in the wiring (from long cable runs) does not affect the received signal magnitude, provided the loop's total resistance stays within the transmitter's compliance voltage budget.
- **Two-wire (loop-powered) vs. four-wire transmitters**: Two-wire transmitters draw their own operating power from the same loop current they modulate; four-wire transmitters have a separate power supply and only source/sink the signal current.
- **Standard scaling**: Linear mapping between 4–20 mA and the sensor's physical range, e.g., 4 mA = 0 PSI, 20 mA = 100 PSI, with proportional interpolation in between.
- **HART protocol overlay**: The Highway Addressable Remote Transducer (HART) protocol can superimpose a digital FSK signal on top of the analog 4–20 mA current, enabling simultaneous analog reading and digital diagnostics/configuration without disrupting the primary analog signal.

### Signal Scaling and Linear Mapping

The physical measurement $V$ is linearly encoded into current $I$ across the transmitter's calibrated range $[V_{min}, V_{max}]$:

$$I = 4\text{ mA} + 16\text{ mA} \times \frac{V - V_{min}}{V_{max} - V_{min}}$$

Inverting to recover the measurement from a read current $I$ (in mA):

$$V = V_{min} + (V_{max} - V_{min}) \times \frac{I - 4}{16}$$

**Example**: A pressure transmitter calibrated for 0–250 PSI outputs 12 mA. Applying the formula:

$$V = 0 + (250 - 0) \times \frac{12 - 4}{16} = 250 \times 0.5 = 125 \text{ PSI}$$

### Two-Wire Loop-Powered Circuit

In the dominant two-wire configuration, the transmitter is wired in series with a DC power supply and the receiving instrument's input resistor. The same current flows through every element in the loop.

```mermaid
graph LR
    PS["DC Power Supply (24V typ.)"] -->|loop current I| TX["2-Wire Transmitter (sensor + signal conditioning)"]
    TX -->|same I flows through entire loop| R["Shunt Resistor (typ. 250 ohm) at Receiving Input"]
    R --> PS
    R -.->|"V = I x R (measured by ADC)"| ADC["Analog Input / ADC"]
```

The receiving device does not measure current directly; it measures the voltage dropped across a precision shunt resistor (commonly 250 Ω, producing 1–5 V for 4–20 mA) and digitizes that voltage with an ADC.

### Compliance Voltage Budget

The power supply must provide enough voltage to overcome all resistive drops in the loop (shunt resistor, wiring resistance, transmitter's own minimum operating voltage) at maximum current (20 mA):

$$V_{supply} \geq V_{transmitter,min} + I_{max} \times (R_{wire} + R_{shunt})$$

**Example**: A transmitter requiring 12 V minimum, wired with 2 × 100 Ω cable resistance (200 Ω total) and a 250 Ω shunt, at 20 mA:

$$V_{supply} \geq 12 + 0.020 \times (200 + 250) = 12 + 9 = 21\text{ V}$$

A standard 24 V supply provides adequate headroom (~3 V margin) in this case. Insufficient compliance voltage causes the transmitter to saturate below its intended maximum current, silently truncating the top of the measurement range — a fault that is easy to overlook because it produces plausible-looking (but capped) readings rather than an obvious error.

### Interfacing to a Microcontroller / DAQ System

**Hardware acquisition chain:**

1. **Shunt resistor**: Converts loop current to a proportional voltage (typically producing 1–5 V for 4–20 mA with a 250 Ω shunt).
2. **Signal conditioning**: Optional buffering/filtering (RC low-pass filter to reject switching noise, especially from nearby motor drives) before the ADC input.
3. **ADC**: Digitizes the shunt voltage; resolution should be chosen based on required measurement precision (a 12-bit ADC over a 1–5 V span gives roughly 0.03 mA resolution per LSB).
4. **Isolation** (optional but common in robotics with noisy motor drivers): Loop isolators or isolated ADC front-ends prevent ground loops between the sensor loop and digital control electronics.

```python
# Example: Converting an ADC reading (via 250-ohm shunt) back to a physical sensor value

SHUNT_RESISTANCE = 250.0     # ohms
ADC_VREF = 5.0                # volts, ADC reference
ADC_RESOLUTION = 4096          # 12-bit ADC
SENSOR_MIN, SENSOR_MAX = 0.0, 250.0  # e.g., PSI range of the transmitter

def read_current_loop(adc_raw_value):
    voltage = (adc_raw_value / ADC_RESOLUTION) * ADC_VREF
    current_mA = (voltage / SHUNT_RESISTANCE) * 1000.0

    # Fault detection: below live-zero threshold indicates broken loop / sensor fault
    if current_mA < 3.6:
        raise ValueError(f"Loop fault detected: {current_mA:.2f} mA below live-zero threshold")
    if current_mA > 21.0:
        raise ValueError(f"Loop over-range: {current_mA:.2f} mA exceeds nominal maximum")

    # Clamp to nominal 4-20 mA span before scaling
    current_mA_clamped = max(4.0, min(20.0, current_mA))
    value = SENSOR_MIN + (SENSOR_MAX - SENSOR_MIN) * (current_mA_clamped - 4.0) / 16.0
    return value, current_mA
```

**Output**: For an ADC raw reading corresponding to 3.0 V across the shunt, `voltage = 3.0`, `current_mA = 12.0`, yielding `value = 125.0` (PSI) — consistent with the manual calculation above.

### Fault Detection via Live-Zero Convention

| Current Reading | Interpretation |
| --- | --- |
| 0 mA | Loop open / wire broken / power failure |
| < 3.6 mA (typical threshold) | Sensor fault or under-range condition (per NAMUR NE 43 practice) |
| 4–20 mA | Valid measurement range |
| > 20.5–21 mA (typical threshold) | Sensor fault or over-range condition |
| > ~24 mA or loop overcurrent | Short circuit or transmitter malfunction |

[Inference] Exact fault thresholds vary by manufacturer and by whether the installation follows NAMUR NE 43 recommended practice, which standardizes narrower fault bands (e.g., 3.6 mA and 21.0 mA) specifically to make fault conditions unambiguous from valid low/high readings.

### HART Protocol Overlay (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">4-20 mA with HART FSK Overlay (svg_diagram)</text>

<line x1="60" y1="150" x2="600" y2="150" stroke="#2b6cb0" stroke-width="2" />
<text x="30" y="154" font-size="12" fill="#2b6cb0">DC (4-20mA)</text>


<path d="M 60,150 Q 75,130 90,150 T 120,150 T 150,150 T 180,150 Q 195,170 210,150 T 240,150 T 270,150 Q 285,130 300,150 T 330,150 T 360,150 T 390,150 Q 405,170 420,150 T 450,150 T 480,150 T 510,150 T 540,150 T 570,150 T 600,150" fill="none" stroke="`#c05621`" stroke-width="1.5" />

<text x="30" y="185" font-size="12" fill="`#c05621`">HART FSK (+/- 0.5mA)</text>

<text x="60" y="220" font-size="11">HART modulates a low-amplitude 1200/2200 Hz FSK signal onto the DC loop current for digital diagnostics/config, without shifting the analog reading's average value.</text>

</svg>

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Reading pinned at 0 mA | Broken wire, disconnected sensor, or loop power failure |
| Reading saturates below expected max at high measurement values | Insufficient compliance voltage (supply too low for loop resistance) |
| Noisy/unstable readings near motor drives or VFDs | Missing shielding/twisted-pair wiring, or absence of RC filtering before ADC |
| Reading drifts with ambient temperature | Uncompensated shunt resistor tempco, or transmitter thermal drift (check transmitter datasheet spec) |
| Ground loop noise / offset errors | Multiple ground reference points in the loop; resolved via loop isolation |

### Design Considerations for Robotic Platforms

- Preferred for **long cable runs** (tens to hundreds of meters) between distributed sensors (e.g., hydraulic pressure sensors on a mobile platform) and a central controller, where digital bus wiring or voltage-signal degradation would be problematic.
- Requires **dedicated ADC channels per sensor**, unlike shared digital buses (CAN, I2C) — a scaling consideration for platforms with many analog sensors.
- Shielded twisted-pair cabling is standard practice to reject electromagnetic interference from co-located motor drivers and switching power supplies.

**Related Topics**

- HART Protocol: Digital Communication over Analog Current Loops
- Precision Shunt Resistor Selection and Tempco Considerations
- Signal Conditioning and Anti-Aliasing Filter Design for Analog Sensor Inputs
- NAMUR NE 43 Fault Signaling Standard
- Comparison: 4-20mA vs. 0-10V Analog Signaling
- Isolated Analog Input Modules for Noisy Industrial/Robotic Environments